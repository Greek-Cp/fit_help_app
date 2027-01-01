import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/page/nav/PageInformasiGiziBurk.dart';
import 'package:flutter/material.dart';

class PageInformasiStunting extends StatelessWidget {
  static const String routeName = '/PageInformasiStunting';

  const PageInformasiStunting({super.key});

  @override
  Widget build(BuildContext context) {
    return ArticleListScaffold(
      title: 'Informasi Stunting',
      subtitle: 'Panduan pencegahan dan deteksi dini stunting',
      articles: AppContent.artikelStunting,
    );
  }
}
