class DashboardModel {
  final Mahasiswa mahasiswa;
  final Pembayaran pembayaran;
  final Beasiswa beasiswa;
  final Keuangan keuangan;

  DashboardModel({
    required this.mahasiswa,
    required this.pembayaran,
    required this.beasiswa,
    required this.keuangan,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return DashboardModel(
      mahasiswa: Mahasiswa.fromJson(data['mahasiswa']),
      pembayaran: Pembayaran.fromJson(data['pembayaran']),
      beasiswa: Beasiswa.fromJson(data['beasiswa']),
      keuangan: Keuangan.fromJson(data['keuangan']),
    );
  }
}

class Mahasiswa {
  final int totalMahasiswa;
  final int totalAktif;
  final int totalNonaktif;
  Mahasiswa({
    required this.totalMahasiswa,
    required this.totalAktif,
    required this.totalNonaktif,
  });
  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    totalMahasiswa: json['total_mahasiswa'],
    totalAktif: json['total_aktif'],
    totalNonaktif: json['total_nonaktif'],
  );
}

class Pembayaran {
  final int totalLunas;
  final int totalCicilan;
  final int totalBelumLunas;
  Pembayaran({
    required this.totalLunas,
    required this.totalCicilan,
    required this.totalBelumLunas,
  });
  factory Pembayaran.fromJson(Map<String, dynamic> json) => Pembayaran(
    totalLunas: json['total_lunas'],
    totalCicilan: json['total_cicilan'],
    totalBelumLunas: json['total_belum_lunas'],
  );
}

class Beasiswa {
  final int totalPenerima;
  Beasiswa({required this.totalPenerima});
  factory Beasiswa.fromJson(Map<String, dynamic> json) =>
      Beasiswa(totalPenerima: json['total_penerima_beasiswa']);
}

class Keuangan {
  final int totalTagihan;
  final int totalPemasukan;
  final int totalTunggakan;
  Keuangan({
    required this.totalTagihan,
    required this.totalPemasukan,
    required this.totalTunggakan,
  });
  factory Keuangan.fromJson(Map<String, dynamic> json) => Keuangan(
    totalTagihan: json['total_tagihan'],
    totalPemasukan: json['total_pemasukan'],
    totalTunggakan: json['total_tunggakan'],
  );
}
