import 'package:flutter/material.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  // Helper function to build a card for each day's schedule
  Widget _buildDayCard(
      String day, List<Map<String, String>> subjects, Color cardColor) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Divider(height: 24, thickness: 1.5),
            ...subjects.map((subject) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  leading: const Icon(Icons.menu_book, color: Colors.brown),
                  title: Text(
                    subject['subject']!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  subtitle: Text(
                    '${subject['time']}\nPengajar: ${subject['teacher']}',
                    style: TextStyle(color: Colors.black.withOpacity(0.7)),
                  ),
                  isThreeLine: true,
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, // Menghilangkan tombol kembali
        title: const Text(
          "Schedule",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Colors.white, // Set back button color to white
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildDayCard(
            'Senin',
            [
              {
                'time': '07:30 - 09:00',
                'subject': 'Matematika',
                'teacher': 'Ustadz Dery'
              },
              {
                'time': '09:30 - 11:00',
                'subject': 'Bahasa Indonesia',
                'teacher': 'Ustadz Haidar'
              },
              {
                'time': '11:00 - 12:30',
                'subject': 'Pendidikan Jasmani',
                'teacher': 'Ustadz Farhan'
              },
            ],
            Colors.blue.shade50,
          ),
          _buildDayCard(
            'Selasa',
            [
              {
                'time': '07:30 - 09:00',
                'subject': 'Ilmu Pengetahuan Alam',
                'teacher': 'Ustadz Majid'
              },
              {
                'time': '09:30 - 11:00',
                'subject': 'Bahasa Inggris',
                'teacher': 'Mr. Anjat'
              },
              {
                'time': '11:00 - 12:30',
                'subject': 'Ilmu Pengetahuan Budaya',
                'teacher': 'Ustadz Majid'
              },
            ],
            Colors.green.shade50,
          ),
          _buildDayCard(
            'Rabu',
            [
              {
                'time': '07:30 - 09:00',
                'subject': 'Ilmu Pengetahuan Sosial',
                'teacher': 'Ustadz Majid'
              },
              {
                'time': '09:30 - 11:00',
                'subject': 'Pendidikan Agama',
                'teacher': 'Ustadz Yahya'
              },
              {
                'time': '11:00 - 12:30',
                'subject': 'Teknologi Informasi',
                'teacher': 'Ustadz Pras'
              },
            ],
            Colors.orange.shade50,
          ),
        ],
      ),
    );
  }
}


