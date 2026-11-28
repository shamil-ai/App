/// Exact site copy, data arrays, and messages copied from live HTML & JS.
class SiteContent {
  SiteContent._();

  /// Toggle for Check Results UI_ONLY placeholder previews.
  /// Matches live site behavior ("No Results Uploaded Yet") when false.
  static const bool kUseResultPlaceholders = false;

  // Brand & Top Bar
  static const String brandTitleUpper = 'MANHAJUL HIDAYA';
  static const String brandTitle = 'Manhajul Hidaya';
  static const String loginRegisterLabel = 'Login/Register';
  static const String candidateRole = 'Candidate';
  static const String loginLabel = 'Login';
  static const String registrationLabel = 'Registration';

  // Home Hero
  static const String heroTitle = "MANHAJUL HIDAYA\nDA'WA CAMPUS";
  static const String readMore = 'Read More';

  // Home Info Cards
  static const String manhajProjectsTitle = 'MANHAJ PROJECTS';
  static const String manhajProjectsDesc =
      'Manhaj Projects is a collection of various initiatives implemented by Manhajul Hidaya, aimed at the spiritual, educational, and literary development of the students...';
  static const String manhajFestivalTitle = 'MANHAJ FESTIVAL';
  static const String manhajFestivalDesc =
      'Alif (Manhaj Festival) is a premier arts and cultural festival organized by Manhajul Hidaya, dedicated to nurturing and showcasing the creative talents of its students.';

  // Home Director
  static const String directorSubTitle = 'DIRECTOR';
  static const String directorName = 'ALI ABDUNOOR BUKHARI POOKKOTTUR';
  static const String directorBio =
      'Usthad Ali Abdunnur Bukhari Pookkottur, a renowned Islamic scholar, orator, and educator from Kerala, India, is celebrated for his expertise in Islamic theology, jurisprudence, and the Arabic language. He has authored numerous insightful works on Islamic topics and delivered impactful lectures at various seminars and conferences, captivating audiences with his profound knowledge. Actively involved in Islamic education, he has taught at several institutions in Kerala, nurturing students and promoting Islamic values.';

  // Home Join Banner
  static const String admissionFormLabel = 'Admission Form';
  static const String joinNow = 'Join Now';

  // Home About
  static const String aboutUsSubTitle = 'ABOUT US';
  static const String aboutUsBody =
      'Manhajul Hidaya is an Islamic institution affiliated with Bukhari Islamic Dawah College. The institution aims to produce Islamic scholars who can contribute positively to society. To achieve this goal, Manhajul Hidaya offers language studies in English, Arabic, Urdu, and other languages. By providing these language studies, the institution enables students to gain a deeper understanding of Islamic texts, communicate effectively with people from diverse backgrounds, and spread the message of Islam globally.';

  // Home Counters
  static const List<StatCounterData> homeCounters = [
    StatCounterData(value: '100+', target: 100, suffix: '+', label: 'Alumni'),
    StatCounterData(value: '50+', target: 50, suffix: '+', label: 'Students'),
    StatCounterData(value: '2+', target: 2, suffix: '+', label: 'Institutions'),
    StatCounterData(value: '14+', target: 14, suffix: '+', label: 'Years'),
  ];

  // Home Testimonials
  static const String testimonialsSubTitle = 'TESTIMONIALS';
  static const String testimonialsHeading = 'What People Say';
  static const List<String> testimonials = [
    '"Affiliated with Bukhari Dawah College, Manhajul Hidaya creates scholars who benefit society. By teaching languages like Arabic, English, and Urdu, it helps students share the message of Islam globally."',
    '"The goal of Manhajul Hidaya is to raise inspiring Islamic scholars. Through multilingual education, it prepares students to spread the message of Islam across the globe."',
  ];

  // Home News
  static const String newsHeading = 'News';
  static const String newsDay = '04';
  static const String newsMonth = 'May';
  static const String newsTitle = 'Admission Open for 2026-27 Academic Year';
  static const String newsDesc =
      'Applications are invited for various courses at Manhajul Hidaya';
  static const String admissionDetails = 'Admission Details';

