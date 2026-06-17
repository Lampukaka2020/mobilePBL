import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:pembayaran_ukt/pages/dashboard_page.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  final List<Map<String, String>> payments = [
    {
      "id": "INV-01",
      "nim": "C030324067",
      "nama": "Febia Nurwulan",
      "jurusan": "Elektronika",
      "prodi": "Teknik Informatika",
    },
    {
      "id": "INV-02",
      "nim": "A020324001",
      "nama": "Ijan",
      "jurusan": "Adminstrasi Bisnis",
      "prodi": "Digital Marketing",
    },
    {
      "id": "INV-03",
      "nim": "A040324056",
      "nama": "Imam",
      "jurusan": "Teknik Mesin",
      "prodi": "Alat Berat",
    },
    {
      "id": "INV-04",
      "nim": "B030324044",
      "nama": "Rayhan",
      "jurusan": "Akutansi",
      "prodi": "Keuangan Syariah",
    },
    {
      "id": "INV-05",
      "nim": "C010324145",
      "nama": "Rakha",
      "jurusan": "Sipil",
      "prodi": "Teknik Sipil",
    },
  ];

  List<Map<String, String>> filteredPayments = [];

  String? selectedJurusan;
  String? selectedProdi;
  String searchQuery = "";

  // ✅ Mapping jurusan -> daftar prodi
  final Map<String, List<String>> prodiOptions = {
    "Elektronika": ["Teknik Informatika"],
    "Adminstrasi Bisnis": ["Digital Marketing"],
    "Teknik Mesin": ["Alat Berat"],
    "Akutansi": ["Keuangan Syariah"],
    "Sipil": ["Teknik Sipil"],
  };

  void updateStatus(String id, String status, {int jumlah = 0}) {
    for (var payment in payments) {
      if (payment["id"] == id) {
        payment["status"] = status;
        payment["jumlahDibayar"] = jumlah.toString();

        const total = 2900000; // bisa ambil dari field lain kalau ada
        payment["sisaTagihan"] = (total - jumlah).toString();
        break;
      }
    }
  }

  @override
  void initState() {
    super.initState();
    filteredPayments = payments;
  }

  void applyFilters() {
    setState(() {
      filteredPayments = payments.where((p) {
        final nama = (p["nama"] ?? "").toLowerCase();
        final nim = (p["nim"] ?? "").toLowerCase();

        final matchSearch =
            searchQuery.isEmpty ||
            nama.contains(searchQuery) ||
            nim.contains(searchQuery);

        final matchJurusan =
            selectedJurusan == null || p["jurusan"] == selectedJurusan;

        final matchProdi = selectedProdi == null || p["prodi"] == selectedProdi;

        return matchSearch && matchJurusan && matchProdi;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ AppBar Poliban
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 20, 90, 147),
        centerTitle: true,
        title: const Text(
          "POLITEKNIK NEGERI BANJARMASIN",
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              log("Menu Button Pressed");
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: CircleAvatar(
              backgroundImage: AssetImage("lib/assets/logopoliban.png"),
              radius: 20,
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Filter
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: "Cari Mahasiswa",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    searchQuery = value.toLowerCase();
                    applyFilters();
                  },
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: "Pilih Jurusan",
                    border: OutlineInputBorder(),
                  ),
                  items: prodiOptions.keys
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    selectedJurusan = value;
                    selectedProdi = null; // reset prodi jika jurusan berubah
                    applyFilters();
                  },
                ),
                
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Pilih Prodi",
                border: OutlineInputBorder(),
              ),
              items: selectedJurusan == null
                  ? []
                  : prodiOptions[selectedJurusan]!
                      .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
              onChanged: (value) {
                selectedProdi = value;
                applyFilters();
              },
            ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                // Dropdown Status Pembayaran
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Status Pembayaran",
                      border: OutlineInputBorder(),
                    ),
                    items: ["Lunas", "Belum Lunas", "Cicilan"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        if (value == null) {
                          // jika tidak ada pilihan, tampilkan semua
                          filteredPayments = payments;
                        } else {
                          // filter berdasarkan status
                          filteredPayments = payments.where((p) {
                            return (p["status"] ?? "Belum Lunas") == value;
                          }).toList();
                        }
                      });
                    },
                  ),
                ),

                const SizedBox(width: 12),

                // Tombol Tambah Tagihan
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Tambah Tagihan",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        // controller untuk input
                        final namaController = TextEditingController();
                        final nimController = TextEditingController();
                        final semesterController = TextEditingController();
                        final nominalController = TextEditingController();
                        final invoiceController = TextEditingController();
                        String? jurusan;
                        String? prodi;
                        String? tahun;
                        String? golongan;
                        String? cicilan;

                        return AlertDialog(
                          title: const Text("Tambah Tagihan"),
                          content: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  controller: namaController,
                                  decoration: const InputDecoration(
                                    labelText: "Nama Mahasiswa/i *",
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: nimController,
                                  decoration: const InputDecoration(
                                    labelText: "NIM *",
                                  ),
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    labelText: "Jurusan *",
                                  ),
                                  items:
                                      [
                                            "Teknik Mesin",
                                            "Teknik Elektro",
                                            "Administrasi Bisnis",
                                          ]
                                          .map(
                                            (e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(e),
                                            ),
                                          )
                                          .toList(),
                                  onChanged: (val) => jurusan = val,
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    labelText: "Program Studi *",
                                  ),
                                  items:
                                      [
                                            "D3 Alat Berat",
                                            "D3 Teknik Elektro",
                                            "Manajemen",
                                          ]
                                          .map(
                                            (e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(e),
                                            ),
                                          )
                                          .toList(),
                                  onChanged: (val) => prodi = val,
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: semesterController,
                                  decoration: const InputDecoration(
                                    labelText: "Semester *",
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    labelText: "Tahun Akademik *",
                                  ),
                                  items: ["2026/2027", "2027/2028"]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(e),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) => tahun = val,
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    labelText: "Golongan UKT *",
                                  ),
                                  items: ["I", "II", "III", "IV", "V", "VI"]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(e),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) => golongan = val,
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: nominalController,
                                  decoration: const InputDecoration(
                                    labelText: "Nominal UKT *",
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: invoiceController,
                                  decoration: const InputDecoration(
                                    labelText: "Nomor Invoice",
                                  ),
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    labelText: "Cicilan *",
                                  ),
                                  items: ["Ya", "Tidak"]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(e),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) => cicilan = val,
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Batal"),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade700,
                              ),
                              onPressed: () {
                                // 👉 di sini kamu bisa simpan data ke list atau database
                                log(
                                  "Tambah Tagihan: ${namaController.text}, ${nimController.text}, $jurusan, $prodi, $semesterController, $tahun, $golongan, ${nominalController.text}, ${invoiceController.text}, $cicilan",
                                );
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Tambah Tagihan",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),

                // Tombol Export Data
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 81, 106, 215),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(
                    Icons.download,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                  label: const Text(
                    "Export Data",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    // aksi export data
                  },
                ),
              ],
            ),

            // ✅ Tabel dibungkus Card
            Expanded(
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text("ID Pembayaran")),
                          DataColumn(label: Text("NIM")),
                          DataColumn(label: Text("Nama Mahasiswa")),
                          DataColumn(label: Text("Aksi")),
                          DataColumn(
                            label: Text("Status Pembayaran"),
                          ), // ✅ status di samping Aksi
                        ],
                        rows: filteredPayments.map((p) {
                          // Tentukan warna berdasarkan status
                          Color statusColor;
                          switch (p["status"]) {
                            case "Lunas":
                              statusColor = Colors.green;
                              break;
                            case "Belum Lunas":
                              statusColor = Colors.red;
                              break;
                            case "Cicilan":
                              statusColor = Colors.orange;
                              break;
                            default:
                              statusColor = Colors.grey;
                          }

                          return DataRow(
                            cells: [
                              DataCell(Text(p["id"] ?? "")),
                              DataCell(Text(p["nim"] ?? "")),
                              DataCell(Text(p["nama"] ?? "")),
                              DataCell(
                                IconButton(
                                  icon: const Icon(Icons.remove_red_eye),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text("DETAIL TAGIHAN"),
                                        content: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                "DATA MAHASISWA",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                "Nama Mahasiswa: ${p["nama"] ?? ""}",
                                              ),
                                              Text("NIM: ${p["nim"] ?? ""}"),
                                              Text(
                                                "Tahun Akademik: ${p["tahun"] ?? "2024/2025"}",
                                              ),
                                              Text(
                                                "Jurusan: ${p["jurusan"] ?? ""}",
                                              ),
                                              Text(
                                                "Program Studi: ${p["prodi"] ?? ""}",
                                              ),
                                              Text("Semester: Empat"),
                                              Text("Golongan: III"),
                                              const SizedBox(height: 12),
                                              const Text(
                                                "RINCIAN PEMBAYARAN",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text("Total Tagihan: 2.900.000"),
                                              Text(
                                                "Jumlah Dibayar: ${p["jumlahDibayar"] ?? "0"}",
                                              ),
                                              Text(
                                                "Sisa Tagihan: ${p["sisaTagihan"] ?? "2900000"}",
                                              ),
                                              Text(
                                                "Status: ${p["status"] ?? "Belum Lunas"}",
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: const Text("Kembali"),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green,
                                            ),
                                            onPressed: () {
                                              final controller =
                                                  TextEditingController();
                                              showDialog(
                                                context: context,
                                                builder: (_) => AlertDialog(
                                                  title: const Text(
                                                    "Masukkan Jumlah Dibayar",
                                                  ),
                                                  content: TextField(
                                                    controller: controller,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    decoration:
                                                        const InputDecoration(
                                                          labelText:
                                                              "Jumlah Dibayar",
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                            context,
                                                          ),
                                                      child: const Text(
                                                        "Batal",
                                                      ),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        final jumlah =
                                                            int.tryParse(
                                                              controller.text,
                                                            ) ??
                                                            0;
                                                        const totalTagihan =
                                                            2900000;

                                                        if (jumlah >=
                                                            totalTagihan) {
                                                          updateStatus(
                                                            p["id"]!,
                                                            "Lunas",
                                                            jumlah: jumlah,
                                                          );
                                                        } else if (jumlah > 0 &&
                                                            jumlah <
                                                                totalTagihan) {
                                                          updateStatus(
                                                            p["id"]!,
                                                            "Cicilan",
                                                            jumlah: jumlah,
                                                          );
                                                        }

                                                        Navigator.pop(
                                                          context,
                                                        ); // tutup dialog input
                                                        Navigator.pop(
                                                          context,
                                                        ); // tutup dialog detail
                                                        setState(
                                                          () {},
                                                        ); // refresh tampilan
                                                      },
                                                      child: const Text(
                                                        "Simpan",
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                            child: const Text("Bayar"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              DataCell(
                                Text(
                                  p["status"] ?? "Belum Lunas",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: statusColor, // ✅ warna sesuai status
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
