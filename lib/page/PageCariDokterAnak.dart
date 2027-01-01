import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/nav/PageChat.dart';
import 'package:fit_help_app/page/nav/PageDetailDokter.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Lembar bawah konfirmasi janji konsultasi langsung (dipakai bersama oleh
/// halaman daftar dokter dan detail dokter).
Future<void> showDirectConsultSheet(
  BuildContext context,
  ProfileDoctor doctor,
) {
  return showModalBottomSheet<void>(
    context: context,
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
                'Konsultasi Langsung',
                style: AppText.sectionTitle,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Datang ke lokasi praktik untuk pemeriksaan tinggi, berat badan, dan konsultasi langsung bersama dokter.',
                style: AppText.body.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.namaDokter ?? '',
                      style: AppText.bodyStrong,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.textSecondary,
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
                          color: AppColors.textSecondary,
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
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  showAppMessage(
                    context,
                    'Permintaan jadwal dengan ${doctor.namaDokter} dicatat.',
                  );
                },
                child: const Text('Ajukan Jadwal Kunjungan'),
              ),
              const SizedBox(height: AppSpacing.xs),
              TextButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Tutup'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class PageCariDokter extends StatefulWidget {
  static const String routeName = '/PageCariDokter';

  const PageCariDokter({super.key});

  @override
  State<PageCariDokter> createState() => _PageCariDokterState();
}

class _PageCariDokterState extends State<PageCariDokter> {
  final DoctorController _doctorController = Get.find<DoctorController>();
  final TextEditingController _searchController = TextEditingController();
  bool _onlyOnline = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProfileDoctor> get _filteredDoctors {
    final query = _searchController.text.trim().toLowerCase();
    return AppContent.doctors.where((doctor) {
      if (_onlyOnline && doctor.statusOnline != true) return false;
      if (query.isEmpty) return true;
      final name = (doctor.namaDokter ?? '').toLowerCase();
      final job = (doctor.jobDokter ?? '').toLowerCase();
      final hospital = doctor.rumahSakit.toLowerCase();
      return name.contains(query) ||
          job.contains(query) ||
          hospital.contains(query);
    }).toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredDoctors;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const FitHelpPageHeader(
              title: 'Cari Dokter Anak',
              subtitle: 'Pilih dokter untuk konsultasi online atau langsung',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: AppText.bodyLarge,
                decoration: InputDecoration(
                  hintText: 'Cari nama dokter atau klinik...',
                  prefixIcon: const Icon(
                    Icons.search_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Hapus pencarian',
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(
                            Icons.close_outlined,
                            size: 20,
                            color: AppColors.textMuted,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'Semua (${AppContent.doctors.length})',
                    selected: !_onlyOnline,
                    onTap: () => setState(() => _onlyOnline = false),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  _FilterChip(
                    label: 'Online (${AppContent.onlineDoctors.length})',
                    selected: _onlyOnline,
                    onTap: () => setState(() => _onlyOnline = true),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off_outlined,
                              size: 40,
                              color: AppColors.textMuted,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            const Text(
                              'Dokter tidak ditemukan',
                              style: AppText.subtitle,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Coba ubah kata kunci pencarian atau tampilkan semua dokter.',
                              textAlign: TextAlign.center,
                              style: AppText.caption,
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.xxs,
                        AppSpacing.md,
                        AppSpacing.xl,
                      ),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final doctor = filtered[index];
                        return _DoctorListCard(
                          doctor: doctor,
                          onOpenDetail: () {
                            _doctorController.setDoctor(doctor);
                            Get.toNamed(PageDetailDokter.routeName);
                          },
                          onConsultOnline: () {
                            _doctorController.setDoctor(doctor);
                            Get.toNamed(PageChat.routeName);
                          },
                          onConsultDirect: () =>
                              showDirectConsultSheet(context, doctor),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.border,
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouch),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppText.caption.copyWith(
              color: selected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _DoctorListCard extends StatelessWidget {
  final ProfileDoctor doctor;
  final VoidCallback onOpenDetail;
  final VoidCallback onConsultOnline;
  final VoidCallback onConsultDirect;

  const _DoctorListCard({
    required this.doctor,
    required this.onOpenDetail,
    required this.onConsultOnline,
    required this.onConsultDirect,
  });

  @override
  Widget build(BuildContext context) {
    final isOnline = doctor.statusOnline == true;

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpenDetail,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: SizedBox(
                      width: 76,
                      height: 76,
                      child: Image.asset(
                        doctor.gambarDokter ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.primarySoft,
                          child: const Icon(
                            Icons.person_outline,
                            color: AppColors.primary,
                            size: 32,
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
                          doctor.namaDokter ?? '',
                          style: AppText.bodyStrong,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          doctor.jobDokter ?? '',
                          style: AppText.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            OnlineStatusIndicator(
                              isOnline: isOnline,
                              compact: true,
                            ),
                            Text(
                              '${doctor.tahunPengalaman} thn pengalaman',
                              style: AppText.micro,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              // Dua tombol dalam satu baris tanpa teks terpotong.
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onConsultOnline,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, AppSpacing.minTouch),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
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
                      onPressed: onConsultDirect,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, AppSpacing.minTouch),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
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
            ],
          ),
        ),
      ),
    );
  }
}
