import 'dart:io';

// 1. Abstract Class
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

// 2. Mixin KoneksiWifi
mixin KoneksiWifi {
  String? _ssidTerhubung;

sambungWifi(String namaJaringan) {
    _ssidTerhubung = namaJaringan;
    print('Terhubung ke jaringan WiFi: "$namaJaringan"');
  }
}

// 3. Mixin HematBaterai
mixin HematBaterai {
  int _baterai = 100;

cekBaterai() {
    print('Sisa kapasitas baterai: $_baterai%');
  }
}

// 4. Inheritance: LampuPintar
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

// 5. Multiple Inheritance melalui Mixin: KunciPintuPintar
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

// ==========================================
// SKENARIO PENGUJIAN SISTEM (IF BIASA MAKS 3X)
// ==========================================
void main() {
  print('=== PENGUJIAN 1: LAMPU PINTAR ===');
  var lampuRuangTamu = LampuPintar('Lampu Ruang Tamu');
  lampuRuangTamu.sambungWifi('SmartHome_5G');
  lampuRuangTamu.jalankanFungsiUtama();

  print('\n=== PENGUJIAN 2: KUNCI PINTU PINTAR ===');
  stdout.write('Masukkan setting PIN rahasia baru : ');
  String pinBaru = stdin.readLineSync()?.trim() ?? '';

  if (pinBaru.isEmpty) {
    print('pin tidak boleh kosong. Program dihentikan.');
    return;
  }

  var kunciDepan = KunciPintuPintar('Kunci Pintu Depan', pinBaru);
  print('pin rahasia berhasil diatur.');

  kunciDepan.cekBaterai();
  kunciDepan.jalankanFungsiUtama();

  // Percobaan 1
  
  stdout.write('Masukkan PIN untuk membuka pintu: ');
  String input1 = stdin.readLineSync()?.trim() ?? '';

  if (kunciDepan.bukaPintu(input1)) {
    // Jika benar pada percobaan ke-1, perintah bukaPintu sudah dieksekusi
  } else {
    // Percobaan 2
   
    stdout.write('Masukkan PIN untuk membuka pintu: ');
    String input2 = stdin.readLineSync()?.trim() ?? '';

    if (kunciDepan.bukaPintu(input2)) {
      // Jika benar pada percobaan ke-2, perintah bukaPintu sudah dieksekusi
    } else {
      // Percobaan 3 (Terakhir)
      print('Kesempatan terakhir ');
      stdout.write('Masukkan PIN untuk membuka pintu: ');
      String input3 = stdin.readLineSync()?.trim() ?? '';

      if (kunciDepan.bukaPintu(input3)) {
        // Jika benar pada percobaan ke-3, perintah bukaPintu sudah dieksekusi
      } else {
        print('\nKunci Pintu Depan Batas maksimal 3 kali percobaan terlampaui. Pintu tetap terkunci.');
      }
    }
  }
}