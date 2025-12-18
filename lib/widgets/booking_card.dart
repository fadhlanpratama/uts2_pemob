import 'package:flutter/material.dart';
import '../services/booking_service.dart';

class BookingCard extends StatelessWidget {
  final Map booking;
  final VoidCallback onRefresh;

  const BookingCard({
    super.key,
    required this.booking,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final String nama = booking['nama'] ?? 'User';
    final String tanggal = booking['tanggal'] ?? '-';
    final String jam = booking['jam_mulai'] ?? '-';
    final int durasi = booking['durasi'] ?? 0;
    final String status = booking['status'] ?? 'pending';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nama,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('Tanggal: $tanggal'),
            Text('Jam: $jam'),
            Text('Durasi: $durasi jam'),
            const SizedBox(height: 8),

            // STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(status.toUpperCase()),
                  backgroundColor: status == 'approved'
                      ? Colors.green.shade100
                      : status == 'rejected'
                      ? Colors.red.shade100
                      : Colors.orange.shade100,
                ),

                if (status == 'pending')
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () async {
                          final success = await BookingService.updateStatus(
                            bookingId: booking['id'],
                            status: 'approved',
                          );

                          if (success) {
                            onRefresh(); // ⬅️ PENTING
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Booking approved')),
                            );
                          }
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () async {
                          final success = await BookingService.updateStatus(
                            bookingId: booking['id'],
                            status: 'rejected',
                          );

                          if (success) {
                            onRefresh(); // ⬅️ PENTING
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Booking rejected')),
                            );
                          }
                        },
                      ),

                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
