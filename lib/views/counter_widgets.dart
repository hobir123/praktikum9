import 'package:flutter/material.dart';

/// Widget presentasi bersama (stateless) supaya kedua halaman rapi dan
/// hanya berbeda pada cara mereka mendengarkan perubahan state.
class CounterDisplay extends StatelessWidget {
  final int value;
  const CounterDisplay({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$value',
      style: Theme.of(context)
          .textTheme
          .displayLarge
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

class CounterButtons extends StatelessWidget {
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

  const CounterButtons({
    super.key,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      alignment: WrapAlignment.center,
      children: [
        FilledButton.icon(
          onPressed: onDecrement,
          icon: const Icon(Icons.remove),
          label: const Text('Kurang'),
        ),
        FilledButton.icon(
          onPressed: onIncrement,
          icon: const Icon(Icons.add),
          label: const Text('Tambah'),
        ),
        OutlinedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
          label: const Text('Reset'),
        ),
      ],
    );
  }
}