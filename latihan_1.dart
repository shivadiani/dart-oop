// 1. Class Mobil
class Mobil {
  String? merk;
  String? model;
  int? tahun;

  void info() {
    print('Mobil: $merk $model, Tahun: $tahun');
  }
}

// 2. Class Mahasiswa dengan default value
class Mahasiswa {
  String nama = "Belum Ada Nama";
  String nim = "00000000";

  void info() {
    print('Mahasiswa: $nama, NIM: $nim');
  }
}

// 3. Class Buku dengan parameterized constructor
class Buku {
  String judul;
  String pengarang;

  // Parameterized constructor
  Buku(this.judul, this.pengarang);

  void info() {
    print('Buku: "$judul", Pengarang: $pengarang');
  }
}

// 4. Class Segitiga dengan named constructor
class Segitiga {
  double alas;
  double tinggi;
  String jenis;

  // Constructor standar
  Segitiga(this.alas, this.tinggi, this.jenis);

  // Named constructors
  Segitiga.sikuSiku(this.alas, this.tinggi) : jenis = "Siku-siku";
  Segitiga.samaSisi(this.alas, this.tinggi) : jenis = "Sama Sisi";

  void info() {
    print('Segitiga $jenis: Alas = $alas, Tinggi = $tinggi');
  }
}

// 5. Class Warna dengan constant constructor
class Warna {
  final int red;
  final int green;
  final int blue;

  // Constant constructor requires all properties to be final
  const Warna(this.red, this.green, this.blue);

  void info() {
    print('Warna: RGB($red, $green, $blue)');
  }
}

void main() {
  print('--- 1. Mobil ---');
  Mobil mobil1 = Mobil();
  mobil1.merk = "Toyota";
  mobil1.model = "Corolla";
  mobil1.tahun = 2023;
  mobil1.info();

  print('\n--- 2. Mahasiswa ---');
  // Membuat objek tanpa memberikan nilai tambahan
  Mahasiswa mhs1 = Mahasiswa();
  mhs1.info();

  print('\n--- 3. Buku ---');
  // Memberikan nilai langsung pada konstruktor
  Buku buku1 = Buku("Pemrograman Dart", "John Doe");
  buku1.info();

  print('\n--- 4. Segitiga ---');
  // Memanggil named constructor
  Segitiga segitiga1 = Segitiga.sikuSiku(10, 5);
  segitiga1.info();
  
  Segitiga segitiga2 = Segitiga.samaSisi(8, 7);
  segitiga2.info();

  print('\n--- 5. Warna ---');
  // Memanggil constant constructor menggunakan keyword const
  const Warna warnaMerah = Warna(255, 0, 0);
  const Warna warnaBiru = Warna(0, 0, 255);
  warnaMerah.info();
  warnaBiru.info();
}
