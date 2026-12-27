import 'package:flutter/material.dart';

const Color teal = Color(0xFF0F5C5C);
const Color paleTeal = Color(0xFFE8F1F0);

void main() => runApp(const TipApp());

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: teal),
      home: const TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  // Getters recalculate from the current state on every rebuild.
  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / people;
  double get totalPerPerson => total / people;

  // Empty, invalid or negative input counts as 0.
  void updateBill(String text) {
    final value = double.tryParse(text.replaceAll(',', ''));
    setState(() {
      bill = (value != null && value.isFinite && value > 0) ? value : 0;
    });
  }

  String money(double amount) => '₹${amount.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: paleTeal,
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        backgroundColor: teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _inputCard(),
                const SizedBox(height: 12),
                _resultCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Bill amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
              onChanged: updateBill,
            ),
            const SizedBox(height: 20),
            Text('Tip: ${tipPercent.round()}%'),
            Slider(
              value: tipPercent,
              min: 0,
              max: 30,
              divisions: 30,
              label: '${tipPercent.round()}%',
              onChanged: (value) => setState(() => tipPercent = value),
            ),
            Row(
              children: [
                const Expanded(child: Text('Split between')),
                IconButton.filledTonal(
                  tooltip: 'Remove a person',
                  icon: const Icon(Icons.remove),
                  // A null onPressed disables the button at 1 person.
                  onPressed:
                      people > 1 ? () => setState(() => people--) : null,
                ),
                SizedBox(
                  width: 48,
                  child: Text(
                    '$people',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Add a person',
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => people++),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultCard() {
    return Card(
      color: teal,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: DefaultTextStyle(
          style: const TextStyle(color: Colors.white, fontSize: 16),
          child: Column(
            children: [
              const Text('Total per person'),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  money(totalPerPerson),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(color: Colors.white38),
              _resultRow('Tip per person', tipPerPerson),
              _resultRow('Total tip', tip),
              _resultRow('Total bill with tip', total),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultRow(String label, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(money(amount)),
        ],
      ),
    );
  }
}
