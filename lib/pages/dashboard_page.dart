import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:developer';
import 'package:pembayaran_ukt/pages/login_page.dart';
import 'package:pembayaran_ukt/pages/data_master.dart';
import 'package:pembayaran_ukt/pages/pembayaran.dart';

import 'package:pembayaran_ukt/models/dashboard_model.dart';
import 'package:pembayaran_ukt/services/api_services.dart';
import 'package:pembayaran_ukt/services/rekap_ukt_per_golongan.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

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
      drawer: const AppDrawer(), // ✅ Tambahkan Drawer

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card sambutan
            Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Selamat Datang, Admin!",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Hari ini terdapat 400 mahasiswa yang telah menyelesaikan administrasi UKT.\n"
                            "Silahkan tinjau laporan harian untuk detail transaksi terbaru",
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.menu_book, color: Colors.blue, size: 70),
                  ],
                ),
              ),
            ),

            // Ringkasan
            const SizedBox(height: 10),
            FutureBuilder<DashboardModel>(
              future: ApiService.fetchDashboard(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else {
                  final dashboard = snapshot.data!;
                  return SizedBox(
                    height: 100,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          SummaryCard(
                            title: "TOTAL TAGIHAN UKT",
                            value: "Rp ${dashboard.keuangan.totalTagihan}",
                            color: Colors.green,
                            icon: Icons.bar_chart,
                          ),
                          SummaryCard(
                            title: "MAHASISWA LUNAS",
                            value: "${dashboard.pembayaran.totalLunas} Mhs",
                            color: Colors.blue,
                            icon: Icons.person,
                          ),
                          SummaryCard(
                            title: "BELUM LUNAS",
                            value:
                                "${dashboard.pembayaran.totalBelumLunas} Mhs",
                            color: Colors.red,
                            icon: Icons.hourglass_bottom,
                          ),
                          SummaryCard(
                            title: "PENERIMA BEASISWA",
                            value: "${dashboard.beasiswa.totalPenerima} Mhs",
                            color: Colors.orange,
                            icon: Icons.school,
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 24),

            // ✅ Panggil widget RekapTable
            const RekapTable(),

            const SizedBox(height: 24),

            // Pie Chart
            FutureBuilder<DashboardModel>(
              future: ApiService.fetchDashboard(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else {
                  final dashboard = snapshot.data!;

                  // Hitung total untuk persentase
                  final totalMahasiswa =
                      dashboard.pembayaran.totalLunas +
                      dashboard.pembayaran.totalBelumLunas +
                      dashboard.beasiswa.totalPenerima;

                  double getPercentage(int value) {
                    if (totalMahasiswa == 0) return 0;
                    return (value / totalMahasiswa) * 100;
                  }

                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Persentase Pelunasan",
                            style: TextStyle(
                              color: Color.fromARGB(255, 15, 15, 15),
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 200,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: PieChart(
                                    PieChartData(
                                      sections: [
                                        PieChartSectionData(
                                          color: Colors.red,
                                          value: dashboard
                                              .pembayaran
                                              .totalBelumLunas
                                              .toDouble(),
                                          title:
                                              "${getPercentage(dashboard.pembayaran.totalBelumLunas).toStringAsFixed(1)}%",
                                          radius: 50,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: Colors.blue,
                                          value: dashboard.pembayaran.totalLunas
                                              .toDouble(),
                                          title:
                                              "${getPercentage(dashboard.pembayaran.totalLunas).toStringAsFixed(1)}%",
                                          radius: 50,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: Colors.orange,
                                          value: dashboard
                                              .beasiswa
                                              .totalPenerima
                                              .toDouble(),
                                          title:
                                              "${getPercentage(dashboard.beasiswa.totalPenerima).toStringAsFixed(1)}%",
                                          radius: 50,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                      sectionsSpace: 2,
                                      centerSpaceRadius: 40,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Belum Lunas: ${dashboard.pembayaran.totalBelumLunas}",
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      "Lunas: ${dashboard.pembayaran.totalLunas}",
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      "Beasiswa: ${dashboard.beasiswa.totalPenerima}",
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹Widget RekapTable dipisah
class RekapTable extends StatefulWidget {
  const RekapTable({super.key});

  @override
  State<RekapTable> createState() => _RekapTableState();
}

class _RekapTableState extends State<RekapTable> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: fetchRekapUKT(), // ambil data dari service
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else {
          final dataUKT = snapshot.data ?? [];
          final visibleData = showAll ? dataUKT : dataUKT.take(3).toList();

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "REKAP UKT PER GOLONGAN",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text("Kategori")),
                        DataColumn(label: Text("Jumlah Mhs")),
                        DataColumn(label: Text("Total UKT")),
                      ],
                      rows: visibleData.map((item) {
                        return DataRow(
                          cells: [
                            DataCell(Text(item["kategori"].toString())),
                            DataCell(Text(item["jumlah_mahasiswa"].toString())),
                            DataCell(Text(item["total_ukt"].toString())),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        showAll = !showAll;
                      });
                    },
                    child: Text(
                      showAll ? "Lihat Lebih Sedikit" : "Lihat Semua",
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

// 🔹 SummaryCard
class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .2),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const LegendItem({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 20, 90, 147),
            ),
            accountName: const Text("Admin Poliban"),
            accountEmail: const Text("admin@poliban.ac.id"),
            currentAccountPicture: const CircleAvatar(
              backgroundImage: AssetImage("lib/assets/logopoliban.png"),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.dashboard),
                  title: const Text("Dashboard"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardPage()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.table_chart),
                  title: const Text("Data Master"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AksesDataMasterPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.payment),
                  title: const Text("Pembayaran"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => PembayaranPage()),
                    );
                  },
                ),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Admin Poliban"),
            subtitle: const Text("admin@poliban.ac.id"),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () {
              log("Logout dipilih");
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
