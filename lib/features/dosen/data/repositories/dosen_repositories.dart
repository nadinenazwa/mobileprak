import 'package:dio/dio.dart';
import '../models/dosen_model.dart';

class DosenRepository {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://jsonplaceholder.typicode.com/users';

  /// Mendapatkan daftar dosen dari API menggunakan Dio
  Future<List<DosenModel>> getDosenList() async {
    try {
      final response = await _dio.get(_baseUrl);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => DosenModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data dosen: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Kesalahan Dio: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  /// Search dosen by name
  Future<List<DosenModel>> searchDosen(String query) async {
    final allDosen = await getDosenList();
    if (query.isEmpty) return allDosen;
    
    return allDosen.where((dosen) => 
      dosen.nama.toLowerCase().contains(query.toLowerCase()) ||
      dosen.username.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}
