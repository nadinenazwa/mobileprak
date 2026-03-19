class MahasiswaModel {
  final int postId;
  final int id;
  final String nama;
  final String email;
  final String body;

  MahasiswaModel({
    required this.postId,
    required this.id,
    required this.nama,
    required this.email,
    required this.body,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      postId: json['postId'] ?? 0,
      id: json['id'] ?? 0,
      nama: json['name'] ?? '',
      email: json['email'] ?? '',
      body: json['body'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'id': id,
      'name': nama,
      'email': email,
      'body': body,
    };
  }
}
