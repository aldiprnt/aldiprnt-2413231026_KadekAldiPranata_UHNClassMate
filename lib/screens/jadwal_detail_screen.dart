import 'package:flutter/material.dart';

import '../models/jadwal.dart';

class JadwalDetailScreen extends StatelessWidget {
  const JadwalDetailScreen({super.key, required this.jadwal});

  final Jadwal jadwal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jadwal')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    jadwal.mataKuliah,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DetailItem(
                    icon: Icons.person_outline,
                    label: 'Dosen',
                    value: jadwal.dosen,
                  ),
                  _DetailItem(
                    icon: Icons.calendar_today_outlined,
                    label: 'Hari',
                    value: jadwal.hari,
                  ),
                  _DetailItem(
                    icon: Icons.access_time,
                    label: 'Jam',
                    value: jadwal.jam,
                  ),
                  _DetailItem(
                    icon: Icons.meeting_room_outlined,
                    label: 'Ruangan',
                    value: jadwal.ruangan,
                  ),
                  _DetailItem(
                    icon: Icons.groups_outlined,
                    label: 'Kelas',
                    value: jadwal.kelas,
                  ),
                  _DetailItem(
                    icon: Icons.layers_outlined,
                    label: 'Semester',
                    value: jadwal.semester,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(value),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
