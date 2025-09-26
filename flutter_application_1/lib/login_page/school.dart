import 'package:flutter/material.dart';

class School extends StatefulWidget {
  const School({super.key});

  @override
  State<School> createState() => _SchoolState();
}

class _SchoolState extends State<School> {
  // Helper widget to create announcement cards
  Widget _buildAnnouncementCard(
      {required IconData icon,
      required Color iconColor,
      required String title,
      required String subtitle,
      required String content}) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor, size: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24, thickness: 1),
            Text(
              content,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Pengumuman Sekolah",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildAnnouncementCard(
            icon: Icons.event_note,
            iconColor: Colors.orange,
            title: "Ujian Tengah Semester (UTS)",
            subtitle: "Diterbitkan: 20 September 2025",
            content:
                "Diinformasikan kepada seluruh siswa bahwa Ujian Tengah Semester Ganjil akan dilaksanakan mulai tanggal 7 Oktober hingga 11 Oktober 2025. Harap mempersiapkan diri dengan baik dan menjaga kesehatan.",
          ),
          _buildAnnouncementCard(
            icon: Icons.celebration,
            iconColor: Colors.red,
            title: "Peringatan Hari Kemerdekaan",
            subtitle: "Diterbitkan: 10 Agustus 2025",
            content:
                "Dalam rangka merayakan HUT RI ke-80, sekolah akan mengadakan berbagai perlombaan pada tanggal 16 Agustus 2025. Pendaftaran dibuka di ruang OSIS. Mari meriahkan bersama!",
          ),
          _buildAnnouncementCard(
            icon: Icons.health_and_safety,
            iconColor: Colors.blue,
            title: "Program Imunisasi Tahap II",
            subtitle: "Diterbitkan: 5 September 2025",
            content:
                "Akan diadakan program imunisasi tahap kedua bagi siswa kelas 1 dan 5 pada hari Jumat, 26 September 2025. Dimohon kepada orang tua/wali untuk memberikan surat izin yang telah dibagikan.",
          ),
          _buildAnnouncementCard(
            icon: Icons.mosque,
            iconColor: Colors.green,
            title: "Informasi Libur Idul Adha",
            subtitle: "Diterbitkan: 25 Agustus 2025",
            content:
                "Sehubungan dengan Hari Raya Idul Adha 1447 H, kegiatan belajar mengajar akan diliburkan dari tanggal 4 September hingga 7 September 2025. Sekolah aktif kembali pada 8 September 2025.",
          ),
        ],
      ),
    );
  }
}