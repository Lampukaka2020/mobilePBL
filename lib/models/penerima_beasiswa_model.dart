class Beasiswa {
  final int idBeasiswa;
  final String namaBeasiswa;
  final int potonganPersen;

  Beasiswa({
    required this.idBeasiswa,
    required this.namaBeasiswa,
    required this.potonganPersen,
  });

  factory Beasiswa.fromJson(Map<String, dynamic> json) {
    return Beasiswa(
      idBeasiswa: json['id_beasiswa'],
      namaBeasiswa: json['nama_beasiswa'],
      potonganPersen: json['potongan_persen'],
    );
  }
}

class PenerimaBeasiswa {
  final int idBeasiswaMhs;
  final String nim;
  final String keterangan;
  final Beasiswa beasiswa;

  PenerimaBeasiswa({
    required this.idBeasiswaMhs,
    required this.nim,
    required this.keterangan,
    required this.beasiswa,
  });

  factory PenerimaBeasiswa.fromJson(Map<String, dynamic> json) {
    return PenerimaBeasiswa(
      idBeasiswaMhs: json['id_beasiswa_mhs'],
      nim: json['nim'],
      keterangan: json['keterangan'],
      beasiswa: Beasiswa.fromJson(json['beasiswa']),
    );
  }
}
