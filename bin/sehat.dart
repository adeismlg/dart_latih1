import 'dart:io';

class Pengguna {
  String nama;
  int usia;
  String jenisKelamin;
  List<Map<String, dynamic>> riwayat = [];

  Pengguna(this.nama, this.usia, this.jenisKelamin);
}

Map<String, Pengguna> database = {};

void main() {
  print("=== Sistem Pelacakan Kesehatan ===");

  while (true) {
    stdout.write("\nMasukkan nama pengguna: ");
    String nama = stdin.readLineSync() ?? '';

    if (!database.containsKey(nama)) {
      stdout.write("Pengguna baru. Masukkan usia: ");
      int usia = int.parse(stdin.readLineSync() ?? '0');

      stdout.write("Jenis kelamin (L/P): ");
      String jk = stdin.readLineSync() ?? 'L';

      database[nama] = Pengguna(nama, usia, jk);
    }

    Pengguna user = database[nama]!;

    stdout.write("Masukkan tinggi badan (cm): ");
    double tinggi = double.parse(stdin.readLineSync() ?? '0');

    stdout.write("Masukkan berat badan (kg): ");
    double berat = double.parse(stdin.readLineSync() ?? '0');

    stdout.write("Tujuan (turun/jaga/naik): ");
    String tujuan = stdin.readLineSync() ?? 'jaga';

    hitungKesehatan(user, tinggi, berat, tujuan);

    stdout.write("Lihat riwayat? (y/n): ");
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'y') {
      tampilkanRiwayat(user);
    }

    stdout.write("Keluar? (y/n): ");
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'y') break;
  }
}

void hitungKesehatan(Pengguna user, double tinggiCm, double beratKg, String tujuan) {
  double tinggiM = tinggiCm / 100;
  double bmi = beratKg / (tinggiM * tinggiM);

  String kategori;
  if (bmi < 18.5) {
    kategori = "Kurus";
  } else if (bmi < 25) {
    kategori = "Normal";
  } else if (bmi < 30) {
    kategori = "Gemuk";
  } else {
    kategori = "Obesitas";
  }

  // Hitung BMR (Metode Mifflin-St Jeor)
  double bmr = (user.jenisKelamin.toLowerCase() == 'l')
      ? 10 * beratKg + 6.25 * tinggiCm - 5 * user.usia + 5
      : 10 * beratKg + 6.25 * tinggiCm - 5 * user.usia - 161;

  // Rekomendasi kalori
  double kalori;
  if (tujuan == 'turun') {
    kalori = bmr - 500;
  } else if (tujuan == 'naik') {
    kalori = bmr + 500;
  } else {
    kalori = bmr;
  }

  user.riwayat.add({
    'tinggi': tinggiCm,
    'berat': beratKg,
    'bmi': bmi.toStringAsFixed(2),
    'kategori': kategori,
    'bmr': bmr.toStringAsFixed(2),
    'kalori': kalori.toStringAsFixed(0),
    'tujuan': tujuan,
  });

  print("\n=== Hasil Perhitungan ===");
  print("BMI: ${bmi.toStringAsFixed(2)} ($kategori)");
  print("BMR: ${bmr.toStringAsFixed(2)}");
  print("Rekomendasi kalori harian: ${kalori.toStringAsFixed(0)} kcal");
}

void tampilkanRiwayat(Pengguna user) {
  print("\n=== Riwayat ${user.nama} ===");
  for (int i = 0; i < user.riwayat.length; i++) {
    var data = user.riwayat[i];
    print(
      "Data ke-${i + 1}: Tinggi = ${data['tinggi']} cm, Berat = ${data['berat']} kg, "
      "BMI = ${data['bmi']} (${data['kategori']}), BMR = ${data['bmr']}, "
      "Kalori = ${data['kalori']} kcal (${data['tujuan']})"
    );
  }
}