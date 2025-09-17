import 'dart:io';

class RiwayatKesehatan {
  final double tinggiCm;
  final double beratKg;
  final double bmi;
  final String kategori;
  final double bmr;
  final double kalori;
  final String tujuan;

  RiwayatKesehatan({
    required this.tinggiCm,
    required this.beratKg,
    required this.bmi,
    required this.kategori,
    required this.bmr,
    required this.kalori,
    required this.tujuan,
  });

  void tampilkan(int index) {
    print(
      "Data ke-${index + 1}: Tinggi = $tinggiCm cm, Berat = $beratKg kg, "
      "BMI = ${bmi.toStringAsFixed(2)} ($kategori), BMR = ${bmr.toStringAsFixed(2)}, "
      "Kalori = ${kalori.toStringAsFixed(0)} kcal ($tujuan)"
    );
  }
}

class Pengguna {
  final String nama;
  final int usia;
  final String jenisKelamin;
  final List<RiwayatKesehatan> riwayat = [];

  Pengguna(this.nama, this.usia, this.jenisKelamin);

  void tambahRiwayat(RiwayatKesehatan data) {
    riwayat.add(data);
  }

  void tampilkanRiwayat() {
    print("\n=== Riwayat $nama ===");
    if (riwayat.isEmpty) {
      print("Belum ada data.");
    } else {
      for (int i = 0; i < riwayat.length; i++) {
        riwayat[i].tampilkan(i);
      }
    }
  }
}

class KalkulatorKesehatan {
  static RiwayatKesehatan hitung({
    required Pengguna user,
    required double tinggiCm,
    required double beratKg,
    required String tujuan,
  }) {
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

    double bmr = (user.jenisKelamin.toLowerCase() == 'l')
        ? 10 * beratKg + 6.25 * tinggiCm - 5 * user.usia + 5
        : 10 * beratKg + 6.25 * tinggiCm - 5 * user.usia - 161;

    double kalori = switch (tujuan) {
      'turun' => bmr - 500,
      'naik' => bmr + 500,
      _ => bmr,
    };

    return RiwayatKesehatan(
      tinggiCm: tinggiCm,
      beratKg: beratKg,
      bmi: bmi,
      kategori: kategori,
      bmr: bmr,
      kalori: kalori,
      tujuan: tujuan,
    );
  }
}

class AplikasiKesehatan {
  final Map<String, Pengguna> database = {};

  void mulai() {
    print("=== Sistem Pelacakan Kesehatan (OOP) ===");

    while (true) {
      stdout.write("\nMasukkan nama pengguna: ");
      String nama = stdin.readLineSync() ?? '';

      Pengguna user = database.putIfAbsent(nama, () {
        stdout.write("Pengguna baru. Masukkan usia: ");
        int usia = int.parse(stdin.readLineSync() ?? '0');

        stdout.write("Jenis kelamin (L/P): ");
        String jk = stdin.readLineSync() ?? 'L';

        return Pengguna(nama, usia, jk);
      });

      stdout.write("Masukkan tinggi badan (cm): ");
      double tinggi = double.parse(stdin.readLineSync() ?? '0');

      stdout.write("Masukkan berat badan (kg): ");
      double berat = double.parse(stdin.readLineSync() ?? '0');

      stdout.write("Tujuan (turun/jaga/naik): ");
      String tujuan = stdin.readLineSync() ?? 'jaga';

      var hasil = KalkulatorKesehatan.hitung(
        user: user,
        tinggiCm: tinggi,
        beratKg: berat,
        tujuan: tujuan,
      );

      user.tambahRiwayat(hasil);

      print("\n=== Hasil Perhitungan ===");
      hasil.tampilkan(user.riwayat.length - 1);

      stdout.write("Lihat riwayat? (y/n): ");
      if ((stdin.readLineSync() ?? '').toLowerCase() == 'y') {
        user.tampilkanRiwayat();
      }

      stdout.write("Keluar? (y/n): ");
      if ((stdin.readLineSync() ?? '').toLowerCase() == 'y') break;
    }
  }
}

void main() {
  AplikasiKesehatan().mulai();
}
