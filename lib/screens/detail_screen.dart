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
    // Ambil data terbaru dari provider, biar kalo di-edit langsung ke-update
    final provider = context.watch<ArisanProvider>();
    final data = provider.arisans.firstWhere(
      (e) => e.id == arisan.id,
      orElse: () => arisan,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Arisan'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: data.isDone,
                          onChanged: (_) => provider.toggleSudahBayar(data.id),
                        ),
                        Expanded(
                          child: Text(
                            data.nama,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              decoration: data.isDone ? TextDecoration.lineThrough : TextDecoration.none,
                              color: data.isDone ? Colors.grey : Colors.black,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: data.isDone ? Colors.green : Colors.orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            data.isDone ? 'Sudah Bayar' : 'Belum Bayar',
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Nama Owner: ${data.owner}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Nominal: Rp ${data.nominal}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Tanggal Bayar: ${data.tanggalBayar}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Cara Bayar: ${data.caraBayar}', style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddArisanScreen(arisanToEdit: data),
                    ),
                  );
                },
                child: const Text('Edit Arisan'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: data.isDone ? Colors.grey : Colors.green, foregroundColor: Colors.white),
                onPressed: () => provider.toggleSudahBayar(data.id),
                child: Text(data.isDone ? 'Batalkan Sudah Bayar' : 'Tandai Sudah Bayar'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                onPressed: () {
                  provider.deleteArisan(data.id);
                  Navigator.pop(context);
                },
                child: const Text('Hapus Arisan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}