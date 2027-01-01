import 'package:firebase_database/firebase_database.dart';
import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/page/BaseNav.dart';
import 'package:fit_help_app/page/PageDaftar.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:fit_help_app/util/SharedPrefencesHelper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageLogin extends StatefulWidget {
  static const String routeName = '/PageLogin';

  const PageLogin({super.key});

  @override
  State<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends State<PageLogin> {
  final AkunController _akunController = Get.find<AkunController>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _kataSandiController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _kataSandiController.dispose();
    super.dispose();
  }

  Future<void> _loginAccount() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);
    final email = _emailController.text.trim();
    final kataSandi = _kataSandiController.text;

    if (kDemoMode) {
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (!mounted) return;
      final demoUser = DemoData.user;
      await _akunController.saveAkun(
        demoUser.namaLengkap,
        demoUser.noHandphone,
        email.isNotEmpty ? email : demoUser.email,
        '',
        demoUser.alamat,
      );
      if (!mounted) return;
      setState(() => _loading = false);
      showAppMessage(context, 'Berhasil masuk ke mode contoh.');
      Get.offAllNamed(BaseNav.routeName);
      return;
    }

    try {
      final dbRef = FirebaseDatabase.instance.ref().child('akun');
      final snapshot = await dbRef.get();
      final raw = snapshot.value;
      if (raw is! Map) {
        if (!mounted) return;
        setState(() => _loading = false);
        showAppMessage(context, 'Belum ada data akun terdaftar.',
            isError: true);
        return;
      }

      bool found = false;
      for (final entry in raw.entries) {
        final akunData = entry.value;
        if (akunData is Map &&
            akunData['email'] == email &&
            akunData['kataSandi'] == kataSandi) {
          found = true;
          await SharedPreferencesHelper.setLoggedIn(true);
          await _akunController.saveAkun(
            akunData['namaLengkap']?.toString() ?? '',
            akunData['noHandphone']?.toString() ?? '',
            akunData['email']?.toString() ?? '',
            akunData['kataSandi']?.toString() ?? '',
            akunData['alamat']?.toString() ?? '',
            dbKey: entry.key.toString(),
          );
          break;
        }
      }

      if (!mounted) return;
      setState(() => _loading = false);

      if (found) {
        showAppMessage(context, 'Berhasil masuk.');
        Get.offAllNamed(BaseNav.routeName);
      } else {
        showAppMessage(
          context,
          'Email atau kata sandi tidak sesuai. Silakan periksa kembali.',
          isError: true,
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      showAppMessage(
        context,
        'Gagal menghubungi server. Coba lagi beberapa saat.',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.xs,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppBackButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                const Text('Masuk', style: AppText.display),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Masuk untuk berkonsultasi dengan dokter anak dan melihat riwayat pesan.',
                  style: AppText.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                LabeledInputField(
                  label: 'Email',
                  hintText: 'Contoh: diana@contoh.id',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final v = value?.trim() ?? '';
                    if (v.isEmpty) return 'Email wajib diisi.';
                    if (!RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$')
                        .hasMatch(v)) {
                      return 'Format email belum sesuai.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledPasswordField(
                  label: 'Kata Sandi',
                  hintText: 'Masukkan kata sandi',
                  controller: _kataSandiController,
                  validator: (value) {
                    final v = value ?? '';
                    if (v.isEmpty) return 'Kata sandi wajib diisi.';
                    if (v.length < 8) {
                      return 'Kata sandi minimal 8 karakter.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                ElevatedButton(
                  onPressed: _loading ? null : _loginAccount,
                  child: _loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Masuk'),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Belum punya akun?',
                      style: AppText.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.offNamed(PageDaftar.routeName),
                      child: const Text('Daftar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
