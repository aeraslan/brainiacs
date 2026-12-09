// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Brainiacs';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonMenu => 'Ana Menü';

  @override
  String get commonScore => 'Puan';

  @override
  String get commonClear => 'C';

  @override
  String get commonScrollForMore => 'Daha fazlası için kaydır';

  @override
  String get commonDismiss => 'Kapat';

  @override
  String get menuSubtitle => 'Beynini çalıştır. Zamana karşı kazan.';

  @override
  String get menuNewGame => 'Yeni Oyun';

  @override
  String get menuPractice => 'Antrenman';

  @override
  String get menuMyProgress => 'Gelişimim';

  @override
  String get menuSettings => 'Ayarlar';

  @override
  String get menuSettingsTooltip => 'Ayarlar';

  @override
  String get practiceTitle => 'Antrenman';

  @override
  String get practiceQuickOps => 'Hızlı Hesaplama';

  @override
  String get practiceMissingOp => 'Eksik İşlem';

  @override
  String get practiceCards => 'Kart Eşleştirme';

  @override
  String get practiceRecall => 'Sırayı Hatırla';

  @override
  String get practiceCubeCount => 'Küpleri Say';

  @override
  String get practiceBalance => 'Denge Bulmacası';

  @override
  String get practiceAsteroids => 'Görsel Sıralama';

  @override
  String get practiceColorClash => 'Renk Çatışması';

  @override
  String get rankDecayTitle => 'Zihin paslanıyor!';

  @override
  String get rankDecayBody =>
      'Zihnin paslanıyor! Bir haftadan uzun süredir antrenman yapmadığın için rütben düştü. Geri kazanma zamanı!';

  @override
  String get rankDecayCta => 'Antrenman yapalım!';

  @override
  String get rankDecayDismiss => 'Rütbe düşüş bildirimini kapat';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsSystemDefault => 'Sistem Varsayılanı';

  @override
  String get settingsEnglish => 'English';

  @override
  String get settingsTurkish => 'Türkçe';

  @override
  String get settingsAudio => 'Ses';

  @override
  String get settingsMusic => 'Müzik';

  @override
  String get settingsMusicDescription => 'Arka plan müziği';

  @override
  String get settingsSoundEffects => 'Ses Efektleri';

  @override
  String get settingsSoundEffectsDescription =>
      'Oyun sesleri ve geri bildirimler';

  @override
  String get pauseTitle => 'Duraklatıldı';

  @override
  String get pauseResume => 'Devam Et';

  @override
  String get pauseEndPractice => 'Antrenmanı Bitir';

  @override
  String get pauseQuitToMenu => 'Ana Menüye Dön';

  @override
  String get pauseMusic => 'Müzik';

  @override
  String get pauseSoundEffects => 'Ses Efektleri';

  @override
  String get pauseDismiss => 'Duraklatma menüsünü kapat';

  @override
  String get pausePenaltyFirstFree =>
      'İlk duraklatma ücretsiz. Süre cezası yok.';

  @override
  String pausePenaltyResuming(int seconds) {
    return 'Devam edince $seconds saniye düşülecek. Her ek duraklatmada ceza 1 saniye artar.';
  }

  @override
  String get pausePenaltyAutomatic =>
      'Oyun otomatik duraklatıldı. Süre cezası yok.';

  @override
  String get tutorialHowToPlay => 'NASIL OYNANIR?';

  @override
  String get tutorialWatchFirst => 'ÖNCE İZLE';

  @override
  String get tutorialPlay => 'OYNA!';

  @override
  String get tutorialQuickMathTitle => 'Hızlı Hesaplama';

  @override
  String get tutorialQuickMathSubtitle => 'İşlemi olabildiğince hızlı çöz.';

  @override
  String get tutorialQuickMathStep1 => 'Ekrandaki matematik işlemini çöz.';

  @override
  String get tutorialQuickMathStep2 => 'Cevabını tuşlayarak gir.';

  @override
  String get tutorialQuickMathStep3 =>
      'Doğru cevaplarla daha zor işlemlere geç.';

  @override
  String get tutorialMissingOperatorTitle => 'Eksik İşlem';

  @override
  String get tutorialMissingOperatorSubtitle =>
      'Denklemi tamamlayan işlemi bul.';

  @override
  String get tutorialMissingOperatorStep1 => 'Eksik matematiksel işlemi seç.';

  @override
  String get tutorialMissingOperatorStep2 =>
      'Doğru cevaplarla daha zor sorulara geç.';

  @override
  String get tutorialMissingOperatorStep3 => 'Hızlı düşün, doğru cevapla!';

  @override
  String get tutorialCardMatchTitle => 'Kart Eşleştirme';

  @override
  String get tutorialCardMatchSubtitle => 'Kartları ezberle, eşlerini bul.';

  @override
  String get tutorialCardMatchStep1 => 'Kartlar açıkken yerlerini ezberle.';

  @override
  String get tutorialCardMatchStep2 => 'Aynı olan iki kartı eşleştir.';

  @override
  String get tutorialCardMatchStep3 => 'Tüm çiftleri bul, yeni kartlara geç.';

  @override
  String get tutorialMatrixRecallTitle => 'Sırayı Hatırla';

  @override
  String get tutorialMatrixRecallSubtitle =>
      'Yanan karelerin sırasını aklında tut.';

  @override
  String get tutorialMatrixRecallStep1 =>
      'Karelerin hangi sırayla yandığını izle.';

  @override
  String get tutorialMatrixRecallStep2 => 'Aynı sırayla karelere dokun.';

  @override
  String get tutorialMatrixRecallStep3 => 'Her turda dizi biraz daha uzar.';

  @override
  String get tutorialCubeCountTitle => 'Küpleri Say';

  @override
  String get tutorialCubeCountSubtitle =>
      'Gizli olanlar dahil tüm küpleri say.';

  @override
  String get tutorialCubeCountStep1 => 'Görünen ve gizli küpleri say.';

  @override
  String get tutorialCubeCountStep2 => 'Toplam küp sayısını gir.';

  @override
  String get tutorialCubeCountStep3 =>
      'Doğru cevaplarla daha yüksek yığınlara geç.';

  @override
  String get tutorialBalanceLogicTitle => 'Denge Bulmacası';

  @override
  String get tutorialBalanceLogicSubtitle =>
      'Terazilere bak, en ağır nesneyi bul.';

  @override
  String get tutorialBalanceLogicStep1 =>
      'Terazilerin gösterdiği ağırlıkları karşılaştır.';

  @override
  String get tutorialBalanceLogicStep2 => 'En ağır nesneyi seç.';

  @override
  String get tutorialBalanceLogicStep3 =>
      'Doğru cevaplarla daha zor bulmacalara geç.';

  @override
  String get tutorialAsteroidsTitle => 'Görsel Sıralama';

  @override
  String get tutorialAsteroidsSubtitle =>
      'Sayıları veya harfleri doğru sırayla seç.';

  @override
  String get tutorialAsteroidsStep1 =>
      'Sayıları küçükten büyüğe, harfleri alfabetik sıraya göre seç.';

  @override
  String get tutorialAsteroidsStep2 =>
      'Doğru sırayı takip ederek tüm asteroitleri temizle.';

  @override
  String get tutorialAsteroidsStep3 =>
      'Doğru cevaplarla daha zor sıralamalara geç.';

  @override
  String get tutorialColorClashTitle => 'Renk Çatışması';

  @override
  String get tutorialColorClashSubtitle =>
      'Kurala göre kelimeye veya yazı rengine odaklan.';

  @override
  String get tutorialColorClashStep1 =>
      'Kelimeye mi, yazı rengine mi bakacağını kontrol et.';

  @override
  String get tutorialColorClashStep2 => 'Kurala uygun rengi seç.';

  @override
  String get tutorialColorClashStep3 =>
      'Doğru cevaplarla daha zor sorulara geç.';

  @override
  String get countdownGo => 'BAŞLA!';

  @override
  String get countdownGetReady => 'Hazır ol';

  @override
  String get countdownLetsPlay => 'Haydi oynayalım';

  @override
  String get countdownStartingSoon => 'Birazdan başlıyor';

  @override
  String get cardMatchWrong => 'Yanlış!';

  @override
  String get cardMatchMemorize => 'Kartları ezberle...';

  @override
  String get matrixRecallWatch => 'Sırayı izle...';

  @override
  String get matrixRecallYourTurn => 'Sıra sende!';

  @override
  String get matrixRecallWatchHeading => 'ÖNCE İZLE';

  @override
  String get matrixRecallWatchInstruction => 'Sırayı izle, henüz dokunma.';

  @override
  String get matrixRecallPlayHeading => 'SIRA SENDE!';

  @override
  String get matrixRecallPlayInstruction => 'Karelere aynı sırayla dokun.';

  @override
  String get matrixRecallRetryInstruction => 'Aynı diziyi tekrar izle.';

  @override
  String matrixRecallSequenceLength(int length) {
    return 'DİZİ $length';
  }

  @override
  String get colorClashMatchColor => 'RENGE bak!';

  @override
  String get colorClashMatchText => 'YAZIYI oku!';

  @override
  String get colorClashRed => 'Kırmızı';

  @override
  String get colorClashBlue => 'Mavi';

  @override
  String get colorClashGreen => 'Yeşil';

  @override
  String get colorClashYellow => 'Sarı';

  @override
  String get colorClashPink => 'Pembe';

  @override
  String get colorClashPurple => 'Mor';

  @override
  String get asteroidOne => 'BİR';

  @override
  String get asteroidTwo => 'İKİ';

  @override
  String get asteroidThree => 'ÜÇ';

  @override
  String get asteroidFour => 'DÖRT';

  @override
  String get asteroidFive => 'BEŞ';

  @override
  String get asteroidSix => 'ALTI';

  @override
  String get asteroidSeven => 'YEDİ';

  @override
  String get asteroidEight => 'SEKİZ';

  @override
  String get asteroidNine => 'DOKUZ';

  @override
  String get asteroidTen => 'ON';

  @override
  String get asteroidEleven => 'ON BİR';

  @override
  String get asteroidTwelve => 'ON İKİ';

  @override
  String get asteroidThirteen => 'ON ÜÇ';

  @override
  String get asteroidFourteen => 'ON DÖRT';

  @override
  String get asteroidFifteen => 'ON BEŞ';

  @override
  String get asteroidSixteen => 'ON ALTI';

  @override
  String get asteroidSeventeen => 'ON YEDİ';

  @override
  String get asteroidEighteen => 'ON SEKİZ';

  @override
  String get asteroidNineteen => 'ON DOKUZ';

  @override
  String get asteroidTwenty => 'YİRMİ';

  @override
  String get hudPauseHome => 'Duraklatma menüsü';

  @override
  String hudTimePenalty(int seconds) {
    return '-${seconds}sn';
  }

  @override
  String get categoryMath => 'Matematik';

  @override
  String get categoryMemory => 'Hafıza';

  @override
  String get categoryAnalytic => 'Analitik';

  @override
  String get categoryVisual => 'Görsel';

  @override
  String get timesUpTitle => 'Süre Doldu!';

  @override
  String get scoreGameOver => 'Oyun Bitti';

  @override
  String get scoreTimeUp => 'Süre Doldu!';

  @override
  String get scoreFinalScore => 'Toplam Puan';

  @override
  String get scorePlayAgain => 'Tekrar Oyna';

  @override
  String get scoreThisRun => 'Bu Oyun';

  @override
  String get scoreNewHighScore => 'Yeni rekor';

  @override
  String get scoreNewRankUnlocked => 'Yeni Rütbe Açıldı!';

  @override
  String get scoreYourRank => 'Bu Oyundaki Rütben';

  @override
  String get scoreNice => 'Devam Et';

  @override
  String get scoreDismissRankReveal => 'Rütbe gösterimini kapat';

  @override
  String rankOf(int number, int total) {
    return 'Rütbe $number/$total';
  }

  @override
  String get rankTopReached => 'En yüksek rütbeye ulaşıldı';

  @override
  String rankNext(String name) {
    return 'Sonraki Rütbe: $name';
  }

  @override
  String rankScoreRequirement(int score) {
    return 'Bir oyunda $score+ skor yap';
  }

  @override
  String rankThisRunProgress(String runScore, String nextScore) {
    return 'Bu Oyundaki Puanın: $runScore / $nextScore';
  }

  @override
  String get rankViewAll => 'Tüm Rütbeler';

  @override
  String get rankAllRanks => 'Tüm Rütbeler';

  @override
  String get rankYou => 'SEN';

  @override
  String rankLadderEntry(int number, int score) {
    return 'Rütbe $number · $score+ puan';
  }

  @override
  String rankLadderExplainer(int days) {
    return 'Rütbeni korumak için en az $days günde bir antrenman yap. Antrenman oyunları sayılmaz.';
  }

  @override
  String get rankDefendToday => 'bugün koru';

  @override
  String rankDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String rankDefendChipNew(String name) {
    return 'Yeni tutulan rütbe: $name — bugün koru!';
  }

  @override
  String rankDefendChipDefend(String name, String status) {
    return '$name — $status';
  }

  @override
  String rankDefendChipDefended(String name, String status) {
    return '$name korundu — $status';
  }

  @override
  String rankDefendChipHeld(String name, String status) {
    return 'Mevcut Rütben: $name · $status';
  }

  @override
  String get rankRevealPromotionHeading => 'YENİ RÜTBE KAZANDIN!';

  @override
  String get rankRevealDefendedHeading => 'RÜTBENİ KORUDUN!';

  @override
  String get rankRevealSessionHeading => 'BU OYUNDAKİ RÜTBEN';

  @override
  String get rankDormantMindName => 'Tek Hücreli Yaşam Formu';

  @override
  String get rankDormantMindDescription =>
      'Evrim uzun bir yolculuk. Sen daha yeni başladın.';

  @override
  String get rankMindApprenticeName => 'Beyin Hücresi Aranıyor';

  @override
  String get rankMindApprenticeDescription =>
      'Kayıp ilanı verildi. Henüz bir iz yok.';

  @override
  String get rankActiveNeuronName => 'Neandertal';

  @override
  String get rankActiveNeuronDescription =>
      'Ateşi bulduk. Şimdi sıra hesap makinesinde.';

  @override
  String get rankSharpIntellectName => 'Zeki Ama Çalışmıyor';

  @override
  String get rankSharpIntellectDescription =>
      'Veli toplantısının değişmeyen yıldızı.';

  @override
  String get rankAnalyticMindName => 'Annesinin Dahisi';

  @override
  String get rankAnalyticMindDescription =>
      'Aile WhatsApp grubunun bilim danışmanı.';

  @override
  String get rankQuantumBrainName => 'Kuantum Kafa';

  @override
  String get rankQuantumBrainDescription =>
      'Beynin başka bir boyutta çalışıyor.';

  @override
  String get rankSynapseLordName => 'NASA Beni Arıyor';

  @override
  String get rankSynapseLordDescription =>
      'Üç kez aradılar. Meşgule attın, Sudoku çözüyordun.';

  @override
  String get rankBrainiacName => 'Brainiac';

  @override
  String get rankBrainiacDescription =>
      'Yapay zekâ sana soru soruyor. Biz de biraz korkuyoruz.';

  @override
  String get progressTitle => 'Gelişimim';

  @override
  String get progressGamesPlayed => 'Oynanan Oyun';

  @override
  String get progressPersonalBest => 'Kişisel Rekor';

  @override
  String get progressLatestScore => 'Son Skor';

  @override
  String get progressAverageScore => 'Ortalama Skor';

  @override
  String get progressLast10Runs => 'Son 10 tur';

  @override
  String get progressCategoryRecords => 'Kategori Rekorları';

  @override
  String get progressRecentPerformance => 'Son Performans';

  @override
  String get progressEmptyTitle => 'Gelişimin burada başlıyor!';

  @override
  String get progressEmptyBody =>
      'Performans geçmişini oluşturmaya başlamak için bir sonraki Yeni Oyun oturumunu tamamla.';

  @override
  String get progressLegacyNote =>
      'Ayrıntılı skor takibi bir sonraki tamamlanan oyunla başlar.';

  @override
  String get progressEmDash => '—';

  @override
  String progressRunLabel(int number) {
    return 'Tur $number';
  }

  @override
  String progressDaysStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gün',
      one: '1 Gün',
    );
    return '$_temp0';
  }
}
