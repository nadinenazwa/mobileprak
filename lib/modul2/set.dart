import 'dart:io';

void main() {
  // 1. Membuat Set dengan data awal
  Set<String> burung = {'Cendrawasih', 'Lovebird', 'Elang'};
  print('Data awal burung: $burung');

  // 2. Menampilkan data dengan looping
  print('\n=== SEMUA DATA');
  int i = 1;
  for (String b in burung) {
    print('${i++}. $b');
  }
  print('Total data: ${burung.length}');
  // 3. Menambah data baru
  stdout.write('\nMasukkan burung baru: ');
  String baru = stdin.readLineSync()!;

  if (burung.add(baru)) {
    print('Data "$baru" berhasil ditambahkan!');
  } else {
    print('Data "$baru" sudah ada! Set tidak menerima duplikat.');
  }
  // 4. Menghapus data
  stdout.write('\nMasukkan burung yang ingin dihapus: ');
  String hapus = stdin.readLineSync()!;
  if (burung.remove(hapus)) {
    print('Data "$hapus" berhasil dihapus!');
  } else {
    print('Data "$hapus" tidak ditemukan!');
  }
  // 5. Mengecek apakah data ada di dalam Set
  stdout.write('\nCek apakah burung ini ada: ');
  String cek = stdin.readLineSync()!;
  if (burung.contains(cek)) {
    print('Ya, "$cek" ada di dalam daftar.');
  } else {
    print('Tidak, "$cek" tidak ada di dalam daftar.');
  }
  // Tampilkan hasil akhir
  print('\nDATA AKHIR: $burung');
}