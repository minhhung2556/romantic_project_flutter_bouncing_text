import 'package:flutter_bouncing_text/flutter_bouncing_text.dart';
import 'package:material_ui/material_ui.dart';

const _kColors = [Color(0xff4D4DFF), Color(0xff2c85b7), Color(0xff693480)];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Example',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var _characterDuration = const Duration(seconds: 1);
  var _characterDelay = const Duration(milliseconds: 300);
  var _textAlign = TextAlign.start;
  var _replayCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Romantic Developer')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Replay',
        onPressed: () => setState(() => _replayCount++),
        child: const Icon(Icons.replay),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final mode in BouncingTextModes.values) ...[
                _Title(mode.name),
                Container(
                  color: _kColors[mode.index],
                  padding: const EdgeInsets.all(20),
                  child: AnimatedBouncingText(
                    key: ValueKey((
                      mode,
                      _textAlign,
                      _characterDuration,
                      _characterDelay,
                      _replayCount,
                    )),
                    text: '(${mode.index}) I am\nRomantic Developer.',
                    mode: mode,
                    textAlign: _textAlign,
                    characterDuration: _characterDuration,
                    characterDelay: _characterDelay,
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              const _Title('Text Align'),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final align in TextAlign.values)
                    ChoiceChip(
                      label: Text(align.name),
                      selected: align == _textAlign,
                      onSelected: (_) => setState(() => _textAlign = align),
                    ),
                ],
              ),
              const _Title('Character Duration'),
              Slider(
                value: _characterDuration.inMilliseconds / 1000.0,
                min: 1,
                max: 3,
                divisions: 10,
                onChanged: (e) => setState(() {
                  _characterDuration = Duration(
                    milliseconds: (e * 1000).toInt(),
                  );
                }),
              ),
              const _Title('Character Delay'),
              Slider(
                value: _characterDelay.inMilliseconds.toDouble(),
                min: 100,
                max: 3000,
                divisions: 20,
                onChanged: (e) => setState(() {
                  _characterDelay = Duration(milliseconds: e.toInt());
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }
}
