import '../models/profile_model.dart';

class ProfileRepository {
  Future<ProfileModel> getProfile() async {
    await Future.delayed(const Duration(seconds: 1));
    return ProfileModel(
      nama: 'Asep Ridwan',
      nim: '2021001',
      email: 'asep@mhs.vokasi.ac.id',
      jurusan: 'Teknik Informatika',
      fotoUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Asep',
    );
  }
}
