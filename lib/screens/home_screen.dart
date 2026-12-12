import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/arisan_provider.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArisanProvider>();
    final list = provider.filteredArisans;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Arisan'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Cari Arisan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => provider.setSearch(v),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: ['Semua', 'Belum Bayar', 'Sudah Bayar'].map((f) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(f),
                  selected: provider.filterStatus == f,
                  onSelected: (_) => provider.setFilter(f),
                ),
              );
            }).toList(),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('Total: ${provider.totalArisan} | Belum Bayar: ${provider.belumBayarCount} | Total: Rp ${provider.totalPerBulan}'),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('Belum ada arisan'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final arisan = list[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: Column(
                          children: [
                            ListTile(
                              leading: Checkbox(
                                value: arisan.isDone,
                                onChanged: (_) => provider.toggleSudahBayar(arisan.id),
                              ),
                              title: Text(
                                arisan.nama,
                                style: TextStyle(
                                  decoration: arisan.isDone ? TextDecoration.lineThrough : TextDecoration.none,
                                  color: arisan.isDone ? Colors.grey : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text('${arisan.owner} - Rp ${arisan.nominal} - ${arisan.tanggalBayar} - ${arisan.caraBayar}'),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => DetailScreen(arisan: arisan)),
                                );
                              },
                            ),
                            // TOMBOL TULISAN DI BAWAH
                            Padding(
                              padding: const EdgeInsets.only(right: 8, bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => DetailScreen(arisan: arisan)),
                                      );
                                    },
                                    child: const Text('Detail', style: TextStyle(color: Colors.blue)),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => AddArisanScreen(arisanToEdit: arisan)),
                                      );
                                    },
                                    child: const Text('Edit', style: TextStyle(color: Colors.orange)),
                                  ),
                                  TextButton(
                                    onPressed: () => provider.deleteArisan(arisan.id),
                                    child: const Text('Hapus', style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddArisanScreen())),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}