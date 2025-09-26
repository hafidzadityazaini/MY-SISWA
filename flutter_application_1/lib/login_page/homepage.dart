import 'package:flutter/material.dart';
import 'package:flutter_application_1/login_page/inbox.dart';
import 'package:flutter_application_1/login_page/profile.dart';
import 'package:flutter_application_1/login_page/school.dart';
import 'package:flutter_application_1/login_page/schedule.dart'; // Import the new schedule page

class Homepage1 extends StatefulWidget {
  final String username;
  const Homepage1({super.key, required this.username});

  @override
  State<Homepage1> createState() => _Homepage1State();
}
class _Homepage1State extends State<Homepage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Ganti background agar tidak terlalu putih
      appBar: AppBar(
        title: const Text(
          "MySiswa",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        elevation: 1.0, // Memberi sedikit bayangan
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Inbox(),
                ),
              );
            },
            icon: const Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),
      // --- BODY BARU DIMULAI DARI SINI ---
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Ratakan teks ke kiri
            children: [
              // --- KARTU UCAPAN SELAMAT DATANG ---
              Card(
                color: Colors.brown[50],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Assalamualaikum, ${widget.username}!",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Semoga harimu menyenangkan dan penuh semangat belajar.",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24), // Jarak

              // --- JUDUL UNTUK BAGIAN INFORMASI ---
              const Text(
                "Informasi Terbaru",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              // --- KOTAK INFORMASI 1 (DUMMY DATA) ---
              _buildInfoCard(
                icon: Icons.calendar_month,
                iconColor: Colors.blueAccent,
                title: "Jadwal Baru: Ulangan Harian",
                subtitle: "Matematika - Bab 3, akan dilaksanakan besok.",
                onTap: () {
                  // Arahkan ke halaman Jadwal saat di-tap
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SchedulePage()));
                },
              ),
              const SizedBox(height: 12),

              // --- KOTAK INFORMASI 2 (DUMMY DATA) ---
              _buildInfoCard(
                icon: Icons.campaign,
                iconColor: Colors.orangeAccent,
                title: "Pengumuman: Libur Sekolah",
                subtitle: "Kegiatan belajar mengajar diliburkan pada 25 September.",
                onTap: () {
                   // Arahkan ke halaman Sekolah/Pengumuman saat di-tap
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const School()));
                },
              ),
              const SizedBox(height: 12),

              // --- KOTAK INFORMASI 3 (DUMMY DATA) ---
              _buildInfoCard(
                icon: Icons.assignment,
                iconColor: Colors.green,
                title: "Tugas Bahasa Jawa",
                subtitle: "Jangan lupa mengumpulkan tugas paling lambat hari Jumat.",
                onTap: () {
                   // Arahkan ke halaman Jadwal saat di-tap
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const SchedulePage()));
                },
              ),
            ],
          ),
        ),
      ),
      // --- BOTTOM NAVIGATION BAR TETAP SAMA ---
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // aksi FAB
        },
        backgroundColor: Colors.blueGrey,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.home, color: Colors.white),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const School()));
              },
              icon: const Icon(Icons.school, color: Colors.white),
            ),
            // Beri jarak kosong untuk FAB
            const SizedBox(width: 40),
            IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SchedulePage()));
              },
              icon: const Icon(Icons.calendar_month, color: Colors.white),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Profile()));
              },
              icon: const Icon(Icons.person, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BANTUAN UNTUK MEMBUAT KOTAK INFORMASI ---
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2.0, // Memberi sedikit efek terangkat
      shadowColor: Colors.grey.withOpacity(0.2),
      child: InkWell(
        onTap: onTap, // Aksi saat di-tap
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 30),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}


