import 'package:flutter/material.dart';

class PesanPage extends StatelessWidget {
  PesanPage({super.key});

  final List<Map<String, dynamic>> daftarPesan = [
    {
      'nama': 'Albert',
      'pesan': 'Hello',
      'waktu': '07:45 AM',
      'warna': Colors.pinkAccent,
    },
    {
      'nama': 'Adit',
      'pesan': 'Halo',
      'waktu': '08:30 AM',
      'warna': Colors.blueAccent,
    },
    {
      'nama': 'Raka',
      'pesan': 'Jangan lupa kumpulin jurnal',
      'waktu': '09:15 AM',
      'warna': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8FF),
      appBar: AppBar(
        title: const Text(
          'Pesan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1976D2),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: daftarPesan.length,
        itemBuilder: (context, index) {
          final item = daftarPesan[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              leading: CircleAvatar(
                radius: 22,
                backgroundColor: item['warna'],
                child: const Icon(
                  Icons.chat_bubble,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              title: Text(
                item['nama'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              subtitle: Text(
                item['pesan'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
              trailing: Text(
                item['waktu'],
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
          );
        },
      ),
    );
  }
}
