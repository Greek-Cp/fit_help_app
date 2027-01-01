import 'package:fit_help_app/data/app_content.dart';
import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/model/app_models.dart';
import 'package:get/get.dart';

class DoctorController extends GetxController {
  final Rx<ProfileDoctor> profileDoctor =
      (kDemoMode ? DemoData.defaultDoctor : AppContent.doctors.first).obs;

  final Rxn<QuizResult> lastQuizResult = Rxn<QuizResult>(
    kDemoMode ? DemoData.defaultQuizResult : null,
  );

  void setDoctor(ProfileDoctor doctor) {
    profileDoctor.value = doctor;
  }

  void setProfileDoctor(
    String namaDokter,
    String jobDokter,
    String gambarDokter,
    bool? statusOnline,
  ) {
    final existing = AppContent.doctors.firstWhereOrNull(
      (d) => d.namaDokter == namaDokter,
    );
    if (existing != null) {
      profileDoctor.value = existing;
      return;
    }
    profileDoctor.value = ProfileDoctor(
      namaDokter,
      jobDokter,
      gambarDokter,
      statusOnline,
    );
  }

  ProfileDoctor getProfileDoctor() => profileDoctor.value;

  void setQuizResult(QuizResult result) {
    lastQuizResult.value = result;
  }
}
