import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageChat extends StatefulWidget {
  static const String routeName = '/PageChat';

  const PageChat({super.key});

  @override
  State<PageChat> createState() => _PageChatState();
}

class _PageChatState extends State<PageChat> {
  final DoctorController _doctorController = Get.find<DoctorController>();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late ProfileDoctor _doctor;
  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _doctor = _doctorController.getProfileDoctor();
    _messages = _initialMessagesFor(_doctor);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<ChatMessage> _initialMessagesFor(ProfileDoctor doctor) {
    if (kDemoMode) {
      final matchedThread = DemoData.threads.firstWhereOrNull(
        (t) => t.doctor.id == doctor.id || t.doctor.namaDokter == doctor.namaDokter,
      );
      if (matchedThread != null && matchedThread.doctor.id == DemoData.defaultDoctor.id) {
        return List<ChatMessage>.from(DemoData.mainConversation);
      }
      final day = DateTime(kDemoNow.year, kDemoNow.month, kDemoNow.day, 9, 20);
      return [
        ChatMessage(
          text:
              'Halo, Bu Diana. Saya ${doctor.namaDokter}. Silakan sampaikan keluhan atau pertanyaan seputar tumbuh kembang dan gizi si kecil.',
          sender: 'Dokter',
          time: day,
        ),
        if (matchedThread != null) ...matchedThread.messages,
      ];
    }

    final now = DateTime.now();
    final name = doctor.namaDokter ?? 'Dokter Anak';
    return [
      ChatMessage(
        text:
            'Halo, Bu! Saya $name. Bagaimana saya bisa membantu memantau tumbuh kembang anak Anda hari ini?',
        sender: 'Dokter',
        time: now.subtract(const Duration(minutes: 5)),
      ),
    ];
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          sender: 'Ibu',
          time: kDemoMode ? kDemoNow : DateTime.now(),
        ),
      );
    });
    _messageController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _formatDateLabel(DateTime date) {
    const hari = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];
    const bulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    final now = kDemoMode ? kDemoNow : DateTime.now();
    final full =
        '${hari[date.weekday - 1]}, ${date.day} ${bulan[date.month - 1]} ${date.year}';
    if (_isSameDay(date, now)) {
      return 'Hari ini • $full';
    }
    return full;
  }

  String _formatTime(DateTime date) {
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = _doctor.statusOnline == true;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header percakapan bersih dengan garis bawah 1 px.
            Container(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  bottom: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xs,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  const AppBackButton(),
                  const SizedBox(width: 4),
                  ClipOval(
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: Image.asset(
                        _doctor.gambarDokter ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.primarySoft,
                          child: const Icon(
                            Icons.person_outline,
                            color: AppColors.primary,
                            size: 20,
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
                          _doctor.namaDokter ?? '',
                          style: AppText.bodyStrong,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isOnline
                                    ? AppColors.online
                                    : AppColors.offline,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isOnline ? 'Online' : 'Offline',
                              style: AppText.micro.copyWith(
                                color: isOnline
                                    ? AppColors.online
                                    : AppColors.textMuted,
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

            // Daftar pesan dengan pemisah tanggal & gelembung warna merek.
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                ),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  final showDateSeparator = index == 0 ||
                      !_isSameDay(_messages[index - 1].time, message.time);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (showDateSeparator)
                        Padding(
                          padding: EdgeInsets.only(
                            top: index == 0 ? 0 : AppSpacing.md,
                            bottom: AppSpacing.sm,
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceSubtle,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Text(
                                _formatDateLabel(message.time),
                                style: AppText.micro,
                              ),
                            ),
                          ),
                        ),
                      _MessageBubble(
                        text: message.text,
                        isMe: message.isMe,
                        timeText: _formatTime(message.time),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Kolom ketik pesan.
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
                    AppSpacing.xs,
                    AppSpacing.xs,
                    AppSpacing.xs,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          minLines: 1,
                          maxLines: 4,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          style: AppText.bodyLarge,
                          decoration: const InputDecoration(
                            hintText: 'Tulis pesan Anda...',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      SizedBox(
                        width: AppSpacing.touchTarget,
                        height: AppSpacing.touchTarget,
                        child: Material(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          clipBehavior: Clip.antiAlias,
                          child: IconButton(
                            tooltip: 'Kirim pesan',
                            onPressed: _sendMessage,
                            icon: const Icon(
                              Icons.send_outlined,
                              color: Colors.white,
                              size: 20,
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

class _MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final String timeText;

  const _MessageBubble({
    required this.text,
    required this.isMe,
    required this.timeText,
  });

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.sizeOf(context).width * 0.78;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppRadius.lg),
                  topRight: const Radius.circular(AppRadius.lg),
                  bottomLeft: Radius.circular(isMe ? AppRadius.lg : 4),
                  bottomRight: Radius.circular(isMe ? 4 : AppRadius.lg),
                ),
                border: isMe
                    ? null
                    : Border.all(color: AppColors.border, width: 1),
              ),
              child: Text(
                text,
                style: AppText.body.copyWith(
                  color: isMe ? Colors.white : AppColors.textPrimary,
                  height: 1.48,
                ),
              ),
            ),
          ),
          const SizedBox(height: 3),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(timeText, style: AppText.micro),
          ),
        ],
      ),
    );
  }
}
