class ProgramBeasiswa {
  final int idBeasiswa;
  final String namaBeasiswa;
  final String keterangan;
  final int potonganPersen;

  ProgramBeasiswa({
    required this.idBeasiswa,
    required this.namaBeasiswa,
    required this.keterangan,
    required this.potonganPersen,
  });

  factory ProgramBeasiswa.fromJson(Map<String, dynamic> json) {
    return ProgramBeasiswa(
      idBeasiswa: json['id_beasiswa'] ?? 0,
      namaBeasiswa: json['nama_beasiswa'] ?? '',
      keterangan: json['keterangan'] ?? '',
      potonganPersen: json['potongan_persen'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id_beasiswa": idBeasiswa,
      "nama_beasiswa": namaBeasiswa,
      "keterangan": keterangan,
      "potongan_persen": potonganPersen,
    };
  }
}
