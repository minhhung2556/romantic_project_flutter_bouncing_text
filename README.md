# Romantic Project - Flutter Bouncing Text

A Flutter package to create a text whose characters fall down and bounce one by one.

![Demo](./demo.gif)

## Features

- Every character falls down, bounces and fades in.
- Three animation modes: sequential, random, and random loop.
- Handles words and line breaks, so the text wraps like a normal paragraph.
- Customizable text style, text alignment, character duration and delay between characters.
- An `onEnd` callback when the last character finishes.

## Usage samples

```dart
import 'package:flutter_bouncing_text/flutter_bouncing_text.dart';
import 'package:material_ui/material_ui.dart';

AnimatedBouncingText(
  text: 'I am\nRomantic Developer.',
  mode: BouncingTextModes.sequenceOneTime,
  textAlign: TextAlign.center,
  characterDuration: const Duration(seconds: 1),
  characterDelay: const Duration(milliseconds: 300),
  textStyle: const TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontSize: 22,
  ),
  onEnd: () {
    // Called when the last character finishes.
  },
)
```

## Customization

`AnimatedBouncingText`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `text` | `String` | required | The text to animate. Use `\n` for a line break. |
| `textStyle` | `TextStyle` | required | The style applied to every character. |
| `mode` | `BouncingTextModes` | `sequenceOneTime` | How the animation acts. |
| `characterDuration` | `Duration` | `1000 ms` | Duration of the bouncing animation of a single character. |
| `characterDelay` | `Duration` | `300 ms` | Delay between the animations of consecutive characters. |
| `textAlign` | `TextAlign` | `TextAlign.start` | How the text is aligned horizontally. |
| `onEnd` | `Function?` | `null` | Called when the last character finishes its animation. |

`BouncingTextModes`

| Value | Description |
|---|---|
| `sequenceOneTime` | Bounce each character sequentially, then stop. |
| `randomlyOneTime` | Bounce each character at a random time, then stop. |
| `randomlyLoop` | Bounce each character at a random time, and keep looping. |

`AnimatedBouncingWidget` animates any widget with the same effect.

| Parameter | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | required | The widget that falls down and bounces. |
| `duration` | `Duration` | required | Duration of one bouncing animation. |
| `isRepeat` | `bool` | `false` | Whether the animation repeats after it completes. |
| `onEnd` | `Function?` | `null` | Called when the animation completes. Not called while `isRepeat` is true. |

## Development environment

```
Flutter 3.50.1 (stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0 and Dart ^3.13.0.
