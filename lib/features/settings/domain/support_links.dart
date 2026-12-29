/// Single source of truth for Al-Ribat voluntary support & community links.
///
/// Android Google Play builds intentionally route voluntary contributions
/// through [donationHubUrl] (Option A — Web Hub) rather than direct in-app
/// third-party checkout buttons to stay compliant with Play Payments Policy.
abstract final class SupportLinks {
  static const String donationHubUrl = 'https://al-ribat.pages.dev/#support';
  static const String personalDonationUrl =
      'https://mostafayasser.online/donation/';
  static const String paypalUrl = 'https://paypal.me/mostafayasserdev';
  static const String patreonUrl = 'https://www.patreon.com/mostafayasser';
  static const String instapayUrl =
      'https://ipn.eg/S/mostafayasserdev/instapay/0TMgfK';
  static const String instapayHandle = 'mostafayasserdev';
  static const String vodafoneCashUrl = 'http://vf.eg/vfcash?id=mt&qrId=DBsLLW';
  static const String suggestMethodUrl =
      'https://mostafayasser.online/client/suggest-donation/';
  static const String feedbackUrl = 'https://mostafayasser.online/feedback/';
  static const String websiteUrl = 'https://al-ribat.pages.dev';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.mostafayasser.alribat.app';

  /// Returns a Google Play link tagged with an Install Referrer `utm_source`
  /// so organic shares and templates can be attributed in Play Console.
  static String playStoreUrlWithSource(String utmSource) =>
      '$playStoreUrl&referrer=utm_source%3D${Uri.encodeQueryComponent(utmSource)}';
}
