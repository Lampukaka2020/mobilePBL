import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:pembayaran_ukt/pages/dashboard_page.dart';
import 'package:pembayaran_ukt/models/kategori_model.dart';
import '../services/kategori_services.dart';
import 'package:pembayaran_ukt/models/program_beasiswa_model.dart';
import '../services/beasiswa_service.dart';
import '../services/jurusan_service.dart';
import '../models/jurusan_model.dart';
import '../services/penerima_beasiswa_service.dart';
import '../models/penerima_beasiswa_model.dart';

class AksesDataMasterPage extends StatelessWidget {
  const AksesDataMasterPage({super.key});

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
              Scaffold.of(context).openDrawer(); // ✅ buka Drawer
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

      // ✅ Body
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            //const SizedBox(height: 20),
            const Text(
              "Akses Data Master Keuangan",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 10),

            // Tombol Kategori UKT
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 80),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
              ),
              onPressed: () {
                // Navigasi ke halaman KategoriUKTPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const KategoriUKTPage(),
                  ),
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.folder, size: 40, color: Colors.white),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      "Kategori UKT\nAtur tarif nominal ukt",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Tombol Program Beasiswa
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 80),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BeasiswaPage()),
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.school, size: 40, color: Colors.white),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      "Program Beasiswa\nKelola data penerima beasiswa",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),
            // Tombol Data UKT Mahasiswa
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 80),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DataUKTMahasiswaPage(),
                  ),
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.school, size: 40, color: Colors.white),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      "Data UKT Mahasiswa\nkelola UKT Mahasiswa",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Footer
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        color: Colors.grey.shade200,
        child: const Text(
          "©2025 SIMPADU Politeknik Negeri Banjarmasin",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
    );
  }
}

// Halaman Kategori UKT
class KategoriUKTPage extends StatefulWidget {
  const KategoriUKTPage({super.key});

  @override
  State<KategoriUKTPage> createState() => _KategoriUKTPageState();
}

class _KategoriUKTPageState extends State<KategoriUKTPage> {
  JurusanModel? selectedJurusan;
  ProdiModel? selectedProdi;
  String? selectedTahun;

  List<JurusanModel> jurusanList = [];
  List<KategoriUKTModel> _kategoriList = [];

  static const String _token =
      "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vYWRtaW40ZTA2LnZwcy1wb2xpYmFuLm15LmlkL2FwaS9ha2FkZW1pay9sb2dpbiIsImlhdCI6MTc4MTY0NjI0MiwiZXhwIjoxNzgxNjQ5ODQyLCJuYmYiOjE3ODE2NDYyNDIsImp0aSI6IjJ2RU5SdXpUaWd3amRaOUwiLCJzdWIiOiIxIiwicHJ2IjoiMjNiZDVjODk0OWY2MDBhZGIzOWU3MDFjNDAwODcyZGI3YTU5NzZmNyIsInJvbGVfaWRzIjpbMV19.hK5DkmnTD53__ZyPKZdbL0wvpmMv7eWSVswWl38dHBY";

  final KategoriService _service = KategoriService();
  final AkademikService _akademikService = AkademikService();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      // token hasil login
      final kategoriData = await _service.getKategoriUKT(token: _token);

      final jurusanData = await _akademikService.getJurusan(_token);

