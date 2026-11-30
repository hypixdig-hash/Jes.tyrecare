import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(const JesTyrecareApp());
}

class JesTyrecareApp extends StatelessWidget {
  const JesTyrecareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ART OF REBIRTH — JES Tyre Care x MAYINARC',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      scrollBehavior: const _WebScrollBehavior(),
    );
  }
}

/// Enables mouse drag scrolling on web/desktop.
class _WebScrollBehavior extends ScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.mouse,
        PointerDeviceKind.touch,
        PointerDeviceKind.stylus,
      };
}
