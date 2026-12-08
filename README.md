# jes_tyrecare_website

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Giveaway deployment on jestyres.com

The Flutter website confirms an entry only after `/api/giveaway.php`
returns a Google Forms response ID. Set up the backend before uploading the
new Flutter build to MilesWeb.

1. As an editor of the giveaway Google Form, open its Apps Script project and
   copy in [giveaway.gs](server/apps-script/giveaway.gs). In **Project Settings →
   Script properties**, set `GIVEAWAY_FORM_ID` to the ID from the form's **edit**
   URL (`/forms/d/<id>/edit`). Run `listGiveawayFormItems` in the editor and
   authorize it. Set `GIVEAWAY_NAME_ITEM_ID`, `GIVEAWAY_PHONE_ITEM_ID`, and
   `GIVEAWAY_REMARKS_ITEM_ID` to the corresponding IDs in the execution log.
2. Set `GIVEAWAY_SHARED_SECRET` to a random secret of at least 32 bytes. Deploy the
   script as a **Web app**, select **Execute as me**, and allow **Anyone** so the
   MilesWeb server can call it using the shared secret. Copy the deployment's
   `https://script.google.com/macros/s/.../exec` URL.
3. Use PHP 8.1 or newer with cURL on MilesWeb. Make `GIVEAWAY_SCRIPT_URL` and
   `GIVEAWAY_SHARED_SECRET` available to PHP as server-side environment variables.
   Use the deployment URL and the same secret as in Apps Script. Upload
   [giveaway.php](server/milesweb/api/giveaway.php) to the domain's document root
   under `api/`. Keep the secret out of the Flutter build and public files.
4. Run `flutter build web --release` and upload the contents of `build/web`
   to the document root on MilesWeb. Keep the `api/` directory in place when
   replacing the static files.
5. From a signed-out browser, submit a labeled test entry with an approved phone
   number and check that it appears under **Responses** in Google Forms. Confirm
   that the website displays success and downloads the poster. Exclude the test
   entry from the draw.

The script adds an entry reference to the Google Form remarks so it can
recognize a retry of the same submission. Retry protection applies to the same
entry data within the same loaded page for up to 24 hours.

### Email alerts

Set `GIVEAWAY_ALERT_EMAIL` to the address that should receive alerts and verify
that PHP `mail()` is available on the MilesWeb account. Valid requests whose
saves cannot be confirmed produce an error log entry and at most one email per
10 minutes on that server. The email includes the time, request ID, and
failure reason. Customer details are excluded.

To test delivery on a staging copy, temporarily unset `GIVEAWAY_SCRIPT_URL`
and submit a labeled test entry. Verify the form shows the retry message, PHP
logs the failure, and the alert arrives. Submit again within 10 minutes to
check the cooldown, restore the URL, and verify a successful test entry.
