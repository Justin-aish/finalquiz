abstract class PerangkatPintar {
  String nama;
  bool _isNyala = false;

  PerangkatPintar(this.nama);

  bool get isNyala => _isNyala;

ubahDaya(bool status) {
    _isNyala = status;
    String statusTeks = _isNyala ? 'MENYALA (ON)' : 'MATI (OFF)';
    print('$nama Status daya diubah menjadi: $statusTeks');
  }

  // Metode abstrak wajib diimplementasikan kelas turunan
jalankanFungsiUtama();
}