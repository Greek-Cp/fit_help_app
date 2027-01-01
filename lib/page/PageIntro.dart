import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/page/BaseNav.dart';
import 'package:fit_help_app/page/PageDaftar.dart';
import 'package:fit_help_app/page/PageLogin.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:fit_help_app/util/SharedPrefencesHelper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageIntro extends StatefulWidget {
  static const String routeName = '/PageIntro';

  const PageIntro({super.key});

  @override
  State<PageIntro> createState() => _PageIntroState();
}

class _PageIntroState extends State<PageIntro> {
  final AkunController _akunController = Get.find<AkunController>();

  @override
  void initState() {
    super.initState();
    if (!kDemoMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _checkLoginStatus());
    }
  }

  Future<void> _checkLoginStatus() async {
    final isLoggedIn = await SharedPreferencesHelper.isLoggedIn();
    if (!mounted || !isLoggedIn) return;
    await _akunController.loadAkun();
    if (!mounted) return;
    Get.offAllNamed(BaseNav.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroImage =
        kDemoMode ? 'assets/contoh/intro.jpg' : 'assets/gambar_halaman_awal.png';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final targetHeroHeight = (screenHeight * 0.56).clamp(320.0, 520.0);

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Foto mengisi ~60% atas dengan SafeArea atas terjaga.
                    Container(
                      color: AppColors.primarySoft,
                      padding: EdgeInsets.only(top: topPad),
                      child: SizedBox(
                        height: (targetHeroHeight - topPad).clamp(260.0, 480.0),
                        width: double.infinity,
                        child: Image.asset(
                          heroImage,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(
                              Icons.child_care_outlined,
                              size: 64,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Bagian bawah bersih tanpa kotak menempel.
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.xl,
                          AppSpacing.xl,
                          AppSpacing.xl,
                          AppSpacing.lg + bottomPad,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.medical_services_outlined,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Text(
                                      'FitHelp',
                                      style: AppText.subtitle.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: AppColors.accentYellow,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Klinik Anak',
                                      style: AppText.micro.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.md),
                                const Text(
                                  'Tanya jawab stunting dan gizi anak',
                                  style: AppText.display,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                const Text(
                                  'Konsultasi tenang dengan dokter anak dan pantau tumbuh kembang si kecil dari rumah.',
                                  style: AppText.bodyLarge,
                                ),
                              ],
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: AppSpacing.xl),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ElevatedButton(
                                    onPressed: () =>
                                        Get.toNamed(PageLogin.routeName),
                                    child: const Text('Masuk'),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  OutlinedButton(
                                    onPressed: () =>
                                        Get.toNamed(PageDaftar.routeName),
                                    child: const Text('Daftar'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
