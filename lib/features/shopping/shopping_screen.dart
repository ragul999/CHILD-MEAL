import 'package:flutter/material.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final _items = [
    'Fresh fruit',
    'Colourful vegetables',
    'Wholegrains',
    'Lean protein',
    'Milk or fortified alternative',
  ];
  final _checked = <String>{};

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        Text(
          'Shopping list',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'A simple checklist for a balanced weekly shop.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 18),
        ..._items.map(
          (item) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: CheckboxListTile(
              value: _checked.contains(item),
              title: Text(item),
              onChanged: (_) => setState(() {
                if (_checked.contains(item)) {
                  _checked.remove(item);
                } else {
                  _checked.add(item);
                }
              }),
            ),
          ),
        ),
      ],
    );
  }
}
