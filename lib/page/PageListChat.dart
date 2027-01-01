import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/PageCariDokterAnak.dart';
import 'package:fit_help_app/page/nav/PageChat.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageListChat extends StatefulWidget {
  static const String routeName = '/PageListChat';

  const PageListChat({super.key});

  @override
  State<PageListChat> createState() => _PageListChatState();
}

class _PageListChatState extends State<PageListChat> {
  final DoctorController _doctorController = Get.find<DoctorController>();

  List<ChatThread> _buildThreads() {
    if (kDemoMode) {
      return DemoData.threads;
    }
    return AppContent.doctors.map((doctor) {
      final doctorName = doctor.namaDokter ?? 'Dokter';
      return ChatThread(
        doctor: doctor,
        messages: [
          ChatMessage(
            text: 'Mulai konsultasi dengan $doctorName.',
            sender: 'Dokter',
            time: DateTime.now(),
          ),
        ],
      );
    }).toList(growable: false);
  }

  String _formatThreadTime(DateTime time) {
    final now = kDemoMode ? kDemoNow : DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final msgDay = DateTime(time.year, time.month, time.day);
    final diff = today.difference(msgDay).inDays;
    if (diff == 0) {
      final hh = time.hour.toString().padLeft(2, '0');
      final mm = time.minute.toString().padLeft(2, '0');
      return '$hh:$mm';
    }
    if (diff == 1) return 'Kemarin';
    const bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${time.day} ${bulan[time.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final threads = _buildThreads();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Pesan', style: AppText.title),
                        const SizedBox(height: 2),
                        Text(
                          'Percakapan dengan dokter anak',
                          style: AppText.caption,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Mulai konsultasi baru',
                    constraints: const BoxConstraints(
                      minWidth: AppSpacing.minTouch,
                      minHeight: AppSpacing.minTouch,
                    ),
                    onPressed: () => Get.toNamed(PageCariDokter.routeName),
                    icon: const Icon(
                      Icons.edit_square,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                itemCount: threads.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  indent: 80,
                ),
                itemBuilder: (context, index) {
                  final thread = threads[index];
                  final doctor = thread.doctor;
                  final last = thread.lastMessage;
                  final isOnline = doctor.statusOnline == true;

                  return Material(
                    color: AppColors.surface,
                    child: InkWell(
                      onTap: () {
                        _doctorController.setDoctor(doctor);
                        Get.toNamed(PageChat.routeName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Stack(
                              children: [
                                ClipOval(
                                  child: SizedBox(
                                    width: 52,
                                    height: 52,
                                    child: Image.asset(
                                      doctor.gambarDokter ?? '',
                                      fit: BoxFit.cover,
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
                                if (isOnline)
                                  Positioned(
                                    right: 1,
                                    bottom: 1,
                                    child: Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: AppColors.online,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.surface,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          doctor.namaDokter ?? '',
                                          style: AppText.bodyStrong.copyWith(
                                            fontSize: 14,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.xs),
                                      if (last != null)
                                        Text(
                                          _formatThreadTime(last.time),
                                          style: AppText.micro.copyWith(
                                            color: thread.unreadCount > 0
                                                ? AppColors.primary
                                                : AppColors.textMuted,
                                            fontWeight: thread.unreadCount > 0
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          last?.text ?? '',
                                          style: AppText.caption.copyWith(
                                            color: thread.unreadCount > 0
                                                ? AppColors.textPrimary
                                                : AppColors.textSecondary,
                                            fontWeight: thread.unreadCount > 0
                                                ? FontWeight.w500
                                                : FontWeight.w400,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (thread.unreadCount > 0) ...[
                                        const SizedBox(width: AppSpacing.xs),
                                        Container(
                                          constraints: const BoxConstraints(
                                            minWidth: 20,
                                            minHeight: 20,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: const BoxDecoration(
                                            color: AppColors.accentYellow,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Text(
                                            thread.unreadCount.toString(),
                                            style: const TextStyle(
                                              fontFamily: AppText.fontFamily,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.accentYellowInk,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
