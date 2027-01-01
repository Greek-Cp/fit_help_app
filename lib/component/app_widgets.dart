import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Avatar inisial dengan warna merek tenang (pengganti flutter_profile_picture).
class InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;
  final Color backgroundColor;
  final Color foregroundColor;

  const InitialsAvatar({
    super.key,
    required this.name,
    this.size = 48,
    this.backgroundColor = AppColors.primarySoft,
    this.foregroundColor = AppColors.primaryDark,
  });

  String _initials() {
    final cleaned = name.trim();
    if (cleaned.isEmpty) return 'F';
    final parts = cleaned.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.characters.first.toUpperCase();
    }
    return (parts[0].characters.first + parts[1].characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      alignment: Alignment.center,
      child: Text(
        _initials(),
        style: TextStyle(
          fontFamily: AppText.fontFamily,
          fontSize: size * 0.36,
          fontWeight: FontWeight.w700,
          color: foregroundColor,
          height: 1,
        ),
      ),
    );
  }
}

/// Tombol kembali dengan area sentuh minimal 44x44.
class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color color;
  final Color? backgroundColor;

  const AppBackButton({
    super.key,
    this.onPressed,
    this.color = AppColors.textPrimary,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSpacing.minTouch,
      height: AppSpacing.minTouch,
      child: Material(
        color: backgroundColor ?? Colors.transparent,
        shape: backgroundColor != null
            ? const CircleBorder(
                side: BorderSide(color: AppColors.border, width: 1),
              )
            : const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: IconButton(
          padding: EdgeInsets.zero,
          tooltip: 'Kembali',
          onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
          icon: Icon(Icons.arrow_back_outlined, color: color, size: 22),
        ),
      ),
    );
  }
}

/// Penanda status online / tidak online yang tenang dan mudah dibaca.
class OnlineStatusIndicator extends StatelessWidget {
  final bool isOnline;
  final bool compact;

  const OnlineStatusIndicator({
    super.key,
    required this.isOnline,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isOnline ? AppColors.onlineSoft : AppColors.offlineSoft;
    final fg = isOnline ? AppColors.online : AppColors.offline;
    final label = isOnline ? 'Online' : 'Offline';

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: fg,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppText.micro.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kolom input berlabel di atas kotak dengan sudut 12 px dan garis tipis 1 px.
class LabeledInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool readOnly;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final int maxLines;

  const LabeledInputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.readOnly = false,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          readOnly: readOnly,
          obscureText: obscureText,
          maxLines: obscureText ? 1 : maxLines,
          validator: validator,
          style: AppText.bodyLarge,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

/// Kolom kata sandi dengan tombol lihat/sembunyikan sandi.
class LabeledPasswordField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;

  const LabeledPasswordField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.textInputAction = TextInputAction.done,
    this.validator,
  });

  @override
  State<LabeledPasswordField> createState() => _LabeledPasswordFieldState();
}

class _LabeledPasswordFieldState extends State<LabeledPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return LabeledInputField(
      label: widget.label,
      hintText: widget.hintText,
      controller: widget.controller,
      obscureText: _obscured,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      suffixIcon: IconButton(
        tooltip: _obscured ? 'Lihat sandi' : 'Sembunyikan sandi',
        constraints: const BoxConstraints(
          minWidth: AppSpacing.minTouch,
          minHeight: AppSpacing.minTouch,
        ),
        onPressed: () => setState(() => _obscured = !_obscured),
        icon: Icon(
          _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 20,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

/// Header halaman standar dengan tombol kembali dan judul jelas.
class FitHelpPageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;

  const FitHelpPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppBackButton(onPressed: onBack),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AppText.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: AppText.micro,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Judul bagian dengan tautan opsional "Lihat semua".
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(title, style: AppText.sectionTitle),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              minimumSize: const Size(AppSpacing.minTouch, AppSpacing.minTouch),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel!,
              style: AppText.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

/// Toast / snackbar ringan tanpa dependensi overlay GetX yang kadang gagal saat transisi.
void showAppMessage(BuildContext context, String message,
    {bool isError = false}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.danger : AppColors.textPrimary,
      ),
    );
}
