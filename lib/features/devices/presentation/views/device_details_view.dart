import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/views/device_history_view.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_switch.dart';
import 'package:hall_manager/features/devices/presentation/widgets/fan_icon.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';

class DeviceDetailsView extends StatefulWidget {
  const DeviceDetailsView({
    super.key,
    this.deviceName = 'Main lights',
    this.category = 'Lighting',
    this.initialIsOn = true,
  });

  final String deviceName;
  final String category;
  final bool initialIsOn;

  @override
  State<DeviceDetailsView> createState() => _DeviceDetailsViewState();
}

class _DeviceDetailsViewState extends State<DeviceDetailsView> {
  late bool _isOn;
  double _levelValue = 68.0;
  late String _selectedPreset;

  @override
  void initState() {
    super.initState();
    _isOn = widget.initialIsOn;
    _selectedPreset = _defaultPresets.first;
    if (!_isOn) {
      _levelValue = 0.0;
    }
  }

  bool get _isDoorLock =>
      widget.deviceName.toLowerCase().contains('door') ||
      widget.deviceName.toLowerCase().contains('lock') ||
      widget.category.toLowerCase() == 'security';

  bool get _isBlinds => widget.deviceName.toLowerCase().contains('blinds');
  bool get _isVentilation => widget.deviceName.toLowerCase().contains('ventilation');
  bool get _isAC => widget.deviceName.toLowerCase().contains('air');

  List<String> get _defaultPresets {
    if (_isBlinds) return ['Fully open', 'Half open', 'Closed'];
    if (_isVentilation) return ['Auto', 'Level 1', 'Level 2'];
    if (_isAC) return ['Eco 24°C', 'Cool 20°C', 'Turbo 18°C'];
    return ['Lecture', 'Presentation', 'Custom'];
  }

  IconData get _deviceIcon {
    if (_isDoorLock) return Icons.lock_rounded;
    if (widget.deviceName.toLowerCase().contains('projector')) {
      return Icons.co_present_outlined;
    }
    if (_isAC) return Icons.ac_unit_rounded;
    if (_isBlinds) return Icons.blinds_rounded;
    return Icons.lightbulb_rounded;
  }

  String get _deviceCode {
    if (_isDoorLock) return 'LCK-A204-01';
    if (_isVentilation) return 'VNT-A204-01';
    if (widget.deviceName.toLowerCase().contains('projector')) {
      return 'PRJ-A204-01';
    }
    if (_isAC) return 'AC-A204-01';
    if (_isBlinds) return 'BLD-A204-01';
    return 'LGT-A204-01';
  }

  String get _controlLabel {
    if (_isBlinds) return 'Blinds Position';
    if (_isVentilation) return 'Fan Speed';
    if (_isAC) return 'Target Temperature';
    return 'Brightness';
  }

  String get _formattedLevelDisplay {
    if (!_isOn) {
      if (_isBlinds) return 'Closed (0%)';
      return '0% (Off)';
    }
    if (_isBlinds) {
      if (_levelValue >= 90) return 'Fully open (${_levelValue.round()}%)';
      if (_levelValue <= 10) return 'Closed (${_levelValue.round()}%)';
      return 'Half open (${_levelValue.round()}%)';
    }
    if (_isAC) {
      final temp = 16 + ((_levelValue / 100) * 14).round();
      return '$temp°C';
    }
    return '${_levelValue.round()}%';
  }

