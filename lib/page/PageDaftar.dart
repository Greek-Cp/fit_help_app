import 'dart:math';

import 'package:firebase_database/firebase_database.dart';
import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/page/PageLogin.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageDaftar extends StatefulWidget {
  static const String routeName = '/PageDaftar';

  const PageDaftar({super.key});

  @override
  State<PageDaftar> createState() => _PageDaftarState();
}

class _PageDaftarState extends State<PageDaftar> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _telpController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _sandiController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  void dispose() {
    _namaController.dispose();
    _alamatController.dispose();
    _telpController.dispose();
    _emailController.dispose();
    _sandiController.dispose();
    super.dispose();
  }

  Future<void> _registerAccount() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    if (kDemoMode) {
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (!mounted) return;
      setState(() => _loading = false);
      showAppMessage(context, 'Pendaftaran contoh berhasil. Silakan masuk.');
      Get.offNamed(PageLogin.routeName);
      return;
    }

    try {
      final dbRef = FirebaseDatabase.instance.ref().child('akun');
      final uniqueId = Random().nextInt(999999).toString();
      await dbRef.child(uniqueId).set({
        'namaLengkap': _namaController.text.trim(),
        'alamat': _alamatController.text.trim(),
        'noHandphone': _telpController.text.trim(),
        'email': _emailController.text.trim(),
        'kataSandi': _sandiController.text,
      });
      if (!mounted) return;
      setState(() => _loading = false);
      showAppMessage(context, 'Akun berhasil dibuat. Silakan masuk.');
      Get.offNamed(PageLogin.routeName);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      showAppMessage(
        context,
        'Gagal menyimpan pendaftaran. Coba lagi.',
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
                const Text('Daftar', style: AppText.display),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Buat akun untuk mulai konsultasi tumbuh kembang anak.',
                  style: AppText.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                LabeledInputField(
                  label: 'Nama Lengkap',
                  hintText: 'Contoh: Diana Putri',
                  controller: _namaController,
                  validator: (value) {
                    if ((value?.trim() ?? '').isEmpty) {
                      return 'Nama lengkap wajib diisi.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledInputField(
                  label: 'Alamat',
                  hintText: 'Contoh: Jl. Melati No. 12, Nganjuk',
                  controller: _alamatController,
                  validator: (value) {
                    if ((value?.trim() ?? '').isEmpty) {
                      return 'Alamat wajib diisi.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledInputField(
                  label: 'Nomor Telepon',
                  hintText: 'Contoh: 0812-0000-4417',
                  controller: _telpController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
                    if (digits.isEmpty) return 'Nomor telepon wajib diisi.';
                    if (digits.length < 9) {
                      return 'Nomor telepon belum lengkap.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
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
                  hintText: 'Minimal 8 karakter, huruf besar & angka',
                  controller: _sandiController,
                  validator: (value) {
                    final v = value ?? '';
                    if (v.isEmpty) return 'Kata sandi wajib diisi.';
                    if (v.length < 8) {
                      return 'Kata sandi minimal 8 karakter.';
                    }
                    if (!RegExp(r'^(?=.*?[A-Z])(?=.*?[0-9]).{8,}$')
                        .hasMatch(v)) {
                      return 'Gunakan minimal satu huruf besar dan satu angka.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                ElevatedButton(
                  onPressed: _loading ? null : _registerAccount,
                  child: _loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Daftar'),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sudah punya akun?',
                      style: AppText.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.offNamed(PageLogin.routeName),
                      child: const Text('Masuk'),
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
