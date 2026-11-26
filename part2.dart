import 'dart:io';

// 1. Abstract Class
abstract class PerangkatPintar {
  String nama;
  bool _isNyala = false;

  PerangkatPintar(this.nama);

  bool get isNyala => _isNyala;

  void ubahDaya(bool status) {
    _isNyala = status;
    String statusTeks = _isNyala ? 'MENYALA (ON)' : 'MATI (OFF)';
    print('[$nama] Status daya diubah menjadi: $statusTeks');
  }

  // Metode abstrak wajib diimplementasikan kelas turunan
  void jalankanFungsiUtama();
}

// 2. Mixin KoneksiWifi
mixin KoneksiWifi {
  String? _ssidTerhubung;

  void sambungWifi(String namaJaringan) {
    _ssidTerhubung = namaJaringan;
    print('Terhubung ke jaringan WiFi: "$namaJaringan"');
  }
}

// 3. Mixin HematBaterai
mixin HematBaterai {
  int _baterai = 100;

  void cekBaterai() {
    print('Sisa kapasitas baterai: $_baterai%');
  }
}

// 4. Inheritance: LampuPintar
class LampuPintar extends PerangkatPintar with KoneksiWifi {
  int kecerahan;

  LampuPintar(String nama, {this.kecerahan = 80}) : super(nama);

  @override
  void jalankanFungsiUtama() {
    if (!isNyala) {
      ubahDaya(true);
    }
    print('[$nama] Menjalankan fungsi utama: Lampu aktif dengan tingkat kecerahan $kecerahan%.');
  }
}

// 5. Multiple Inheritance melalui Mixin: KunciPintuPintar
class KunciPintuPintar extends PerangkatPintar with KoneksiWifi, HematBaterai {
  final String _pinRahasia;

  KunciPintuPintar(String nama, String pinRahasia)
      : _pinRahasia = pinRahasia,
        super(nama);

  void bukaPintu(String inputPin) {
    if (inputPin == _pinRahasia) {
      ubahDaya(true);
      print('[$nama] PIN valid! Kunci menyala dan pintu TERBUKA.');
    } else {
      print('[$nama] PIN tidak valid! Akses DITOLAK.');
    }
  }

  @override
  void jalankanFungsiUtama() {
    print('[$nama] Status operasional: Kunci pintar aktif menjaga pintu.');
  }
}

// ==========================================
// SKENARIO PENGUJIAN SISTEM (INPUT END USER)
// ==========================================
void main() {
  print('=== PENGUJIAN 1: LAMPU PINTAR ===');
  var lampuRuangTamu = LampuPintar('Lampu Ruang Tamu');
  lampuRuangTamu.sambungWifi('SmartHome_5G');
  lampuRuangTamu.jalankanFungsiUtama();

  print('\n=== PENGUJIAN 2: KUNCI PINTU PINTAR ===');
  stdout.write('Masukkan setting PIN rahasia baru (misal: 123): ');
  String pinBaru = stdin.readLineSync()?.trim() ?? '';

  if (pinBaru.isEmpty) {
    print('PIN tidak boleh kosong. Program dihentikan.');
    return;
  }

  var kunciDepan = KunciPintuPintar('Kunci Pintu Depan', pinBaru);
  print('PIN rahasia berhasil diatur.');

  kunciDepan.cekBaterai();
  kunciDepan.jalankanFungsiUtama();

  // Percobaan 1: PIN salah
  print('\n-- Percobaan 1 (Input PIN Salah) --');
  stdout.write('Masukkan PIN untuk membuka pintu: ');
  String percobaanSalah = stdin.readLineSync()?.trim() ?? '';
  kunciDepan.bukaPintu(percobaanSalah);

  // Percobaan 2: PIN valid (contoh: 123)
  print('\n-- Percobaan 2 (Input PIN Valid) --');
  stdout.write('Masukkan PIN untuk membuka pintu: ');
  String percobaanValid = stdin.readLineSync()?.trim() ?? '';
  kunciDepan.bukaPintu(percobaanValid);
}