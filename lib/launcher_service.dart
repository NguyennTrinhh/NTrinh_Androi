import 'package:url_launcher/url_launcher.dart';

class LauncherService {
  static Future<void> openWeb(String? url) async {
    if (url == null) return;

    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
