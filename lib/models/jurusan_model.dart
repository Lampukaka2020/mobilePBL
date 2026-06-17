class ProdiModel {
  final int id;
  final int jurusanId;
  final String namaProdi;

  ProdiModel({
    required this.id,
    required this.jurusanId,
    required this.namaProdi,
  });

  factory ProdiModel.fromJson(Map<String, dynamic> json) {
    return ProdiModel(
      id: json['id'],
      jurusanId: json['jurusan_id'],
      namaProdi: json['nama_prodi'],
    );
  }
}

class JurusanModel {
  final int id;
  final String namaJurusan;
  final List<ProdiModel> prodis;

  JurusanModel({
    required this.id,
    required this.namaJurusan,
    required this.prodis,
  });

  factory JurusanModel.fromJson(Map<String, dynamic> json) {
    return JurusanModel(
      id: json['id'],
      namaJurusan: json['nama_jurusan'],
      prodis: (json['prodis'] as List)
          .map((e) => ProdiModel.fromJson(e))
          .toList(),
    );
  }
}
