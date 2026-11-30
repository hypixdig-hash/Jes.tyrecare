/// Platform-agnostic interface for submitting the giveaway form to Google Forms.
Future<void> submitToGoogleForm({
  required String formResponseUrl,
  required Map<String, String> fields,
}) {
  throw UnsupportedError('submitToGoogleForm is not implemented on this platform.');
}
