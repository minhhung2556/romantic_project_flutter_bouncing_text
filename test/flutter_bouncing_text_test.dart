import 'package:flutter_bouncing_text/flutter_bouncing_text.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _style = TextStyle(fontSize: 20);
const _duration = Duration(milliseconds: 200);
const _delay = Duration(milliseconds: 100);

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('createAnimatedBouncingSpans', () {
    List<InlineSpan> create(String text) => createAnimatedBouncingSpans(
      mode: BouncingTextModes.sequenceOneTime,
      text: text,
      textStyle: _style,
      characterDuration: _duration,
      characterDelay: _delay,
    );

    test('creates one widget span per word and a text span per space', () {
      final spans = create('ab cd');
      expect(spans.length, 3);
      expect(spans[0], isA<WidgetSpan>());
      expect((spans[1] as TextSpan).text, ' ');
      expect(spans[2], isA<WidgetSpan>());
    });

    test('creates a line break span for a new line character', () {
      final spans = create('ab\ncd');
      expect(spans.whereType<TextSpan>().any((e) => e.text == '\n'), isTrue);
      expect(spans.whereType<WidgetSpan>().length, 2);
    });

    test('returns an unmodifiable list', () {
      expect(() => create('ab').add(const TextSpan()), throwsUnsupportedError);
    });
  });

  group('AnimatedBouncingText', () {
    testWidgets('renders every character after its delay', (tester) async {
      await tester.pumpWidget(
        _app(
          const AnimatedBouncingText(
            text: 'Hi!',
            textStyle: _style,
            characterDuration: _duration,
            characterDelay: _delay,
          ),
        ),
      );
      expect(find.text('H'), findsNothing);

      await tester.pump(const Duration(seconds: 2));
      expect(find.text('H'), findsOneWidget);
      expect(find.text('i'), findsOneWidget);
      expect(find.text('!'), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('applies the text align to the rich text', (tester) async {
      await tester.pumpWidget(
        _app(
          const AnimatedBouncingText(
            text: 'Hi',
            textStyle: _style,
            textAlign: TextAlign.center,
            characterDuration: _duration,
            characterDelay: _delay,
          ),
        ),
      );
      final richText = tester.widget<RichText>(find.byType(RichText).first);
      expect(richText.textAlign, TextAlign.center);
      await tester.pumpAndSettle();
    });

    testWidgets('calls onEnd once in sequenceOneTime mode', (tester) async {
      var count = 0;
      await tester.pumpWidget(
        _app(
          AnimatedBouncingText(
            text: 'Hi there',
            textStyle: _style,
            characterDuration: _duration,
            characterDelay: _delay,
            onEnd: () => count++,
          ),
        ),
      );
      // Wait for the delays, then for the animations.
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(seconds: 1));
      expect(count, 1);
    });

    testWidgets('calls onEnd once in randomlyOneTime mode', (tester) async {
      var count = 0;
      await tester.pumpWidget(
        _app(
          AnimatedBouncingText(
            text: 'Hi there',
            mode: BouncingTextModes.randomlyOneTime,
            textStyle: _style,
            characterDuration: _duration,
            characterDelay: _delay,
            onEnd: () => count++,
          ),
        ),
      );
      // Wait for the delays, then for the animations.
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(seconds: 1));
      expect(count, 1);
    });

    testWidgets('keeps animating in randomlyLoop mode', (tester) async {
      var count = 0;
      await tester.pumpWidget(
        _app(
          AnimatedBouncingText(
            text: 'Hi',
            mode: BouncingTextModes.randomlyLoop,
            textStyle: _style,
            characterDuration: _duration,
            characterDelay: _delay,
            onEnd: () => count++,
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('H'), findsOneWidget);
      expect(tester.hasRunningAnimations, isTrue);
      expect(count, 0);

      // Remove the widget so that the repeating animation is disposed.
      await tester.pumpWidget(_app(const SizedBox()));
      await tester.pumpAndSettle();
    });
  });

  group('AnimatedBouncingWidget', () {
    testWidgets('shows its child and calls onEnd when completed', (
      tester,
    ) async {
      var ended = false;
      await tester.pumpWidget(
        _app(
          AnimatedBouncingWidget(
            duration: _duration,
            onEnd: () => ended = true,
            child: const Text('x'),
          ),
        ),
      );
      expect(find.text('x'), findsOneWidget);
      expect(ended, isFalse);

      await tester.pumpAndSettle();
      expect(ended, isTrue);
    });

    testWidgets('starts invisible and becomes opaque', (tester) async {
      await tester.pumpWidget(
        _app(
          const AnimatedBouncingWidget(duration: _duration, child: Text('x')),
        ),
      );
      expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0);

      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1);
    });

    testWidgets('does not call onEnd while repeating', (tester) async {
      var count = 0;
      await tester.pumpWidget(
        _app(
          AnimatedBouncingWidget(
            duration: _duration,
            isRepeat: true,
            onEnd: () => count++,
            child: const Text('x'),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(tester.hasRunningAnimations, isTrue);
      expect(count, 0);

      await tester.pumpWidget(_app(const SizedBox()));
    });
  });
}
