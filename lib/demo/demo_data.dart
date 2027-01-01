import 'package:fit_help_app/demo/demo_config.dart';
import 'package:fit_help_app/model/ModelAkun.dart';
import 'package:fit_help_app/model/app_models.dart';

/// Data contoh terpisah khusus mode `--dart-define=DEMO=true`.
abstract final class DemoData {
  static ModelAkun get user => ModelAkun(
        namaLengkap: 'Diana Putri',
        noHandphone: '0812-0000-4417',
        email: 'diana@contoh.id',
        kataSandi: '',
        alamat: 'Jl. Melati No. 12, Nganjuk',
      );

  static const List<ProfileDoctor> doctors = [
    ProfileDoctor(
      'dr. Ratna Prameswari, Sp.A',
      'Dokter Spesialis Anak',
      'assets/contoh/dokter_1.jpg',
      true,
      id: 'dr-ratna',
      rumahSakit: 'RSIA Melati Husada, Nganjuk',
      jadwal: 'Senin – Sabtu, 08:00 – 14:00',
      jumlahPasien: 1240,
      tahunPengalaman: 10,
      rating: 4.9,
      deskripsi:
          'dr. Ratna Prameswari, Sp.A adalah dokter spesialis anak berusia 35 tahun '
          'yang berfokus pada pemantauan tumbuh kembang balita, pencegahan stunting, '
          'dan konseling MPASI. Selama 10 tahun praktik, beliau membantu orang tua '
          'membaca grafik buku KIA dan menyusun menu harian berbasis bahan lokal.',
      ulasan: [
        DoctorReview(
          nama: 'Siti Rahayu',
          tanggal: '9 Jan 2027',
          rating: 5,
          komentar:
              'Penjelasannya tenang dan mudah diikuti. Kami jadi paham cara mencatat berat dan tinggi anak di buku KIA.',
        ),
        DoctorReview(
          nama: 'Rendra Saputra',
          tanggal: '4 Jan 2027',
          rating: 5,
          komentar:
              'Saran menu protein hewani dari dokter sangat praktis dan langsung mau dimakan anak kami.',
        ),
        DoctorReview(
          nama: 'Wulan Kartika',
          tanggal: '28 Des 2026',
          rating: 5,
          komentar:
              'Tidak terburu-buru saat menjawab pertanyaan. Sangat membantu orang tua yang baru pertama punya balita.',
        ),
      ],
    ),
    ProfileDoctor(
      'dr. Bagus Hendrawan, Sp.A',
      'Dokter Spesialis Anak',
      'assets/contoh/dokter_2.jpg',
      true,
      id: 'dr-bagus',
      rumahSakit: 'RSUD Bhayangkara, Nganjuk',
      jadwal: 'Senin – Jumat, 09:00 – 15:00',
      jumlahPasien: 2180,
      tahunPengalaman: 16,
      rating: 4.9,
      deskripsi:
          'dr. Bagus Hendrawan, Sp.A memiliki 16 tahun pengalaman menangani masalah '
          'gizi anak, imunisasi dasar, serta infeksi berulang yang memengaruhi berat '
          'badan balita. Pendekatannya runtut dan berbasis bukti.',
      ulasan: [
        DoctorReview(
          nama: 'Hadi Purnomo',
          tanggal: '10 Jan 2027',
          rating: 5,
          komentar:
              'Dokter mengecek riwayat makan dan tidur dengan teliti sebelum memberi saran lanjutan.',
        ),
        DoctorReview(
          nama: 'Nisa Maharani',
          tanggal: '2 Jan 2027',
          rating: 5,
          komentar:
              'Sangat ramah dengan anak kecil. Anak saya tidak takut waktu ditimbang dan diukur.',
        ),
      ],
    ),
    ProfileDoctor(
      'dr. Laksmi Anindita, Sp.A(K)',
      'Konsultan Nutrisi & Penyakit Metabolik',
      'assets/contoh/dokter_3.jpg',
      true,
      id: 'dr-laksmi',
      rumahSakit: 'Klinik Tumbuh Kembang Sejahtera',
      jadwal: 'Selasa – Sabtu, 10:00 – 16:00',
      jumlahPasien: 3450,
      tahunPengalaman: 24,
      rating: 5.0,
      deskripsi:
          'dr. Laksmi Anindita, Sp.A(K) adalah konsultan nutrisi anak dengan '
          '24 tahun pengalaman dalam penanganan gizi kurang, gizi buruk, dan '
          'pencegahan stunting sejak 1.000 hari pertama kehidupan.',
      ulasan: [
        DoctorReview(
          nama: 'Taufik Hidayat',
          tanggal: '8 Jan 2027',
          rating: 5,
          komentar:
              'Penjelasan kurva pertumbuhan sangat jelas sehingga kami tidak panik lagi dan tahu langkah berikutnya.',
        ),
        DoctorReview(
          nama: 'Dewi Lestari',
          tanggal: '30 Des 2026',
          rating: 5,
          komentar:
              'Rekomendasi jadwal makan dan porsi protein sangat cocok dengan rutinitas rumah kami.',
        ),
      ],
    ),
    ProfileDoctor(
      'dr. Yoga Pradipta, Sp.A',
      'Dokter Spesialis Anak',
      'assets/contoh/dokter_4.jpg',
      false,
      id: 'dr-yoga',
      rumahSakit: 'RS Permata Bunda, Nganjuk',
      jadwal: 'Senin, Rabu, Jumat, 14:00 – 18:00',
      jumlahPasien: 680,
      tahunPengalaman: 6,
      rating: 4.8,
      deskripsi:
          'dr. Yoga Pradipta, Sp.A berpengalaman selama 6 tahun dalam konsultasi '
          'tumbuh kembang, deteksi dini keterlambatan berat badan, dan edukasi '
          'pemberian makan anak yang pilih-pilih makanan.',
      ulasan: [
        DoctorReview(
          nama: 'Rina Puspita',
          tanggal: '5 Jan 2027',
          rating: 5,
          komentar:
              'Cara menyampaikannya santai dan realistis, tidak membuat orang tua merasa disalahkan.',
        ),
        DoctorReview(
          nama: 'Fajar Nugroho',
          tanggal: '27 Des 2026',
          rating: 4,
          komentar:
              'Sangat membantu untuk memahami perbedaan berat badan ideal dan tren naik bulan ke bulan.',
        ),
      ],
    ),
    ProfileDoctor(
      'dr. Nabila Zahra, Sp.A',
      'Dokter Spesialis Anak',
      'assets/contoh/dokter_5.jpg',
      true,
      id: 'dr-nabila',
      rumahSakit: 'Klinik Anak Sahabat Bunda',
      jadwal: 'Senin – Sabtu, 08:30 – 13:30',
      jumlahPasien: 540,
      tahunPengalaman: 5,
      rating: 4.9,
      deskripsi:
          'dr. Nabila Zahra, Sp.A memiliki 5 tahun pengalaman mendampingi ibu dan '
          'keluarga dalam ASI eksklusif, transisi MPASI, serta pencegahan kekurangan '
          'gizi pada bayi dan balita.',
      ulasan: [
        DoctorReview(
          nama: 'Ayu Wulandari',
          tanggal: '11 Jan 2027',
          rating: 5,
          komentar:
              'Respons cepat dan selalu memberi ringkasan singkat agar mudah diingat di rumah.',
        ),
        DoctorReview(
          nama: 'Bima Santoso',
          tanggal: '3 Jan 2027',
          rating: 5,
          komentar:
              'Anak kami yang susah makan perlahan membaik setelah mengikuti jadwal makan yang disarankan.',
        ),
      ],
    ),
    ProfileDoctor(
      'dr. Surya Atmaja, Sp.A(K)',
      'Konsultan Tumbuh Kembang Anak',
      'assets/contoh/dokter_6.jpg',
      false,
      id: 'dr-surya',
      rumahSakit: 'RS Sentra Medika, Kediri',
      jadwal: 'Selasa & Kamis, 09:00 – 14:00',
      jumlahPasien: 4120,
      tahunPengalaman: 28,
      rating: 4.9,
      deskripsi:
          'dr. Surya Atmaja, Sp.A(K) telah berpraktik selama 28 tahun sebagai '
          'konsultan tumbuh kembang anak. Beliau fokus pada evaluasi komprehensif '
          'pertumbuhan fisik, motorik, serta pendampingan gizi jangka panjang.',
      ulasan: [
        DoctorReview(
          nama: 'Indah Permata',
          tanggal: '7 Jan 2027',
          rating: 5,
          komentar:
              'Pengalaman beliau terasa sekali. Pemeriksaan menyeluruh dan arahannya jelas untuk ditindaklanjuti di posyandu.',
        ),
        DoctorReview(
          nama: 'Yusuf Maulana',
          tanggal: '22 Des 2026',
          rating: 5,
          komentar:
              'Tenang dan sistematis dalam menjelaskan setiap angka hasil pengukuran.',
        ),
      ],
    ),
  ];

