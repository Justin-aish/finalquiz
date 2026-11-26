import 'dart:io';
import 'lampupintar.dart';
import 'kuncipintupintar.dart';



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