import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/page/PageDetailAkunSaya.dart';
import 'package:fit_help_app/page/PageGantiSandi.dart';
import 'package:fit_help_app/page/PageIntro.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:fit_help_app/util/SharedPrefencesHelper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageAkunSaya extends StatelessWidget {
  static const String routeName = '/PageAkunSaya';

  const PageAkunSaya({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showModalBottomSheet<bool>(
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
                const Text('Keluar dari akun?', style: AppText.sectionTitle),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  kDemoMode
                      ? 'Anda akan kembali ke halaman awal mode contoh.'
                      : 'Anda perlu masuk kembali untuk melihat riwayat konsultasi.',
                  style: AppText.body.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: AppSpacing.lg),
                ElevatedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.danger,
                  ),
                  child: const Text('Keluar'),
                ),
                const SizedBox(height: AppSpacing.xs),
                OutlinedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(false),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(
                      color: AppColors.borderStrong,
                      width: 1,
                    ),
                  ),
                  child: const Text('Batal'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed != true) return;
    final akunController = Get.find<AkunController>();
    await SharedPreferencesHelper.setLoggedIn(false);
    if (!kDemoMode) {
      await akunController.clearAkun();
    }
    Get.offAllNamed(PageIntro.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final AkunController akunController = Get.find<AkunController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Obx(() {
          final user = akunController.akun.value;
          final displayName =
              user.namaLengkap.isNotEmpty ? user.namaLengkap : 'Pengguna';
          final displayEmail =
              user.email.isNotEmpty ? user.email : 'Belum ada email';
          final displayAddress = user.alamat.isNotEmpty ? user.alamat : '-';

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xxl,
            ),
            children: [
              const Text('Akun', style: AppText.title),
              const SizedBox(height: AppSpacing.md),

              // Ringkasan profil bersih.
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Row(
                  children: [
                    InitialsAvatar(name: displayName, size: 60),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: AppText.sectionTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            displayEmail,
                            style: AppText.caption,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 14,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  displayAddress,
                                  style: AppText.micro,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              Text(
                'Pengaturan akun',
                style: AppText.label.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xs),

              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    _AccountMenuRow(
                      icon: Icons.person_outline,
                      title: 'Detail Akun',
                      subtitle: 'Nama, telepon, email, dan alamat',
                      onTap: () => Get.toNamed(PageDetailAkunSaya.routeName),
                    ),
                    const Divider(height: 1, indent: 56),
                    _AccountMenuRow(
                      icon: Icons.lock_outline,
                      title: 'Ganti Sandi',
                      subtitle: 'Perbarui kata sandi akun Anda',
                      onTap: () => Get.toNamed(PageGantiSandi.routeName),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                clipBehavior: Clip.antiAlias,
                child: _AccountMenuRow(
                  icon: Icons.logout_outlined,
                  title: 'Keluar Akun',
                  iconColor: AppColors.danger,
                  titleColor: AppColors.danger,
                  showChevron: false,
                  onTap: () => _confirmLogout(context),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _AccountMenuRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color iconColor;
  final Color titleColor;
  final bool showChevron;
  final VoidCallback onTap;

  const _AccountMenuRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.iconColor = AppColors.primary,
    this.titleColor = AppColors.textPrimary,
    this.showChevron = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 22),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.bodyStrong.copyWith(color: titleColor),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: AppText.micro),
                      ],
                    ],
                  ),
                ),
                if (showChevron)
                  const Icon(
                    Icons.chevron_right_outlined,
                    color: AppColors.textMuted,
                    size: 22,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
