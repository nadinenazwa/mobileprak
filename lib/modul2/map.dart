import 'dart:io';

void main() {
  // 1. INPUT SINGLE MAHASISWA
  print('=== INPUT DATA MAHASISWA ===');
  stdout.write('Masukkan NIM: ');
  String nimSingle = stdin.readLineSync()!;
  stdout.write('Masukkan Nama: ');
  String namaSingle = stdin.readLineSync()!;
  stdout.write('Masukkan Jurusan: ');
  String jurusanSingle = stdin.readLineSync()!;
  stdout.write('Masukkan IPK: ');
  String ipkSingle = stdin.readLineSync()!;

  Map<String, dynamic> mhsSingle = {
    'nim': nimSingle,
    'nama': namaSingle,
    'jurusan': jurusanSingle,
    'ipk': ipkSingle
  };
  print('Data Mahasiswa: $mhsSingle');

  print('\n-----------------------------\n');

  // 2. INPUT MULTIPLE MAHASISWA
  print('=== INPUT MULTIPLE MAHASISWA ===');
  List<Map<String, dynamic>> daftarMahasiswa = [];
  stdout.write('Masukkan jumlah mahasiswa: ');
  int jumlah = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < jumlah; i++) {
    print('\n--- Mahasiswa ke-${i + 1} ---');
    stdout.write('Masukkan NIM: ');
    String nim = stdin.readLineSync()!;
    stdout.write('Masukkan Nama: ');
    String nama = stdin.readLineSync()!;
    stdout.write('Masukkan Jurusan: ');
    String jurusan = stdin.readLineSync()!;
    stdout.write('Masukkan IPK: ');
    String ipk = stdin.readLineSync()!;

    daftarMahasiswa.add({
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'ipk': ipk
    });
  }
}