import 'package:flutter/material.dart';

enum FoodPlateGroup {
  fruits('Fruits', Icons.apple, Color(0xFFEF7A72)),
  vegetables('Vegetables', Icons.eco_outlined, Color(0xFF65B891)),
  grains('Grains', Icons.grain, Color(0xFFE8B44B)),
  protein('Protein', Icons.set_meal_outlined, Color(0xFF7E9CCB)),
  dairy('Dairy or alternatives', Icons.local_drink_outlined, Color(0xFFB17DAF));

  const FoodPlateGroup(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class BalancedFoodPlate extends StatefulWidget {
  const BalancedFoodPlate({this.onGroupSelected, super.key});

  final ValueChanged<FoodPlateGroup>? onGroupSelected;

  @override
  State<BalancedFoodPlate> createState() => _BalancedFoodPlateState();
}

class _BalancedFoodPlateState extends State<BalancedFoodPlate> {
  FoodPlateGroup? _selected;

  void _select(FoodPlateGroup group) {
    setState(() => _selected = group);
    widget.onGroupSelected?.call(group);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (_, constraints) {
                final size = constraints.maxWidth;
                final center = Offset(size / 2, size / 2);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerLow,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outlineVariant,
                          width: 3,
                        ),
                      ),
                    ),
                    ...FoodPlateGroup.values.map(
                      (group) => Positioned(
                        left:
                            center.dx +
                            (group.index - 2) * size * 0.24 -
                            size * 0.13,
                        top:
                            center.dy +
                            (group.index.isEven ? -1 : 1) * size * 0.19 -
                            size * 0.13,
                        child: _PlateGroup(
                          group: group,
                          selected: _selected == group,
                          onTap: () => _select(group),
                          size: size * 0.26,
                        ),
                      ),
                    ),
                    Positioned(
                      top: size * 0.04,
                      child: Text(
                        'Balanced plate',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Positioned(
                      bottom: size * 0.04,
                      child: Text(
                        _selected == null
                            ? 'Tap a food group'
                            : _selected!.label,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: FoodPlateGroup.values
                .map(
                  (group) => FilterChip(
                    selected: _selected == group,
                    avatar: Icon(group.icon, size: 18),
                    label: Text(group.label),
                    onSelected: (_) => _select(group),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _PlateGroup extends StatelessWidget {
  const _PlateGroup({
    required this.group,
    required this.selected,
    required this.onTap,
    required this.size,
  });

  final FoodPlateGroup group;
  final bool selected;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: group.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: group.color,
            border: Border.all(
              color: selected
                  ? Theme.of(context).colorScheme.onSurface
                  : Colors.white,
              width: selected ? 4 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: group.color.withValues(alpha: 0.25),
                blurRadius: selected ? 16 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(group.icon, size: size * 0.42, color: Colors.white),
        ),
      ),
    );
  }
}
