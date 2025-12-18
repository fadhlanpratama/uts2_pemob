import 'package:flutter/material.dart';
import '../services/booking_service.dart';
import '../widgets/booking_card.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  late Future<List<dynamic>> futureBookings;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    futureBookings = BookingService.getAllBookings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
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
      body: FutureBuilder<List<dynamic>>(
        future: futureBookings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(child: Text('Belum ada booking'));
          }

          return ListView(
            padding: const EdgeInsets.all(12),
            children: data
                .map(
                  (b) => BookingCard(
                booking: b,
                onRefresh: () {
                  setState(loadData);
                },
              ),
            )
                .toList(),
          );
        },
      ),
    );
  }
}
