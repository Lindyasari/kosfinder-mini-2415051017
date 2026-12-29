import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder_mini/main.dart';

void main() {
  test('memiliki enam data kos dummy', () {
    expect(DaftarKosPage.daftarKos, hasLength(6));
  });

  testWidgets('pencarian mengabaikan kapital dan spasi tepi', (tester) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.enterText(find.byType(TextField), '  kOs mElAtI  ');
    await tester.pumpAndSettle();

    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Anggrek'), findsNothing);
  });

  testWidgets('menampilkan empty state jika tidak ada hasil', (tester) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.enterText(find.byType(TextField), 'tidak ada kos ini');
    await tester.pumpAndSettle();

    expect(find.text('Kos tidak ditemukan.'), findsOneWidget);
  });

  testWidgets('tombol favorit dapat diaktifkan dan dinonaktifkan', (
    tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.tap(find.byTooltip('Tambah favorit').first);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus favorit'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus favorit'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus favorit'), findsNothing);
  });
}
