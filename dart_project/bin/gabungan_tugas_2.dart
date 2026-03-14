import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('\n==================================');
    print('   Menu Tugas Dart (Control Flow) ');
    print('==================================');
    print('1. Cek Syarat Pemilih');
    print('2. Cek Angka (Positif/Negatif/Nol)');
    print('3. Hitung Faktorial (while)');
    print('4. Tebak Angka 1-10 (do-while)');
    print('5. Cetak List Terbalik (for-in)');
    print('6. Cek Tahun Kabisat (if-else)');
    print('7. Cek Hari Kerja / Akhir Pekan');
    print('8. Hitung Jumlah Digit (while)');
    print('9. Tebak Angka 1-100 (do-while)');
    print('10. Hitung Panjang Kata (for-in)');
    print('0. Keluar');
    print('==================================');
    stdout.write('Pilih menu (0-10): ');
    
    String? pilihan = stdin.readLineSync();
    
    if (pilihan == '0') {
      print('Terima kasih! Keluar dari program.');
      break;
    }
    
    print('\n--- Hasil Eksekusi Menu $pilihan ---');
    switch (pilihan) {
      case '1':
        cekPemilih();
        break;
      case '2':
        cekAngka();
        break;
      case '3':
        hitungFaktorial();
        break;
      case '4':
        tebakAngka10();
        break;
      case '5':
        listTerbalik();
        break;
      case '6':
        tahunKabisat();
        break;
      case '7':
        hariKerja();
        break;
      case '8':
        jumlahDigit();
        break;
      case '9':
        tebakAngka100();
        break;
      case '10':
        panjangKata();
        break;
      default:
        print('Pilihan tidak valid, silakan coba lagi.');
    }
  }
}

// 1. Cek syarat memilih
void cekPemilih() {
  stdout.write('Masukkan usia Anda: ');
  int? usia = int.tryParse(stdin.readLineSync() ?? '');

  if (usia != null) {
    if (usia >= 17) {
      print('Anda telah memenuhi syarat untuk memilih.');
    } else {
      print('Maaf, Anda belum memenuhi syarat untuk memilih (minimal 17 tahun).');
    }
  } else {
    print('Input tidak valid. Harap masukkan angka usia yang benar.');
  }
}

// 2. Cek angka positif, negatif, atau nol
void cekAngka() {
  stdout.write('Masukkan sebuah angka: ');
  double? angka = double.tryParse(stdin.readLineSync() ?? '');

  if (angka != null) {
    switch (angka.sign) {
      case 1.0:
        print('Angka $angka adalah POSITIF.');
        break;
      case -1.0:
        print('Angka $angka adalah NEGATIF.');
        break;
      case 0.0:
        print('Angka yang dimasukkan adalah NOL.');
        break;
      default:
        print('Tidak teridentifikasi.');
    }
  } else {
    print('Input bukan angka yang valid.');
  }
}

// 3. Hitung faktorial menggunakan while
void hitungFaktorial() {
  stdout.write('Masukkan angka bilangan bulat positif: ');
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n != null && n >= 0) {
    int faktorial = 1;
    int i = n;
    
    while (i > 0) {
      faktorial *= i;
      i--;
    }
    print('Faktorial dari $n adalah: $faktorial');
  } else {
    print('Harap masukkan bilangan bulat positif yang valid.');
  }
}

// 4. Tebak angka 1 hingga 10 menggunakan do-while
void tebakAngka10() {
  int angkaRahasia = Random().nextInt(10) + 1;
  int? tebakan;
  int percobaan = 0;

  print('=== Permainan Tebak Angka (1-10) ===');

  do {
    stdout.write('Masukkan tebakan Anda: ');
    tebakan = int.tryParse(stdin.readLineSync() ?? '');
    
    if (tebakan == null) {
      print('Tebakan tidak valid, masukkan angka.');
      continue;
    }

    percobaan++;

    if (tebakan < 1 || tebakan > 10) {
      print('Tebak di rentang angka 1-10 saja ya!');
    } else if (tebakan < angkaRahasia) {
      print('Terlalu KECIL!');
    } else if (tebakan > angkaRahasia) {
      print('Terlalu BESAR!');
    } else {
      print('Selamat! Anda menebak benar ($angkaRahasia) dalam $percobaan percobaan.');
    }
  } while (tebakan != angkaRahasia);
}

