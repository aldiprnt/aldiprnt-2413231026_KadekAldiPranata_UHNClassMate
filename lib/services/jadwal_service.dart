import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/jadwal.dart';

class JadwalService {
  JadwalService();

  static const String _namaDatabase = 'uhn_classmate.db';
  static const String _namaTabel = 'jadwal';

  Database? _database;

  Future<Database> get _db async {
    _database ??= await _bukaDatabase();
    return _database!;
  }

  Future<Database> _bukaDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _namaDatabase);

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_namaTabel (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            mata_kuliah TEXT NOT NULL,
            dosen TEXT NOT NULL,
            hari TEXT NOT NULL,
            jam_mulai TEXT NOT NULL,
            jam_selesai TEXT NOT NULL,
            ruangan TEXT NOT NULL,
            kelas TEXT NOT NULL,
            semester TEXT NOT NULL
          )
        ''');
      },
      onOpen: (db) async {
        await _isiDataAwalJikaKosong(db);
      },
    );
  }

  Future<void> _isiDataAwalJikaKosong(Database db) async {
    final total = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $_namaTabel'),
    );

    if (total != 0) {
      return;
    }

    for (final jadwal in _dataAwal()) {
      await db.insert(_namaTabel, jadwal.toMap());
    }
  }

  Future<List<Jadwal>> getJadwal() async {
    final db = await _db;
    final hasil = await db.query(_namaTabel, orderBy: 'id ASC');
    return hasil.map(Jadwal.fromMap).toList();
  }

  Future<void> tambahJadwal(Jadwal jadwal) async {
    final db = await _db;
    await db.insert(_namaTabel, jadwal.toMap());
  }

  Future<void> ubahJadwal(Jadwal jadwalBaru) async {
    final db = await _db;
    await db.update(
      _namaTabel,
      jadwalBaru.toMap(),
      where: 'id = ?',
      whereArgs: [jadwalBaru.id],
    );
  }

  Future<void> hapusJadwal(int id) async {
    final db = await _db;
    await db.delete(_namaTabel, where: 'id = ?', whereArgs: [id]);
  }

  List<Jadwal> _dataAwal() {
    return [
      Jadwal(
        mataKuliah: 'Object Oriented Programming',
        dosen: 'I Made Wirawan, S.Kom., M.Kom.',
        hari: 'Senin',
        jamMulai: '08.00',
        jamSelesai: '09.40',
        ruangan: 'Lab Komputer',
        kelas: 'TI-A',
        semester: '2',
      ),
      Jadwal(
        mataKuliah: 'Basis Data',
        dosen: 'Ni Putu Sari, S.Kom., M.Cs.',
        hari: 'Selasa',
        jamMulai: '10.00',
        jamSelesai: '11.40',
        ruangan: 'Ruang 201',
        kelas: 'TI-A',
        semester: '2',
      ),
      Jadwal(
        mataKuliah: 'Struktur Data',
        dosen: 'Kadek Agus, S.T., M.T.',
        hari: 'Rabu',
        jamMulai: '13.00',
        jamSelesai: '14.40',
        ruangan: 'Ruang 202',
        kelas: 'TI-A',
        semester: '2',
      ),
      Jadwal(
        mataKuliah: 'Pemrograman Mobile',
        dosen: 'Komang Adi, S.Kom., M.Kom.',
        hari: 'Kamis',
        jamMulai: '08.00',
        jamSelesai: '09.40',
        ruangan: 'Lab Mobile',
        kelas: 'TI-A',
        semester: '2',
      ),
      Jadwal(
        mataKuliah: 'Kecerdasan Buatan',
        dosen: 'Putu Eka, S.Kom., M.Cs.',
        hari: 'Jumat',
        jamMulai: '10.00',
        jamSelesai: '11.40',
        ruangan: 'Ruang 203',
        kelas: 'TI-A',
        semester: '2',
      ),
    ];
  }
}
