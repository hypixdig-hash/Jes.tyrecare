import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

class GoogleFormService {
  GoogleFormService._();

  static (String, String, String)? _pendingEntry;
  static String? _requestId;

  static Future<String?> submitGiveawayEntry({
    required String name,
    required String mobileNumber,
    required String remarks,
  }) async {
    try {
      final entry = (name, mobileNumber, remarks);
      if (_pendingEntry != entry) {
        _requestId = '${DateTime.now().millisecondsSinceEpoch}-${web.window.crypto.randomUUID()}';
        _pendingEntry = entry;
      }

      final headers = web.Headers()..set('Content-Type', 'application/json');
      final response = await web.window.fetch(
        '/api/giveaway.php'.toJS,
        web.RequestInit(
          method: 'POST',
          headers: headers,
          body: jsonEncode({
            'requestId': _requestId,
            'name': name,
            'mobileNumber': mobileNumber,
            'remarks': remarks,
          }).toJS,
          signal: web.AbortSignal.timeout(35000),
        ),
      ).toDart;
      if (!response.ok) return null;

      final result = jsonDecode((await response.text().toDart).toDart);
      if (result is! Map<String, dynamic> || result['ok'] != true) return null;
      final responseId = result['responseId'];
      if (responseId is! String || responseId.trim().isEmpty) return null;

      _pendingEntry = null;
      _requestId = null;
      return responseId;
    } catch (_) {
      return null;
    }
  }
}
