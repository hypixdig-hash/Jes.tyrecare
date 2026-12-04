import 'package:flutter/material.dart';
import 'tyre_tree_graphic.dart';

/// Non-web / test fallback for [TyreTreeEmbed].
class TyreTreeEmbed extends StatelessWidget {
  final double height;
  final String position;

  const TyreTreeEmbed({
    super.key,
    this.height = 520,
    this.position = 'center',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: const Center(
        child: TyreTreeGraphic(width: 240, height: 320),
      ),
    );
  }
}

void replayTyreTreeAnimation() {}
