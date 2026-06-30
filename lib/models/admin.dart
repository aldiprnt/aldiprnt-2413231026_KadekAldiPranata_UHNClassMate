import 'pengguna.dart';

class Admin extends Pengguna {
  Admin({required super.username, required super.password, required super.nama})
    : super(role: 'Admin');

  @override
  String aksesMenu() {
    return 'Mengelola jadwal kelas';
  }
}
