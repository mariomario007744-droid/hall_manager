import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';

class EditAutomationView extends StatefulWidget {
  const EditAutomationView({
    super.key,
    this.initialRuleName,
  });

  final String? initialRuleName;

  @override
  State<EditAutomationView> createState() => _EditAutomationViewState();
}

class _EditAutomationViewState extends State<EditAutomationView> {
  late final TextEditingController _ruleNameController;
  late final TextEditingController _thresholdController;

  String _selectedHall = 'Hall A-204';
  String _selectedTrigger = 'Room temperature';
  String _selectedCondition = 'Above';
  String _selectedDevice = 'Air conditioning';
  String _selectedAction = 'Turn on';
  bool _ruleEnabled = true;

  final List<String> _halls = ['Hall A-204', 'Hall B-101', 'Hall C-302'];
  final List<String> _triggers = [
    'Room temperature',
    'Room presence',
    'Light intensity'
  ];
  final List<String> _conditions = ['Above', 'Below', 'Equals'];
  final List<String> _devices = [
    'Air conditioning',
    'Main lights',
    'Projector'
  ];
  final List<String> _actions = ['Turn on', 'Turn off', 'Dim to 50%'];

  @override
  void initState() {
    super.initState();
    _ruleNameController = TextEditingController(
      text: widget.initialRuleName ?? 'Cool when above 26°C',
    );
    _thresholdController = TextEditingController(text: '26 °C');
  }

  @override
  void dispose() {
    _ruleNameController.dispose();
    _thresholdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const SubHeader(
                title: 'Edit automation rule',
              ),

              const SizedBox(height: 24),

              // Rule name field
              _buildLabel('Rule name'),
              const SizedBox(height: 8),
              _buildTextField(controller: _ruleNameController),

              const SizedBox(height: 18),

              // Lecture hall field
              _buildLabel('Lecture hall'),
              const SizedBox(height: 8),
              _buildDropdownField(
                value: _selectedHall,
                items: _halls,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedHall = val);
                },
              ),

              const SizedBox(height: 24),

              // Section: When
              const Text(
                'When',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),

              // Trigger field
              _buildLabel('Trigger'),
              const SizedBox(height: 8),
              _buildDropdownField(
                value: _selectedTrigger,
                items: _triggers,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedTrigger = val);
                },
              ),

              const SizedBox(height: 18),

              // Row: Condition & Threshold
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Condition'),
                        const SizedBox(height: 8),
                        _buildDropdownField(
                          value: _selectedCondition,
                          items: _conditions,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedCondition = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Threshold'),
                        const SizedBox(height: 8),
                        _buildTextField(controller: _thresholdController),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section: Then
              const Text(
                'Then',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),

              // Row: Device & Action
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Device'),
                        const SizedBox(height: 8),
                        _buildDropdownField(
                          value: _selectedDevice,
                          items: _devices,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedDevice = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Action'),
                        const SizedBox(height: 8),
                        _buildDropdownField(
                          value: _selectedAction,
                          items: _actions,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedAction = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Enable rule card
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0EDFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.bolt_rounded,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Enable rule',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Runs only in Dynamic mode',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Transform.scale(
                      scale: 0.85,
                      child: Switch(
                        value: _ruleEnabled,
                        onChanged: (val) {
                          setState(() {
                            _ruleEnabled = val;
                          });
                        },
                        activeThumbColor: Colors.white,
                        activeTrackColor: AppColors.primary,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: AppColors.disabled,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Save rule button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Automation rule saved successfully'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Save rule',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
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

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller}) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.primary,
          ),
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          onChanged: onChanged,
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
        ),
      ),
    );
  }
}
