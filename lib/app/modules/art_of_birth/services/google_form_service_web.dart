import 'dart:js_interop';
import 'dart:js_interop_unsafe';

/// Submits form data to a Google Form `formResponse` endpoint from Flutter Web
/// using `fetch` with `mode: 'no-cors'` so browser CORS restrictions do not
/// block the POST request.
Future<void> submitToGoogleForm({
  required String formResponseUrl,
  required Map<String, String> fields,
}) async {
  final encodedBody = fields.entries
      .map(
        (e) =>
            '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}',
      )
      .join('&');

  final headers = JSObject();
  headers.setProperty(
    'Content-Type'.toJS,
    'application/x-www-form-urlencoded;charset=UTF-8'.toJS,
  );

  final options = JSObject();
  options.setProperty('method'.toJS, 'POST'.toJS);
  options.setProperty('mode'.toJS, 'no-cors'.toJS);
  options.setProperty('headers'.toJS, headers);
  options.setProperty('body'.toJS, encodedBody.toJS);

  final promise = globalContext.callMethod<JSPromise<JSAny?>>(
    'fetch'.toJS,
    formResponseUrl.toJS,
    options,
  );
  await promise.toDart;
}
