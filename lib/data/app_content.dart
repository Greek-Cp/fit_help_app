import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/demo/demo_data.dart';
import 'package:fit_help_app/model/app_models.dart';

/// Repositori konten non-jaringan (daftar dokter, artikel, dan kuis).
/// Saat [kDemoMode] aktif, data dokter dan thumbnail artikel diambil dari [DemoData].
abstract final class AppContent {
  /// Daftar dokter untuk mode biasa (data bawaan proyek asli).
  static const List<ProfileDoctor> _normalDoctors = [
    ProfileDoctor(
      'dr. Klara Yuliarti, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_1.png',
      true,
      id: 'k-1',
      jumlahPasien: 980,
      tahunPengalaman: 10,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Rifan Fauzie, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_2.png',
      true,
      id: 'k-2',
      jumlahPasien: 820,
      tahunPengalaman: 9,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Dimple Gobind Nagrani, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_3.png',
      true,
      id: 'k-3',
      jumlahPasien: 1120,
      tahunPengalaman: 12,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Adila Nurhadiya, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_4.png',
      false,
      id: 'k-4',
      jumlahPasien: 640,
      tahunPengalaman: 7,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Anne Dian Rachmawati, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_5.png',
      true,
      id: 'k-5',
      jumlahPasien: 760,
      tahunPengalaman: 8,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Dicky Santosa, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_6.png',
      false,
      id: 'k-6',
      jumlahPasien: 910,
      tahunPengalaman: 11,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Chandni P. Daryanani, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_7.png',
      true,
      id: 'k-7',
      jumlahPasien: 590,
      tahunPengalaman: 6,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Diah Asri Wulandari, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_8.png',
      true,
      id: 'k-8',
      jumlahPasien: 880,
      tahunPengalaman: 9,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Aris Primadi, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_9.png',
      false,
      id: 'k-9',
      jumlahPasien: 1050,
      tahunPengalaman: 14,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Dinna Meinardaniawati, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_10.png',
      true,
      id: 'k-10',
      jumlahPasien: 710,
      tahunPengalaman: 8,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
    ProfileDoctor(
      'dr. Almira Aliyannissa, Sp.A',
      'Dokter Spesialis Anak',
      'assets/img_11.png',
      false,
      id: 'k-11',
      jumlahPasien: 530,
      tahunPengalaman: 5,
      rumahSakit: 'Klinik Anak FitHelp',
    ),
  ];

  static List<ProfileDoctor> get doctors =>
      kDemoMode ? DemoData.doctors : _normalDoctors;

  static List<ProfileDoctor> get onlineDoctors =>
      doctors.where((d) => d.statusOnline == true).toList(growable: false);

  static String _articleThumb(int index, String originalPath) =>
      kDemoMode ? DemoData.demoArticleImage(index) : originalPath;

  static List<ArtikelInformasi> get artikelGiziBuruk {
    final items = <(String, String, String, String)>[
      (
        'Gizi Buruk: Gejala, Penyebab, dan Pengobatannya',
        'Alodokter',
        'assets/giziburuk_1.jpg',
        'https://www.alodokter.com/gizi-buruk',
      ),
      (
        'Gizi Buruk pada Anak: Jenis dan Penanganannya',
        'HelloSehat',
        'assets/giziburuk_2.png',
        'https://hellosehat.com/parenting/kesehatan-anak/gizi-buruk-pada-anak/',
      ),
      (
        'Gizi Buruk: Tanda, Gejala, Penyebab, dan Cara Mengatasi',
        'SehatQ',
        'assets/giziburuk_3.png',
        'https://www.sehatq.com/penyakit/gizi-buruk',
      ),
      (
        'Gizi Buruk: Penyebab, Gejala, dan Pengobatan',
        'KlikDokter',
        'assets/giziburuk_4.png',
        'https://www.klikdokter.com/penyakit/masalah-metabolik/gizi-buruk',
      ),
      (
        'Serupa Tapi Tak Sama, Kenali Beda Stunting dan Gizi Buruk',
        'Indonesia Baik',
        'assets/giziburuk_5.png',
        'https://indonesiabaik.id/infografis/serupa-tapi-tak-sama-kenali-beda-stunting-dan-gizi-buruk',
      ),
      (
        'Pengertian Gizi Buruk dan Tanda-Tandanya pada Anak',
        'STIKES Husada Borneo',
        'assets/giziburuk_6.png',
        'https://stikeshb.ac.id/pengertian-gizi-buruk-dan-tanda/',
      ),
      (
        'Tanda-Tanda Balita Gizi Buruk, Penyebab, dan Cara Mengatasinya',
        'Primaya Hospital',
        'assets/giziburuk_7.png',
        'https://primayahospital.com/anak/balita-gizi-buruk/',
      ),
      (
        'Ibu, Kenali Faktor Penyebab Anak Mengalami Gizi Buruk',
        'Halodoc',
        'assets/giziburuk_8.png',
        'https://www.halodoc.com/artikel/ibu-kenali-faktor-penyebab-anak-mengalami-gizi-buruk',
      ),
      (
        'Gizi Buruk: Waspadai Busung Lapar dan Stunting pada Anak',
        'Orami',
        'assets/giziburuk_9.png',
        'https://www.orami.co.id/magazine/gizi-buruk',
      ),
      (
        'Gizi Buruk Balita: Jenis dan Cara Mengobatinya',
        'theAsianparent',
        'assets/giziburuk_10.png',
        'https://id.theasianparent.com/gizi-buruk-balita',
      ),
      (
        'Apa Itu Gizi Buruk, Tanda, dan Gejalanya',
        'RS Budi Medika',
        'assets/giziburuk_11.png',
        'https://www.rsbudimedika.com/gejala-gizi-buruk/',
      ),
      (
        'Ciri Gizi Buruk pada Anak',
        'Hermina Hospitals',
        'assets/giziburuk_12.png',
        'https://herminahospitals.com/id/articles/ciri-gizi-buruk-pada-anak.html',
      ),
      (
        'Gizi Anak di Indonesia',
        'UNICEF Indonesia',
        'assets/giziburuk_13.png',
        'https://www.unicef.org/indonesia/id/gizi',
      ),
    ];

    return List.generate(items.length, (i) {
      final item = items[i];
      return ArtikelInformasi(
        item.$1,
        item.$2,
        _articleThumb(i, item.$3),
        item.$4,
        kategori: 'Gizi Buruk',
      );
    });
  }

  static List<ArtikelInformasi> get artikelStunting {
    final items = <(String, String, String, String)>[
      (
        'Apa Itu Stunting?',
        'Alodokter',
        'assets/stunting_1.jpg',
        'https://www.alodokter.com/stunting',
      ),
      (
        'Memahami Stunting pada Anak',
        'Alodokter',
        'assets/stunting_2.jpg',
        'https://www.alodokter.com/memahami-stunting-pada-anak',
      ),
      (
        'Cara Mencegah Stunting Agar Anak Tumbuh Tinggi dan Sehat',
        'Siloam Hospitals',
        'assets/stunting_3.png',
        'https://www.siloamhospitals.com/informasi-siloam/artikel/apa-itu-stunting',
      ),
      (
        'Mengenal Apa Itu Stunting',
        'Kemenkes RI',
        'assets/stunting_4.jpg',
        'https://yankes.kemkes.go.id/view_artikel/1388/mengenal-apa-itu-stunting',
      ),
      (
        'Gejala Stunting pada Anak',
        'Halodoc',
        'assets/stunting_5.png',
        'https://www.halodoc.com/kesehatan/stunting',
      ),
      (
        'Mengenal Stunting, dari Penyebab hingga Penanganannya',
        'HelloSehat',
        'assets/stunting_6.png',
        'https://hellosehat.com/parenting/kesehatan-anak/penyakit-pada-anak/stunting/',
      ),
      (
        'Gejala Stunting pada Anak dan Pencegahannya',
        'Primaya Hospital',
        'assets/stunting_7.png',
        'https://primayahospital.com/anak/mencegah-anak-stunting/',
      ),
      (
        'Apa Itu Stunting pada Anak? Cek Penjelasan Medisnya',
        'PediaSure',
        'assets/stunting_8.png',
        'https://pediasure.co.id/article/apa-itu-stunting-pada-anak',
      ),
      (
        'Ibu Harus Tahu, Ini Ciri-Ciri Stunting pada Anak',
        'Halodoc',
        'assets/stunting_9.png',
        'https://www.halodoc.com/artikel/ibu-harus-tahu-ini-ciri-ciri-stunting-pada-anak',
      ),
      (
        '9 Ciri Anak Stunting yang Harus Diwaspadai',
        'KlikDokter',
        'assets/stunting_10.png',
        'https://www.klikdokter.com/ibu-anak/kesehatan-anak/tanda-anak-stunting-yang-perlu-anda-perhatikan',
      ),
      (
        'Ciri-Ciri, Penyebab, dan Cara Mencegah Stunting pada Anak',
        'Kehamilan Sehat',
        'assets/stunting_11.png',
        'https://kehamilansehat.com/id/ciri-ciri-dan-penyebab-stunting-pada-anak/',
      ),
      (
        'Ciri-Ciri Stunting pada Anak yang Patut Dikenali',
        'Merdeka',
        'assets/stunting_12.png',
        'https://www.merdeka.com/jatim/ciri-ciri-stunting-pada-anak-yang-patut-dikenali-ketahui-juga-penyebabnya-kln.html',
      ),
      (
        'Ini Penyebab Stunting pada Anak',
        'Kemenkes RI',
        'assets/stunting_13.png',
        'https://sehatnegeriku.kemkes.go.id/baca/umum/20180524/4125980/penyebab-stunting-anak/',
      ),
      (
        'Pahami Penyebab Stunting dan Dampaknya pada Kehidupan Anak',
        'Alodokter',
        'assets/stunting_14.png',
        'https://www.alodokter.com/bayi-lahir-stunting-faktor-penyebab-dan-risiko',
      ),
      (
        'Kenali Penyebab Stunting Anak',
        'RSUP Dr. Sardjito',
        'assets/stunting_15.png',
        'https://sardjito.co.id/2019/07/22/kenali-penyebab-stunting-anak/',
      ),
    ];

    return List.generate(items.length, (i) {
      final item = items[i];
      return ArtikelInformasi(
        item.$1,
        item.$2,
        _articleThumb(i, item.$3),
        item.$4,
        kategori: 'Stunting',
      );
    });
  }

  static List<ArtikelInformasi> get featuredArticles {
    final stunting = artikelStunting;
    final gizi = artikelGiziBuruk;
    return [
      stunting[0],
      gizi[7],
      stunting[2],
    ];
  }

  static List<SoalData> buildSoalStunting() => [
        SoalData(
          'Apakah anak usia satu tahun memiliki pertumbuhan tulang yang tertunda?',
          const [
            'Ya, pertumbuhan tulang anak tampak tertunda.',
            'Tidak, pertumbuhan tulang anak tampak normal.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah berat badan anak lebih rendah dibandingkan anak seusianya?',
          const [
            'Ya, berat badan anak lebih rendah.',
            'Tidak, berat badan anak sesuai usianya.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah tinggi badan anak lebih pendek dibandingkan anak seusianya?',
          const [
            'Ya, anak tampak lebih pendek dari seusianya.',
            'Tidak, tinggi badan anak sesuai usianya.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah proporsi tubuh anak cenderung normal, namun tampak lebih kecil untuk usianya?',
          const [
            'Ya, anak tampak lebih kecil untuk usianya.',
            'Tidak, ukuran tubuh anak sesuai usianya.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
      ];

  static List<SoalData> buildSoalGiziBuruk() => [
        SoalData(
          'Apakah tubuh anak tampak sangat kurus dibandingkan usianya?',
          const [
            'Ya, tubuh anak tampak sangat kurus.',
            'Tidak, tubuh anak tampak normal.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah wajah anak tampak keriput atau cekung?',
          const [
            'Ya, wajah anak tampak keriput.',
            'Tidak, wajah anak tampak normal.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah kulit anak tampak sangat kering dan bersisik?',
          const [
            'Ya, kulit anak tampak kering.',
            'Tidak, kulit anak tampak normal.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah perut anak tampak buncit tidak seperti biasanya?',
          const [
            'Ya, perut anak tampak buncit.',
            'Tidak, perut anak tampak normal.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah anak sering tampak lemas dan kurang aktif bermain?',
          const [
            'Ya, anak sering lemas dan kurang aktif.',
            'Tidak, anak memiliki energi dan aktif bermain.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah anak mengalami keterlambatan tumbuh kembang?',
          const [
            'Ya, tumbuh kembang anak tampak tertunda.',
            'Tidak, perkembangan anak sesuai usianya.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah rambut anak mudah rontok dan tampak kusam?',
          const [
            'Ya, rambut anak mudah rontok dan kusam.',
            'Tidak, rambut anak sehat dan tidak rontok.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
        SoalData(
          'Apakah terlihat pembengkakan (edema) pada tungkai atau kaki anak?',
          const [
            'Ya, ada pembengkakan di tungkai anak.',
            'Tidak, tidak ada pembengkakan.',
            'Tidak yakin atau belum mengetahui.',
          ],
        ),
      ];
}
