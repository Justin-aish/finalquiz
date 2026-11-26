mixin KoneksiWifi {
  String? _ssidTerhubung;

sambungWifi(String namaJaringan) {
    _ssidTerhubung = namaJaringan;
    print('Terhubung ke jaringan WiFi: "$namaJaringan"');
  }
}

mixin HematBaterai {
  int _baterai = 100;

cekBaterai() {
    print('Sisa kapasitas baterai: $_baterai%');
  }
}