  void _applyPreset(String preset) {
    setState(() {
      _selectedPreset = preset;
      _isOn = true;
      if (_isBlinds) {
        if (preset == 'Fully open') _levelValue = 100.0;
        if (preset == 'Half open') _levelValue = 50.0;
        if (preset == 'Closed') {
          _levelValue = 0.0;
          _isOn = false;
        }
      } else if (_isVentilation) {
        if (preset == 'Auto') _levelValue = 60.0;
        if (preset == 'Level 1') _levelValue = 35.0;
        if (preset == 'Level 2') _levelValue = 85.0;
      } else {
        if (preset == 'Lecture') _levelValue = 85.0;
        if (preset == 'Presentation') _levelValue = 30.0;
        if (preset == 'Custom') _levelValue = 50.0;
      }
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$preset preset applied',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String _getPresetDescription(String preset) {
    if (!_isOn) {
      return 'Device is powered off. Turn on power to adjust controls.';
    }
    if (_isBlinds) {
      switch (preset) {
        case 'Fully open':
          return 'Fully open mode: Maximum natural daylight.';
        case 'Half open':
          return 'Half open mode: Balanced glare reduction.';
        case 'Closed':
          return 'Closed mode: Complete blackout and privacy.';
        default:
          return 'Custom blinds position.';
      }
    }
    if (_isVentilation) {
      switch (preset) {
        case 'Auto':
          return 'Auto mode: Intelligent airflow regulation.';
        case 'Level 1':
          return 'Level 1 mode: Quiet low-speed ventilation.';
        case 'Level 2':
          return 'Level 2 mode: High-speed air circulation.';
        default:
          return 'Custom ventilation speed.';
      }
    }
    switch (preset) {
      case 'Lecture':
        return 'Lecture mode: Bright environment (85%) for reading & writing.';
      case 'Presentation':
        return 'Presentation mode: Dimmed environment (30%) for projector viewing.';
      case 'Custom':
        return 'Custom mode: Manual brightness control enabled.';
      default:
        return 'Custom lighting preset.';
    }
  }

  void _openDeviceHistory() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DeviceHistoryView(
          deviceName: widget.deviceName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final presets = _defaultPresets;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SubHeader(title: 'Device details'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F0FF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: _isVentilation
                                ? const FanIcon(size: 24, color: Colors.white)
                                : Icon(
                                    _deviceIcon,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.deviceName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _isDoorLock
                                ? (_isOn
                                    ? const Color(0xFFE8F8F2)
                                    : const Color(0xFFFFF0F3))
                                : (_isOn
                                    ? const Color(0xFFE8F8F2)
                                    : const Color(0xFFF0F1F5)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _isDoorLock
                                ? (_isOn ? 'Secured' : 'Unlocked')
                                : (_isOn ? 'Online' : 'Offline'),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _isDoorLock
                                  ? (_isOn
                                      ? const Color(0xFF08775C)
                                      : AppColors.error)
                                  : (_isOn
                                      ? const Color(0xFF08775C)
                                      : AppColors.textHint),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Hall A-204 · ${widget.category} · $_deviceCode',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Controls',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_isDoorLock) ...[
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F0FF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.lock_rounded,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Door Lock State',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _isOn ? 'Secured & locked' : 'Unlocked',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          DeviceSwitch(
                            value: _isOn,
                            onChanged: (val) {
                              setState(() {
                                _isOn = val;
                              });
                            },
                          ),
                        ],
                      ),
                    ] else ...[
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: _isOn
                                  ? const Color(0xFFF3F0FF)
                                  : const Color(0xFFF0F1F5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.power_settings_new_rounded,
                              color: _isOn
                                  ? AppColors.primary
                                  : AppColors.textHint,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Power',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _isOn ? 'Currently on' : 'Currently off',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: _isOn
                                        ? AppColors.textSecondary
                                        : AppColors.textHint,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          DeviceSwitch(
                            value: _isOn,
                            onChanged: (val) {
                              setState(() {
                                _isOn = val;
                                if (_isOn && _levelValue == 0) {
                                  _levelValue = 68.0;
                                }
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _controlLabel,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _isOn
                                  ? AppColors.textPrimary
                                  : AppColors.textHint,
                            ),
                          ),
                          Text(
                            _formattedLevelDisplay,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: _isOn
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 8,
                          activeTrackColor: _isOn
                              ? AppColors.primary
                              : const Color(0xFFDCDFEA),
                          inactiveTrackColor: const Color(0xFFF0EDFF),
                          thumbColor: _isOn
                              ? AppColors.primary
                              : const Color(0xFFB0B5C6),
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 8,
                          ),
                          overlayShape: const RoundSliderOverlayShape(
                            overlayRadius: 16,
                          ),
                        ),
                        child: Slider(
                          value: _isOn ? _levelValue : 0.0,
                          min: 0,
                          max: 100,
                          onChanged: _isOn
                              ? (val) {
                                  setState(() {
                                    _levelValue = val;
                                  });
                                }
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Preset',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _isOn
                              ? AppColors.textPrimary
                              : AppColors.textHint,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Opacity(
                        opacity: _isOn ? 1.0 : 0.5,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0EDFF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: presets.map((preset) {
                              final isSelected =
                                  _isOn && _selectedPreset == preset;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () => _applyPreset(preset),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      preset,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? Colors.white
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: _isOn
                              ? const Color(0xFFF3F0FF)
                              : const Color(0xFFF5F6FA),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.tune_rounded,
                              size: 18,
                              color: _isOn
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _getPresetDescription(_selectedPreset),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: _isOn
                                      ? AppColors.primary
                                      : AppColors.textHint,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Activity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: InkWell(
                  onTap: _openDeviceHistory,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F0FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.access_time_rounded,
                            color: AppColors.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Device history',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _isDoorLock
                                    ? 'Last locked today at 08:55'
                                    : 'Last switched on today at 08:55',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textHint,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
