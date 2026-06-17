class KategoriUKTModel {
  final int idKategoriUkt;
  final int idProdi;
  final String kategori;
  final String jenjang;
  final int nominalUkt;

  KategoriUKTModel({
    required this.idKategoriUkt,
    required this.idProdi,
    required this.kategori,
    required this.jenjang,
    required this.nominalUkt,
  });

  // ✅ Factory untuk parsing JSON dari API
  factory KategoriUKTModel.fromJson(Map<String, dynamic> json) {
    return KategoriUKTModel(
      idKategoriUkt: json['id_kategori_ukt'],
      idProdi: json['id_prodi'],
      kategori: json['kategori'],
      jenjang: json['jenjang'],
      nominalUkt: json['nominal_ukt'],
    );
  }

  // ✅ Method untuk mengirim data ke API
  Map<String, dynamic> toJson() {
    return {
      'id_kategori_ukt': idKategoriUkt,
      'id_prodi': idProdi,
      'kategori': kategori,
      'jenjang': jenjang,
      'nominal_ukt': nominalUkt,
    };
  }
}
