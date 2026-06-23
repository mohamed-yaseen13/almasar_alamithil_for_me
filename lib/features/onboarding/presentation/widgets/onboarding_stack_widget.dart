import 'package:almasar_alamithil/core/widgets/skip_button.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';

class OnboardingStackWidget extends StatelessWidget {
  final String image;
  final Function() onPressed;

  const OnboardingStackWidget({
    super.key,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(top: 0, right: 0, left: 0, child: SvgWidget(svg: image)),
        SkipButton(onPressed: onPressed),
      ],
    );
  }
}
