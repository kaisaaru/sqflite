import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_app/model/barang.dart';

void main() {
  test('Barang toMap and fromMap roundtrip', () {
    final barang = Barang(id: 1, nama: 'Buku', harga: 15000, stok: 10);
    final map = barang.toMap();
    final restored = Barang.fromMap(map);

    expect(restored, equals(barang));
  });
}
