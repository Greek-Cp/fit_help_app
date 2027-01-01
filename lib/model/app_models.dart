class DoctorReview {
  final String nama;
  final String tanggal;
  final int rating;
  final String komentar;

  const DoctorReview({
    required this.nama,
    required this.tanggal,
    required this.rating,
    required this.komentar,
  });
}

class ProfileDoctor {
  final String id;
  final String? namaDokter;
  final String? jobDokter;
  final String? gambarDokter;
  final bool? statusOnline;
  final String rumahSakit;
  final String jadwal;
  final int jumlahPasien;
  final int tahunPengalaman;
  final double rating;
  final String deskripsi;
  final List<DoctorReview> ulasan;

  const ProfileDoctor(
    this.namaDokter,
    this.jobDokter,
    this.gambarDokter,
    this.statusOnline, {
    this.id = '',
    this.rumahSakit = 'Klinik Anak FitHelp',
    this.jadwal = 'Senin – Sabtu, 08:00 – 16:00',
    this.jumlahPasien = 840,
    this.tahunPengalaman = 8,
    this.rating = 4.9,
    this.deskripsi = '',
    this.ulasan = const [],
  });

  String get fullDeskripsi {
    if (deskripsi.isNotEmpty) return deskripsi;
    final nama = namaDokter ?? 'Dokter';
    return '$nama adalah dokter spesialis anak yang berfokus pada pemantauan '
        'tumbuh kembang, pencegahan stunting, dan pendampingan gizi balita. '
        'Dengan pengalaman lebih dari $tahunPengalaman tahun, pelayanan dilakukan '
        'dengan komunikasi yang tenang dan mudah dipahami orang tua.';
  }
}

class ArtikelInformasi {
  final String namaArtikel;
  final String sumberArtikel;
  final String gambarArtikel;
  final String urlArtikel;
  final String kategori;
  final String ringkasan;

  const ArtikelInformasi(
    this.namaArtikel,
    this.sumberArtikel,
    this.gambarArtikel,
    this.urlArtikel, {
    this.kategori = '',
    this.ringkasan = '',
  });
}

class ChatMessage {
  final String text;
  final String sender;
  final DateTime time;

  const ChatMessage({
    required this.text,
    required this.sender,
    required this.time,
  });

  bool get isMe => sender == 'Ibu';
}

class ChatThread {
  final ProfileDoctor doctor;
  final List<ChatMessage> messages;
  final int unreadCount;

  const ChatThread({
    required this.doctor,
    required this.messages,
    this.unreadCount = 0,
  });

  ChatMessage? get lastMessage => messages.isEmpty ? null : messages.last;
}

class SoalData {
  final String teksSoal;
  final List<String> listJawaban;
  String? jawabanUser;

  SoalData(this.teksSoal, this.listJawaban, [this.jawabanUser]);
}

enum QuizType { stunting, giziBuruk }

class QuizResult {
  final QuizType type;
  final int scoreYa;
  final int totalSoal;

  const QuizResult({
    required this.type,
    required this.scoreYa,
    required this.totalSoal,
  });

  bool get perluKonsultasi =>
      type == QuizType.stunting ? scoreYa >= 2 : scoreYa >= 3;

  String get judulStatus {
    if (type == QuizType.stunting) {
      return perluKonsultasi
          ? 'Perlu pemeriksaan lebih lanjut terkait risiko stunting'
          : 'Belum tampak tanda awal yang menonjol';
    }
    return perluKonsultasi
        ? 'Perlu pemeriksaan lebih lanjut terkait status gizi'
        : 'Belum tampak tanda awal gizi buruk yang menonjol';
  }

  String get ringkasan {
    if (type == QuizType.stunting) {
      return perluKonsultasi
          ? 'Beberapa jawaban mengarah pada tanda pertumbuhan yang perlu dipantau. '
              'Catat berat dan tinggi badan anak di buku KIA lalu jadwalkan konsultasi '
              'dengan dokter anak atau petugas posyandu.'
          : 'Berdasarkan jawaban Anda, belum banyak tanda awal stunting yang terlihat. '
              'Tetap pantau tinggi dan berat badan anak secara rutin setiap bulan di posyandu '
              'serta jaga asupan protein hewani.';
    }
    return perluKonsultasi
        ? 'Beberapa tanda fisik yang dipilih sebaiknya diperiksa langsung oleh tenaga '
            'kesehatan agar status gizi anak dapat diukur dengan akurat.'
        : 'Berdasarkan jawaban Anda, belum banyak tanda awal gizi buruk yang terlihat. '
            'Lanjutkan pola makan bergizi seimbang dan pemantauan rutin di buku KIA.';
  }

  List<String> get saranLangkah => type == QuizType.stunting
      ? const [
          'Bawa anak ke posyandu atau puskesmas untuk pengukuran tinggi dan berat badan.',
          'Catat hasil pengukuran pada grafik pertumbuhan di buku KIA.',
          'Pastikan menu harian memuat protein hewani seperti telur, ikan, ayam, atau hati ayam.',
        ]
      : const [
          'Lakukan penimbangan dan pengukuran lingkar lengan atas di posyandu atau puskesmas.',
          'Berikan makanan porsi kecil namun sering dengan sumber energi dan protein cukup.',
          'Segera periksa ke dokter bila anak tampak sangat lemas, bengkak, atau sulit minum.',
        ];
}
