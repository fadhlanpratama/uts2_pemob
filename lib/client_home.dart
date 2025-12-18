import 'package:flutter/material.dart';
import '../services/booking_service.dart';

class ClientHome extends StatefulWidget {
  const ClientHome({super.key});

  @override
  State<ClientHome> createState() => _ClientHomeState();
}

class _ClientHomeState extends State<ClientHome> {
  final tanggalCtrl = TextEditingController();
  final jamCtrl = TextEditingController();
  int durasi = 1;

  final int userId = 1; // ambil dari login (sementara contoh)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Client Home'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                    (route) => false,
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Booking Lapangan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: tanggalCtrl,
              decoration: const InputDecoration(
                labelText: 'Tanggal (YYYY-MM-DD)',
              ),
            ),
            TextField(
              controller: jamCtrl,
              decoration: const InputDecoration(
                labelText: 'Jam Mulai (HH:mm)',
              ),
            ),

            DropdownButton<int>(
              value: durasi,
              items: [1, 2, 3]
                  .map(
                    (e) => DropdownMenuItem(
                  value: e,
                  child: Text('$e jam'),
                ),
              )
                  .toList(),
              onChanged: (v) => setState(() => durasi = v!),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () async {
                final success = await BookingService.createBooking(
                  userId: userId,
                  tanggal: tanggalCtrl.text,
                  jamMulai: jamCtrl.text,
                  durasi: durasi,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? 'Booking berhasil'
                          : 'Booking gagal',
                    ),
                  ),
                );
              },
              child: const Text('BOOKING'),
            )
          ],
        ),
      ),
    );
  }
}
