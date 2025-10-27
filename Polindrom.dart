import 'dart:io';

bool polin(String s) {
  if (s.length <= 1) return true;
  if (s[0] == s[s.length - 1]) {
    String pot = s.substring(1, s.length - 1);
    return polin(pot);
  } else {
    return false;
  }
}

void main() {
  while (true) {
    print("==============================");
    print("   PROGRAM CEK PALINDROM");
    print("==============================");
    stdout.write("Masukkan kata (atau ketik 'exit' untuk keluar): ");
    String? s = stdin.readLineSync();

    if (s == null || s.isEmpty) {
      print("Input tidak boleh kosong.\n");
      continue;
    }

    String inputWord = s.trim();
    if (inputWord.toLowerCase() == "exit") {
      print("\nTerima kasih telah mencoba program ini!");
      break;
    }

    String word = inputWord.split(' ').first;

    if (polin(word)) {
      print("YA, kata '$word' adalah palindrom.\n");
    } else {
      print("BUKAN, kata '$word' bukan palindrom.\n");
    }
  }
}
