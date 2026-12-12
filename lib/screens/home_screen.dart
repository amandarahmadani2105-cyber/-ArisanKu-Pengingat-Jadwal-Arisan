import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/arisan_provider.dart';
import 'add_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  int hitungSelisih(String tanggalBayar) {
    try {
      final parts = tanggalBayar.split('-');
      final tgl = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      return tgl.difference(DateTime.now()).inDays;
    } catch (e) {
      return 0;
    }
  }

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
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(hintText: 'Cari arisan...', prefixIcon: Icon(Icons.search), border: OutlineInputBorder()),
              onChanged: (v) => provider.setSearch(v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(child: Text('Total: ${provider.totalArisan}')),
                Expanded(child: Text('Belum Bayar: ${provider.belumBayarCount}')),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('Belum ada arisan'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      final selisih = hitungSelisih(item.tanggalBayar);
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          title: Text(item.nama),
                          subtitle: Text('Owner: ${item.owner}\nTanggal: ${item.tanggalBayar} • Sisa $selisih hari\nNominal: Rp ${item.nominal} • ${item.caraBayar}'),
                          isThreeLine: true,
                          trailing: Checkbox(
                            value: item.isDone,
                            onChanged: (_) => provider.toggleSudahBayar(item.id),
                          ),
                          onLongPress: () => provider.deleteArisan(item.id),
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