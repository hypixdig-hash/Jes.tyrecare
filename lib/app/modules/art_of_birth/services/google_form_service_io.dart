import 'package:flutter/foundation.dart';

/// Non-web fallback (used in tests and non-web targets).
Future<void> submitToGoogleForm({
  required String formResponseUrl,
  required Map<String, String> fields,
}) async {
  debugPrint('Google Form submission (non-web stub): $formResponseUrl -> $fields');
}
