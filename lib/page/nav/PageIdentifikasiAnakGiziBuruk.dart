import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:fit_help_app/page/nav/PageIdentifikasiAnak.dart';
import 'package:flutter/material.dart';

class PageIdentifikasiAnakGiziBuruk extends StatelessWidget {
  static const String routeName = '/PageIdentifikasiAnakGiziBuruk';

  const PageIdentifikasiAnakGiziBuruk({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScaffold(
      quizType: QuizType.giziBuruk,
      title: 'Identifikasi Gizi Buruk',
      subtitle: 'Skrining awal tanda fisik dan status gizi anak',
      questions: AppContent.buildSoalGiziBuruk(),
    );
  }
}
