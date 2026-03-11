import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final bool lightText;

  const AppLogo({super.key, this.size = 48, this.showText = true, this.lightText = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/fittrail logo.png',
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
        if (showText) ...[
          const SizedBox(width: 10),
          RichText(
            text: TextSpan(children: [
              TextSpan(
                text: 'Fit',
                style: TextStyle(
                  fontSize: size * 0.44,
                  fontWeight: FontWeight.w900,
                  color: lightText ? Colors.white : AppTheme.primary,
                ),
              ),
              TextSpan(
                text: 'Trail',
                style: TextStyle(
                  fontSize: size * 0.44,
                  fontWeight: FontWeight.w400,
                  color: lightText ? Colors.white70 : AppTheme.secondary,
                ),
              ),
            ]),
          ),
        ],
      ],
    );
  }
}
