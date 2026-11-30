import 'dart:js_interop';
import 'package:web/web.dart' as web;

Future<bool> sendGoogleFormPost({
  required String url,
  required Map<String, String> fields,
}) async {
  try {
    final params = web.URLSearchParams();
    fields.forEach((key, value) {
      params.append(key, value);
    });

    final init = web.RequestInit(
      method: 'POST',
      mode: 'no-cors',
      body: params,
    );

    await web.window.fetch(url.toJS, init).toDart;
    return true;
  } catch (_) {
    return false;
  }
}
