import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens an external HTTP/HTTPS URL in a new browser tab on web (`_blank`)
/// or in the system browser on mobile/desktop, keeping Yaadein open.
Future<void> launchExternalLink(BuildContext context, String? rawUrl) async {
  final cleaned = rawUrl?.trim();
  if (cleaned == null || cleaned.isEmpty) return;

  final uri = Uri.tryParse(cleaned);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid link: $cleaned')),
      );
    }
    return;
  }

  var launched = false;
  try {
    launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  } catch (_) {
    launched = false;
  }

  if (!launched && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open link: $cleaned')),
    );
  }
}
