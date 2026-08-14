import 'package:flutter/material.dart';
import '../../models/enums.dart';
import '../../theme/brand.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({
    super.key,
    required this.selectedCategory,
    required this.selectedBudget,
  });

  final DealCategory selectedCategory;
  final BudgetRange selectedBudget;

  /// Returns the chosen (category, budget) or null if dismissed unchanged.
  static Future<(DealCategory, BudgetRange)?> show(
    BuildContext context, {
    required DealCategory selectedCategory,
    required BudgetRange selectedBudget,
  }) {
    return showModalBottomSheet<(DealCategory, BudgetRange)>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.75,
        child: FilterSheet(selectedCategory: selectedCategory, selectedBudget: selectedBudget),
      ),
    );
  }

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late DealCategory _category = widget.selectedCategory;
  late BudgetRange _budget = widget.selectedBudget;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.canvas,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          AppBar(
            backgroundColor: context.canvas,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: const Text('Tune your deck', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            centerTitle: true,
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop((_category, _budget)),
                child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _sectionHeader('Asset type'),
                RadioGroup<DealCategory>(
                  groupValue: _category,
                  onChanged: (value) => setState(() => _category = value ?? _category),
                  child: Column(
                    children: [
                      for (final category in DealCategory.values)
                        RadioListTile<DealCategory>(
                          value: category,
                          activeColor: Brand.indigo,
                          title: Text(category.label),
                          secondary: Icon(category.icon, color: context.ink.withValues(alpha: 0.6)),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 32),
                _sectionHeader('Budget'),
                RadioGroup<BudgetRange>(
                  groupValue: _budget,
                  onChanged: (value) => setState(() => _budget = value ?? _budget),
                  child: Column(
                    children: [
                      for (final budget in BudgetRange.values)
                        RadioListTile<BudgetRange>(
                          value: budget,
                          activeColor: Brand.indigo,
                          title: Text(budget.label),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 32),
                _sectionHeader('Your current thesis'),
                _thesisRow(context, _budget.label),
                _thesisRow(context, 'Verified revenue'),
                _thesisRow(context, 'Europe & North America'),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade600, letterSpacing: 0.5),
      ),
    );
  }

  Widget _thesisRow(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 18, color: Brand.mint),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(fontSize: 14, color: context.ink)),
        ],
      ),
    );
  }
}
