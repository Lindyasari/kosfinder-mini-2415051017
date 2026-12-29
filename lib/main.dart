import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const DaftarKosPage(),
    );
  }
}

class DaftarKosPage extends StatefulWidget {
  const DaftarKosPage({super.key});

  static const List<Kos> daftarKos = [
    Kos(
      id: 'melati',
      nama: 'Kos Melati',
      lokasi: 'Dekat kampus',
      hargaPerBulan: 'Rp800.000',
    ),
    Kos(
      id: 'anggrek',
      nama: 'Kos Anggrek',
      lokasi: 'Pusat kota',
      hargaPerBulan: 'Rp1.200.000',
    ),
    Kos(
      id: 'mawar',
      nama: 'Kos Mawar',
      lokasi: 'Dekat halte',
      hargaPerBulan: 'Rp950.000',
    ),
    Kos(
      id: 'kenanga',
      nama: 'Kos Kenanga',
      lokasi: 'Area kampus',
      hargaPerBulan: 'Rp700.000',
    ),
    Kos(
      id: 'dahlia',
      nama: 'Kos Dahlia',
      lokasi: 'Dekat pusat belanja',
      hargaPerBulan: 'Rp1.500.000',
    ),
    Kos(
      id: 'flamboyan',
      nama: 'Kos Flamboyan',
      lokasi: 'Kawasan tenang',
      hargaPerBulan: 'Rp1.000.000',
    ),
  ];

  @override
  State<DaftarKosPage> createState() => _DaftarKosPageState();
}

class _DaftarKosPageState extends State<DaftarKosPage> {
  String _query = '';
  final Set<String> _favoriteKosIds = {};

  @override
  Widget build(BuildContext context) {
    final queryLowerCase = _query.trim().toLowerCase();
    final hasilPencarian = DaftarKosPage.daftarKos
        .where((kos) => kos.nama.toLowerCase().contains(queryLowerCase))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Cari nama kos',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          Expanded(
            child: hasilPencarian.isEmpty
                ? const Center(child: Text('Kos tidak ditemukan.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: hasilPencarian.length,
                    itemBuilder: (context, index) {
                      final kos = hasilPencarian[index];
                      final isFavorite = _favoriteKosIds.contains(kos.id);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: const Icon(Icons.home_work_outlined),
                          title: Text(kos.nama),
                          subtitle: Text(
                            'Lokasi: ${kos.lokasi}\n'
                            'Harga: ${kos.hargaPerBulan} / bulan',
                          ),
                          trailing: IconButton(
                            tooltip: isFavorite
                                ? 'Hapus favorit'
                                : 'Tambah favorit',
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite ? Colors.red : null,
                            ),
                            onPressed: () {
                              setState(() {
                                if (isFavorite) {
                                  _favoriteKosIds.remove(kos.id);
                                } else {
                                  _favoriteKosIds.add(kos.id);
                                }
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.hargaPerBulan,
  });

  final String id;
  final String nama;
  final String lokasi;
  final String hargaPerBulan;
}
