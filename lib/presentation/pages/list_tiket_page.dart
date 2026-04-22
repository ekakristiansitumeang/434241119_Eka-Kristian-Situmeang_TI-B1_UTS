import 'package:flutter/material.dart';

class ListTiketPage extends StatelessWidget {
  const ListTiketPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dummyTickets = [
      {"id": "TKT-001", "judul": "Internet Lab Lambat", "status": "Diproses"},
      {"id": "TKT-002", "judul": "Portal Akademik Down", "status": "Selesai"},
      {"id": "TKT-003", "judul": "Printer Rusak", "status": "Pending"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Tiket")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyTickets.length,
        itemBuilder: (context, index) {
          final item = dummyTickets[index];
          return Card(
            child: ListTile(
              title: Text(item['judul']),
              subtitle: Text("ID: ${item['id']}"),
              trailing: Chip(
                label: Text(item['status']),
                backgroundColor: item['status'] == 'Selesai'
                    ? Colors.green.shade100
                    : Colors.orange.shade100,
              ),
            ),
          );
        },
      ),
    );
  }
}
