import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'index.dart';

const _kLineBreakMark = '֍';
const _kLineBreakChar = '\n';
const _kSpaceChar = ' ';

/// These modes control how the [AnimatedBouncingText] animates.
enum BouncingTextModes {
  /// Bouncing each character sequentially then stop.
  sequenceOneTime,

  /// Bouncing each character randomly then loop.
  randomlyLoop,

  /// Bouncing each character randomly then stop.
  randomlyOneTime,
}

/// Basically, [AnimatedBouncingText] is a [RichText].
/// So this a helper method is used to create a list of [WidgetSpan].
/// Each item is a [AnimatedBouncingWidget].
/// [mode] : determine how does the animation act.
/// [text] : each character will be convert to [AnimatedBouncingWidget].
/// [textStyle] : see [Text.style].
/// [characterDuration] : duration to animate a character, it will be used as [AnimatedBouncingWidget.duration].
/// [characterDelay] : duration to delay before animating a character.
/// [onEnd] : see [AnimatedBouncingWidget.onEnd].
List<InlineSpan> createAnimatedBouncingSpans({
  required BouncingTextModes mode,
  required String text,
  required TextStyle textStyle,
  required Duration characterDuration,
  required Duration characterDelay,
  Function? onEnd,
}) {
  InlineSpan buildWord(
    String word,
    int paragraphIndex,
    int wordIndex,
    int wordsLength,
  ) {
    int i = 1;
    return WidgetSpan(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: word.characters
            .map((e) {
              final delayDuration =
                  mode == BouncingTextModes.randomlyLoop ||
                      mode == BouncingTextModes.randomlyOneTime
                  ? Duration(
                      milliseconds: Random.secure().nextInt(
                        characterDuration.inMilliseconds +
                            characterDelay.inMilliseconds *
                                (paragraphIndex + i),
                      ),
                    )
                  : Duration(
                      milliseconds:
                          characterDelay.inMilliseconds * (paragraphIndex + i),
                    );
              i++;
              final onCompleted =
                  i > word.length && wordIndex == wordsLength - 1
                  ? onEnd
                  : null;
              return FutureBuilder(
                builder: (context, snapshot) {
                  if (snapshot.data != 1) {
                    return const SizedBox();
                  } else {
                    return AnimatedBouncingWidget(
                      duration: characterDuration,
                      isRepeat: mode == BouncingTextModes.randomlyLoop,
                      onEnd: onCompleted,
                      child: Text(e, style: textStyle),
                    );
                  }
                },
                initialData: 0,
                future: Future.delayed(delayDuration, () => 1),
              );
            })
            .toList(growable: false),
      ),
    );
  }

  InlineSpan buildLineBreak() =>
      TextSpan(text: _kLineBreakChar, style: textStyle);

  InlineSpan buildSpace() => TextSpan(text: _kSpaceChar, style: textStyle);

  final paragraph = text.replaceAll(
    _kLineBreakChar,
    '$_kSpaceChar$_kLineBreakMark$_kSpaceChar',
  );
  final words = paragraph.split(_kSpaceChar);
  // final wordsWithoutLineBreak = words.where((e) => e != _kLineBreakMark);
  var spans = <InlineSpan>[];
  int paragraphIndex = 0;
  for (var i = 0; i < words.length; ++i) {
    var word = words[i];
    if (word == _kLineBreakMark) {
      spans.add(buildLineBreak());
    } else {
      spans.add(buildWord(word, paragraphIndex, i, words.length));
      paragraphIndex += word.length;
      if (i < words.length - 1) spans.add(buildSpace());
    }
  }

  return spans.toList(growable: false);
}
