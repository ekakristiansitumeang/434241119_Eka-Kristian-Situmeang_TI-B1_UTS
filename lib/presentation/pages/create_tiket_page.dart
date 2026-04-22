import 'package:flutter/material.dart';

class CreateTiketPage extends StatelessWidget {
  const CreateTiketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buat Tiket Baru")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Subjek Keluhan",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                hintText: "Contoh: Internet Lab Down",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Deskripsi Masalah",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Jelaskan detail masalah Anda...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Simulasi Upload Gambar (Sesuai SRS 1.2.1)
            const Text(
              "Lampiran Gambar",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                // Statis: Hanya simulasi popup
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Membuka Galeri/Kamera...")),
                );
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text("Pilih Foto/Kamera"),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                // Statis: Kembali ke dashboard setelah seolah-olah berhasil
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Tiket Berhasil Dibuat!")),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text("Kirim Tiket"),
            ),
          ],
        ),
      ),
    );
  }
}
