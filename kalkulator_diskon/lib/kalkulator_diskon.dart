// TYPE 1: Without Parameter & Without Return
void tampilkanInfoDiskon() {
  print("Program Kalkulator Diskon");
  print("Masukkan harga asli dan persentase diskon untuk menghitung harga akhir.");
}

double getDiskonDefault() {
  double hargaAsli = 100000;
  double persenDiskon = 10;
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  return hargaAsli - nilaiDiskon;
}

void hitungDiskon(double hargaAsli, double persenDiskon) {
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  double hargaAkhir = hargaAsli - nilaiDiskon;
  print("Harga asli   : Rp ${hargaAsli.toStringAsFixed(0)}");
  print("Diskon       : ${persenDiskon}% (Rp ${nilaiDiskon.toStringAsFixed(0)})");
  print("Harga akhir  : Rp ${hargaAkhir.toStringAsFixed(0)}");
}

double getHargaSetelahDiskon(double hargaAsli, double persenDiskon) {
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  return hargaAsli - nilaiDiskon;
}