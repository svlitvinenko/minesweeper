import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';
import 'package:minesweeper/src/util/function_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class Logo extends StatelessWidget {
  const Logo({
    required this.isAuthorEnabled,
    super.key,
  });

  final bool isAuthorEnabled;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Column(
        children: [
          Align(
            child: Image.asset(
              'assets/images/flag.png',
              width: Spaces.giantExtent * 2,
              height: Spaces.giantExtent * 2,
            ),
          ),
          Text(
            'Minesweeper',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          if (isAuthorEnabled) ...[
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'by\u00A0',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  TextSpan(
                    text: 'svlit.dev',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.blueAccent.shade700,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blueAccent.shade700,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        launchUrl(
                          Uri.parse('https://svlit.dev'),
                          mode: LaunchMode.externalApplication,
                        );
                      }.withHapticFeedBack,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
