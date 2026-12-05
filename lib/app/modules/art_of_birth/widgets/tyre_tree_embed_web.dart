import 'dart:js_interop';
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

web.HTMLIFrameElement? _activeTyreTreeIframe;
int _viewCounter = 0;

/// Embeds the transparent 3D WebGL `tyre-tree-animation.html` iframe.
class TyreTreeEmbed extends StatefulWidget {
  final double height;
  final String position;

  const TyreTreeEmbed({
    super.key,
    this.height = 540,
    this.position = 'center',
  });

  @override
  State<TyreTreeEmbed> createState() => _TyreTreeEmbedState();
}

class _TyreTreeEmbedState extends State<TyreTreeEmbed> {
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewCounter++;
    _viewType = 'tyre-tree-iframe-${widget.position}-$_viewCounter';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final iframe = web.HTMLIFrameElement()
        ..src = 'tyre-tree-animation.html?position=${widget.position}&hold=4&autoplay=1&loop=1'
        ..title = 'Tyre tree animation'
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.border = '0'
        ..style.background = 'transparent'
        ..style.colorScheme = 'light'
        ..style.pointerEvents = 'none';
      _activeTyreTreeIframe = iframe;
      return iframe;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: widget.height,
      child: HtmlElementView(viewType: _viewType),
    );
  }
}

/// Triggers a replay of the 3D tyre tree animation via `postMessage`.
void replayTyreTreeAnimation() {
  _activeTyreTreeIframe?.contentWindow?.postMessage('tyre-tree:play'.toJS, '*'.toJS);
}
