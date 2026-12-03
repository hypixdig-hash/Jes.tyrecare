import 'package:web/web.dart' as web;

/// Opens [url] in a new browser tab on Flutter Web.
void openExternalUrl(String url) {
  web.window.open(url, '_blank');
}