// 5. Cetak elemen dari list dalam urutan terbalik
void listTerbalik() {
  List<String> buah = ['Apel', 'Jeruk', 'Mangga', 'Pisang', 'Durian'];

  print('Daftar awal: $buah');
  print('Mencetak elemen dalam urutan terbalik:\n');

  for (var buahTerbalik in buah.reversed) {
    print('- $buahTerbalik');
  }
}

// 6. Cek tahun kabisat menggunakan if-else
void tahunKabisat() {
  stdout.write('Masukkan sebuah tahun: ');
  int? tahun = int.tryParse(stdin.readLineSync() ?? '');

  if (tahun != null) {
    if ((tahun % 4 == 0 && tahun % 100 != 0) || (tahun % 400 == 0)) {
      print('Tahun $tahun adalah Tahun Kabisat.');
    } else {
      print('Tahun $tahun bukan Tahun Kabisat.');
    }
  } else {
    print('Input tidak valid, harap masukkan angka tahun.');
  }
}

// 7. Cek hari kerja atau akhir pekan menggunakan switch-case
void hariKerja() {
  stdout.write('Masukkan nama hari dalam seminggu (misal: Senin): ');
  String hari = stdin.readLineSync()?.trim().toLowerCase() ?? '';

  switch (hari) {
    case 'senin':
    case 'selasa':
    case 'rabu':
    case 'kamis':
    case 'jumat':
      print('${hari.toUpperCase()} adalah Hari Kerja.');
      break;
    case 'sabtu':
    case 'minggu':
      print('${hari.toUpperCase()} adalah Akhir Pekan (Weekend).');
      break;
    default:
      print('Input salah! Pastikan nama hari dieja dengan benar.');
  }
}

// 8. Hitung jumlah digit dari angka menggunakan perulangan while
void jumlahDigit() {
  stdout.write('Masukkan angka: ');
  int? angka = int.tryParse(stdin.readLineSync() ?? '');

  if (angka != null) {
    int jumlah = 0;
    int temp = angka.abs();

    while (temp > 0) {
      jumlah += temp % 10;
      temp = temp ~/ 10;
    }

    print('Jumlah digit dari angka $angka adalah: $jumlah');
  } else {
    print('Harap masukkan bilangan yang valid.');
  }
}

// 9. Permainan menebak 1 sampai 100 menggunakan do-while
void tebakAngka100() {
  int angkaRahasia = Random().nextInt(100) + 1;
  int? tebakan;
  int percobaan = 0;

  print('=== Permainan Tebak Angka (1-100) ===');

  do {
    stdout.write('Tebak angka: ');
    tebakan = int.tryParse(stdin.readLineSync() ?? '');

    if (tebakan == null) {
      print('Tebakan tidak valid, pastikan memasukkan angka.');
      continue;
    }

    percobaan++;

    if (tebakan < angkaRahasia) {
      print('Terlalu KECIL! Coba lagi.');
    } else if (tebakan > angkaRahasia) {
      print('Terlalu BESAR! Coba lagi.');
    } else {
      print('\nLuar biasa! Angka tebakan Anda BENAR: $angkaRahasia');
      print('Total percobaan: $percobaan kali.');
    }
  } while (tebakan != angkaRahasia);
}

// 10. Mengulangi daftar kata untuk mencetak panjang karakter (for-in)
void panjangKata() {
  List<String> daftarKata = [
    'Dart',
    'Flutter',
    'Pemrograman',
    'Aplikasi',
    'Mobile',
    'Teknologi'
  ];

  print('Menampilkan panjang karakter dari setiap kata:\n');

  for (String kata in daftarKata) {
    print('Kata: "$kata" -> Panjang: ${kata.length} karakter');
  }
}
