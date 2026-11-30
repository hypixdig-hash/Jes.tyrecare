import 'dart:js_interop';
import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

/// Loads [assets/images/art_of_rebirth.jpg] from Flutter's asset bundle,
/// converts it to an Object-URL in the browser, clicks a hidden <a> link
/// and revokes the URL — this causes the browser to save the file as
/// "Art Of Rebirth.png" (displayed filename) in the user's Downloads folder.
Future<void> triggerPosterDownload() async {
  try {
    final ByteData data =
        await rootBundle.load('assets/images/art_of_rebirth.jpg');
    final Uint8List bytes = data.buffer.asUint8List();

    // Build a Blob from the bytes
    final jsBytes = bytes.toJS;
    final blobParts = [jsBytes].toJS;
    final blob = web.Blob(blobParts, web.BlobPropertyBag(type: 'image/jpeg'));
    final objectUrl = web.URL.createObjectURL(blob);

    // Create a temporary <a> and click it
    final anchor = web.HTMLAnchorElement()
      ..href = objectUrl
      ..download = 'Art Of Rebirth.png';
    web.document.body!.append(anchor);
    anchor.click();
    anchor.remove();

    // Release the Object-URL
    web.URL.revokeObjectURL(objectUrl);
  } catch (_) {
    // Silently ignore — download is a bonus, not critical
  }
}