      setState(() {
        _kategoriList = kategoriData;
        jurusanList = jurusanData;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal memuat data: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kategori UKT",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 20, 90, 147),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // kembali ke halaman sebelumnya
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card untuk Dropdown Jurusan
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: DropdownButtonFormField<JurusanModel>(
                  initialValue: selectedJurusan,
                  decoration: const InputDecoration(labelText: "Jurusan"),
                  items: jurusanList.map((jurusan) {
                    return DropdownMenuItem(
                      value: jurusan,
                      child: Text(jurusan.namaJurusan),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedJurusan = value;
                      selectedProdi = null; // reset prodi saat jurusan berubah
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: DropdownButtonFormField<ProdiModel>(
                  initialValue: selectedProdi,
                  decoration: const InputDecoration(labelText: "Program Studi"),
                  items: (selectedJurusan?.prodis ?? [])
                      .map(
                        (prodi) => DropdownMenuItem(
                          value: prodi,
                          child: Text(prodi.namaProdi),
                        ),
                      )
                      .toList(),
                  onChanged: (value) async {
                    setState(() {
                      selectedProdi = value;
                    });

                    // 🔎 Panggil API kategori UKT sesuai prodi
                    if (selectedProdi != null) {
                      try {
                        final kategoriData = await _service.getKategoriUKT(
                          token: _token,
                          idProdi: selectedProdi!.id,
                        );
                        setState(() {
                          _kategoriList = kategoriData;
                        });
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Gagal memuat kategori: $e")),
                        );
                      }
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Card untuk Dropdown Tahun Akademik
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: DropdownButtonFormField<String>(
                  initialValue: selectedTahun,
                  decoration: const InputDecoration(
                    labelText: "Tahun Akademik",
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "2026/2027",
                      child: Text("2026/2027"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedTahun = value;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol Tambah Kategori
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    final kategoriController = TextEditingController();
                    final nominalController = TextEditingController();
                    final jenjangController = TextEditingController();
                    int? selectedProdi;
                    final prodiList = jurusanList
                        .expand((jurusan) => jurusan.prodis)
                        .toList();

                    return AlertDialog(
                      title: const Text("Tambah Kategori UKT"),
                      content: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // ✅ Dropdown dinamis dari jurusanList
                            DropdownButtonFormField<int>(
                              decoration: const InputDecoration(
                                labelText: "Program Studi",
                              ),
                              items: prodiList.map((prodi) {
                                return DropdownMenuItem<int>(
                                  value: prodi.id,
                                  child: Text(prodi.namaProdi),
                                );
                              }).toList(),
                              onChanged: (value) => selectedProdi = value,
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: kategoriController,
                              decoration: const InputDecoration(
                                labelText: "Kategori UKT",
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: nominalController,
                              decoration: const InputDecoration(
                                labelText: "Nominal UKT",
                              ),
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: jenjangController,
                              decoration: const InputDecoration(
                                labelText: "Jenjang",
                              ),
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("Batal"),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade700,
                          ),
                          onPressed: () async {
                            try {
                              final newKategori = KategoriUKTModel(
                                idKategoriUkt: 0, // server generate
                                idProdi: selectedProdi ?? prodiList.first.id,
                                kategori: kategoriController.text,
                                jenjang: jenjangController.text,
                                nominalUkt: int.parse(nominalController.text),
                              );

                              await _service.addKategoriUKT(
                                newKategori,
                                _token,
                              );
                              _loadData(); // refresh tabel
                              Navigator.of(context).pop();
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Gagal tambah kategori: $e"),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "Tambah Kategori",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text("Tambah Kategori UKT"),
            ),

            // ✅ Tabel Kategori UKT
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("ID")),
                      DataColumn(label: Text("Kategori")),
                      DataColumn(label: Text("Nominal")),
                      DataColumn(label: Text("Jenjang")),
                      DataColumn(label: Text("Aksi")),
                    ],
                    rows: _kategoriList.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(Text(item.idKategoriUkt.toString())),
                          DataCell(Text(item.kategori)),
                          DataCell(Text(item.nominalUkt.toString())),
                          DataCell(Text(item.jenjang)),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () {
                                    _showEditDialog(
                                      item.idKategoriUkt,
                                      item.kategori,
                                      item.nominalUkt.toString(),
                                      item.jenjang,
                                      item.idProdi,
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: const Text("Konfirmasi"),
                                        content: Text(
                                          "Yakin ingin menghapus kategori ${item.kategori}?",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(ctx).pop(false),
                                            child: const Text("Batal"),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                            ),
                                            onPressed: () =>
                                                Navigator.of(ctx).pop(true),
                                            child: const Text("Hapus"),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (confirm == true) {
                                      try {
                                        await _service.deleteKategoriUKT(
                                          item.idKategoriUkt.toString(),
                                        );
                                        _loadData(); // refresh tabel dari server
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Data berhasil dihapus",
                                            ),
                                          ),
                                        );
                                      } catch (e) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Gagal hapus data: $e",
                                            ),
                                          ),
                                        );
                                      }
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
            const Center(
              child: Text(
                "©2025 SIMPADU Politeknik Negeri Banjarmasin",
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Edit Kategori UKT
  void _showEditDialog(
    int id,
    String kategori,
    String nominal,
    String jenjang,
    int idProdi,
  ) {
    final kategoriController = TextEditingController(text: kategori);
    final nominalController = TextEditingController(text: nominal);
    final jenjangController = TextEditingController(text: jenjang);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Edit Kategori UKT"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: kategoriController,
                  decoration: const InputDecoration(labelText: "Kategori UKT"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nominalController,
                  decoration: const InputDecoration(labelText: "Nominal UKT"),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: jenjangController,
                  decoration: const InputDecoration(labelText: "Jenjang"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
              ),
              onPressed: () async {
                final updated = KategoriUKTModel(
                  idKategoriUkt: id,
                  idProdi: idProdi,
                  kategori: kategoriController.text,
                  jenjang: jenjangController.text,
                  nominalUkt: int.parse(nominalController.text),
                );

                await _service.updateKategoriUKT(
                  id.toString(),
                  updated,
                ); // panggil API PUT
                _loadData(); // refresh tabel dari server
                Navigator.of(context).pop();
              },
              child: const Text(
                "Simpan",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Halaman Program Beasiswa
class BeasiswaPage extends StatefulWidget {
  const BeasiswaPage({super.key});

  @override
  State<BeasiswaPage> createState() => _BeasiswaPageState();
}

class _BeasiswaPageState extends State<BeasiswaPage> {
  List<ProgramBeasiswa> _programList = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final data = await ApiService.fetchBeasiswa();
      setState(() {
        _programList = data;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
      });
      debugPrint("Error: $e");
    }
  }

  // Tambah Program
  void _showTambahProgramDialog() {
    final _formKey = GlobalKey<FormState>();
    final namaController = TextEditingController();
    final kategoriController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Tambah Program Beasiswa"),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: "Nama Program"),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Nama Program wajib diisi";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: kategoriController,
                  decoration: const InputDecoration(labelText: "Keterangan"),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Keterangan wajib diisi";
                    }
                    return null;
                  },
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
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final program = ProgramBeasiswa(
                    idBeasiswa: 0,
                    namaBeasiswa: namaController.text.trim(),
                    keterangan: kategoriController.text.trim(),
                    potonganPersen: 0,
                  );
                  final success = await ApiService.createBeasiswa(program);
                  if (success) {
                    loadData();
                    Navigator.pop(context);
                  }
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  // Edit Program
  void _showEditProgramDialog(ProgramBeasiswa item) {
    final namaController = TextEditingController(text: item.namaBeasiswa);
    final kategoriController = TextEditingController(text: item.keterangan);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Program Beasiswa"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama Program"),
              ),
              TextField(
                controller: kategoriController,
                decoration: const InputDecoration(labelText: "Kategori"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () async {
                final updatedProgram = ProgramBeasiswa(
                  idBeasiswa: item.idBeasiswa,
                  namaBeasiswa: namaController.text,
                  keterangan: kategoriController.text,
                  potonganPersen: item.potonganPersen,
                );
                final success = await ApiService.updateBeasiswa(updatedProgram);
                if (success) {
                  loadData();
                  Navigator.pop(context);
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  // Hapus Program
  void _showDeleteDialog(ProgramBeasiswa item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.warning, color: Colors.orange),
              SizedBox(width: 8),
              Text("Konfirmasi Hapus?"),
            ],
          ),
          content: Text(
            "Yakin menghapus program ${item.namaBeasiswa}? Data akan dihapus permanen.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                final success = await ApiService.deleteBeasiswa(
                  item.idBeasiswa,
                );
                if (success) {
                  loadData();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Program '${item.namaBeasiswa}' berhasil dihapus",
                      ),
                    ),
                  );
                }
              },
              child: const Text("Hapus"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Manajemen Beasiswa",
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ringkasan
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.school,
                                  size: 25,
                                  color: Colors.green,
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Beasiswa Aktif",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10.5,
                                      ),
                                    ),
                                    Text(
                                      "${_programList.length} Program",
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const PenerimaBeasiswaPage(),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: const [
                                  Icon(
                                    Icons.person,
                                    size: 25,
                                    color: Colors.blue,
                                  ),
                                  SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Penerima Beasiswa",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10.5,
                                        ),
                                      ),
                                      Text(
                                        "3 Mahasiswa",
                                        style: TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Tombol Tambah
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text(
                      "Tambah Program",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: _showTambahProgramDialog,
                  ),
                  const SizedBox(height: 20),

                  // Tabel Program
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text("NAMA PROGRAM")),
                          DataColumn(label: Text("KATEGORI")),
                          DataColumn(label: Text("AKSI")),
                        ],
                        rows: _programList.map((item) {
                          return DataRow(
                            cells: [
                              DataCell(Text(item.namaBeasiswa)),
                              DataCell(Text(item.keterangan)),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () =>
                                          _showEditProgramDialog(item),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () => _showDeleteDialog(item),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      "©2025 SIMPADU Politeknik Negeri Banjarmasin",
                      style: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

//Halaman Penerima Beasiswa
class PenerimaBeasiswaPage extends StatefulWidget {
  const PenerimaBeasiswaPage({super.key});

  @override
  State<PenerimaBeasiswaPage> createState() => _PenerimaBeasiswaPageState();
}

class _PenerimaBeasiswaPageState extends State<PenerimaBeasiswaPage> {
  // Data utama
  // List utama dari API
  List<PenerimaBeasiswa> _mahasiswa = [];
  List<PenerimaBeasiswa> _displayedMahasiswa = [];

  final TextEditingController _searchController = TextEditingController();

  String? _selectedBeasiswa;
  String? _selectedTahun;

  @override
  void initState() {
    super.initState();
    _loadData(); // panggil API saat halaman pertama kali dibuka
  }

  Future<void> _loadData() async {
    try {
      final data = await PenerimaBeasiswaService.fetchData();
      setState(() {
        _mahasiswa = data;
        _displayedMahasiswa = List.from(data);
      });
    } catch (e) {
      print("Error: $e");
    }
  }

  // --- Fungsi Pencarian (Search) ---
  void _filterData(String query) {
    setState(() {
      if (query.isEmpty) {
        _displayedMahasiswa = List.from(_mahasiswa);
      } else {
        _displayedMahasiswa = _mahasiswa.where((mhs) {
          final nim = mhs.nim.toLowerCase();
          final nama = mhs.beasiswa.namaBeasiswa.toLowerCase();
          final search = query.toLowerCase();
          return nim.contains(search) || nama.contains(search);
        }).toList();
      }
    });
  }

  // --- Fungsi Tambah & Edit Mahasiswa (Digabung dalam satu form) ---
  void _showFormDialog({PenerimaBeasiswa? mhs}) {
    final bool isEdit = mhs != null;
    final TextEditingController nimController = TextEditingController(
      text: isEdit ? mhs.nim : '',
    );
    final TextEditingController ketController = TextEditingController(
      text: isEdit ? mhs.keterangan : '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? "Edit Mahasiswa" : "Tambah Mahasiswa"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nimController,
              decoration: const InputDecoration(
                labelText: "NIM",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ketController,
              decoration: const InputDecoration(
                labelText: "Keterangan",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () async {
              if (isEdit) {
                // ✅ Update ke API
                await PenerimaBeasiswaService.updateData(
                  PenerimaBeasiswa(
                    idBeasiswaMhs: mhs.idBeasiswaMhs,
                    nim: nimController.text,
                    keterangan: ketController.text,
                    beasiswa: mhs.beasiswa, // tetap pakai beasiswa lama
                  ),
                );
              } else {
                // ✅ Create ke API
                await PenerimaBeasiswaService.createData(
                  PenerimaBeasiswa(
                    idBeasiswaMhs: 0, // akan diisi otomatis oleh API
                    nim: nimController.text,
                    keterangan: ketController.text,
                    beasiswa: Beasiswa(
                      idBeasiswa: 1, // default, bisa diganti dropdown
                      namaBeasiswa: "KIPK",
                      potonganPersen: 100,
                    ),
                  ),
                );
              }

              await _loadData(); // refresh data dari API
              Navigator.pop(context);
            },
            child: const Text("Simpan", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // --- Fungsi Lihat Detail ---
  void _lihatDetail(PenerimaBeasiswa mhs) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Detail Mahasiswa"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("NIM : ${mhs.nim}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text(
              "Beasiswa: ${mhs.beasiswa.namaBeasiswa}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  // --- Fungsi Hapus Mahasiswa ---
  void _hapusMahasiswa(PenerimaBeasiswa mhs) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Data'),
        content: Text(
          'Apakah Anda yakin ingin menghapus ${mhs.beasiswa.namaBeasiswa}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                _mahasiswa.removeWhere((element) => element.nim == mhs.nim);
                _filterData(_searchController.text);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Anda Menghapus ${mhs.beasiswa.namaBeasiswa}"),
                  duration: const Duration(seconds: 2),
                  backgroundColor: Colors.red.shade400,
                ),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF4F6F9,
      ), // Warna background abu-abu terang
      // ✅ AppBar sesuai gambar (Warna Biru, Icon Menu, Text, Logo)
      appBar: AppBar(
        backgroundColor: const Color(0xFF1964B8),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // kembali ke halaman sebelumnya
          }, // Aksi untuk membuka drawer jika ada
        ),
        title: const Text(
          "Penerima Beasiswa",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Bagian Search, Dropdown, dan Tombol Tambah
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Cari nama / nim
                  TextField(
                    controller: _searchController,
                    onChanged: _filterData,
                    decoration: InputDecoration(
                      hintText: "Cari nama / nim ...",
                      suffixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2 & 3. Dropdown Semua Jenis Beasiswa & Tahun Akademik
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          isExpanded:
                              true, // ✅ Tambahkan ini agar teks menyesuaikan ruang
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          hint: const Text(
                            "Semua Jenis Beasiswa",
                            overflow: TextOverflow
                                .ellipsis, // ✅ Pastikan teks terpotong rapi jika kepanjangan
                          ),
                          initialValue:
                              _selectedBeasiswa, // Gunakan value, bukan initialValue
                          items: ["Bidikmisi", "KIP-K", "Internal"]
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(
                                    e,
                                    overflow: TextOverflow.ellipsis,
                                  ), // ✅ Tambahkan ellipsis di item
                                ),
                              )
                              .toList(),
                          onChanged: (value) =>
                              setState(() => _selectedBeasiswa = value),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          isExpanded: true, // ✅ Tambahkan ini
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          hint: const Text(
                            "Tahun Akademik",
                            overflow: TextOverflow.ellipsis,
                          ),
                          initialValue:
                              _selectedTahun, // Gunakan value, bukan initialValue
                          items: ["2025/2026", "2026/2027"]
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(
                                    e,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (value) =>
                              setState(() => _selectedTahun = value),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // 4. Tombol Tambah Mahasiswa
                  OutlinedButton.icon(
                    onPressed: () =>
                        _showFormDialog(), // Panggil tanpa parameter untuk mode Tambah
                    icon: const Icon(
                      Icons.add,
                      size: 18,
                      color: Colors.black87,
                    ),
                    label: const Text(
                      "Tambah Mahasiswa",
                      style: TextStyle(color: Colors.black87),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Tabel Mahasiswa
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.resolveWith(
                    (states) => const Color(0xFFB3D4F6),
                  ),
                  columns: const [
                    DataColumn(
                      label: Text(
                        "NIM",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "NAMA BEASISWA",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "AKSI",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                  rows: _displayedMahasiswa.map((mhs) {
                    return DataRow(
                      cells: [
                        DataCell(Text(mhs.nim)),
                        DataCell(
                          Text(mhs.beasiswa.namaBeasiswa),
                        ), // tampilkan nama beasiswa
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.remove_red_eye,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                                onPressed: () => _lihatDetail(mhs),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                                onPressed: () => _showFormDialog(mhs: mhs),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                                onPressed: () => _hapusMahasiswa(mhs),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),

            // ✅ Footer
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  "2025 SIMPADU Politeknik Negeri Banjarmasin",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DataUKTMahasiswaPage extends StatefulWidget {
  const DataUKTMahasiswaPage({super.key});

  @override
  State<DataUKTMahasiswaPage> createState() => _DataUKTMahasiswaPageState();
}

class _DataUKTMahasiswaPageState extends State<DataUKTMahasiswaPage> {
  String? selectedJurusan;
  String? selectedProdi;
  String? selectedTahun;

  final Map<String, List<String>> prodiMap = {
    "Elektro": ["Teknik Informatika", "Elektro", "SIKC"],
    "Mesin": ["Teknik Mesin", "Otomotif"],
    "Sipil": ["Teknik Sipil", "Manajemen Konstruksi"],
  };

  final List<Map<String, dynamic>> mahasiswaList = [
    {
      "id_mhs_ukt": 1,
      "nim": "C007610002",
      "nama": "Mahasiswa A",
      "semester": 4,
      "tahun_akademik": "20242",
      "kategori_ukt": {
        "id_kategori_ukt": 35,
        "id_prodi": 7,
        "kategori": "UKT 5",
        "jenjang": "D3",
        "nominal_ukt": 4900000,
      },
      "beasiswa": {
        "id_beasiswa_mhs": 1,
        "id_beasiswa": 1,
        "nama_beasiswa": "KIPK (Kartu Indonesia Pintar Kuliah)",
        "potongan_persen": 100,
        "potongan_nominal": 4900000,
      },
      "tagihan": {
        "total_tagihan": 0,
        "total_bayar": 4900000,
        "sisa_tagihan": 0,
      },
      "status": {"status_pembayaran": "LUNAS", "status_mhs": "AKTIF"},
    },
    {
      "id_mhs_ukt": 2,
      "nim": "C007610001",
      "semester": 2,
      "tahun_akademik": "20242",
      "kategori_ukt": {
        "id_kategori_ukt": 31,
        "id_prodi": 7,
        "kategori": "UKT 1",
        "jenjang": "D3",
        "nominal_ukt": 500000,
      },
      "beasiswa": {
        "id_beasiswa_mhs": null,
        "id_beasiswa": null,
        "nama_beasiswa": null,
        "potongan_persen": 0,
        "potongan_nominal": 0,
      },
      "tagihan": {
        "total_tagihan": 500000,
        "total_bayar": 200000,
        "sisa_tagihan": 300000,
      },
      "status": {"status_pembayaran": "CICILAN", "status_mhs": "AKTIF"},
    },
    {
      "id_mhs_ukt": 3,
      "nim": "C007610002",
      "semester": 2,
      "tahun_akademik": "20242",
      "kategori_ukt": {
        "id_kategori_ukt": 32,
        "id_prodi": 7,
        "kategori": "UKT 2",
        "jenjang": "D3",
        "nominal_ukt": 1000000,
      },
      "beasiswa": {
        "id_beasiswa_mhs": 1,
        "id_beasiswa": 1,
        "nama_beasiswa": "KIPK (Kartu Indonesia Pintar Kuliah)",
        "potongan_persen": 100,
        "potongan_nominal": 0,
      },
      "tagihan": {
        "total_tagihan": 1000000,
        "total_bayar": 0,
        "sisa_tagihan": 1000000,
      },
      "status": {"status_pembayaran": "BELUM_LUNAS", "status_mhs": "NONAKTIF"},
    },
    {
      "id_mhs_ukt": 4,
      "nim": "C007610003",
      "semester": 2,
      "tahun_akademik": "20242",
      "kategori_ukt": {
        "id_kategori_ukt": 33,
        "id_prodi": 7,
        "kategori": "UKT 3",
        "jenjang": "D3",
        "nominal_ukt": 2900000,
      },
      "beasiswa": {
        "id_beasiswa_mhs": null,
        "id_beasiswa": null,
        "nama_beasiswa": null,
        "potongan_persen": 0,
        "potongan_nominal": 0,
      },
      "tagihan": {
        "total_tagihan": 2900000,
        "total_bayar": 2900000,
        "sisa_tagihan": 0,
      },
      "status": {"status_pembayaran": "LUNAS", "status_mhs": "AKTIF"},
    },
    {
      "id_mhs_ukt": 5,
      "nim": "C007610004",
      "semester": 2,
      "tahun_akademik": "20242",
      "kategori_ukt": {
        "id_kategori_ukt": 34,
        "id_prodi": 7,
        "kategori": "UKT 4",
        "jenjang": "D3",
        "nominal_ukt": 3900000,
      },
      "beasiswa": {
        "id_beasiswa_mhs": null,
        "id_beasiswa": null,
        "nama_beasiswa": null,
        "potongan_persen": 0,
        "potongan_nominal": 0,
      },
      "tagihan": {
        "total_tagihan": 3900000,
        "total_bayar": 1560000,
        "sisa_tagihan": 2340000,
      },
      "status": {"status_pembayaran": "CICILAN", "status_mhs": "AKTIF"},
    },
  ];

  // ➕ Tambah Mahasiswa

  void _showTambahDialog() {
    final nimController = TextEditingController();
    final namaController = TextEditingController();
    final kategoriController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Tambah Mahasiswa"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nimController,
              decoration: const InputDecoration(
                labelText: "NIM",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: kategoriController,
              decoration: const InputDecoration(
                labelText: "Kategori UKT",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (nimController.text.isEmpty || namaController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("NIM dan Nama wajib diisi")),
                );
                return;
              }
              setState(() {
                mahasiswaList.add({
                  "id_mhs_ukt": mahasiswaList.length + 1,
                  "nim": nimController.text,
                  "nama": namaController.text,
                  "semester": 1,
                  "tahun_akademik": "20242",
                  "kategori_ukt": {
                    "id_kategori_ukt": 0,
                    "id_prodi": 0,
                    "kategori": kategoriController.text,
                    "jenjang": "D3",
                    "nominal_ukt": 0,
                  },
                  "beasiswa": {
                    "id_beasiswa_mhs": null,
                    "id_beasiswa": null,
                    "nama_beasiswa": null,
                    "potongan_persen": 0,
                    "potongan_nominal": 0,
                  },
                  "tagihan": {
                    "total_tagihan": 0,
                    "total_bayar": 0,
                    "sisa_tagihan": 0,
                  },
                  "status": {
                    "status_pembayaran": "BELUM_LUNAS",
                    "status_mhs": "AKTIF",
                  },
                });
              });
              Navigator.pop(ctx);
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  // ✏️ Edit Mahasiswa
  void _showEditDialog(Map<String, dynamic> mhs) {
    final nimController = TextEditingController(text: mhs["nim"]);
    final namaController = TextEditingController(text: mhs["nama"]);
    final semesterController = TextEditingController(
      text: mhs["semester"].toString(),
    );
    final tahunController = TextEditingController(text: mhs["tahun_akademik"]);
    final kategoriController = TextEditingController(
      text: mhs["kategori_ukt"]["kategori"],
    );
    final nominalController = TextEditingController(
      text: mhs["kategori_ukt"]["nominal_ukt"].toString(),
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Edit Mahasiswa"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nimController,
                decoration: const InputDecoration(
                  labelText: "NIM",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: "Nama",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: semesterController,
                decoration: const InputDecoration(
                  labelText: "Semester",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: tahunController,
                decoration: const InputDecoration(
                  labelText: "Tahun Akademik",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: kategoriController,
                decoration: const InputDecoration(
                  labelText: "Kategori UKT",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nominalController,
                decoration: const InputDecoration(
                  labelText: "Nominal UKT",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (nimController.text.isEmpty || namaController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("NIM dan Nama wajib diisi")),
                );
                return;
              }
              setState(() {
                mhs["nim"] = nimController.text;
                mhs["nama"] = namaController.text;
                mhs["semester"] =
                    int.tryParse(semesterController.text) ?? mhs["semester"];
                mhs["tahun_akademik"] = tahunController.text;
                mhs["kategori_ukt"]["kategori"] = kategoriController.text;
                mhs["kategori_ukt"]["nominal_ukt"] =
                    int.tryParse(nominalController.text) ??
                    mhs["kategori_ukt"]["nominal_ukt"];
              });
              Navigator.pop(ctx);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  // 🗑️ Hapus Mahasiswa
  void _showDeleteDialog(Map<String, dynamic> mhs) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Mahasiswa"),
        content: Text("Apakah kamu yakin ingin menghapus ${mhs["nama"]}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                mahasiswaList.remove(mhs);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${mhs["nama"]} berhasil dihapus")),
              );
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  //DetailDialog
  void _showDetailDialog(BuildContext context, Map<String, dynamic> mhs) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Rincian ${mhs["nama"]}"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("NIM: ${mhs["nim"]}"),
              Text("Semester: ${mhs["semester"] ?? '-'}"),
              Text("Tahun Akademik: ${mhs["tahun_akademik"] ?? '-'}"),
              const SizedBox(height: 8),
              Text("Kategori UKT: ${mhs["kategori_ukt"]?["kategori"] ?? '-'}"),
              Text("Jenjang: ${mhs["kategori_ukt"]?["jenjang"] ?? '-'}"),
              Text(
                "Nominal UKT: Rp ${mhs["kategori_ukt"]?["nominal_ukt"] ?? 0}",
              ),
              const SizedBox(height: 8),
              Text("Beasiswa: ${mhs["beasiswa"]?["nama_beasiswa"] ?? '-'}"),
              Text("Potongan %: ${mhs["beasiswa"]?["potongan_persen"] ?? 0}"),
              Text(
                "Potongan Nominal: Rp ${mhs["beasiswa"]?["potongan_nominal"] ?? 0}",
              ),
              const SizedBox(height: 8),
              Text(
                "Total Tagihan: Rp ${mhs["tagihan"]?["total_tagihan"] ?? 0}",
              ),
              Text("Total Bayar: Rp ${mhs["tagihan"]?["total_bayar"] ?? 0}"),
              Text("Sisa Tagihan: Rp ${mhs["tagihan"]?["sisa_tagihan"] ?? 0}"),
              const SizedBox(height: 8),
              Text(
                "Status Pembayaran: ${mhs["status"]?["status_pembayaran"] ?? '-'}",
              ),
              Text("Status Mahasiswa: ${mhs["status"]?["status_mhs"] ?? '-'}"),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Data UKT Mahasiswa",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromRGBO(25, 118, 210, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 Search bar
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Cari nama / nim ...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 📌 Dropdown filters
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dropdown Jurusan
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Pilih Jurusan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.blue,
                        width: 2,
                      ),
                    ),
                  ),
                  initialValue: selectedJurusan,
                  items: prodiMap.keys
                      .map(
                        (jurusan) => DropdownMenuItem(
                          value: jurusan,
                          child: Text(jurusan),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedJurusan = val;
                      selectedProdi = null; // reset prodi saat jurusan berubah
                    });
                  },
                ),
                const SizedBox(height: 16),

                // Dropdown Prodi (dependent)
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Pilih Prodi",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.blue,
                        width: 2,
                      ),
                    ),
                  ),
                  initialValue: selectedProdi,
                  items:
                      (selectedJurusan == null
                              ? <String>[]
                              : List<String>.from(prodiMap[selectedJurusan]!))
                          .map(
                            (prodi) => DropdownMenuItem(
                              value: prodi,
                              child: Text(prodi),
                            ),
                          )
                          .toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedProdi = val;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // Dropdown Tahun Akademik
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Tahun Akademik",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.blue,
                        width: 2,
                      ),
                    ),
                  ),
                  initialValue: selectedTahun,
                  items: const [
                    DropdownMenuItem(
                      value: "2026/2027",
                      child: Text("2026/2027"),
                    ),
                    DropdownMenuItem(
                      value: "2025/2026",
                      child: Text("2025/2026"),
                    ),
                  ],
                  onChanged: (val) {
                    setState(() {
                      selectedTahun = val;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ➕ Tambah Mahasiswa
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                  ),
                  onPressed: _showTambahDialog,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Tambah Mahasiswa",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const SizedBox(height: 16),

            // 📊 Tabel Data Mahasiswa
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical, // ✅ scroll ke bawah
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal, // ✅ scroll ke samping
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("NIM")),
                      DataColumn(label: Text("Nama")),
                      DataColumn(label: Text("Kategori UKT")),
                      DataColumn(label: Text("Aksi")),
                    ],
                    rows: mahasiswaList.map((mhs) {
                      return DataRow(
                        cells: [
                          // Kolom NIM
                          DataCell(Text(mhs["nim"] ?? "-")),

                          // Kolom Nama
                          DataCell(Text(mhs["nama"] ?? "-")),

                          // Kolom Kategori UKT (null safety)
                          DataCell(
                            Text(mhs["kategori_ukt"]?["kategori"] ?? "-"),
                          ),

                          // Kolom Aksi
                          DataCell(
                            Row(
                              children: [
                                // Tombol Detail
                                IconButton(
                                  icon: const Icon(
                                    Icons.visibility,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () =>
                                      _showDetailDialog(context, mhs),
                                ),
                                const SizedBox(width: 4),

                                // Tombol Edit
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.orange,
                                  ),
                                  onPressed: () => _showEditDialog(mhs),
                                ),
                                const SizedBox(width: 4),

                                // Tombol Hapus
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => _showDeleteDialog(mhs),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
            const Center(
              child: Text("©2025 SIMPADU Politeknik Negeri Banjarmasin"),
            ),
          ],
        ),
      ),
    );
  }
}
