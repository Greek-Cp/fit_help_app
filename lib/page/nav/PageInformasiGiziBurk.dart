import 'package:fit_help_app/component/app_widgets.dart';
import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Tampilan daftar artikel bersama untuk halaman Gizi Buruk dan Stunting.
class ArticleListScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<ArtikelInformasi> articles;

  const ArticleListScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.articles,
  });

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      showAppMessage(
        context,
        'Tidak dapat membuka tautan artikel.',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            FitHelpPageHeader(
              title: title,
              subtitle: subtitle,
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                itemCount: articles.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.md),
                itemBuilder: (context, index) {
                  final artikel = articles[index];
                  return _ArticleCard(
                    artikel: artikel,
                    onTap: () => _openUrl(context, artikel.urlArtikel),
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

class _ArticleCard extends StatelessWidget {
  final ArtikelInformasi artikel;
  final VoidCallback onTap;

  const _ArticleCard({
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.asset(
                artikel.gambarArtikel,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.surfaceSubtle,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.article_outlined,
                    size: 40,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artikel.namaArtikel,
                    style: AppText.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          artikel.sumberArtikel,
                          style: AppText.caption.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Baca',
                            style: AppText.caption.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.open_in_new_outlined,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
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

class PageInformasiGiziBuruk extends StatelessWidget {
  static const String routeName = '/PageInformasiGiziBuruk';

  const PageInformasiGiziBuruk({super.key});

  @override
  Widget build(BuildContext context) {
    return ArticleListScaffold(
      title: 'Informasi Gizi Buruk',
      subtitle: 'Kumpulan referensi tepercaya untuk orang tua',
      articles: AppContent.artikelGiziBuruk,
    );
  }
}
