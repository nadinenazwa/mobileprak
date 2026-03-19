import 'package:dio/dio.dart';
import '../models/mahasiswa_model.dart';

class MahasiswaRepository {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://jsonplaceholder.typicode.com/comments';

  /// Mendapatkan daftar mahasiswa (comments) dari API menggunakan Dio
  Future<List<MahasiswaModel>> getMahasiswaList() async {
    try {
      final response = await _dio.get(_baseUrl);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => MahasiswaModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data mahasiswa: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Kesalahan Dio: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
