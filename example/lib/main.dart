import 'package:ahmnouira_utils/ahmnouira_utils.dart';
import 'package:flutter/material.dart';

void main() => runApp(const UtilitiesExampleApp());

class UtilitiesExampleApp extends StatelessWidget {
  const UtilitiesExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ahmnouira_utils example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const UtilitiesExamplePage(),
    );
  }
}

class UtilitiesExamplePage extends StatefulWidget {
  const UtilitiesExamplePage({super.key});

  @override
  State<UtilitiesExamplePage> createState() => _UtilitiesExamplePageState();
}

class _UtilitiesExamplePageState extends State<UtilitiesExamplePage> {
  String _message = 'Tap a button to try a utility.';

  void _show(String message) => setState(() => _message = message);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ahmnouira_utils')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(_message, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          FilledButton.tonal(
            onPressed: () => _show(
              'Email valid: ${Validator.isEmail('hello@example.com')} · '
              'Empty: ${Validator.isEmpty('   ')}',
            ),
            child: const Text('Validate values'),
          ),
          FilledButton.tonal(
            onPressed: () =>
                _show('Normalized: ${normalizeCity('  Montréal-Est  ')}'),
            child: const Text('Normalize a city name'),
          ),
          FilledButton.tonal(
            onPressed: () => _show(
              'Field check: ${checkFields({'Name': 'Ada', 'Email': ''})}',
            ),
            child: const Text('Check required fields'),
          ),
          FilledButton.tonal(
            onPressed: () => _show(
              'Current platform: ${Platform.os} · screen: '
              '${Screen.width.toStringAsFixed(0)} × '
              '${Screen.height.toStringAsFixed(0)}',
            ),
            child: const Text('Read platform and screen'),
          ),
          FilledButton.tonal(
            onPressed: () => delaySeconds(
              seconds: 1,
              callback: () => _show('Callback ran after one second.'),
            ),
            child: const Text('Run delayed callback'),
          ),
          FilledButton.tonal(
            onPressed: () => Logger.log('ahmnouira_utils example log'),
            child: const Text('Write debug log'),
          ),
        ],
      ),
    );
  }
}
