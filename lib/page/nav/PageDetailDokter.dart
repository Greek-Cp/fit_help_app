import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/PageCariDokterAnak.dart';
import 'package:fit_help_app/page/nav/PageChat.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageDetailDokter extends StatefulWidget {
  static const String routeName = '/PageDetailDokter';

  const PageDetailDokter({super.key});

  @override
  State<PageDetailDokter> createState() => _PageDetailDokterState();
}

class _PageDetailDokterState extends State<PageDetailDokter> {
  final DoctorController _doctorController = Get.find<DoctorController>();

  static const List<DoctorReview> _fallbackReviews = [
    DoctorReview(
      nama: 'Siti Rahayu',
      tanggal: '9 Jan 2027',
      rating: 5,
      komentar:
          'Penjelasannya tenang, jelas, dan mudah diterapkan di rumah bersama keluarga.',
    ),
    DoctorReview(
      nama: 'Rendra Saputra',
      tanggal: '4 Jan 2027',
      rating: 5,
      komentar:
          'Sangat sabar menjawab pertanyaan soal tumbuh kembang dan jadwal makan anak.',
    ),
  ];

  String _formatThousands(int value) {
    final s = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final posFromEnd = s.length - i;
      buffer.write(s[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileDoctor doctor = _doctorController.getProfileDoctor();
    final isOnline = doctor.statusOnline == true;
    final reviews = doctor.ulasan.isNotEmpty ? doctor.ulasan : _fallbackReviews;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FitHelpPageHeader(
              title: 'Profil Dokter',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  0,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                children: [
                  // Foto besar 1:1 rapi dengan proporsi asli (cover).
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    child: Container(
                      color: AppColors.primarySoft,
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: Image.asset(
                          doctor.gambarDokter ?? '',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(
                              Icons.person_outline,
                              size: 64,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Identitas & status dokter.
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OnlineStatusIndicator(isOnline: isOnline),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    doctor.namaDokter ?? '',
                    style: AppText.title,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    doctor.jobDokter ?? 'Dokter Spesialis Anak',
                    style: AppText.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          doctor.rumahSakit,
                          style: AppText.caption,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_outlined,
                        size: 16,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          doctor.jadwal,
                          style: AppText.caption,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Kotak statistik tunggal tanpa kartu di dalam kartu.
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                      horizontal: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                            child: _StatColumn(
                              value: '${_formatThousands(doctor.jumlahPasien)}+',
                              label: 'Pasien',
                            ),
                          ),
                          const VerticalDivider(
                            width: 1,
                            thickness: 1,
                            color: AppColors.border,
                          ),
                          Expanded(
                            child: _StatColumn(
                              value: '${doctor.tahunPengalaman} thn',
                              label: 'Pengalaman',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Deskripsi dokter (angka pengalaman sama persis dengan kotak statistik).
                  const Text('Deskripsi', style: AppText.sectionTitle),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    doctor.fullDeskripsi,
                    style: AppText.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Ulasan pasien.
                  Text(
                    'Ulasan Pasien (${reviews.length})',
                    style: AppText.sectionTitle,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...reviews.map(
                    (review) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _ReviewItem(review: review),
                    ),
                  ),
                ],
              ),
            ),

            // Tombol konsultasi menempel rapi di bawah.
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
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _doctorController.setDoctor(doctor);
                            Get.toNamed(PageChat.routeName);
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Konsultasi Online',
                              maxLines: 1,
                              style: AppText.buttonCompact,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              showDirectConsultSheet(context, doctor),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Konsultasi Langsung',
                              maxLines: 1,
                              style: AppText.buttonCompact.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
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

class _StatColumn extends StatelessWidget {
  final String value;
  final String label;

  const _StatColumn({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppText.subtitle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppText.micro,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  final DoctorReview review;

  const _ReviewItem({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              InitialsAvatar(name: review.nama, size: 36),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.nama,
                      style: AppText.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(review.tanggal, style: AppText.micro),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star,
                    size: 16,
                    color: AppColors.accentYellow,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    review.rating.toString(),
                    style: AppText.caption.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            review.komentar,
            style: AppText.body.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
