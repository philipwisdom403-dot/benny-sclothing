import 'package:flutter/material.dart';

void main() {
  runApp(const BennysMeasurementWizardApp());
}

class BennysMeasurementWizardApp extends StatelessWidget {
  const BennysMeasurementWizardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Benny's Unisex Clothing",
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFD7263D),
          secondary: const Color(0xFFFF4D6D),
          background: const Color(0xFF070707),
          surface: const Color(0xFF141414),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF121212),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF333333)),
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFD7263D)),
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          labelStyle: TextStyle(color: Colors.white70),
          hintStyle: TextStyle(color: Colors.white38),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFFD7263D),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
      ),
      home: const MeasurementWizardPage(),
    );
  }
}

class MeasurementWizardPage extends StatefulWidget {
  const MeasurementWizardPage({super.key});

  @override
  State<MeasurementWizardPage> createState() => _MeasurementWizardPageState();
}

class _MeasurementWizardPageState extends State<MeasurementWizardPage> {
  final _forms = List.generate(5, (_) => GlobalKey<FormState>());
  int _currentStep = 0;
  String _selectedUnit = 'in';
  String _wearerType = 'men';
  String _sleeveType = 'short';

  final _profileNameController = TextEditingController();
  String _garmentCategory = 'Top only';
  String _fitPreference = 'Slim Fit';
  final _shoulderWidthController = TextEditingController();
  final _chestBustController = TextEditingController();
  final _underbustController = TextEditingController();
  final _topLengthController = TextEditingController();
  final _neckController = TextEditingController();
  final _sleeveLengthController = TextEditingController();
  final _bicepController = TextEditingController();
  final _wristController = TextEditingController();
  final _waistController = TextEditingController();
  final _hipsController = TextEditingController();
  final _lowerLengthController = TextEditingController();
  final _inseamController = TextEditingController();
  final _thighController = TextEditingController();
  final _ankleController = TextEditingController();
  final _notesController = TextEditingController();
  bool _saveProfile = false;

  final List<String> _garmentOptions = [
    'Top only',
    'Trousers/Skirt only',
    'Full 2-Piece Suit/Set',
    'Agbada/Native Attire',
    'Dress',
  ];

  List<String> get _stepTitles => [
        'Profile & Preferred Fit',
        'Upper Body Core',
        'Sleeves & Arms',
        'Lower Body & Waist',
        'Photo Reference & Notes',
      ];

