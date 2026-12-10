import 'package:material_ui/material_ui.dart';

import 'index.dart';

/// A Romantic Bouncing Text
/// Ideally it is a [RichText] to control the paragraph easier.
/// The helper method [createAnimatedBouncingSpans] is used to create its child spans.
/// [mode] : determine how does the animation act.
/// [text] : each character will be convert to [AnimatedBouncingWidget].
/// [textStyle] : see [Text.style].
/// [characterDuration] : duration to animate a character, it will be used as [AnimatedBouncingWidget.duration].
/// [characterDelay] : duration to delay before animating a character.
/// [onEnd] : see [AnimatedBouncingWidget.onEnd].
/// [textAlign] : see [RichText.textAlign].
class AnimatedBouncingText extends StatelessWidget {
  /// Determines how the animation acts.
  final BouncingTextModes mode;

  /// The text to animate. Each character is wrapped in an [AnimatedBouncingWidget].
  final String text;

  /// The style applied to every character.
  final TextStyle textStyle;

  /// Duration of the bouncing animation of a single character.
  final Duration characterDuration;

  /// Delay between the animations of consecutive characters.
  final Duration characterDelay;

  /// Called when the last character finishes its animation.
  final Function? onEnd;

  /// How the text is aligned horizontally.
  final TextAlign textAlign;

  /// Constructor.
  const AnimatedBouncingText({
    super.key,
    required this.text,
    required this.textStyle,
    this.characterDuration = const Duration(milliseconds: 1000),
    this.characterDelay = const Duration(milliseconds: 300),
    this.mode = BouncingTextModes.sequenceOneTime,
    this.onEnd,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: textStyle,
        children: createAnimatedBouncingSpans(
          text: text,
          textStyle: textStyle,
          mode: mode,
          characterDuration: characterDuration,
          characterDelay: characterDelay,
          onEnd: onEnd,
        ),
      ),
    );
  }
}
