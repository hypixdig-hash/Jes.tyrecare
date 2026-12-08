import 'dart:js_interop';
import 'package:web/web.dart' as web;

/// Submits the ART OF REBIRTH giveaway entry directly to the linked Google Form.
class GoogleFormService {
  GoogleFormService._();

  static const String _formResponseUrl =
      'https://docs.google.com/forms/d/e/1FAIpQLSfbVg5JJw40YEmybmL7erAPdyCm_6i-RCTcfHhHvBidP19UiA/formResponse';

  static const String _nameEntry = 'entry.664873977';
  static const String _mobileEntry = 'entry.427275432';
  static const String _remarksEntry = 'entry.1742000761';

  static Future<bool> submitGiveawayEntry({
    required String name,
    required String mobileNumber,
    required String remarks,
  }) async {
    try {
      final formData = web.FormData();
      formData.append(_nameEntry, name.toJS);
      formData.append(_mobileEntry, mobileNumber.toJS);
      formData.append(_remarksEntry, remarks.toJS);

      final init = web.RequestInit(
        method: 'POST',
        mode: 'no-cors',
        body: formData,
      );

      await web.window.fetch(_formResponseUrl.toJS, init).toDart;
      return true;
    } catch (_) {
      return false;
    }
  }
}
