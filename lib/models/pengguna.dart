// ignore_for_file: unnecessary_getters_setters

class Pengguna {
  Pengguna({
    required String username,
    required String password,
    required String nama,
    required String role,
  }) : _username = username,
       _password = password,
       _nama = nama,
       _role = role;

  String _username;
  String _password;
  String _nama;
  String _role;

  String get username => _username;
  set username(String value) => _username = value;

  String get password => _password;
  set password(String value) => _password = value;

  String get nama => _nama;
  set nama(String value) => _nama = value;

  String get role => _role;
  set role(String value) => _role = value;

  String aksesMenu() {
    return 'Melihat jadwal kelas';
  }
}
