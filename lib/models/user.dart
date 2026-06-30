import 'pengguna.dart';

class User extends Pengguna {
  User({required super.username, required super.password, required super.nama})
    : super(role: 'User');

  @override
  String aksesMenu() {
    return 'Melihat jadwal kelas';
  }
}