  static ProfileDoctor get defaultDoctor => doctors.first;

  static List<ChatMessage> get mainConversation {
    final dayBefore = DateTime(kDemoNow.year, kDemoNow.month, kDemoNow.day - 1);
    final today = DateTime(kDemoNow.year, kDemoNow.month, kDemoNow.day);
    return [
      ChatMessage(
        text:
            'Selamat sore, Bu Diana. Saya dr. Ratna Prameswari, Sp.A. Ada yang ingin Ibu tanyakan mengenai tumbuh kembang si kecil?',
        sender: 'Dokter',
        time: DateTime(dayBefore.year, dayBefore.month, dayBefore.day, 16, 12),
      ),
      ChatMessage(
        text:
            'Sore, Dok. Anak saya usia 22 bulan, berat badan 9,6 kg dan tinggi badan 79 cm. Saya khawatir tingginya agak tertinggal dibanding teman sebayanya.',
        sender: 'Ibu',
        time: DateTime(dayBefore.year, dayBefore.month, dayBefore.day, 16, 15),
      ),
      ChatMessage(
        text:
            'Terima kasih sudah berbagi angkanya, Bu. Satu kali pengukuran belum cukup untuk menyimpulkan kondisi pertumbuhan. Apakah Ibu masih rutin membawa anak ke posyandu dan mencatat hasilnya di buku KIA?',
        sender: 'Dokter',
        time: DateTime(dayBefore.year, dayBefore.month, dayBefore.day, 16, 18),
      ),
      ChatMessage(
        text:
            'Masih, Dok, bulan lalu beratnya 9,4 kg dan tingginya 78 cm. Di rumah kadang hanya mau makan nasi dan kuah saja.',
        sender: 'Ibu',
        time: DateTime(today.year, today.month, today.day, 9, 28),
      ),
      ChatMessage(
        text:
            'Bagus sekali kenaikannya tetap tercatat, Bu. Untuk sementara, teruskan penimbangan dan pengukuran tinggi rutin di posyandu agar tren di grafik buku KIA terpantau jelas.',
        sender: 'Dokter',
        time: DateTime(today.year, today.month, today.day, 9, 34),
      ),
      ChatMessage(
        text:
            'Sambil menunggu jadwal posyandu, coba variasikan menu tinggi protein hewani seperti telur, ikan, daging ayam, atau hati ayam dalam porsi kecil namun sering. Bila berat atau tinggi tampak mendatar, sebaiknya periksakan langsung ke puskesmas atau dokter anak.',
        sender: 'Dokter',
        time: DateTime(today.year, today.month, today.day, 9, 38),
      ),
    ];
  }

