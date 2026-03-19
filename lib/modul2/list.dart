import 'dart:io';

void main() {
  // --- BAGIAN L: Membuat list dengan model input data ---
  List<String> datalist = []; // Membuat list kosong
  print('Data list kosong: $datalist');

  int count = 0;
  while (count <= 1) {
    stdout.write('Masukkan jumlah list: ');
    String? input = stdin.readLineSync();

    try {
      count = int.parse(input!);
      if (count <= 1) {
        print('Masukkan angka lebih dari 1');
      }
    } catch (e) {
      print('Input tidak valid! Masukkan angka yang benar.');
    }
  }
  // Memasukkan data ke dalam List menggunakan for loop
  for (int i = 0; i < count; i++) {
    stdout.write('data ke-${i + 1}: ');
    String? x = stdin.readLineSync();
    if (x != null) {
      datalist.add(x);
    }
  }
  // Menampilkan data List
  print('Data List:');
  print(datalist);

  // --- BAGIAN M: Inputan untuk Tampil, Ubah, Hapus ---

  // 1. Tampil berdasarkan index tertentu
  stdout.write('\nMasukkan index untuk menampilkan data: ');
  int idxTampil = int.parse(stdin.readLineSync()!);
  print('Hasil tampil index $idxTampil: ${datalist[idxTampil]}');

  // 2. Ubah berdasarkan index tertentu
  stdout.write('Masukkan index yang ingin diubah: ');
  int idxUbah = int.parse(stdin.readLineSync()!);
  stdout.write('Masukkan data baru: ');
  datalist[idxUbah] = stdin.readLineSync()!;

  // 3. Hapus berdasarkan index tertentu
  stdout.write('Masukkan index yang ingin dihapus: ');
  int idxHapus = int.parse(stdin.readLineSync()!);
  datalist.removeAt(idxHapus);

  // 4. Tampilkan hasil akhir
  print('\n=== SEMUA DATA');
  for (int i = 0; i < datalist.length; i++) {
    print('Index $i: ${datalist[i]}');
  }
}


