import 'package:flutter/material.dart';

void main() => runApp(const ExchangeApp());

class ExchangeApp extends StatelessWidget {
  const ExchangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kyat-Baht Calculator',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const CalculatorPage(),
    );
  }
}

/// Converts between Thai Baht (THB) and Myanmar Kyat (MMK).
/// [rate] is how many kyat 1 baht is worth (example: 130).
double convert(double amount, double rate, {required bool bahtToKyat}) {
  if (amount <= 0 || rate <= 0) return 0;
  return bahtToKyat ? amount * rate : amount / rate;
}

String formatMoney(double value) {
  final fixed = value.toStringAsFixed(value >= 100 ? 0 : 2);
  final parts = fixed.split('.');
  final digits = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return parts.length > 1 ? '$buffer.${parts[1]}' : buffer.toString();
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _amountController = TextEditingController();
  final _rateController = TextEditingController(text: '130');
  bool _bahtToKyat = true;
  double _result = 0;
  String? _error;

  void _calculate() {
    final amount = double.tryParse(_amountController.text.trim());
    final rate = double.tryParse(_rateController.text.trim());
    setState(() {
      if (amount == null || rate == null || amount <= 0 || rate <= 0) {
        _error = 'Please enter valid numbers.';
        _result = 0;
      } else {
        _error = null;
        _result = convert(amount, rate, bahtToKyat: _bahtToKyat);
      }
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final from = _bahtToKyat ? 'THB (Baht)' : 'MMK (Kyat)';
    final to = _bahtToKyat ? 'MMK (Kyat)' : 'THB (Baht)';
    return Scaffold(
      appBar: AppBar(title: const Text('Kyat–Baht Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Amount in $from',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _rateController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Rate: 1 Baht = ? Kyat',
                helperText: 'Type today\'s rate from your money changer',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calculate,
                    child: const Text('Calculate'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _bahtToKyat = !_bahtToKyat;
                    _result = 0;
                  }),
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Swap'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  _error ?? '${formatMoney(_result)} $to',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
