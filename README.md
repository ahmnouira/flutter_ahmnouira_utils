# ahmnouira_utils

Small Flutter and Dart utilities for everyday app development: input validation, required-field checks, text normalization, platform and screen information, debug logging, JSON conversion, asset loading, and delayed callbacks.

## Features

- Validate email and French-style phone formats, check empty values, compare fields, and find missing map values.
- Check required form fields and authentication fields.
- Normalize common accented Latin characters, hyphens, and whitespace in city names.
- Inspect the current platform with `Platform` and view dimensions with `Screen`.
- Log messages and JSON values in debug builds with `Logger`.
- Convert JSON-like maps and lists with `Convert`.
- Load JSON or text assets with `Utils` and schedule callbacks with delay helpers.

## Installation

Add the package to a Flutter project:

```sh
flutter pub add ahmnouira_utils
```

Then import its public API:

```dart
import 'package:ahmnouira_utils/ahmnouira_utils.dart';
```

## Quick start

```dart
import 'package:ahmnouira_utils/ahmnouira_utils.dart';

void main() {
  final emailIsValid = Validator.isEmail('hello@example.com');
  final city = normalizeCity('  Montréal-Est  ');
  final fieldError = checkFields({'Name': 'Ada', 'Email': ''});

  print(emailIsValid); // true
  print(city); // montreal est
  print(fieldError); // Email required!

  if (Platform.isMobile) {
    Logger.log('Running on a mobile platform');
  }

  delaySeconds(seconds: 1, callback: () => Logger.log('One second later'));
}
```

## Common recipes

### Validate a form value

```dart
final emailIsValid = Validator.isEmail(email);
final phoneIsValid = Validator.isFlexValidPhone('06-12-34-56-78');
final missingField = Validator.mapEmptyField({
  'name': 'Ada',
  'email': '',
});
```

`checkFields` and `checkAuthFields` return an empty string when all checked fields are present, or an error message otherwise. `checkAuthFieldsFR` provides French messages for empty email/password values.

### Convert decoded JSON

```dart
final users = Convert.toList<User>(
  decodedJson['users'],
  (map) => User.fromJson(map),
);
```

The parser callback should accept a `Map<String, dynamic>`. `Convert.toObject` parses one map; `Convert.toStringList` casts a list of values to strings.

### Load an asset

Declare the asset in the consuming app's `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/sample.json
```

Then load it with Flutter's asset bundle:

```dart
final data = await Utils().getJson('assets/sample.json');
final rawText = await Utils().getDataString('assets/sample.json');
```

### Platform and screen

```dart
if (Platform.isWeb) {
  Logger.log('Running in a browser');
}

final width = Screen.width;
final height = Screen.height;
```

Read `Screen` dimensions after Flutter has initialized and a view is available. They represent the first Flutter view's logical dimensions.

## API overview

- **Field checks:** `checkAuthFields`, `checkAuthFieldsFR`, `checkField`, `checkFields`, `AppErrorsFr`
- **Conversion:** `Convert.toList`, `Convert.toObject`, `Convert.toStringList`
- **Logging:** `Logger.log`, `Logger.api`, `Logger.json`, `Logger.error`, and related helpers
- **Platform and screen:** `Platform`, `Os`, `Screen`
- **Text and validation:** `normalizeCity`, `Validator`
- **Delays:** `delaySeconds`, `delayMilliseconds`, `wait`, `wait2s`, `wait3s`, `w`, `m`
- **Assets:** `Utils.getJson`, `Utils.getDataString`

Some validators are format-specific: `isValidPhone` and `isFlexValidPhone` check French-style numbers, while `isValidEmail` only accepts the `lesmoutonsdelouest.fr` domain. `Validator.isWeak` currently checks only whether a value meets the requested length (8 by default); it is not a password-strength assessment. `Logger` only prints in debug builds.

## Example app

A runnable Flutter app demonstrating the package is in [`example/`](example/):

```sh
cd example
flutter pub get
flutter run
```

## Support and contributing

Report bugs or request features in the [GitHub issue tracker](https://github.com/ahmnouira/flutter_ahmnouira_utils/issues). Contributions are welcome through pull requests to the [repository](https://github.com/ahmnouira/flutter_ahmnouira_utils).

## License

MIT; see [`LICENSE`](LICENSE).
