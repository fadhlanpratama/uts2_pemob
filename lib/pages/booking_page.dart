import 'package:flutter/material.dart';
import '../services/booking_service.dart';

class BookingPage extends StatefulWidget {
  final int userId;
  const BookingPage({super.key, required this.userId});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final tanggalCtrl = TextEditingController();
  final jamCtrl = TextEditingController();
  int durasi = 1;
  final int tarif = 300000;

  @override
  Widget build(BuildContext context) {
    final int total = durasi * tarif;

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Booking Lapangan'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(
                    Icons.sports_soccer,
                    size: 60,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Mini Soccer Booking',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // TANGGAL
                TextField(
                  controller: tanggalCtrl,
                  decoration: InputDecoration(
                    labelText: 'Tanggal (YYYY-MM-DD)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.date_range),
                  ),
                ),
                const SizedBox(height: 12),

                // JAM
                TextField(
                  controller: jamCtrl,
                  decoration: InputDecoration(
                    labelText: 'Jam Mulai (HH:mm)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.access_time),
                  ),
                ),
                const SizedBox(height: 12),

                // DURASI
                DropdownButtonFormField<int>(
                  value: durasi,
                  decoration: InputDecoration(
                    labelText: 'Durasi',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.timer),
                  ),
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

                const SizedBox(height: 20),

                // TOTAL
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Total Bayar : Rp $total',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final success = await BookingService.createBooking(
                        userId: widget.userId,
                        tanggal: tanggalCtrl.text,
                        jamMulai: jamCtrl.text,
                        durasi: durasi,
                      );

                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? 'Booking berhasil'
                                : 'Booking gagal',
                          ),
                        ),
                      );

                      if (success) {
                        tanggalCtrl.clear();
                        jamCtrl.clear();
                        setState(() => durasi = 1);
                      }
                    },
                    child: const Text(
                      'BOOKING SEKARANG',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
