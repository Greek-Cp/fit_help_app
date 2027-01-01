import 'package:firebase_database/firebase_database.dart';
import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageGantiSandi extends StatefulWidget {
  static const String routeName = '/PageGantiSandi';

  const PageGantiSandi({super.key});

  @override
  State<PageGantiSandi> createState() => _PageGantiSandiState();
}

class _PageGantiSandiState extends State<PageGantiSandi> {
  final AkunController _akunController = Get.find<AkunController>();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _sandiLamaController = TextEditingController();
  final TextEditingController _sandiBaruController = TextEditingController();
  final TextEditingController _konfirmasiController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _sandiLamaController.dispose();
    _sandiBaruController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  Future<void> _submitChangePassword() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final user = _akunController.akun.value;
    final sandiBaru = _sandiBaruController.text;

    if (!kDemoMode &&
        user.kataSandi.isNotEmpty &&
        _sandiLamaController.text != user.kataSandi) {
      setState(() => _saving = false);
      showAppMessage(context, 'Kata sandi lama tidak sesuai.', isError: true);
      return;
    }

    if (!kDemoMode && _akunController.firebaseKey != null) {
      try {
        await FirebaseDatabase.instance
            .ref()
            .child('akun')
            .child(_akunController.firebaseKey!)
            .update({'kataSandi': sandiBaru});
      } catch (_) {
        if (!mounted) return;
        setState(() => _saving = false);
        showAppMessage(
          context,
          'Gagal memperbarui kata sandi di server.',
          isError: true,
        );
        return;
      }
    }

    if (!kDemoMode) {
      await _akunController.saveAkun(
        user.namaLengkap,
        user.noHandphone,
        user.email,
        sandiBaru,
        user.alamat,
      );
    }

    if (!mounted) return;
    setState(() => _saving = false);
    _sandiLamaController.clear();
    _sandiBaruController.clear();
    _konfirmasiController.clear();
    showAppMessage(context, 'Kata sandi berhasil diperbarui.');
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const FitHelpPageHeader(
              title: 'Ganti Sandi',
              subtitle: 'Gunakan kombinasi minimal 8 karakter',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Untuk menjaga keamanan akun, gunakan kata sandi dengan minimal 8 karakter yang memuat huruf besar dan angka.',
                        style: AppText.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      LabeledPasswordField(
                        label: 'Sandi Lama',
                        hintText: 'Masukkan sandi lama',
                        controller: _sandiLamaController,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if ((value ?? '').isEmpty) {
                            return 'Sandi lama wajib diisi.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),
                      LabeledPasswordField(
                        label: 'Sandi Baru',
                        hintText: 'Minimal 8 karakter, huruf besar & angka',
                        controller: _sandiBaruController,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          final v = value ?? '';
                          if (v.isEmpty) return 'Sandi baru wajib diisi.';
                          if (v.length < 8) {
                            return 'Sandi baru minimal 8 karakter.';
                          }
                          if (!RegExp(r'^(?=.*?[A-Z])(?=.*?[0-9]).{8,}$')
                              .hasMatch(v)) {
                            return 'Gunakan minimal satu huruf besar dan satu angka.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),
                      LabeledPasswordField(
                        label: 'Konfirmasi Sandi Baru',
                        hintText: 'Ulangi sandi baru',
                        controller: _konfirmasiController,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if ((value ?? '').isEmpty) {
                            return 'Konfirmasi sandi wajib diisi.';
                          }
                          if (value != _sandiBaruController.text) {
                            return 'Konfirmasi sandi tidak cocok.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ElevatedButton(
                        onPressed: _saving ? null : _submitChangePassword,
                        child: _saving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Simpan Sandi Baru'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
