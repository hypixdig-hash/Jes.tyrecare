import 'dart:js_interop';
import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

Future<void> _downloadAsset({
  required String assetPath,
  required String mimeType,
  required String downloadName,
}) async {
  try {
    final ByteData data = await rootBundle.load(assetPath);
    final Uint8List bytes = data.buffer.asUint8List();

    final jsBytes = bytes.toJS;
    final blobParts = [jsBytes].toJS;
    final blob = web.Blob(blobParts, web.BlobPropertyBag(type: mimeType));
    final objectUrl = web.URL.createObjectURL(blob);

    final anchor = web.HTMLAnchorElement()
      ..href = objectUrl
      ..download = downloadName;
    web.document.body!.append(anchor);
    anchor.click();
    anchor.remove();

    web.URL.revokeObjectURL(objectUrl);
  } catch (_) {
    // Silently ignore — download is a bonus, not critical
  }
}

/// Downloads the giveaway entry image after form submission.
Future<void> triggerPosterDownload() {
  return _downloadAsset(
    assetPath: 'assets/images/art_of_rebirth.png',
    mimeType: 'image/png',
    downloadName: 'Art Of Rebirth.png',
  );
}

/// Downloads the campaign promo poster from the Giveaway section button.
Future<void> triggerCampaignPosterDownload() {
  return _downloadAsset(
    assetPath: 'assets/images/art_of_rebirth_poster.jpg',
    mimeType: 'image/jpeg',
    downloadName: 'Art Of Rebirth Poster.jpg',
  );
}
