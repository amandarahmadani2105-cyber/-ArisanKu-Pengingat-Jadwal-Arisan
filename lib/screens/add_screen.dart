import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/arisan_provider.dart';
import '../models/arisan.dart';

class AddScreen extends StatefulWidget {
  final Arisan? arisanLama;
  const AddScreen({super.key, this.arisanLama});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _ownerController;
  late TextEditingController _nominalController;
  late TextEditingController _tanggalController;
  String _caraBayar = 'Transfer';

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.arisanLama?.nama ?? '');
    _ownerController = TextEditingController(text: widget.arisanLama?.owner ?? '');
    _nominalController = TextEditingController(text: widget.arisanLama?.nominal.toString() ?? '');
    _tanggalController = TextEditingController(text: widget.arisanLama?.tanggalBayar.toString() ?? '');
    if (widget.arisanLama != null) _caraBayar = widget.arisanLama!.caraBayar;
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.arisanLama != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Arisan' : 'Tambah Arisan'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama Arisan', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ownerController,
                decoration: const InputDecoration(labelText: 'Nama Owner', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nominalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Nominal (Rp)', border: OutlineInputBorder()),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Wajib diisi';
                  if (int.tryParse(v) == null) return 'Harus angka';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tanggalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tanggal Bayar (1-31)', border: OutlineInputBorder()),
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  if (n == null) return 'Harus angka';
                  if (n < 1 || n > 31) return '1-31 aja';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _caraBayar,
                decoration: const InputDecoration(labelText: 'Cara Bayar', border: OutlineInputBorder()),
                items: ['Transfer', 'Cash', 'QRIS'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _caraBayar = v!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: const EdgeInsets.all(16)),
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final provider = context.read<ArisanProvider>();
                  if (isEdit) {
                    provider.updateArisan(widget.arisanLama!.id, _namaController.text, _ownerController.text, int.parse(_nominalController.text), int.parse(_tanggalController.text), _caraBayar);
                  } else {
                    provider.addArisan(_namaController.text, _ownerController.text, int.parse(_nominalController.text), int.parse(_tanggalController.text), _caraBayar);
                  }
                  Navigator.pop(context);
                },
                child: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Catatan', style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}