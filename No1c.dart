class Pesawat {
  void jalan() {
    print("Pesawat sedang taxi di landasan");
  }

  void terbang() {
    print("Pesawat lepas landas dan terbang di udara!");
  }
}

void main() {
  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}
