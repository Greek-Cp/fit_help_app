import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/model/ModelAkun.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AkunController extends GetxController {
  var akun = ModelAkun(
    namaLengkap: '',
    noHandphone: '',
    email: '',
    kataSandi: '',
    alamat: '',
  ).obs;

  /// Key node akun di Firebase Realtime Database (mode biasa).
  String? firebaseKey;

  String? statusAnak = '';

  String get namaDepan {
    final full = akun.value.namaLengkap.trim();
    if (full.isEmpty) {
      return kDemoMode ? 'Diana' : 'Bunda';
    }
    return full.split(RegExp(r'\s+')).first;
  }

  void loadDemoAkun() {
    akun.value = DemoData.user;
  }

  Future<void> saveAkun(
    String namaLengkap,
    String noHandphone,
    String email,
    String kataSandi,
    String alamat, {
    String? dbKey,
  }) async {
    if (dbKey != null) {
      firebaseKey = dbKey;
    }

    akun.value = ModelAkun(
      namaLengkap: namaLengkap,
      noHandphone: noHandphone,
      email: email,
      kataSandi: kataSandi,
      alamat: alamat,
    );

    if (kDemoMode) return;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('namaLengkap', namaLengkap);
    await prefs.setString('noHandphone', noHandphone);
    await prefs.setString('email', email);
    await prefs.setString('kataSandi', kataSandi);
    await prefs.setString('alamat', alamat);
    if (dbKey != null) {
      await prefs.setString('firebaseKey', dbKey);
    }
  }

  Future<void> loadAkun() async {
    if (kDemoMode) {
      loadDemoAkun();
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? namaLengkap = prefs.getString('namaLengkap');
    final String? noHandphone = prefs.getString('noHandphone');
    final String? email = prefs.getString('email');
    final String? kataSandi = prefs.getString('kataSandi');
    final String? alamat = prefs.getString('alamat');
    firebaseKey = prefs.getString('firebaseKey');

    akun.value = ModelAkun(
      namaLengkap: namaLengkap ?? '',
      noHandphone: noHandphone ?? '',
      email: email ?? '',
      kataSandi: kataSandi ?? '',
      alamat: alamat ?? '',
    );
  }

  Future<void> clearAkun() async {
    firebaseKey = null;
    akun.value = ModelAkun(
      namaLengkap: '',
      noHandphone: '',
      email: '',
      kataSandi: '',
      alamat: '',
    );
    if (kDemoMode) return;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
