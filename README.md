# Kalkulator Diskon - Dart Function Types

Project ini dibuat sebagai tugas pembelajaran **Dart Function Types** dari materi Infinite Learning.
Topik yang diambil adalah **Kalkulator Diskon** yang mengimplementasikan 4 tipe function dalam bahasa Dart.

---

## 📁 Struktur Project

```
kalkulator_diskon/
├── bin/
│   └── kalkulator_diskon.dart       # Entry point utama
├── lib/
│   └── diskon.dart                  # Logic kalkulator diskon
├── test/
│   └── kalkulator_diskon_test.dart  # Unit test
├── pubspec.yaml
└── README.md
```

---

## 🧠 Konsep: 4 Tipe Function di Dart

| Tipe | Parameter | Return | Keterangan |
|------|-----------|--------|------------|
| Type 1 | ❌ | ❌ `void` | Tanpa parameter, tanpa return |
| Type 2 | ❌ | ✅ | Tanpa parameter, dengan return |
| Type 3 | ✅ | ❌ `void` | Dengan parameter, tanpa return |
| Type 4 | ✅ | ✅ | Dengan parameter, dengan return |

---

## 📌 Penjelasan Function (`lib/diskon.dart`)

### Type 1 — Tanpa Parameter & Tanpa Return
```dart
void tampilkanInfoDiskon() {
  print("Program Kalkulator Diskon");
  print("Masukkan harga asli dan persentase diskon untuk menghitung harga akhir.");
}
```
> Hanya menampilkan informasi program. Tidak membutuhkan input apapun dan tidak menghasilkan nilai balik.

---

### Type 2 — Tanpa Parameter & Dengan Return
```dart
double getDiskonDefault() {
  double hargaAsli = 100000;
  double persenDiskon = 10;
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  return hargaAsli - nilaiDiskon;
}
```
> Menghitung diskon dengan nilai yang sudah ditentukan di dalam function (harga Rp 100.000 diskon 10%), lalu mengembalikan hasilnya yaitu Rp 90.000.

---

### Type 3 — Dengan Parameter & Tanpa Return
```dart
void hitungDiskon(double hargaAsli, double persenDiskon) {
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  double hargaAkhir = hargaAsli - nilaiDiskon;
  print("Harga asli   : Rp ${hargaAsli.toStringAsFixed(0)}");
  print("Diskon       : ${persenDiskon}% (Rp ${nilaiDiskon.toStringAsFixed(0)})");
  print("Harga akhir  : Rp ${hargaAkhir.toStringAsFixed(0)}");
}
```
> Menerima harga asli dan persentase diskon sebagai input, lalu langsung mencetak rincian perhitungan ke konsol tanpa mengembalikan nilai.

---

### Type 4 — Dengan Parameter & Dengan Return
```dart
double getHargaSetelahDiskon(double hargaAsli, double persenDiskon) {
  double nilaiDiskon = hargaAsli * (persenDiskon / 100);
  return hargaAsli - nilaiDiskon;
}
```
> Menerima harga asli dan persentase diskon sebagai input, menghitung, lalu mengembalikan harga akhir setelah diskon.

---

## ▶️ Cara Menjalankan

### Prasyarat
- [Dart SDK](https://dart.dev/get-dart) sudah terinstall

### Langkah-langkah

```bash
# Clone repository ini
git clone <url-repository>
cd kalkulator_diskon

# Install dependencies
dart pub get

# Jalankan program
dart run

# Jalankan unit test
dart test
```

---

## 🖥️ Contoh Output

```
========== KALKULATOR DISKON ==========

-- Type 1 — Tanpa Parameter & Tanpa Return --
Program Kalkulator Diskon
Masukkan harga asli dan persentase diskon untuk menghitung harga akhir.

-- Type 2 — Tanpa Parameter & Dengan Return --
Harga setelah diskon default: Rp 90000

-- Type 3 — Dengan Parameter & Tanpa Return --
Harga asli   : Rp 250000
Diskon       : 20.0% (Rp 50000)
Harga akhir  : Rp 200000

-- Type 4 — Dengan Parameter & Dengan Return --
Harga akhir  : Rp 425000
```

---

## 🧪 Unit Test

Test dilakukan menggunakan package `test` dari Dart untuk memvalidasi hasil dari setiap function.

```
✓ getDiskonDefault mengembalikan 90000
✓ getHargaSetelahDiskon 500000 diskon 15% = 425000
✓ getHargaSetelahDiskon 250000 diskon 20% = 200000

All tests passed!
```

---

## 👤 Informasi

- **Mata Kuliah**: Pemrograman Mobile
- **Institusi**: Infinite Learning
- **Materi**: Dart Function Types
