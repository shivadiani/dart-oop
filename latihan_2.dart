// 1. Pewarisan (Inheritance)
class Hewan {
  String nama;
  Hewan(this.nama);
  void suara() => print('$nama bersuara');
}

class Kucing extends Hewan {
  String jenisBulu;
  Kucing(String nama, this.jenisBulu) : super(nama);
  
  @override
  void suara() => print('$nama (bulu $jenisBulu) bersuara: Meow!');
}

// 2. Enkapsulasi (Encapsulation)
class RekeningBank {
  double _saldo = 0; // Properti private

  void setor(double jumlah) => _saldo += jumlah;
  void tarik(double jumlah) => _saldo -= jumlah;
  void cekSaldo() => print('Saldo: Rp $_saldo');
}

// 3. Polimorfisme (Override Metode)
class BangunDatar {
  void hitungLuas() => print('Luas Bangun Datar');
}

class Persegi extends BangunDatar {
  double sisi;
  Persegi(this.sisi);
  
  @override
  void hitungLuas() => print('Luas Persegi: ${sisi * sisi}');
}

class Segitiga extends BangunDatar {
  double alas, tinggi;
  Segitiga(this.alas, this.tinggi);
  
  @override
  void hitungLuas() => print('Luas Segitiga: ${0.5 * alas * tinggi}');
}

// 4. Abstraksi (Abstract Class)
abstract class Bentuk {
  void hitungLuas(); // Metode abstrak
}

class Lingkaran extends Bentuk {
  double r;
  Lingkaran(this.r);
  
  @override
  void hitungLuas() => print('Luas Lingkaran: ${3.14 * r * r}');
}

void main() {
  print('--- 1. Pewarisan ---');
  Kucing kucing = Kucing('Milo', 'Anggora');
  kucing.suara();

  print('\n--- 2. Enkapsulasi ---');
  RekeningBank rek = RekeningBank();
  rek.setor(100000);
  rek.tarik(20000);
  rek.cekSaldo();

  print('\n--- 3. Polimorfisme ---');
  BangunDatar persegi = Persegi(5);
  persegi.hitungLuas();
  
  BangunDatar segitiga = Segitiga(4, 5);
  segitiga.hitungLuas();

  print('\n--- 4. Abstraksi ---');
  Bentuk lingkaran = Lingkaran(10);
  lingkaran.hitungLuas();
}