  // Home CTA Banner
  static const String ctaHeading = 'Get better opinion from our expert team.';
  static const String contactUsLabel = 'Contact Us';

  // Footer
  static const String footerDesc =
      'An institution dedicated to the synthesis of traditional values and dynamic contemporary educational advancements, nurturing a generation with values and quality education.';
  static const String footerAddress =
      'Al Manhajul Hidaya,\nNediyiruppu, Malappuram DT,\nKerala, India – 673638';
  static const String footerPhoneDisplay = '+91 9895580156';
  static const String footerEmail = 'manhajulhidayacm@gmail.com';
  static const String copyrightBrand = '© 2026 Al Manhajul Hidaya';
  static const String allRightsReserved = 'All Rights Reserved';
  static const String copyrightFullAdmission =
      "© 2026 Al Manhajul Hidaya Da'wa Campus | All Rights Reserved";
  static const String copyrightFullLogin =
      "© 2026 Al Manhajul Hidaya Da'wa Campus";
  static const String copyrightFullContact =
      '© 2026 Al Manhajul Hidaya | All Rights Reserved';

  // Chatbot UI
  static const String chatHeaderTitle = 'MANHAJ AI ASSISTANT';
  static const String chatWelcome =
      'മൻഹജുൽ ഹിദായയുടെ AI അസിസ്റ്റന്റിലേക്ക് സ്വാഗതം. നിങ്ങൾക്ക് എന്താണ് അറിയേണ്ടത്?';
  static const String chatInputHint = 'ചോദ്യങ്ങൾ ഇവിടെ ടൈപ്പ് ചെയ്യുക...';
  static const List<ChatQuickChip> chatQuickChips = [
    ChatQuickChip(label: 'അഡ്മിഷൻ', query: 'അഡ്മിഷൻ ഉണ്ടോ?'),
    ChatQuickChip(label: 'അലിഫ് ഫെസ്റ്റ്', query: 'എന്താണ് അലിഫ് ഫെസ്റ്റ്?'),
    ChatQuickChip(label: 'കോഴ്സുകൾ', query: 'കോഴ്സുകൾ ഏതൊക്കെയാണ്?'),
    ChatQuickChip(label: 'സ്ഥലം / ഫോൺ', query: 'മൻഹജുൽ ഹിദായ എവിടെയാണ്?'),
  ];

