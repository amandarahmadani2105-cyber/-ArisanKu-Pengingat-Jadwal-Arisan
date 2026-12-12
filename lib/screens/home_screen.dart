import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/arisan_provider.dart';
import '../models/arisan_model.dart';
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
        title: const Text('ArisanKu'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Ringkasan
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('Total Arisan', '${provider.totalArisan}'),
                _stat('Total / Bulan', 'Rp ${provider.totalPerBulan}'),
                _stat('Belum Bayar', '${provider.belumBayarCount}'),
              ],
            ),
          ),
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              onChanged: (v) => provider.setSearch(v),
              decoration: InputDecoration(
                hintText: 'Cari nama arisan',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Filter
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: ['Semua', 'Belum Bayar', 'Sudah Bayar'].map((f) {
              final aktif = provider.filterStatus == f;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(f),
                  selected: aktif,
                  selectedColor: Colors.pink[200],
                  onSelected: (_) => provider.setFilter(f),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          // List
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.inbox, size: 80, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('Belum ada arisan. Yuk tambah!', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final Arisan item = list[i];
                      final hariIni = DateTime.now().day;
                      final selisih = item.tanggalBayar - hariIni;
                      final jatuhTempo = !item.sudahBayar && selisih >= 0 && selisih <= 3;

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: Checkbox(
                            value: item.sudahBayar,
                            activeColor: Colors.pink,
                            onChanged: (_) => provider.toggleSudahBayar(item.id),
                          ),
                          title: Text(
                            item.namaArisan,
                            style: TextStyle(
                              decoration: item.sudahBayar ? TextDecoration.lineThrough : null,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'Owner ${item.owner} • Rp ${item.nominal} • Tiap tgl ${item.tanggalBayar} • ${item.caraBayar}\n${item.sudahBayar ? "Sudah Bayar ✅" : "Belum Bayar • Jangan Lupa!"}${jatuhTempo ? " ⚠️ Jatuh Tempo!" : ""}',
                          ),
                          isThreeLine: true,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(arisan: item)));
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AddScreen()));
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}