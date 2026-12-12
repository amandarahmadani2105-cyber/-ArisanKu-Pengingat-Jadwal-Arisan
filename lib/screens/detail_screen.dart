import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/arisan.dart';
import '../providers/arisan_provider.dart';

class DetailScreen extends StatelessWidget {
  final Arisan arisan;
  const DetailScreen({super.key, required this.arisan});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArisanProvider>();
    final data = provider.arisans.firstWhere((e) => e.id == arisan.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(data.nama),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${data.nama}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Owner: ${data.owner}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Nominal: Rp ${data.nominal}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Tanggal Bayar: ${data.tanggalBayar}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Cara Bayar: ${data.caraBayar}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Status: ${data.isDone ? "Sudah Bayar" : "Belum Bayar"}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}