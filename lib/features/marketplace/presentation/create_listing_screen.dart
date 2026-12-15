import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';

class CreateListingScreen extends StatefulWidget {
  final int dailyLimit;
  final int postedTodayCount;

  const CreateListingScreen({
    super.key,
    this.dailyLimit = 10,
    this.postedTodayCount = 2,
  });

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedCategory = 'Free Fire';
  bool _hasVideoProof = false;
  bool _hasOwnershipProof = false;
  bool _hasCleanRecoveryDetails = false;

  final List<String> _categories = ['Free Fire', 'YouTube', 'Instagram'];

  bool get _hasQuotaLeft => widget.postedTodayCount < widget.dailyLimit;
  bool get _allProofsChecked =>
      _hasVideoProof && _hasOwnershipProof && _hasCleanRecoveryDetails;

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitListing() {
    if (!_hasQuotaLeft) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Daily listing limit reached for your plan.'),
        ),
      );
      return;
    }

    if (!_allProofsChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete all required proof checks before submitting.'),
        ),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Listing submitted for admin verification!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgSecondary,
        title: const Text(
          'CREATE LISTING',
          style: TextStyle(
            color: AppColors.goldLight,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            // Daily Quota Banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _hasQuotaLeft
                      ? AppColors.goldPrimary.withOpacity(0.5)
                      : AppColors.danger,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Daily Post Quota',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${widget.postedTodayCount} / ${widget.dailyLimit} Used Today',
                    style: TextStyle(
                      color: _hasQuotaLeft
                          ? AppColors.goldLight
                          : AppColors.danger,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Category Selector
            const Text(
              'Asset Category',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _categories.map((cat) {
                final selected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: selected,
                  selectedColor: AppColors.goldPrimary,
                  backgroundColor: AppColors.cardSurface,
                  labelStyle: TextStyle(
                    color: selected
                        ? AppColors.bgPrimary
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),

            // Title & Price
            TextFormField(
              controller: _titleController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                labelText: 'Listing Title (e.g., FF Level 74 / YT 28K Subs)',
                filled: true,
                fillColor: AppColors.cardSurface,
                border: OutlineInputBorder(),
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Enter a title' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                labelText: 'Asking Price (INR ₹)',
                filled: true,
                fillColor: AppColors.cardSurface,
                border: OutlineInputBorder(),
              ),
              validator: (val) {
                final parsed = double.tryParse(val?.trim() ?? '');
                if (parsed == null || parsed <= 0) {
                  return 'Enter a valid price';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                labelText: 'Account Highlights & Handover Notes',
                filled: true,
                fillColor: AppColors.cardSurface,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),

            // Proof Checklist
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      child: Text(
                        'Mandatory Proof Checklist',
                        style: TextStyle(
                          color: AppColors.goldPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    CheckboxListTile(
                      value: _hasVideoProof,
                      activeColor: AppColors.goldPrimary,
                      checkColor: AppColors.bgPrimary,
                      title: const Text(
                        'Screen recording / live proof attached',
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                      ),
                      onChanged: (v) =>
                          setState(() => _hasVideoProof = v ?? false),
                    ),
                    CheckboxListTile(
                      value: _hasOwnershipProof,
                      activeColor: AppColors.goldPrimary,
                      checkColor: AppColors.bgPrimary,
                      title: const Text(
                        'Account ownership & stats verified',
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                      ),
                      onChanged: (v) =>
                          setState(() => _hasOwnershipProof = v ?? false),
                    ),
                    CheckboxListTile(
                      value: _hasCleanRecoveryDetails,
                      activeColor: AppColors.goldPrimary,
                      checkColor: AppColors.bgPrimary,
                      title: const Text(
                        'Ready for safe escrow credentials transfer',
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                      ),
                      onChanged: (v) =>
                          setState(() => _hasCleanRecoveryDetails = v ?? false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.goldPrimary,
                  foregroundColor: AppColors.bgPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: _submitListing,
                child: const Text(
                  'Submit Listing for Approval',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
