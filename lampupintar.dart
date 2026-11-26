import 'pp.dart';
import 'mixin.dart';
class LampuPintar extends PerangkatPintar with KoneksiWifi {
  int kecerahan;

  LampuPintar(String nama, {this.kecerahan = 80}) : super(nama);

  @override
jalankanFungsiUtama() {
    if (!isNyala) {
      ubahDaya(true);
    }
    print('[$nama] Menjalankan fungsi utama: Lampu aktif dengan tingkat kecerahan $kecerahan%.');
  }
}