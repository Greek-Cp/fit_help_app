import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/PageCariDokterAnak.dart';
import 'package:fit_help_app/page/nav/PageDetailDokter.dart';
import 'package:fit_help_app/page/nav/PageIdentifikasiAnak.dart';
import 'package:fit_help_app/page/nav/PageIdentifikasiAnakGiziBuruk.dart';
import 'package:fit_help_app/page/nav/PageInformasiGiziBurk.dart';
import 'package:fit_help_app/page/nav/PageInformasiStunting.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Lembar bawah pilihan skrining (pengganti AlertDialog lama).
Future<void> showIdentifikasiSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface,
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Identifikasi Kondisi Anak',
                style: AppText.sectionTitle,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                'Pilih topik pemeriksaan awal. Hasil kuis ini membantu mengenali tanda umum dan bukan diagnosis medis.',
                style: AppText.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _SheetOptionTile(
                icon: Icons.straighten_outlined,
                iconBg: AppColors.primarySoft,
                iconColor: AppColors.primary,
                title: 'Identifikasi Stunting',
                subtitle: '4 pertanyaan tentang tinggi badan & pertumbuhan',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Get.toNamed(PageIdentifikasAnakStunting.routeName);
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              _SheetOptionTile(
                icon: Icons.monitor_weight_outlined,
                iconBg: AppColors.accentYellowSoft,
                iconColor: AppColors.accentYellowInk,
                title: 'Identifikasi Gizi Buruk',
                subtitle: '8 pertanyaan tentang tanda fisik & status gizi',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Get.toNamed(PageIdentifikasiAnakGiziBuruk.routeName);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                style: OutlinedButton.styleFrom(
                  side:
                      const BorderSide(color: AppColors.borderStrong, width: 1),
                  foregroundColor: AppColors.textPrimary,
                ),
                child: const Text('Tutup'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _SheetOptionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SheetOptionTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.bodyStrong),
                    const SizedBox(height: 2),
                    Text(subtitle, style: AppText.micro),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_outlined,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PageBeranda extends StatefulWidget {
  static const String routeName = '/PageBeranda';

  final VoidCallback? onOpenAccountTab;

  const PageBeranda({super.key, this.onOpenAccountTab});

  @override
  State<PageBeranda> createState() => _PageBerandaState();
}

class _PageBerandaState extends State<PageBeranda> {
  final AkunController _akunController = Get.find<AkunController>();
  final DoctorController _doctorController = Get.find<DoctorController>();

  Future<void> _openArticle(ArtikelInformasi artikel) async {
    final uri = Uri.tryParse(artikel.urlArtikel);
    if (uri == null) return;
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      showAppMessage(context, 'Tautan artikel tidak dapat dibuka.',
          isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onlineDoctors = AppContent.onlineDoctors;
    final featuredArticles = AppContent.featuredArticles;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xxl,
          ),
          children: [
            // Sapaan dinamis sesuai akun yang masuk.
            Obx(() {
              final nama = _akunController.namaDepan;
              final fullName = _akunController.akun.value.namaLengkap;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          kDemoMode
                              ? 'Selasa, 12 Januari 2027'
                              : 'FitHelp • Klinik Anak',
                          style: AppText.micro,
                        ),
                        const SizedBox(height: 2),
                        Text('Halo, $nama', style: AppText.title),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: widget.onOpenAccountTab,
                    child: InitialsAvatar(
                      name: fullName.isEmpty ? nama : fullName,
                      size: 44,
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: AppSpacing.md),

            // Kolom Cari Dokter.
            Material(
              color: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                side: const BorderSide(color: AppColors.border, width: 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Get.toNamed(PageCariDokter.routeName),
                child: const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search_outlined,
                        color: AppColors.primary,
                        size: 22,
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          'Cari dokter anak atau spesialis...',
                          style: TextStyle(
                            fontFamily: AppText.fontFamily,
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Panel ringkas tentang mencegah stunting.
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.primaryBorder, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accentYellow,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Pencegahan dini',
                            style: AppText.micro.copyWith(
                              color: AppColors.accentYellowInk,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Cegah stunting sejak 1.000 hari pertama',
                          style: AppText.bodyStrong.copyWith(
                            color: AppColors.primaryDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pantau berat dan tinggi badan di posyandu serta penuhi protein hewani setiap hari.',
                          style: AppText.caption.copyWith(
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: AppColors.primaryBorder,
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.child_care_outlined,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Satu bagian Layanan (dua judul kembar sebelumnya dibuang).
            const SectionHeader(title: 'Layanan'),
            const SizedBox(height: AppSpacing.sm),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _ServiceTile(
                      icon: Icons.chat_outlined,
                      iconBg: AppColors.primarySoft,
                      iconColor: AppColors.primary,
                      label: 'Konsultasi',
                      caption: 'Tanya dokter anak',
                      onTap: () => Get.toNamed(PageCariDokter.routeName),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _ServiceTile(
                      icon: Icons.fact_check_outlined,
                      iconBg: AppColors.accentYellowSoft,
                      iconColor: AppColors.accentYellowInk,
                      label: 'Identifikasi Kesehatan Anak',
                      caption: 'Skrining awal',
                      onTap: () => showIdentifikasiSheet(context),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _ServiceTile(
                      icon: Icons.restaurant_outlined,
                      iconBg: AppColors.primarySoft,
                      iconColor: AppColors.primary,
                      label: 'Informasi Gizi Buruk',
                      caption: 'Tanda & pencegahan',
                      onTap: () =>
                          Get.toNamed(PageInformasiGiziBuruk.routeName),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _ServiceTile(
                      icon: Icons.menu_book_outlined,
                      iconBg: AppColors.primarySoft,
                      iconColor: AppColors.primary,
                      label: 'Informasi Stunting',
                      caption: 'Panduan orang tua',
                      onTap: () => Get.toNamed(PageInformasiStunting.routeName),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Cuplikan dokter yang sedang online.
            SectionHeader(
              title: 'Dokter yang sedang online',
              actionLabel: 'Lihat semua',
              onAction: () => Get.toNamed(PageCariDokter.routeName),
            ),
            const SizedBox(height: AppSpacing.xs),
            SizedBox(
              height: 232,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: onlineDoctors.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final doctor = onlineDoctors[index];
                  return _DoctorPreviewCard(
                    doctor: doctor,
                    onTap: () {
                      _doctorController.setDoctor(doctor);
                      Get.toNamed(PageDetailDokter.routeName);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Cuplikan artikel.
            SectionHeader(
              title: 'Bacaan pilihan',
              actionLabel: 'Semua artikel',
              onAction: () => Get.toNamed(PageInformasiStunting.routeName),
            ),
            const SizedBox(height: AppSpacing.xs),
            ...featuredArticles.map(
              (artikel) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _HomeArticleRow(
                  artikel: artikel,
                  onTap: () => _openArticle(artikel),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String caption;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.caption,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 120),
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppText.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    caption,
                    style: AppText.micro,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoctorPreviewCard extends StatelessWidget {
  final ProfileDoctor doctor;
  final VoidCallback onTap;

  const _DoctorPreviewCard({
    required this.doctor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 152,
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Image.asset(
                          doctor.gambarDokter ?? '',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) => Container(
                            color: AppColors.primarySoft,
                            child: const Icon(
                              Icons.person_outline,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  doctor.namaDokter ?? '',
                  style: AppText.caption.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  doctor.jobDokter ?? '',
                  style: AppText.micro,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.online,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Online',
                      style: AppText.micro.copyWith(
                        color: AppColors.online,
                        fontWeight: FontWeight.w600,
                      ),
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

class _HomeArticleRow extends StatelessWidget {
  final ArtikelInformasi artikel;
  final VoidCallback onTap;

  const _HomeArticleRow({
    required this.artikel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: SizedBox(
                  width: 96,
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(
                      artikel.gambarArtikel,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.surfaceSubtle,
                        child: const Icon(
                          Icons.article_outlined,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      artikel.namaArtikel,
                      style: AppText.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${artikel.kategori} • ${artikel.sumberArtikel}',
                      style: AppText.micro,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
