/// Exact URLs and asset paths extracted from the live site.
class SiteUrls {
  SiteUrls._();

  // External social & contact URLs (Home)
  static const String youtubeHome = 'https://www.youtube.com/@manhajulhidaya';
  static const String instagramHome = 'https://www.instagram.com/manhajulhidaya';
  static const String facebookHome = 'https://www.facebook.com/manhajulhidaya';

  // External social URLs (Projects page)
  static const String youtubeProjects =
      'https://youtube.com/@manhajulhidaya2?si=eXE_l7JYoqZ1WS6E';
  static const String instagramProjects =
      'https://www.instagram.com/manhajul_hidaya?igsh=emo2cWhvd3kydGho';

  // Direct contact & WhatsApp
  static const String whatsappUrl = 'https://wa.me/919895580156';
  static const String phoneTel = 'tel:+919895580156';
  static const String emailMailto = 'mailto:manhajulhidayacm@gmail.com';
  static const String googleMapsEmbed =
      'https://maps.google.com/maps?q=Nediyiruppu,+Malappuram,+Kerala&t=&z=13&ie=UTF8&iwloc=&output=embed';
  static const String googleMapsOpen =
      'https://maps.google.com/maps?q=Nediyiruppu,+Malappuram,+Kerala';

  // Alif Gallery remote GitHub raw endpoints
  static const String galleryJsonBase =
      'https://raw.githubusercontent.com/shamil-ai/Grs/main/gallery.json';
  static const String galleryPhotoBase =
      'https://raw.githubusercontent.com/shamil-ai/Grs/main/';

  // Bundled assets mirroring live site paths
  static const String videoManhajul = 'assets/main/main/manhajul.webm';
  static const String logoGreenCalligraphy = 'assets/main/main/caligraphy-dars-g.png';
  static const String logoWhiteCalligraphy = 'assets/main/main/caligraphy-dars-w.png';
  // TODO(UNVERIFIED): Logo-w.png and Logo-b.png return 404 on live server; footer HTML falls back to logo.png
  static const String logoEmblem = 'assets/main/main/logo.png';
  static const String directorImage = 'assets/main/main/usthad.jpg';
  static const String aboutImage = 'assets/main/main/dars.jpg';

  static const List<String> festHomeImages = [
    'assets/main/festhome/festhome1.png',
    'assets/main/festhome/festhome2.png',
    'assets/main/festhome/festhome3.png',
    'assets/main/festhome/festhome4.png',
  ];
}
