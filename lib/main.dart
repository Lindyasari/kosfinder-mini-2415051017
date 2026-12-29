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

class DaftarKosPage extends StatelessWidget {
  const DaftarKosPage({super.key});

  static const List<Kos> daftarKos = [
    Kos(nama: 'Kos Melati', lokasi: 'Dekat kampus', hargaPerBulan: 'Rp800.000'),
    Kos(
      nama: 'Kos Anggrek',
      lokasi: 'Pusat kota',
      hargaPerBulan: 'Rp1.200.000',
    ),
    Kos(nama: 'Kos Mawar', lokasi: 'Dekat halte', hargaPerBulan: 'Rp950.000'),
    Kos(nama: 'Kos Kenanga', lokasi: 'Area kampus', hargaPerBulan: 'Rp700.000'),
    Kos(
      nama: 'Kos Dahlia',
      lokasi: 'Dekat pusat belanja',
      hargaPerBulan: 'Rp1.500.000',
    ),
    Kos(
      nama: 'Kos Flamboyan',
      lokasi: 'Kawasan tenang',
      hargaPerBulan: 'Rp1.000.000',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarKos.length,
        itemBuilder: (context, index) {
          final kos = daftarKos[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.home_work_outlined),
              title: Text(kos.nama),
              subtitle: Text(
                'Lokasi: ${kos.lokasi}\n'
                'Harga: ${kos.hargaPerBulan} / bulan',
              ),
            ),
          );
        },
      ),
    );
  }
}

class Kos {
  const Kos({
    required this.nama,
    required this.lokasi,
    required this.hargaPerBulan,
  });

  final String nama;
  final String lokasi;
  final String hargaPerBulan;
}
