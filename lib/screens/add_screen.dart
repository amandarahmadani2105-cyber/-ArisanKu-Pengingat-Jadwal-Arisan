import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/arisan_provider.dart';
import '../models/arisan.dart';

class AddArisanScreen extends StatefulWidget {
  final Arisan? arisanToEdit;
  const AddArisanScreen({super.key, this.arisanToEdit});
  @override
  State<AddArisanScreen> createState() => _AddArisanScreenState();
}

class _AddArisanScreenState extends State<AddArisanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _ownerController = TextEditingController();
  final _nominalController = TextEditingController();
  final _tanggalController = TextEditingController();
  String _caraBayar = 'Transfer';
  bool _isDone = false;
  bool get isEdit => widget.arisanToEdit != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      final a = widget.arisanToEdit!;
      _namaController.text = a.nama;
      _ownerController.text = a.owner;
      _nominalController.text = a.nominal.toString();
      _tanggalController.text = a.tanggalBayar;
      _caraBayar = a.caraBayar;
      _isDone = a.isDone;
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _ownerController.dispose();
    _nominalController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              TextFormField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama Arisan', border: OutlineInputBorder()), validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null),
              const SizedBox(height: 12),
              TextFormField(controller: _ownerController, decoration: const InputDecoration(labelText: 'Nama Owner', border: OutlineInputBorder()), validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null),
              const SizedBox(height: 12),
              TextFormField(controller: _nominalController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal', border: OutlineInputBorder()), validator: (v) {
                if (v == null || v.isEmpty) return 'Wajib diisi';
                if (int.tryParse(v) == null) return 'Harus angka';
                return null;
              }),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tanggalController,
                readOnly: true,
                decoration: const InputDecoration(labelText: 'Tanggal Bayar', hintText: '30-12-2026', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null,
                onTap: () async {
                  DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
                  if (picked != null) {
                    _tanggalController.text = '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}';
                  }
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(value: _caraBayar, decoration: const InputDecoration(labelText: 'Cara Bayar', border: OutlineInputBorder()), items: const [DropdownMenuItem(value: 'Transfer', child: Text('Transfer')), DropdownMenuItem(value: 'Cash', child: Text('Cash'))], onChanged: (v) => setState(() => _caraBayar = v ?? 'Transfer')),
              if (isEdit) ...[
                const SizedBox(height: 12),
                SwitchListTile(title: const Text('Sudah Bayar?'), value: _isDone, onChanged: (v) => setState(() => _isDone = v)),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (isEdit) {
                      context.read<ArisanProvider>().updateArisan(widget.arisanToEdit!.id, _namaController.text, _ownerController.text, int.parse(_nominalController.text), _tanggalController.text, _caraBayar, isDone: _isDone);
                    } else {
                      context.read<ArisanProvider>().addArisan(_namaController.text, _ownerController.text, int.parse(_nominalController.text), _tanggalController.text, _caraBayar);
                    }
                    Navigator.pop(context);
                  }
                },
                child: Text(isEdit ? 'Simpan Perubahan' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}