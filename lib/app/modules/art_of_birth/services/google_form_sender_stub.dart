Future<bool> sendGoogleFormPost({
  required String url,
  required Map<String, String> fields,
}) async {
  // Non-web fallback (e.g. widget tests / desktop).
  return true;
}
