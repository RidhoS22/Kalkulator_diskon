import 'package:kalkulator_diskon/kalkulator_diskon.dart';

void main() {
  print("========== KALKULATOR DISKON ==========\n");

  tampilkanInfoDiskon();

  double hargaDefault = getDiskonDefault();
  print("Harga setelah diskon default: Rp ${hargaDefault.toStringAsFixed(0)}");

  hitungDiskon(250000, 20);

  double hargaAkhir = getHargaSetelahDiskon(500000, 15);
  print("Harga akhir: Rp ${hargaAkhir.toStringAsFixed(0)}");
}