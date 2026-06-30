import 'package:flutter/material.dart';

import '../models/jadwal.dart';
import '../models/pengguna.dart';
import '../services/jadwal_service.dart';
import 'info_app_screen.dart';
import 'jadwal_detail_screen.dart';
import 'jadwal_form_screen.dart';
import 'login_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({
    super.key,
    required this.jadwalService,
    required this.pengguna,
  });

  final JadwalService jadwalService;
  final Pengguna pengguna;

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;
  late Future<List<Jadwal>> _jadwalFuture;

  @override
  void initState() {
    super.initState();
    _muatJadwal();
  }

  void _muatJadwal() {
    _jadwalFuture = widget.jadwalService.getJadwal();
  }

  Future<void> _bukaFormTambah() async {
    final berhasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => JadwalFormScreen(jadwalService: widget.jadwalService),
      ),
    );
    if (berhasil == true) {
      setState(_muatJadwal);
    }
  }

  Future<void> _bukaFormEdit(Jadwal jadwal) async {
    final berhasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => JadwalFormScreen(
          jadwalService: widget.jadwalService,
          jadwal: jadwal,
        ),
      ),
    );
    if (berhasil == true) {
      setState(_muatJadwal);
    }
  }

  Future<void> _hapusJadwal(Jadwal jadwal) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text('Hapus jadwal ${jadwal.mataKuliah}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      await widget.jadwalService.hapusJadwal(jadwal.id!);
      setState(_muatJadwal);
    }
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
      _AdminJadwalList(
        jadwalFuture: _jadwalFuture,
        pengguna: widget.pengguna,
        onEdit: _bukaFormEdit,
        onHapus: _hapusJadwal,
      ),
      const InfoAppScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Dashboard Admin' : 'Info Aplikasi'),
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: _bukaFormTambah,
              tooltip: 'Tambah jadwal',
              child: const Icon(Icons.add),
            )
          : null,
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

class _AdminJadwalList extends StatelessWidget {
  const _AdminJadwalList({
    required this.jadwalFuture,
    required this.pengguna,
    required this.onEdit,
    required this.onHapus,
  });

  final Future<List<Jadwal>> jadwalFuture;
  final Pengguna pengguna;
  final void Function(Jadwal jadwal) onEdit;
  final void Function(Jadwal jadwal) onHapus;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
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
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 88),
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
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              JadwalDetailScreen(jadwal: daftarJadwal[i]),
                        ),
                      );
                    },
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        IconButton(
                          onPressed: () => onEdit(daftarJadwal[i]),
                          tooltip: 'Edit',
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          onPressed: () => onHapus(daftarJadwal[i]),
                          tooltip: 'Hapus',
                          color: Colors.red,
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }
}
