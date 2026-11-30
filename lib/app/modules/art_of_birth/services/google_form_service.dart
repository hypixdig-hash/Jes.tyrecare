import 'google_form_sender_stub.dart'
    if (dart.library.js_interop) 'google_form_sender_web.dart' as sender;

/// Submits giveaway entries directly to the JES Tyre Care Google Form.
///
/// Replace the three `entry.*` IDs below with the IDs from your
/// Google Form pre-filled link (`?usp=pp_url&entry.XXXX=...`).
class GoogleFormService {
  GoogleFormService._();

  static const String _formResponseUrl =
      'https://docs.google.com/forms/d/e/1FAIpQLSfbVg5JJw40YEmybmL7erAPdyCm_6i-RCTcfHhHvBidP19UiA/formResponse';

  // TODO: Replace with your 3 Google Form entry IDs from "Get pre-filled link"
  static const String nameEntryId = 'entry.REPLACE_WITH_NAME_ID';
  static const String mobileEntryId = 'entry.REPLACE_WITH_MOBILE_ID';
  static const String remarksEntryId = 'entry.REPLACE_WITH_REMARKS_ID';

  static Future<bool> submitGiveawayEntry({
    required String name,
    required String mobile,
    required String instagramHandle,
    String vehicleModel = '',
  }) async {
    final vehiclePart = vehicleModel.trim().isNotEmpty
        ? ' | Car: ${vehicleModel.trim()}'
        : '';
    final remarks = 'IG: ${instagramHandle.trim()}$vehiclePart';

    return sender.sendGoogleFormPost(
      url: _formResponseUrl,
      fields: {
        nameEntryId: name.trim(),
        mobileEntryId: mobile.trim(),
        remarksEntryId: remarks,
      },
    );
  }
}
