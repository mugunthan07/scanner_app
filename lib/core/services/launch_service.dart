import 'package:url_launcher/url_launcher.dart';

class LauncherService {
  Future<void> launch(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw Exception("Cannot launch $url");
    }
  }
}