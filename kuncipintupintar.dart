
import 'mixin.dart';
import 'pp.dart';
class KunciPintuPintar extends PerangkatPintar with KoneksiWifi, HematBaterai {
  final String _pinRahasia;

  KunciPintuPintar(String nama, String pinRahasia)
      : _pinRahasia = pinRahasia,
        super(nama);

  bool bukaPintu(String inputPin) {
    if (inputPin == _pinRahasia) {
      ubahDaya(true);
      print('$nama pin valid! Kunci menyala dan pintu terbuka.');
      return true;
    } else {
      print('$nama pin tidak valid! Akses ditolak.');
      return false;
    }
  }

  @override
  jalankanFungsiUtama() {
    print('$nama Status operasional: Kunci pintar aktif menjaga pintu.');
  }
}
