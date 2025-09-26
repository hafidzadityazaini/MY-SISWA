import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        // Menghilangkan tombol kembali secara otomatis
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "Profil Siswa",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // Ikon kembali berwarna putih
        ),
      ),
      body: ListView(
        children: [
          // Bagian Header dengan Foto dan Nama
          _buildProfileHeader(),

          const SizedBox(height: 20),

          // Bagian Detail Informasi Siswa
          _buildInfoCard(context),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Widget untuk Header Profil
  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: const [
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 52,
              backgroundImage: AssetImage("assets/profile1.jpg"), // Pastikan path gambar benar
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Muhammad Hafidz Aditya Zaini", // Ganti dengan nama siswa
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "NISN: 00211010", // Contoh info tambahan
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk Kartu Informasi Detail
  Widget _buildInfoCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildInfoRow(
                icon: Icons.class_,
                title: "Kelas",
                value: "XI Madinah II",
                color: Colors.orange,
              ),
              const Divider(),
              _buildInfoRow(
                icon: Icons.science,
                title: "Jurusan",
                value: "Ilmu Pengetahuan Alam",
                color: Colors.blue,
              ),
              const Divider(),
              _buildInfoRow(
                icon: Icons.king_bed,
                title: "Kamar",
                value: "Syu'bah 4",
                color: Colors.green,
              ),
              const Divider(),
              _buildInfoRow(
                icon: Icons.group,
                title: "Halaqah",
                value: "Imam Jazariy",
                color: Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk setiap baris informasi
  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const Spacer(), // Mendorong value ke kanan
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}

