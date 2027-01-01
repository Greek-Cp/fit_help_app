import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/BaseNav.dart';
import 'package:fit_help_app/page/PageCariDokterAnak.dart';
import 'package:fit_help_app/page/nav/PageInformasiGiziBurk.dart';
import 'package:fit_help_app/page/nav/PageInformasiStunting.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageHasilKuis extends StatelessWidget {
  static const String routeName = '/PageHasilKuis';

  const PageHasilKuis({super.key});

  @override
  Widget build(BuildContext context) {
    final DoctorController doctorController = Get.find<DoctorController>();
    final result = doctorController.lastQuizResult.value ??
        const QuizResult(type: QuizType.stunting, scoreYa: 2, totalSoal: 4);

    final needsConsult = result.perluKonsultasi;
    final bannerBg =
        needsConsult ? AppColors.accentYellowSoft : AppColors.primarySoft;
    final bannerBorder =
        needsConsult ? AppColors.accentYellowBorder : AppColors.primaryBorder;
    final bannerInk =
        needsConsult ? AppColors.accentYellowInk : AppColors.primaryDark;
    final bannerIcon =
        needsConsult ? Icons.info_outline : Icons.check_circle_outline;
    final topikLabel = result.type == QuizType.stunting
        ? 'Skrining Awal Stunting'
        : 'Skrining Awal Gizi Buruk';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            FitHelpPageHeader(
              title: 'Hasil Identifikasi',
              subtitle: topikLabel,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: bannerBg,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: bannerBorder, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(bannerIcon, color: bannerInk, size: 24),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              'Ringkasan skrining',
                              style: AppText.label.copyWith(color: bannerInk),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          result.judulStatus,
                          style: AppText.title.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${result.scoreYa} dari ${result.totalSoal} jawaban mengindikasikan tanda yang perlu diperhatikan.',
                          style: AppText.caption.copyWith(color: bannerInk),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          result.ringkasan,
                          style: AppText.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Penegasan bukan diagnosis.
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.health_and_safety_outlined,
                          color: AppColors.primary,
                          size: 22,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Bukan diagnosis medis',
                                style: AppText.bodyStrong,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Hasil ini hanya gambaran awal berdasarkan jawaban Anda dan tidak menggantikan pengukuran langsung atau diagnosis dokter anak.',
                                style: AppText.body.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  const Text(
                    'Langkah yang disarankan',
                    style: AppText.sectionTitle,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Column(
                      children: List.generate(
                        result.saranLangkah.length,
                        (index) {
                          final step = result.saranLangkah[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index == result.saranLangkah.length - 1
                                  ? 0
                                  : AppSpacing.sm,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  alignment: Alignment.center,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primarySoft,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    '${index + 1}',
                                    style: AppText.micro.copyWith(
                                      color: AppColors.primaryDark,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(step, style: AppText.body),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  ElevatedButton(
                    onPressed: () => Get.toNamed(PageCariDokter.routeName),
                    child: const Text('Konsultasi dengan Dokter'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton(
                    onPressed: () => Get.toNamed(
                      result.type == QuizType.stunting
                          ? PageInformasiStunting.routeName
                          : PageInformasiGiziBuruk.routeName,
                    ),
                    child: Text(
                      result.type == QuizType.stunting
                          ? 'Baca Informasi Stunting'
                          : 'Baca Informasi Gizi Buruk',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  TextButton(
                    onPressed: () => Get.offAllNamed(BaseNav.routeName),
                    child: const Text('Kembali ke Beranda'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
