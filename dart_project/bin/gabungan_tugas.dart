import 'dart:io';

void main() {
  while (true) {
    print('\n==================================');
    print('      Menu Tugas Dart             ');
    print('==================================');
    print('1. Cetak nama');
    print('2. Cetak Hello dengan kutip ganda dan tunggal');
    print('3. Konstanta int');
    print('4. Hitung bunga sederhana');
    print('5. Cetak kuadrat angka');
    print('6. Cetak nama lengkap');
    print('7. Pembagian dan sisa bagi');
    print('8. Tukar dua bilangan');
    print('9. Hapus semua spasi dari string');
    print('10. Konversi string ke integer');
    print('11. Hitung bagi tagihan restoran');
    print('0. Keluar');
    print('==================================');
    stdout.write('Pilih menu (0-11): ');

    String? pilihan = stdin.readLineSync();

    if (pilihan == '0') {
      print('Terima kasih! Keluar dari program.');
      break;
    }

    print('\n--- Hasil Eksekusi Menu $pilihan ---');
    switch (pilihan) {
      case '1':
        cetakNama();
        break;
      case '2':
        cetakHello();
        break;
      case '3':
        konstantaInt();
        break;
      case '4':
        bungaSederhana();
        break;
      case '5':
        kuadratAngka();
        break;
      case '6':
        namaLengkap();
        break;
      case '7':
        bagiSisa();
        break;
      case '8':
        tukarBilangan();
        break;
      case '9':
        hapusSpasi();
        break;
      case '10':
        konversiStringInt();
        break;
      case '11':
        bagiTagihan();
        break;
      default:
        print('Pilihan tidak valid, silakan coba lagi.');
    }
  }
}

// 1. Cetak nama
void cetakNama() {
  stdout.write('Masukkan nama Anda: ');
  String? nama = stdin.readLineSync();
  print('Nama Anda adalah: $nama');
}

// 2. Cetak Hello dengan tanda kutip tunggal dan ganda
void cetakHello() {
  stdout.write('Masukkan input Anda: ');
  String? input = stdin.readLineSync();
  print("Hello '$input'");
  print('Hello "$input"');
}

// 3. Deklarasi konstanta int dengan nilai 7
void konstantaInt() {
  const int angkaKonstan = 7;
  print('Nilai konstanta int adalah: $angkaKonstan');
}

// 4. Hitung bunga sederhana (p * t * r) / 100
void bungaSederhana() {
  stdout.write('Masukkan pokok pinjaman (p): ');
  double p = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Masukkan waktu dalam tahun (t): ');
  double t = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Masukkan suku bunga (r): ');
  double r = double.parse(stdin.readLineSync() ?? '0');

  double bungaPinjaman = (p * t * r) / 100;
  print('Bunga pinjaman sederhana adalah: $bungaPinjaman');
}

// 5. Cetak kuadrat dari angka
void kuadratAngka() {
  stdout.write('Masukkan angka: ');
  double angka = double.parse(stdin.readLineSync() ?? '0');

  double kuadrat = angka * angka;
  print('Kuadrat dari $angka adalah: $kuadrat');
}

// 6. Cetak nama lengkap dari nama depan dan belakang
void namaLengkap() {
  stdout.write('Masukkan nama depan: ');
  String? namaDepan = stdin.readLineSync();

  stdout.write('Masukkan nama belakang: ');
  String? namaBelakang = stdin.readLineSync();

  print('Nama lengkap Anda: $namaDepan $namaBelakang');
}

// 7. Temukan hasil bagi dan sisa dari dua bilangan bulat
void bagiSisa() {
  stdout.write('Masukkan bilangan pertama (dibagi): ');
  int bil1 = int.parse(stdin.readLineSync() ?? '0');

  stdout.write('Masukkan bilangan kedua (pembagi): ');
  int bil2 = int.parse(stdin.readLineSync() ?? '1');

  if (bil2 == 0) {
    print('Error: Pembagian dengan nol tidak diperbolehkan.');
  } else {
    int hasilBagi = bil1 ~/ bil2;
    int sisaBagi = bil1 % bil2;

    print('Hasil bagi: $hasilBagi');
    print('Sisa bagi: $sisaBagi');
  }
}

// 8. Tukar dua bilangan
void tukarBilangan() {
  stdout.write('Masukkan bilangan pertama (a): ');
  double a = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Masukkan bilangan kedua (b): ');
  double b = double.parse(stdin.readLineSync() ?? '0');

  print('Sebelum ditukar: a = $a, b = $b');

  // Menggunakan variabel sementara
  double temp = a;
  a = b;
  b = temp;

  print('Setelah ditukar: a = $a, b = $b');
}

// 9. Hapus semua spasi dari String
void hapusSpasi() {
  stdout.write('Masukkan sebuah string: ');
  String? teks = stdin.readLineSync();

  String teksTanpaSpasi = teks?.replaceAll(' ', '') ?? '';
  print('String setelah dihapus spasinya: $teksTanpaSpasi');
}

// 10. Konversi String menjadi int
void konversiStringInt() {
  stdout.write('Masukkan string berupa angka integer: ');
  String teks = stdin.readLineSync() ?? '0';

  try {
    int angka = int.parse(teks);
    print('String "$teks" berhasil dikonversi menjadi integer: $angka');
    print('Tipe data variabel angka saat ini adalah: ${angka.runtimeType}');
  } catch (e) {
    print('Error: Input bukan angka integer yang valid.');
  }
}

// 11. Hitung pembagian tagihan restoran
void bagiTagihan() {
  stdout.write('Masukkan total tagihan restoran: ');
  double totalTagihan = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Masukkan jumlah orang pembayar: ');
  int jumlahOrang = int.parse(stdin.readLineSync() ?? '1');

  if (jumlahOrang <= 0) {
    print('Error: Jumlah orang harus lebih dari 0.');
  } else {
    double patungan = totalTagihan / jumlahOrang;
    print('Setiap orang harus membayar tagihan sebesar: $patungan');
  }
}
