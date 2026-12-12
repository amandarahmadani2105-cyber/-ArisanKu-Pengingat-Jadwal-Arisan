import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/arisan.dart';
import '../providers/arisan_provider.dart';
import 'add_screen.dart';

class DetailScreen extends StatelessWidget {
  final Arisan arisan;
  const DetailScreen({super.key, required this.arisan});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArisanProvider>();
    final data = provider.arisans.firstWhere((e) => e.id == arisan.id, orElse: () => arisan);

    return Scaffold(
      appBar: AppBar(
        title: Text(data.nama),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AddScreen(arisanLama: data)));
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.pink[50], borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text('Owner: ${data.owner}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Nominal: Rp ${data.nominal}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Bayar Tiap Tanggal: ${data.tanggalBayar}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('Cara Bayar: ${data.caraBayar}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    'Status: ${data.isDone ? "Sudah Bayar ✅" : "Belum Bayar • Jangan Lupa!"}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: data.isDone ? Colors.green : Colors.red),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: const EdgeInsets.all(16)),
                onPressed: () => provider.toggleSudahBayar(data.id),
                icon: const Icon(Icons.check, color: Colors.white),
                label: Text(data.isDone ? 'Batalkan Sudah Bayar' : 'Tandai Sudah Bayar ✅', style: const TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                onPressed: () async {
                  final yakin = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Yakin mau hapus?'),
                      content: Text('Arisan "${data.nama}" bakal kehapus permanen!'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
                        TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus', style: TextStyle(color: Colors.red))),
                      ],
                    ),
                  );
                  if (yakin == true) {
                    provider.deleteArisan(data.id);
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text('Hapus Arisan', style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}