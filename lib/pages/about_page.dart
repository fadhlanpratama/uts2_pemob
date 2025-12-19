import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.sports_soccer,
              size: 80,
              color: Colors.green,
            ),

            const SizedBox(height: 16),

            const Text(
              'Mini Soccer',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Aplikasi pemesanan lapangan minisoccer '
                  'yang memudahkan pengguna melakukan booking, '
                  'melihat histori pemesanan, dan informasi cuaca.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 24),
            const Divider(),

            const SizedBox(height: 12),
            const Text(
              'Informasi Aplikasi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const ListTile(
              leading: Icon(Icons.apps, color: Colors.green),
              title: Text('Nama Aplikasi'),
              subtitle: Text('Mini Soccer'),
            ),

            const ListTile(
              leading: Icon(Icons.group, color: Colors.green),
              title: Text('Nama Kelompok'),
              subtitle: Text('Tsubatsa'),
            ),

            const SizedBox(height: 16),
            const Divider(),

            const SizedBox(height: 12),
            const Text(
              'Anggota Kelompok',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text('152023024 – Yasrifal Fawaz'),
            ),
            const ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text('152023162 – M Fadhlan Pratama'),
            ),
            const ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text('152023161 – Noval M Abdul Rojak'),
            ),
            const ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text('152023152 – Martin Rizki Wendi Sinurat'),
            ),

            const SizedBox(height: 30),

            const SizedBox(height: 12),
            const Text(
              'API',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const ListTile(
              title: Text('https://api.open-meteo.com/v1'),
            ),
            const Text(
              '© 2025 Mini Soccer App',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
