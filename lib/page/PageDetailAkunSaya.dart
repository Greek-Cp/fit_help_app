import 'package:firebase_database/firebase_database.dart';
import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/page/PageGantiSandi.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageDetailAkunSaya extends StatefulWidget {
  static const String routeName = '/PageDetailAkunSaya';

  const PageDetailAkunSaya({super.key});

  @override
  State<PageDetailAkunSaya> createState() => _PageDetailAkunSayaState();
}

class _PageDetailAkunSayaState extends State<PageDetailAkunSaya> {
  final AkunController _akunController = Get.find<AkunController>();
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _namaController;
  late final TextEditingController _telpController;
  late final TextEditingController _emailController;
  late final TextEditingController _alamatController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = _akunController.akun.value;
    _namaController = TextEditingController(text: user.namaLengkap);
    _telpController = TextEditingController(text: user.noHandphone);
    _emailController = TextEditingController(text: user.email);
    _alamatController = TextEditingController(text: user.alamat);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _telpController.dispose();
    _emailController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final nama = _namaController.text.trim();
    final telp = _telpController.text.trim();
    final email = _emailController.text.trim();
    final alamat = _alamatController.text.trim();
    final currentSandi = _akunController.akun.value.kataSandi;

    if (!kDemoMode && _akunController.firebaseKey != null) {
      try {
        await FirebaseDatabase.instance
            .ref()
            .child('akun')
            .child(_akunController.firebaseKey!)
            .update({
          'namaLengkap': nama,
          'noHandphone': telp,
          'email': email,
          'alamat': alamat,
        });
      } catch (_) {
        if (!mounted) return;
        setState(() => _saving = false);
        showAppMessage(
          context,
          'Gagal memperbarui profil di server.',
          isError: true,
        );
        return;
      }
    }

    await _akunController.saveAkun(nama, telp, email, currentSandi, alamat);
    if (!mounted) return;
    setState(() => _saving = false);
    showAppMessage(context, 'Perubahan akun berhasil disimpan.');
  }

  @override
  Widget build(BuildContext context) {
    final user = _akunController.akun.value;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const FitHelpPageHeader(
              title: 'Detail Akun',
              subtitle: 'Perbarui informasi kontak Anda',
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
                      Center(
                        child: InitialsAvatar(
                          name: user.namaLengkap,
                          size: 76,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      LabeledInputField(
                        label: 'Nama Lengkap',
                        hintText: 'Masukkan nama lengkap',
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
                        label: 'Nomor Telepon',
                        hintText: 'Contoh: 0812-0000-4417',
                        controller: _telpController,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if ((value?.trim() ?? '').isEmpty) {
                            return 'Nomor telepon wajib diisi.';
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
                      LabeledInputField(
                        label: 'Alamat',
                        hintText: 'Masukkan alamat tempat tinggal',
                        controller: _alamatController,
                        maxLines: 2,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if ((value?.trim() ?? '').isEmpty) {
                            return 'Alamat wajib diisi.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ElevatedButton(
                        onPressed: _saving ? null : _saveChanges,
                        child: _saving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Simpan Perubahan'),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      OutlinedButton(
                        onPressed: () => Get.toNamed(PageGantiSandi.routeName),
                        child: const Text('Ganti Sandi'),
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