  void _nextStep() {
    if (!_forms[_currentStep].currentState!.validate()) {
      return;
    }
    if (_currentStep < _forms.length - 1) {
      setState(() {
        _currentStep += 1;
      });
    } else {
      _submitForm();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep -= 1;
      });
    }
  }

  void _submitForm() {
    final profile = _profileNameController.text.trim();
    final unitLabel = _selectedUnit == 'cm' ? 'cm' : 'inches';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E1E1E),
        content: Text(
          'Profile "$profile" saved with $_fitPreference in $unitLabel. Ready for Benny\'s order intake!',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildToggleButton(String label, String value, bool selected) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (_garmentOptions.contains(label)) {
              _garmentCategory = label;
            }
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2F0D14) : const Color(0xFF121212),
            border: Border.all(color: selected ? const Color(0xFFD7263D) : const Color(0xFF333333)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : Colors.white70,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFitCard(String label, IconData icon) {
    final selected = _fitPreference == label;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _fitPreference = label;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2A0A11) : const Color(0xFF121212),
            border: Border.all(color: selected ? const Color(0xFFD7263D) : const Color(0xFF333333)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Icon(icon, color: selected ? const Color(0xFFFF7B8E) : Colors.white54, size: 30),
              const SizedBox(height: 12),
              Text(label, style: TextStyle(color: selected ? Colors.white : Colors.white70, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0B0B),
        title: const Text("Benny's Measurement Wizard"),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Step ${_currentStep + 1} of ${_forms.length}',
                style: const TextStyle(color: Colors.white60, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Text(
                _stepTitles[_currentStep],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white),
              ),
              const SizedBox(height: 18),
              LinearProgressIndicator(
                value: (_currentStep + 1) / _forms.length,
                color: const Color(0xFFD7263D),
                backgroundColor: const Color(0xFF1B1B1B),
                minHeight: 8,
              ),
              const SizedBox(height: 22),
              Expanded(
                child: Form(
                  key: _forms[_currentStep],
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _buildStepContent(_currentStep),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _currentStep == 0 ? null : _prevStep,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFF333333)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Previous'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextButton(
                      onPressed: _nextStep,
                      child: Text(_currentStep == _forms.length - 1 ? 'Submit' : 'Next'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeading(String title, [String? subtitle]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700, fontSize: 16)),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 13)),
        ],
      ],
    );
  }

  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return ListView(
          key: const ValueKey('step0'),
          children: [
            TextFormField(
              controller: _profileNameController,
              decoration: const InputDecoration(labelText: 'Profile name', hintText: 'My Custom Suit Profile'),
              validator: (value) {
                if (value == null || value.trim().length < 3) {
                  return 'Enter a profile name.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _garmentCategory,
              items: _garmentOptions.map((option) => DropdownMenuItem(value: option, child: Text(option))).toList(),
              decoration: const InputDecoration(labelText: 'Garment category'),
              onChanged: (value) {
                setState(() {
                  _garmentCategory = value!;
                });
              },
            ),
            const SizedBox(height: 18),
            _buildSectionHeading('Preferred fit', 'Choose the style that best fits the look.'),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildFitCard('Slim Fit', Icons.stacked_line_chart),
                const SizedBox(width: 10),
                _buildFitCard('Standard/Regular Fit', Icons.checkroom),
                const SizedBox(width: 10),
                _buildFitCard('Relaxed/Oversized Fit', Icons.airline_seat_flat),
              ],
            ),
            const SizedBox(height: 18),
            _buildSectionHeading('Preferred unit'),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildUnitButton('in', 'Inches (in)'),
                const SizedBox(width: 10),
                _buildUnitButton('cm', 'Centimeters (cm)'),
              ],
            ),
            const SizedBox(height: 18),
            _buildSectionHeading('Wearer type'),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildWearerChip('men', 'Menswear'),
                const SizedBox(width: 10),
                _buildWearerChip('women', 'Womenswear'),
                const SizedBox(width: 10),
                _buildWearerChip('unisex', 'Unisex'),
              ],
            ),
          ],
        );
      case 1:
        return ListView(
          key: const ValueKey('step1'),
          children: [
            TextFormField(
              controller: _shoulderWidthController,
              decoration: InputDecoration(labelText: 'Shoulder width', hintText: 'e.g. 42 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _chestBustController,
              decoration: InputDecoration(labelText: 'Chest / Bust (fullest part)', hintText: 'e.g. 88 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            if (_wearerType == 'women')
              TextFormField(
                controller: _underbustController,
                decoration: InputDecoration(labelText: 'Underbust', hintText: 'e.g. 80 ${_selectedUnit}'),
                keyboardType: TextInputType.number,
                validator: _validateMeasurement,
              ),
            if (_wearerType == 'women') const SizedBox(height: 14),
            TextFormField(
              controller: _topLengthController,
              decoration: InputDecoration(labelText: 'Shirt / Top length', hintText: 'e.g. 70 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _neckController,
              decoration: InputDecoration(labelText: 'Neck circumference', hintText: 'e.g. 38 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
          ],
        );
      case 2:
        return ListView(
          key: const ValueKey('step2'),
          children: [
            _buildSectionHeading('Sleeve length type'),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildSleeveOption('short', 'Short Sleeve'),
                const SizedBox(width: 10),
                _buildSleeveOption('threequarter', 'Three-Quarter'),
                const SizedBox(width: 10),
                _buildSleeveOption('long', 'Long Sleeve'),
              ],
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _sleeveLengthController,
              decoration: InputDecoration(labelText: 'Full sleeve length', hintText: 'e.g. 60 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _bicepController,
              decoration: InputDecoration(labelText: 'Bicep circumference', hintText: 'e.g. 32 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _wristController,
              decoration: InputDecoration(labelText: 'Wrist / cuff size', hintText: 'e.g. 18 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
          ],
        );
      case 3:
        return ListView(
          key: const ValueKey('step3'),
          children: [
            TextFormField(
              controller: _waistController,
              decoration: InputDecoration(labelText: 'Natural waist', hintText: 'e.g. 72 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _hipsController,
              decoration: InputDecoration(labelText: 'Hips (fullest part)', hintText: 'e.g. 96 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _lowerLengthController,
              decoration: InputDecoration(labelText: 'Trousers / Skirt length', hintText: 'e.g. 104 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _inseamController,
              decoration: InputDecoration(labelText: 'Inseam length', hintText: 'e.g. 78 ${_selectedUnit}'),
              keyboardType: TextInputType.number,
              validator: _validateMeasurement,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _thighController,
                    decoration: InputDecoration(labelText: 'Thigh', hintText: 'e.g. 58 ${_selectedUnit}'),
                    keyboardType: TextInputType.number,
                    validator: _validateMeasurement,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _ankleController,
                    decoration: InputDecoration(labelText: 'Ankle opening', hintText: 'e.g. 22 ${_selectedUnit}'),
                    keyboardType: TextInputType.number,
                    validator: _validateMeasurement,
                  ),
                ),
              ],
            ),
          ],
        );
      default:
        return ListView(
          key: const ValueKey('step4'),
          children: [
            _buildUploadPlaceholder('Front photo (optional)'),
            const SizedBox(height: 12),
            _buildUploadPlaceholder('Side photo (optional)'),
            const SizedBox(height: 12),
            _buildUploadPlaceholder('Back photo (optional)'),
            const SizedBox(height: 18),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'Special customization notes', hintText: 'Add hidden side pockets or extra shoulder room'),
              minLines: 4,
              maxLines: 5,
            ),
            const SizedBox(height: 18),
            SwitchListTile(
              title: const Text('Save & lock profile for instant re-ordering', style: TextStyle(color: Colors.white70)),
              value: _saveProfile,
              activeColor: const Color(0xFFD7263D),
              onChanged: (value) => setState(() => _saveProfile = value),
            ),
          ],
        );
    }
  }

  Widget _buildUploadPlaceholder(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        border: Border.all(color: const Color(0xFF333333)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.photo_camera, color: Colors.white54),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.white70, fontSize: 16)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF1F0A11),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Upload', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitButton(String value, String label) {
    final selected = _selectedUnit == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedUnit = value),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2F0D14) : const Color(0xFF121212),
            border: Border.all(color: selected ? const Color(0xFFD7263D) : const Color(0xFF333333)),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(color: selected ? Colors.white : Colors.white70),
          ),
        ),
      ),
    );
  }

  Widget _buildWearerChip(String value, String label) {
    final selected = _wearerType == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _wearerType = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2F0D14) : const Color(0xFF121212),
            border: Border.all(color: selected ? const Color(0xFFD7263D) : const Color(0xFF333333)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: selected ? Colors.white : Colors.white70)),
        ),
      ),
    );
  }

  Widget _buildSleeveOption(String value, String label) {
    final selected = _sleeveType == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _sleeveType = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2F0D14) : const Color(0xFF121212),
            border: Border.all(color: selected ? const Color(0xFFD7263D) : const Color(0xFF333333)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: selected ? Colors.white : Colors.white70)),
        ),
      ),
    );
  }

  String? _validateMeasurement(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required.';
    }
    final number = double.tryParse(value.trim());
    if (number == null || number <= 0) {
      return 'Enter a valid number.';
    }
    return null;
  }

  @override
  void dispose() {
    _profileNameController.dispose();
    _shoulderWidthController.dispose();
    _chestBustController.dispose();
    _underbustController.dispose();
    _topLengthController.dispose();
    _neckController.dispose();
    _sleeveLengthController.dispose();
    _bicepController.dispose();
    _wristController.dispose();
    _waistController.dispose();
    _hipsController.dispose();
    _lowerLengthController.dispose();
    _inseamController.dispose();
    _thighController.dispose();
    _ankleController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
