import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/aid_request.dart';
import '../../services/app_state.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/selection_chip.dart';
import '../../widgets/yes_no_selector.dart';
import '../auth/register_screen.dart';
import 'request_details_screen.dart';

class NewRequestScreen extends StatefulWidget {
  const NewRequestScreen({super.key});

  @override
  State<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends State<NewRequestScreen> {
  final AppState _appState = AppState();

  String _selectedCategory = 'Medicine';
  final List<String> _categories = [
    'Food',
    'Water',
    'Medicine',
    'Shelter',
    'Blanket',
    'Other',
  ];

  bool _isUrgent = true;
  int _peopleCount = 4;

  final TextEditingController _detailsController = TextEditingController();
  final TextEditingController _nameController = TextEditingController(text: 'Ahmed Hassan');
  final TextEditingController _phoneController = TextEditingController(text: '+20 100 123 4567');
  final TextEditingController _medicationController = TextEditingController();

  final Map<String, bool?> _questionnaire = {
    'Is any first aid currently available?': true,
    'Are there chronic patients who need regular medication?': true,
    'Is electricity available?': true,
    'Do you have access to the internet?': false,
    'Are there children or elderly?': true,
    'Are there special needs?': false,
    'Are there pregnant women?': false,
  };

  @override
  void dispose() {
    _detailsController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _medicationController.dispose();
    super.dispose();
  }

  void _saveRequest() {
    final newId = _appState.generateRequestId();

    final answeredQuestionnaire = <String, bool>{};
    _questionnaire.forEach((key, val) {
      answeredQuestionnaire[key] = val ?? false;
    });

    final newReq = AidRequest(
      id: newId,
      category: _selectedCategory,
      peopleCount: _peopleCount,
      isUrgent: _isUrgent,
      timestamp: 'Today ${TimeOfDay.now().format(context)}',
      status: RequestStatus.savedOnDevice,
      details: _detailsController.text.isNotEmpty ? _detailsController.text : null,
      contactName: _nameController.text.isNotEmpty ? _nameController.text : 'Ahmed Hassan',
      contactPhone: _phoneController.text.isNotEmpty ? _phoneController.text : '+20 100 123 4567',
      contact: '${_nameController.text} (${_phoneController.text})',
      medicationName: _medicationController.text.isNotEmpty ? _medicationController.text : null,
      questionnaire: answeredQuestionnaire,
    );

    _appState.addRequest(newReq);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => RequestDetailsScreen(request: newReq, isNewlyCreated: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'New aid request',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // What do you need?
              const Text(
                'What do you need?',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),

              // Categories Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2.2,
                ),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = _selectedCategory == cat;
                  return SelectionChip(
                    label: cat,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  );
                },
              ),
              const SizedBox(height: 24),

              // How urgent? and People Count
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // How urgent
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'How urgent?',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _isUrgent = false),
                                child: Container(
                                  height: 42,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: !_isUrgent ? AppColors.primary : AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: !_isUrgent ? AppColors.primary : AppColors.border,
                                    ),
                                  ),
                                  child: Text(
                                    'Normal',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: !_isUrgent ? Colors.white : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _isUrgent = true),
                                child: Container(
                                  height: 42,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: _isUrgent ? const Color(0xFFA31D1D) : AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: _isUrgent ? const Color(0xFFA31D1D) : AppColors.border,
                                    ),
                                  ),
                                  child: Text(
                                    'Urgent',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: _isUrgent ? Colors.white : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),

                  // People
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'People',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.remove, size: 18),
                                onPressed: () {
                                  if (_peopleCount > 1) {
                                    setState(() => _peopleCount--);
                                  }
                                },
                              ),
                              Text(
                                '$_peopleCount',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.add, size: 18),
                                onPressed: () {
                                  setState(() => _peopleCount++);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Details (optional)
              CustomTextField(
                label: 'Details (optional)',
                controller: _detailsController,
                hintText: 'Describe what you need',
                maxLines: 2,
              ),
              const SizedBox(height: 16),

              // Contact
              const Text(
                'Contact',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: 'Name',
                controller: _nameController,
                hintText: 'Ahmed Hassan',
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Phone number',
                controller: _phoneController,
                hintText: '+20 100 123 4567',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 6),
              Wrap(
                children: [
                  const Text(
                    'Saved on this phone and filled in next time. ',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const RegisterScreen()),
                      );
                    },
                    child: const Text(
                      'Create an account',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const Text(
                    ' to keep it.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Questionnaire
              const Text(
                'Questionnaire',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),

              ..._questionnaire.keys.map((question) {
                final isChronicQuestion =
                    question == 'Are there chronic patients who need regular medication?';
                final isChronicSelected = _questionnaire[question] == true;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    YesNoSelector(
                      question: question,
                      value: _questionnaire[question],
                      onChanged: (val) {
                        setState(() {
                          _questionnaire[question] = val;
                        });
                      },
                    ),
                    if (isChronicQuestion && isChronicSelected) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: CustomTextField(
                          controller: _medicationController,
                          hintText: 'Enter medication name (optional)',
                        ),
                      ),
                    ],
                  ],
                );
              }),

              // Location Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border, width: 1.2),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Location attached',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'GPS, accurate to about 15 m',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('GPS coordinates refreshed accurately.'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                      child: const Text(
                        'Update',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Footnote
              const Center(
                child: Text(
                  'Saved requests stay on this phone until they are sent.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Save on this phone button
              ElevatedButton(
                onPressed: _saveRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Save on this phone',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
