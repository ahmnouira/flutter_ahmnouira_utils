import 'dart:async';

import 'package:ahmnouira_utils/ahmnouira_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('field checks', () {
    test('checks required fields and returns the first error', () {
      expect(checkField('Name', null), 'Name required!');
      expect(checkField('Name', ''), 'Name required!');
      expect(checkFields({'Name': 'Ada', 'Email': ''}), 'Email required!');
      expect(checkFields({'Name': 'Ada', 'Email': 'ada@example.com'}), '');
    });

    test('checks authentication fields', () {
      expect(checkAuthFields(null, 'secret'), 'Fields are required!');
      expect(checkAuthFields('', 'secret'), 'Email required!');
      expect(checkAuthFields('ada@example.com', ''), 'Password required!');
      expect(checkAuthFields('ada@example.com', 'secret'), '');
      expect(
        checkAuthFieldsFR('ada@example.com', ''),
        'Mot de passe est obligatoire!',
      );
    });
  });

  group('normalization and validation', () {
    test('normalizes accented characters, hyphens, and whitespace', () {
      expect(normalizeCity('  Montréal-Est  '), 'montreal est');
      expect(normalizeCity('Côte   d’Azur'), 'cote d’azur');
    });

    test('validates common values', () {
      expect(Validator.isEmail('ada@example.com'), isTrue);
      expect(Validator.isEmail('not-an-email'), isFalse);
      expect(Validator.isEmpty('  '), isTrue);
      expect(Validator.isNotEmpty(' Ada '), isTrue);
      expect(Validator.isWeak('12345678'), isTrue);
      expect(Validator.isWeak('1234567'), isFalse);
      expect(Validator.isValidPhone('06 12 34 56 78'), isTrue);
      expect(Validator.isFlexValidPhone('06-12-34-56-78'), isTrue);
      expect(Validator.isEmptyFields(['Ada', '  ']), isTrue);
      expect(Validator.isEqualFields(['same', 'same']), isTrue);
      expect(Validator.isEqualFields(['one', 'two']), isFalse);
      expect(Validator.mapEmptyField({'name': 'Ada', 'email': ''}), 'email');
    });
  });

  group('conversion', () {
    test('converts JSON-like maps and string lists', () {
      final values = Convert.toList<int>([
        {'value': 2},
        {'value': 5},
      ], (map) => map['value'] as int);

      expect(values, [2, 5]);
      expect(
        Convert.toObject<int>({'value': 7}, (map) => map['value'] as int),
        7,
      );
      expect(Convert.toStringList(['a', 'b']), ['a', 'b']);
      expect(Convert.toStringList(null), isEmpty);
    });
  });

  test('delaySeconds runs its callback after the requested delay', () async {
    final callback = Completer<void>();
    delaySeconds(seconds: 0, callback: callback.complete);
    await callback.future.timeout(const Duration(seconds: 1));
    expect(callback.isCompleted, isTrue);
  });
}
