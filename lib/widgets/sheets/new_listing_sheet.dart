import 'package:flutter/material.dart';
import '../../models/enums.dart';
import '../../theme/brand.dart';

class NewListingSheet extends StatefulWidget {
  const NewListingSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FractionallySizedBox(
        heightFactor: 0.92,
        child: NewListingSheet(),
      ),
    );
  }

  @override
  State<NewListingSheet> createState() => _NewListingSheetState();
}

class _NewListingSheetState extends State<NewListingSheet> {
  final _nameController = TextEditingController();
  final _pitchController = TextEditingController();
  final _priceController = TextEditingController();
  final _revenueController = TextEditingController();
  ListingType _listingType = ListingType.saas;
  bool _isBlindDeal = false;
  bool _hasProofPack = true;

  @override
  void dispose() {
    _nameController.dispose();
    _pitchController.dispose();
    _priceController.dispose();
    _revenueController.dispose();
    super.dispose();
  }

  bool get _canContinue => _nameController.text.trim().isNotEmpty;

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
            title: const Text('New listing', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            centerTitle: true,
            leadingWidth: 80,
            leading: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            actions: [
              TextButton(
                onPressed: _canContinue ? () => Navigator.of(context).pop() : null,
                child: const Text('Continue', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _sectionLabel('Start with the signal'),
                const SizedBox(height: 8),
                _textField(context, controller: _nameController, hint: 'Product or project name'),
                const SizedBox(height: 10),
                _textField(context, controller: _pitchController, hint: 'One-line pitch', maxLines: 2),
                const SizedBox(height: 10),
                _dropdown(context),
                const SizedBox(height: 6),
                Text(
                  'Keep it specific. The best swipe cards make the opportunity obvious in three seconds.',
                  style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.5)),
                ),
                const SizedBox(height: 24),
                _sectionLabel('Deal snapshot'),
                const SizedBox(height: 8),
                _textField(context, controller: _priceController, hint: 'Asking price', keyboardType: TextInputType.number),
                const SizedBox(height: 10),
                _textField(context, controller: _revenueController, hint: 'Monthly revenue', keyboardType: TextInputType.number),
                const SizedBox(height: 24),
                _sectionLabel('Trust settings'),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: Brand.indigo,
                  title: const Text('Connect a Proof Pack'),
                  value: _hasProofPack,
                  onChanged: (v) => setState(() => _hasProofPack = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: Brand.indigo,
                  title: const Text('Publish as a Blind Deal'),
                  value: _isBlindDeal,
                  onChanged: (v) => setState(() => _isBlindDeal = v),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.auto_awesome, size: 16, color: Brand.indigo),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'You can add screenshots, a demo and your data room after this first step.',
                        style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.56)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Text(
        text.toUpperCase(),
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade600, letterSpacing: 0.5),
      );

  Widget _textField(
    BuildContext context, {
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: context.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: context.ink.withValues(alpha:0.1)),
        ),
      ),
    );
  }

  Widget _dropdown(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.ink.withValues(alpha:0.1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<ListingType>(
          value: _listingType,
          isExpanded: true,
          items: [
            for (final type in ListingType.values)
              DropdownMenuItem(
                value: type,
                child: Row(
                  children: [
                    Icon(type.icon, size: 18, color: context.ink.withValues(alpha:0.6)),
                    const SizedBox(width: 10),
                    Text(type.label),
                  ],
                ),
              ),
          ],
          onChanged: (v) => setState(() => _listingType = v!),
        ),
      ),
    );
  }
}
