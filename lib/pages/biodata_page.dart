import 'package:flutter/material.dart';

class BiodataPage extends StatefulWidget {
  const BiodataPage({super.key});

  @override
  State<BiodataPage> createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController jurusanController = TextEditingController();
  final TextEditingController umurController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    nimController.dispose();
    jurusanController.dispose();
    umurController.dispose();
    super.dispose();
  }

  InputDecoration _dekorasiInput(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.black54),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.black38),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF1976D2), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8FF),
      appBar: AppBar(
        title: const Text(
          'Form Biodata',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: _dekorasiInput(
                'Nama Lengkap',
                Icons.person_outline,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: nimController,
              keyboardType: TextInputType.number,
              decoration: _dekorasiInput(
                'NIM',
                Icons.badge_outlined,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: jurusanController,
              decoration: _dekorasiInput(
                'Jurusan',
                Icons.school_outlined,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: umurController,
              keyboardType: TextInputType.number,
              decoration: _dekorasiInput(
                'Umur',
                Icons.cake_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }
}