  // Manhaj Projects Page
  static const String projectsBannerTitle = 'MANHAJ PROJECTS';
  static const String projectsBannerSubtitle =
      'Nurturing values through quality activities';
  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'SABQ',
      description:
          'Interacting with students to enhance their educational engagement and personal development.',
      imageAsset: 'assets/main/projects/sabq.jpg',
    ),
    ProjectItem(
      title: "QUR'AN RECITATION",
      description:
          "Reciting Qur'an daily to instill spiritual discipline and proper pronunciation.",
      imageAsset: 'assets/main/projects/quran.jpg',
    ),
    ProjectItem(
      title: 'SPECIAL CLASS',
      description:
          'Conducting special classes for students to provide focused academic support.',
      imageAsset: 'assets/main/projects/special-class.jpg',
    ),
    ProjectItem(
      title: "HIZBUL QUR'AN",
      description:
          "Dedicated Qur'an teaching sessions focusing on memorization and understanding.",
      imageAsset: 'assets/main/projects/hizbul-quran.jpg',
    ),
    ProjectItem(
      title: 'KNOWLEDGE COURT',
      description:
          "A platform for improving students' literary skills through healthy academic debates.",
      imageAsset: 'assets/main/projects/knowledge-court.jpg',
    ),
    ProjectItem(
      title: 'LIBRARY',
      description:
          "Improving students' reading skills by providing access to a wide range of books.",
      imageAsset: 'assets/main/projects/library.jpg',
    ),
    ProjectItem(
      title: 'KUTHUB KHANA',
      description:
          'Studying the works and lives of renowned Islamic authors and scholars.',
      imageAsset: 'assets/main/projects/kuthub-khana.jpg',
    ),
    ProjectItem(
      title: 'ARABIC CALLIGRAPHY',
      description:
          'Teaching the beautiful art of Arabic calligraphy to interested students.',
      imageAsset: 'assets/main/projects/calligraphy.jpg',
    ),
    ProjectItem(
      title: 'LITERARY VENUES',
      description:
          'Practising students to confidently interact and present among people.',
      imageAsset: 'assets/main/projects/literary-venues.jpg',
    ),
  ];

  // Manhaj Festival Page
  static const String festHeroTitle = 'Alif 2k26';
  static const String festHeroSubtitle = 'manhaj art fiesta';
  static const String festCheckResults = 'Check Results';
  static const String festAboutTitle = 'ABOUT Fest';
  static const String festAboutDesc =
      'The "ALIF" Arts Festival is a captivating celebration of Islamic culture and creativity, showcasing the rich artistic heritage of the Muslim world. This vibrant festival features an array of exhibitions, performances, and workshops that highlight the beauty and diversity of Islamic art, including intricate calligraphy, stunning architecture, elegant textiles, and evocative poetry.';
  static const List<StatCounterData> festCounters = [
    StatCounterData(value: '2', target: 2, suffix: '', label: 'Days'),
    StatCounterData(value: '1', target: 1, suffix: '', label: 'Stages'),
    StatCounterData(value: '70', target: 70, suffix: '', label: 'programs'),
  ];
  static const String festWaitingTitle = 'WHAT IS WAITING FOR YOU?';
  static const String festWaitingDesc =
      'Alif Festival offers you an unforgettable adventure and colorful memories, literally.';
  static const String artFightBanner = 'ART FIGHT';
  static const String creativeArtsTitle = 'Creative Arts';
  static const List<String> creativeArtsItems = [
    'English Essay Writing',
    'Essay Writing',
    'Translation',
    'Poster Designing',
    "Spelling 'B'",
    'Poem Making',
    'Pencil Drawing',
    'Caption Writing',
    'Water Colouring',
    'Hifz',
    'Calligraphy',
    'Sarf Test',
  ];
  static const String stageEventsBanner = 'STAGE EVENTS';
  static const String stagePerformancesTitle = 'Stage Performances';
  static const List<String> stagePerformancesItems = [
    'Madh Song',
    "Qira'ath",
    'Arabic Elocution',
    'Khutba',
    'Thadrees',
    "Va'al",
    'Qawali',
    'Mala Recitation',
    'English Elocution',
    'Mappila Pattu',
  ];
  static const String resultsSubDesc =
      'Select category and item to view the latest results, or search below.';
  static const String resultsSearchHint =
      'Search program (e.g. Qiraath, Quiz)...';
  static const String noResultsUploadedText = 'No Results Uploaded Yet';
  static const String openAlifGallery = 'Open Alif Gallery';

  // Exact masterData from js/Manhajul-fest.js
  // TODO(UNVERIFIED): All 70 result PNG paths return HTTP 404 on manhajulhidaya.vercel.app
  static const Map<String, List<FestResultItem>> festMasterData = {
    'Senior': [
      FestResultItem(name: 'Qiraath', file: 'Results/senior/sn-qiraath.png'),
      FestResultItem(name: 'Speech Malayalam', file: 'Results/senior/sn-speech-mal.png'),
      FestResultItem(name: 'Speech English', file: 'Results/senior/sn-speech-eng.png'),
      FestResultItem(name: 'Speech Arabic', file: 'Results/senior/sn-speech-arb.png'),
      FestResultItem(name: "Va'al", file: 'Results/senior/sn-vaal.png'),
      FestResultItem(name: 'Madh Song', file: 'Results/senior/sn-madh-song.png'),
      FestResultItem(name: 'Mappilappattu', file: 'Results/senior/sn-mappilappattu.png'),
      FestResultItem(name: 'Thadrees', file: 'Results/senior/sn-thadrees.png'),
      FestResultItem(name: 'Hifz', file: 'Results/senior/sn-hifz.png'),
      FestResultItem(name: 'Essay Malayalam', file: 'Results/senior/sn-essay-mal.png'),
      FestResultItem(name: 'Essay English', file: 'Results/senior/sn-essay-eng.png'),
      FestResultItem(name: 'Essay Arabic', file: 'Results/senior/sn-essay-arb.png'),
      FestResultItem(name: 'Story Writing', file: 'Results/senior/sn-story-writing.png'),
      FestResultItem(name: 'Poem Writing', file: 'Results/senior/sn-poem-writing.png'),
      FestResultItem(name: 'Quiz', file: 'Results/senior/sn-quiz.png'),
      FestResultItem(name: 'Social Treat', file: 'Results/senior/sn-social-treat.png'),
      FestResultItem(name: 'Mushavara Alfiyya', file: 'Results/senior/sn-mushavara-alfiyya.png'),
      FestResultItem(name: 'Nahv Test', file: 'Results/senior/sn-nahv-test.png'),
      FestResultItem(name: 'E-Poster', file: 'Results/senior/sn-e-poster.png'),
      FestResultItem(name: 'Translation MAL - ARA', file: 'Results/senior/sn-translation-mal-ara.png'),
      FestResultItem(name: 'Kifayathul Avam', file: 'Results/senior/sn-kifayathul-avam.png'),
    ],
    'Junior': [
      FestResultItem(name: 'Qiraath', file: 'Results/junior/jn-qiraath.png'),
      FestResultItem(name: 'Speech Malayalam', file: 'Results/junior/jn-speech-mal.png'),
      FestResultItem(name: 'Speech English', file: 'Results/junior/jn-speech-eng.png'),
      FestResultItem(name: 'Speech Arabic', file: 'Results/junior/jn-speech-arb.png'),
      FestResultItem(name: "Va'al", file: 'Results/junior/jn-vaal.png'),
      FestResultItem(name: 'Madh Song', file: 'Results/junior/jn-madh-song.png'),
      FestResultItem(name: 'Hifz', file: 'Results/junior/jn-hifz.png'),
      FestResultItem(name: 'Swarf Test', file: 'Results/junior/jn-swarf-test.png'),
      FestResultItem(name: 'Essay Malayalam', file: 'Results/junior/jn-essay-mal.png'),
      FestResultItem(name: 'Essay English', file: 'Results/junior/jn-essay-eng.png'),
      FestResultItem(name: 'Essay Arabic', file: 'Results/junior/jn-essay-arb.png'),
      FestResultItem(name: 'Story Writing', file: 'Results/junior/jn-story-writing.png'),
      FestResultItem(name: 'Poem Writing', file: 'Results/junior/jn-poem-writing.png'),
      FestResultItem(name: 'Spelling Bee', file: 'Results/junior/jn-spelling-bee.png'),
      FestResultItem(name: 'Calligraphy', file: 'Results/junior/jn-calligraphy.png'),
      FestResultItem(name: 'Water Colour Drawing', file: 'Results/junior/jn-water-colour-drawing.png'),
      FestResultItem(name: 'Translation ENG - MAL', file: 'Results/junior/jn-translation-eng-mal.png'),
      FestResultItem(name: 'IQ Test', file: 'Results/junior/jn-iq-test.png'),
      FestResultItem(name: 'Caption Writing', file: 'Results/junior/jn-caption-writing.png'),
      FestResultItem(name: 'Quiz', file: 'Results/junior/jn-quiz.png'),
      FestResultItem(name: 'Hadith musabaqa', file: 'Results/junior/jn-Hadith-musabaqa.png'),
    ],
    'Sub Junior': [
      FestResultItem(name: 'Qiraath', file: 'Results/sub-junior/sj-qiraath.png'),
      FestResultItem(name: 'Speech Malayalam', file: 'Results/sub-junior/sj-speech-mal.png'),
      FestResultItem(name: 'Speech English', file: 'Results/sub-junior/sj-speech-eng.png'),
      FestResultItem(name: 'Madh Song', file: 'Results/sub-junior/sj-madh-song.png'),
      FestResultItem(name: "Na'at", file: "Results/sub-junior/sj-na'at.png"),
      FestResultItem(name: 'Swarf Test', file: 'Results/sub-junior/sj-swarf-test.png'),
      FestResultItem(name: 'Essay Malayalam', file: 'Results/sub-junior/sj-essay-mal.png'),
      FestResultItem(name: 'Essay English', file: 'Results/sub-junior/sj-essay-eng.png'),
      FestResultItem(name: 'Story Writing', file: 'Results/sub-junior/sj-story-writing.png'),
      FestResultItem(name: 'Poem Writing', file: 'Results/sub-junior/sj-poem-writing.png'),
      FestResultItem(name: 'Spelling Bee', file: 'Results/sub-junior/sj-spelling-bee.png'),
      FestResultItem(name: 'Quiz', file: 'Results/sub-junior/sj-quiz.png'),
      FestResultItem(name: 'Translation MAL - ENG', file: 'Results/sub-junior/sj-translaton-mal-eng.png'),
      FestResultItem(name: 'IQ Test', file: 'Results/sub-junior/sj-iq-test.png'),
      FestResultItem(name: 'Pencil Drawing', file: 'Results/sub-junior/sj-pencil-drawing.png'),
      FestResultItem(name: 'Caption Writing', file: 'Results/sub-junior/sj-caption-writing.png'),
    ],
    'General': [
      FestResultItem(name: 'Bilingual', file: 'Results/general/gn-bilingual.png'),
      FestResultItem(name: 'Book Discussion', file: 'Results/general/gn-book-discussion.png'),
      FestResultItem(name: 'Group Song A', file: 'Results/general/gn-group-song-a.png'),
      FestResultItem(name: 'Group Song B', file: 'Results/general/gn-group-song-b.png'),
      FestResultItem(name: 'Nasheeda', file: 'Results/general/gn-nasheeda.png'),
      FestResultItem(name: 'Qavali', file: 'Results/general/gn-qavali.png'),
      FestResultItem(name: 'Kuthuba', file: 'Results/general/gn-kuthuba.png'),
      FestResultItem(name: 'Maashira', file: 'Results/general/gn-maashira.png'),
      FestResultItem(name: 'Sports Magazine A', file: 'Results/general/gn-sports-magazine-a.png'),
      FestResultItem(name: 'Sports Magazine B', file: 'Results/general/gn-sports-magazine-b.png'),
      FestResultItem(name: 'Collage A', file: 'Results/general/gn-collash-a.png'),
      FestResultItem(name: 'Collage B', file: 'Results/general/gn-collash-b.png'),
    ],
  };

  // Admission Classes & Messages
  static const List<String> admissionClasses = [
    '8th Standard',
    '9th Standard',
    '11th Standard (Plus One)',
  ];
  static const String admissionDuplicateEmailMsg =
      'This email is already registered! Please go to Candidate Login.';
  static const String admissionSuccessMsg =
      'Registration Successful!\nAn email confirmation has been sent.\nPlease login using your Email and Password.';

  // Login Messages
  static const String loginInvalidMsg =
      'Invalid Email or Password! Please check your details or Register first.';

  // Dashboard Messages
  static const String dashboardAuthRequiredMsg =
      'Please login first to view your dashboard!';
  static const String dashboardLogoutConfirmMsg =
      'Are you sure you want to logout?';
  static const String dashboardAssignmentsMsg = 'No pending assignments.';
  static const String dashboardAnnouncement =
      'Your registration for the upcoming academic year is completed successfully. You can download your Digital ID Card below.';

  // Contact Messages
  static const String contactSuccessMsg =
      'Thank you! Your message has been sent successfully.';
}

class StatCounterData {
  final String value;
  final int target;
  final String suffix;
  final String label;

  const StatCounterData({
    required this.value,
    required this.target,
    required this.suffix,
    required this.label,
  });
}

class ChatQuickChip {
  final String label;
  final String query;

  const ChatQuickChip({required this.label, required this.query});
}

class ProjectItem {
  final String title;
  final String description;
  final String imageAsset;

  const ProjectItem({
    required this.title,
    required this.description,
    required this.imageAsset,
  });
}

class FestResultItem {
  final String name;
  final String file;

  const FestResultItem({required this.name, required this.file});
}
