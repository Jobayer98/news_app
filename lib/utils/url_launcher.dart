import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

class UrlLauncher {
  static Future<void> launchUrl(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      if (await launcher.canLaunchUrl(uri)) {
        await launcher.launchUrl(
          uri,
          mode: launcher.LaunchMode.externalApplication,
        );
      } else {
        if (context.mounted) {
          _showError(context, 'Could not launch URL');
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showError(context, 'Error opening URL');
      }
    }
  }

  static void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }
}
