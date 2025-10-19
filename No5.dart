import 'dart:io';

class Pohon {
  final int tinggi;

  Pohon(this.tinggi);

  int hasilPotongan(int batas) {
    return tinggi > batas ? tinggi - batas : 0;
  }
}

class TebangManager {
  List<Pohon> daftarPohon = [];

  TebangManager(this.daftarPohon);

  int totalKayu(int batas) {
    int total = 0;
    for (var pohon in daftarPohon) {
      total += pohon.hasilPotongan(batas);
    }
    return total;
  }
}

class TebasTebangApp {
  final TebangManager manager;
  final int targetKayu;

  TebasTebangApp(this.manager, this.targetKayu);

  int cariBatasTinggiMaksimum() {
    int kiri = 0;
    int kanan = manager.daftarPohon
        .map((p) => p.tinggi)
        .reduce((a, b) => a > b ? a : b);
    int hasil = -1;

    while (kiri <= kanan) {
      int tengah = (kiri + kanan) ~/ 2;
      int total = manager.totalKayu(tengah);

      if (total >= targetKayu) {
        hasil = tengah;
        kiri = tengah + 1;
      } else {
        kanan = tengah - 1;
      }
    }

    return hasil;
  }
}

void main() {
  var input1 = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  int N = input1[0];
  int M = input1[1];

  var tinggiPohon = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  List<Pohon> daftar = [for (var t in tinggiPohon) Pohon(t)];

  var manager = TebangManager(daftar);
  var app = TebasTebangApp(manager, M);

  print(app.cariBatasTinggiMaksimum());
}
