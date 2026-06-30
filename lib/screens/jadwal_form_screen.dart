import 'package:flutter/material.dart';

import '../models/jadwal.dart';
import '../services/jadwal_service.dart';

class JadwalFormScreen extends StatefulWidget {
  const JadwalFormScreen({super.key, required this.jadwalService, this.jadwal});

  final JadwalService jadwalService;
  final Jadwal? jadwal;

  bool get isEdit => jadwal != null;

  @override
  State<JadwalFormScreen> createState() => _JadwalFormScreenState();
}

class _JadwalFormScreenState extends State<JadwalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _mataKuliahController;
  late final TextEditingController _dosenController;
  late final TextEditingController _hariController;
  late final TextEditingController _jamMulaiController;
  late final TextEditingController _jamSelesaiController;
  late final TextEditingController _ruanganController;
  late final TextEditingController _kelasController;
  late final TextEditingController _semesterController;

  @override
  void initState() {
    super.initState();
    final jadwal = widget.jadwal;
    _mataKuliahController = TextEditingController(text: jadwal?.mataKuliah);
    _dosenController = TextEditingController(text: jadwal?.dosen);
    _hariController = TextEditingController(text: jadwal?.hari);
    _jamMulaiController = TextEditingController(text: jadwal?.jamMulai);
    _jamSelesaiController = TextEditingController(text: jadwal?.jamSelesai);
    _ruanganController = TextEditingController(text: jadwal?.ruangan);
    _kelasController = TextEditingController(text: jadwal?.kelas);
    _semesterController = TextEditingController(text: jadwal?.semester);
  }

  @override
  void dispose() {
    _mataKuliahController.dispose();
    _dosenController.dispose();
    _hariController.dispose();
    _jamMulaiController.dispose();
    _jamSelesaiController.dispose();
    _ruanganController.dispose();
    _kelasController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final jadwal = Jadwal(
      id: widget.jadwal?.id,
      mataKuliah: _mataKuliahController.text.trim(),
      dosen: _dosenController.text.trim(),
      hari: _hariController.text.trim(),
      jamMulai: _jamMulaiController.text.trim(),
      jamSelesai: _jamSelesaiController.text.trim(),
      ruangan: _ruanganController.text.trim(),
      kelas: _kelasController.text.trim(),
      semester: _semesterController.text.trim(),
    );

    if (widget.isEdit) {
      await widget.jadwalService.ubahJadwal(jadwal);
    } else {
      await widget.jadwalService.tambahJadwal(jadwal);
    }

    if (!mounted) {
      return;
    }
    Navigator.pop(context, true);
  }

  String? _wajibDiisi(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Field ini wajib diisi';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Jadwal' : 'Tambah Jadwal'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
          children: [
            _TextInput(
              controller: _mataKuliahController,
              label: 'Mata Kuliah',
              icon: Icons.menu_book_outlined,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _dosenController,
              label: 'Dosen',
              icon: Icons.person_outline,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _hariController,
              label: 'Hari',
              icon: Icons.calendar_today_outlined,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _jamMulaiController,
              label: 'Jam Mulai',
              icon: Icons.schedule,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _jamSelesaiController,
              label: 'Jam Selesai',
              icon: Icons.schedule_outlined,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _ruanganController,
              label: 'Ruangan',
              icon: Icons.meeting_room_outlined,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _kelasController,
              label: 'Kelas',
              icon: Icons.groups_outlined,
              validator: _wajibDiisi,
            ),
            _TextInput(
              controller: _semesterController,
              label: 'Semester',
              icon: Icons.layers_outlined,
              keyboardType: TextInputType.number,
              validator: _wajibDiisi,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan Jadwal'),
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Theme.of(context).colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({
    required this.controller,
    required this.label,
    required this.icon,
    required this.validator,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
        validator: validator,
      ),
    );
  }
}
