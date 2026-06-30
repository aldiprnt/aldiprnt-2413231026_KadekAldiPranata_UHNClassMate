// ignore_for_file: unnecessary_getters_setters

class Jadwal {
  Jadwal({
    int? id,
    required String mataKuliah,
    required String dosen,
    required String hari,
    required String jamMulai,
    required String jamSelesai,
    required String ruangan,
    required String kelas,
    required String semester,
  }) : _id = id,
       _mataKuliah = mataKuliah,
       _dosen = dosen,
       _hari = hari,
       _jamMulai = jamMulai,
       _jamSelesai = jamSelesai,
       _ruangan = ruangan,
       _kelas = kelas,
       _semester = semester;

  int? _id;
  String _mataKuliah;
  String _dosen;
  String _hari;
  String _jamMulai;
  String _jamSelesai;
  String _ruangan;
  String _kelas;
  String _semester;

  int? get id => _id;
  set id(int? value) => _id = value;

  String get mataKuliah => _mataKuliah;
  set mataKuliah(String value) => _mataKuliah = value;

  String get dosen => _dosen;
  set dosen(String value) => _dosen = value;

  String get hari => _hari;
  set hari(String value) => _hari = value;

  String get jamMulai => _jamMulai;
  set jamMulai(String value) => _jamMulai = value;

  String get jamSelesai => _jamSelesai;
  set jamSelesai(String value) => _jamSelesai = value;

  String get ruangan => _ruangan;
  set ruangan(String value) => _ruangan = value;

  String get kelas => _kelas;
  set kelas(String value) => _kelas = value;

  String get semester => _semester;
  set semester(String value) => _semester = value;

  String get jam => '$jamMulai - $jamSelesai';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mata_kuliah': mataKuliah,
      'dosen': dosen,
      'hari': hari,
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
      'ruangan': ruangan,
      'kelas': kelas,
      'semester': semester,
    };
  }

  factory Jadwal.fromMap(Map<String, dynamic> map) {
    return Jadwal(
      id: map['id'] as int?,
      mataKuliah: map['mata_kuliah'] as String,
      dosen: map['dosen'] as String,
      hari: map['hari'] as String,
      jamMulai: map['jam_mulai'] as String,
      jamSelesai: map['jam_selesai'] as String,
      ruangan: map['ruangan'] as String,
      kelas: map['kelas'] as String,
      semester: map['semester'] as String,
    );
  }
}
