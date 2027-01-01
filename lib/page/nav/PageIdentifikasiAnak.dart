import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/nav/PageHasilKuis.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Komponen kuis bersama untuk skrining Stunting dan Gizi Buruk.
class QuizScaffold extends StatefulWidget {
  final QuizType quizType;
  final String title;
  final String subtitle;
  final List<SoalData> questions;

  const QuizScaffold({
    super.key,
    required this.quizType,
    required this.title,
    required this.subtitle,
    required this.questions,
  });

  @override
  State<QuizScaffold> createState() => _QuizScaffoldState();
}

class _QuizScaffoldState extends State<QuizScaffold> {
  final DoctorController _doctorController = Get.find<DoctorController>();
  late final List<SoalData> _soal;

  @override
  void initState() {
    super.initState();
    _soal = widget.questions;
    // Pada mode contoh, isi 2 jawaban awal agar tampilan kemajuan langsung terlihat.
    if (kDemoMode && _soal.length >= 3) {
      _soal[0].jawabanUser = _soal[0].listJawaban[0];
      _soal[1].jawabanUser = _soal[1].listJawaban[1];
    }
  }

  int get _answeredCount =>
      _soal.where((item) => (item.jawabanUser ?? '').isNotEmpty).length;

  int get _currentStep {
    final next = _answeredCount + 1;
    return next > _soal.length ? _soal.length : next;
  }

  void _submitQuiz() {
    if (_answeredCount < _soal.length) {
      showAppMessage(
        context,
        'Mohon jawab semua pertanyaan ($_answeredCount dari ${_soal.length} terjawab).',
        isError: true,
      );
      return;
    }

    int scoreYa = 0;
    for (final item in _soal) {
      if (item.jawabanUser == item.listJawaban.first) {
        scoreYa += 1;
      }
    }

    final result = QuizResult(
      type: widget.quizType,
      scoreYa: scoreYa,
      totalSoal: _soal.length,
    );
    _doctorController.setQuizResult(result);
    Get.toNamed(PageHasilKuis.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final total = _soal.length;
    final answered = _answeredCount;
    final progress = total == 0 ? 0.0 : answered / total;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FitHelpPageHeader(
              title: widget.title,
              subtitle: widget.subtitle,
            ),
            // Indikator kemajuan jelas: "3 dari N".
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        answered == total
                            ? 'Semua pertanyaan terjawab'
                            : 'Pertanyaan $_currentStep dari $total',
                        style: AppText.label.copyWith(color: AppColors.primary),
                      ),
                      Text(
                        '$answered/$total selesai',
                        style: AppText.micro,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: AppColors.border,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                itemCount: _soal.length + 1,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.md),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: AppColors.accentYellowSoft,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: AppColors.accentYellowBorder,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 18,
                            color: AppColors.accentYellowInk,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Text(
                              'Kuis ini hanya skrining awal untuk membantu orang tua mengenali tanda umum, bukan diagnosis medis.',
                              style: AppText.caption.copyWith(
                                color: AppColors.accentYellowInk,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final soalIndex = index - 1;
                  final soal = _soal[soalIndex];
                  final isCurrent = soalIndex == _answeredCount;

                  return Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(
                        color: isCurrent
                            ? AppColors.primaryBorder
                            : AppColors.border,
                        width: isCurrent ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pertanyaan ${soalIndex + 1} dari $total',
                          style: AppText.micro.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(soal.teksSoal, style: AppText.bodyStrong),
                        const SizedBox(height: AppSpacing.sm),
                        ...soal.listJawaban.map((opsi) {
                          final selected = soal.jawabanUser == opsi;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Material(
                              color: selected
                                  ? AppColors.primarySoft
                                  : AppColors.background,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppRadius.md),
                                side: BorderSide(
                                  color: selected
                                      ? AppColors.primary
                                      : AppColors.border,
                                  width: selected ? 1.5 : 1,
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () =>
                                    setState(() => soal.jawabanUser = opsi),
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: AppSpacing.touchTarget,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.sm,
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          selected
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_unchecked,
                                          size: 20,
                                          color: selected
                                              ? AppColors.primary
                                              : AppColors.textMuted,
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Expanded(
                                          child: Text(
                                            opsi,
                                            style: AppText.body.copyWith(
                                              color: selected
                                                  ? AppColors.primaryDark
                                                  : AppColors.textPrimary,
                                              fontWeight: selected
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitQuiz,
                      child: Text(
                        'Lihat hasil',
                      ),
                    ),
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

class PageIdentifikasAnakStunting extends StatelessWidget {
  static const String routeName = '/PageIdentifikasAnakStunting';

  const PageIdentifikasAnakStunting({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScaffold(
      quizType: QuizType.stunting,
      title: 'Identifikasi Stunting',
      subtitle: 'Skrining awal pertumbuhan tinggi dan berat badan',
      questions: AppContent.buildSoalStunting(),
    );
  }
}