  static List<ChatThread> get threads => [
        ChatThread(
          doctor: doctors[0],
          messages: mainConversation,
          unreadCount: 1,
        ),
        ChatThread(
          doctor: doctors[1],
          messages: [
            ChatMessage(
              text:
                  'Untuk jadwal imunisasi ulangan usia 24 bulan, bisa disiapkan buku KIA saat kunjungan berikutnya ya, Bu.',
              sender: 'Dokter',
              time: DateTime(2027, 1, 11, 16, 20),
            ),
          ],
        ),
        ChatThread(
          doctor: doctors[2],
          messages: [
            ChatMessage(
              text:
                  'Porsi protein hewani idealnya hadir di setiap kali makan utama untuk mendukung pertumbuhan tinggi badan.',
              sender: 'Dokter',
              time: DateTime(2027, 1, 9, 10, 15),
            ),
          ],
        ),
        ChatThread(
          doctor: doctors[4],
          messages: [
            ChatMessage(
              text:
                  'Baik, Dok. Terima kasih atas contoh jadwal camilan sore yang kemarin dikirim.',
              sender: 'Ibu',
              time: DateTime(2027, 1, 6, 14, 5),
            ),
          ],
        ),
      ];

  static String demoArticleImage(int index) {
    final slot = (index % 8) + 1;
    return 'assets/contoh/artikel_$slot.jpg';
  }

  static QuizResult get defaultQuizResult => const QuizResult(
        type: QuizType.stunting,
        scoreYa: 2,
        totalSoal: 4,
      );
}
