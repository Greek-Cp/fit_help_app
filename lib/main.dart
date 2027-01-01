import 'package:firebase_core/firebase_core.dart';
import 'package:fit_help_app/controller/AkunController.dart';
import 'package:fit_help_app/controller/DokterController.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/firebase_options.dart';
import 'package:fit_help_app/page/BaseNav.dart';
import 'package:fit_help_app/page/PageAkunSaya.dart';
import 'package:fit_help_app/page/PageCariDokterAnak.dart';
import 'package:fit_help_app/page/PageDaftar.dart';
import 'package:fit_help_app/page/PageDetailAkunSaya.dart';
import 'package:fit_help_app/page/PageGantiSandi.dart';
import 'package:fit_help_app/page/PageIntro.dart';
import 'package:fit_help_app/page/PageListChat.dart';
import 'package:fit_help_app/page/PageLogin.dart';
import 'package:fit_help_app/page/nav/PageBeranda.dart';
import 'package:fit_help_app/page/nav/PageChat.dart';
import 'package:fit_help_app/page/nav/PageDetailDokter.dart';
import 'package:fit_help_app/page/nav/PageHasilKuis.dart';
import 'package:fit_help_app/page/nav/PageIdentifikasiAnak.dart';
import 'package:fit_help_app/page/nav/PageIdentifikasiAnakGiziBuruk.dart';
import 'package:fit_help_app/page/nav/PageInformasiGiziBurk.dart';
import 'package:fit_help_app/page/nav/PageInformasiStunting.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Di mode contoh, tidak ada inisialisasi Firebase maupun jaringan sama sekali.
  if (!kDemoMode) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.surface,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  final akunController = Get.put(AkunController(), permanent: true);
  final doctorController = Get.put(DoctorController(), permanent: true);

  if (kDemoMode) {
    akunController.loadDemoAkun();
    doctorController.setDoctor(DemoData.defaultDoctor);
    doctorController.setQuizResult(DemoData.defaultQuizResult);
  }

  final initialRoute = _resolveInitialRoute();
  runApp(MainApp(initialRoute: initialRoute));
}

String _resolveInitialRoute() {
  if (!kDemoMode) {
    return PageIntro.routeName;
  }

  final layar = getInitialDemoScreen();
  switch (layar) {
    case 'intro':
      return PageIntro.routeName;
    case 'daftar':
      return PageDaftar.routeName;
    case 'masuk':
      return PageLogin.routeName;
    case 'beranda':
      return BaseNav.routeName;
    case 'pilih-identifikasi':
      return '${BaseNav.routeName}?tab=0&sheet=identifikasi';
    case 'dokter':
      return PageCariDokter.routeName;
    case 'detail-dokter':
      return PageDetailDokter.routeName;
    case 'kuis-stunting':
      return PageIdentifikasAnakStunting.routeName;
    case 'kuis-gizi':
      return PageIdentifikasiAnakGiziBuruk.routeName;
    case 'hasil-kuis':
      return PageHasilKuis.routeName;
    case 'gizi-buruk':
      return PageInformasiGiziBuruk.routeName;
    case 'stunting':
      return PageInformasiStunting.routeName;
    case 'chat':
      return '${BaseNav.routeName}?tab=1';
    case 'percakapan':
      return PageChat.routeName;
    case 'akun':
      return '${BaseNav.routeName}?tab=2';
    case 'detail-akun':
      return PageDetailAkunSaya.routeName;
    case 'ganti-sandi':
      return PageGantiSandi.routeName;
    default:
      return PageIntro.routeName;
  }
}

class MainApp extends StatelessWidget {
  final String initialRoute;

  const MainApp({
    super.key,
    this.initialRoute = '/PageIntro',
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'FitHelp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 180),
      initialRoute: initialRoute,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        // Tambahkan ruang status bar 28 px pada web mode contoh agar aman dari overlay.
        final shouldPadTop = kDemoMode && kIsWeb && mq.padding.top < 28;
        final adjusted = shouldPadTop
            ? mq.copyWith(
                padding: mq.padding.copyWith(top: 28),
                viewPadding: mq.viewPadding.copyWith(top: 28),
              )
            : mq;
        return MediaQuery(
          data: adjusted,
          child: child ?? const SizedBox.shrink(),
        );
      },
      getPages: [
        GetPage(
          name: PageIntro.routeName,
          page: () => const PageIntro(),
        ),
        GetPage(
          name: PageLogin.routeName,
          page: () => const PageLogin(),
        ),
        GetPage(
          name: PageDaftar.routeName,
          page: () => const PageDaftar(),
        ),
        GetPage(
          name: BaseNav.routeName,
          page: () {
            final tabParam = int.tryParse(Get.parameters['tab'] ?? '');
            final openSheet = Get.parameters['sheet'] == 'identifikasi';
            return BaseNav(
              initialIndex: (tabParam ?? 0).clamp(0, 2),
              openIdentifikasiSheet: openSheet,
            );
          },
        ),
        GetPage(
          name: PageBeranda.routeName,
          page: () => const PageBeranda(),
        ),
        GetPage(
          name: PageCariDokter.routeName,
          page: () => const PageCariDokter(),
        ),
        GetPage(
          name: PageDetailDokter.routeName,
          page: () => const PageDetailDokter(),
        ),
        GetPage(
          name: PageIdentifikasAnakStunting.routeName,
          page: () => const PageIdentifikasAnakStunting(),
        ),
        GetPage(
          name: PageIdentifikasiAnakGiziBuruk.routeName,
          page: () => const PageIdentifikasiAnakGiziBuruk(),
        ),
        GetPage(
          name: PageHasilKuis.routeName,
          page: () => const PageHasilKuis(),
        ),
        GetPage(
          name: PageInformasiStunting.routeName,
          page: () => const PageInformasiStunting(),
        ),
        GetPage(
          name: PageInformasiGiziBuruk.routeName,
          page: () => const PageInformasiGiziBuruk(),
        ),
        GetPage(
          name: PageListChat.routeName,
          page: () => const PageListChat(),
        ),
        GetPage(
          name: PageChat.routeName,
          page: () => const PageChat(),
        ),
        GetPage(
          name: PageAkunSaya.routeName,
          page: () => const PageAkunSaya(),
        ),
        GetPage(
          name: PageDetailAkunSaya.routeName,
          page: () => const PageDetailAkunSaya(),
        ),
        GetPage(
          name: PageGantiSandi.routeName,
          page: () => const PageGantiSandi(),
        ),
      ],
    );
  }
}
