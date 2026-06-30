import 'package:flutter/material.dart';

import '../models/jadwal.dart';
import '../models/pengguna.dart';
import '../services/jadwal_service.dart';
import 'info_app_screen.dart';
import 'jadwal_detail_screen.dart';
import 'login_screen.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({
    super.key,
    required this.jadwalService,
    required this.pengguna,
  });

  final JadwalService jadwalService;
  final Pengguna pengguna;

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  int _selectedIndex = 0;
  late Future<List<Jadwal>> _jadwalFuture;

  @override
  void initState() {
    super.initState();
    _jadwalFuture = widget.jadwalService.getJadwal();
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(jadwalService: widget.jadwalService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _UserJadwalList(jadwalFuture: _jadwalFuture, pengguna: widget.pengguna),
      const InfoAppScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Dashboard User' : 'Info Aplikasi'),
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'Info',
          ),
        ],
      ),
    );
  }
}

class _UserJadwalList extends StatelessWidget {
  const _UserJadwalList({required this.jadwalFuture, required this.pengguna});

  final Future<List<Jadwal>> jadwalFuture;
  final Pengguna pengguna;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Jadwal>>(
      future: jadwalFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Gagal memuat jadwal: ${snapshot.error}'));
        }

        final daftarJadwal = snapshot.data ?? [];

        return ListView(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                '${pengguna.role}: ${pengguna.aksesMenu()}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (daftarJadwal.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Belum ada jadwal kelas')),
              )
            else
              for (var i = 0; i < daftarJadwal.length; i++)
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.secondary,
                      foregroundColor: Theme.of(context).colorScheme.primary,
                      child: Text('${i + 1}'),
                    ),
                    title: Text(
                      daftarJadwal[i].mataKuliah,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${daftarJadwal[i].hari}, ${daftarJadwal[i].jam}\n'
                      '${daftarJadwal[i].ruangan} - ${daftarJadwal[i].kelas}',
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              JadwalDetailScreen(jadwal: daftarJadwal[i]),
                        ),
                      );
                    },
                  ),
                ),
          ],
        );
      },
    );
  }
}
