import 'package:kalkulator_diskon/kalkulator_diskon.dart';
import 'package:test/test.dart';

void main() {
  group('Kalkulator Diskon', () {
    test('getDiskonDefault mengembalikan 90000', () {
      expect(getDiskonDefault(), equals(90000.0));
    });

    test('getHargaSetelahDiskon 500000 diskon 15% = 425000', () {
      expect(getHargaSetelahDiskon(500000, 15), equals(425000.0));
    });

    test('getHargaSetelahDiskon 250000 diskon 20% = 200000', () {
      expect(getHargaSetelahDiskon(250000, 20), equals(200000.0));
    });
  });
}