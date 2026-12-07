import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/screen_header.dart';
import 'package:hall_manager/features/devices/presentation/views/device_details_view.dart';
import 'package:hall_manager/features/devices/presentation/views/emergency_control_view.dart';
import 'package:hall_manager/features/devices/presentation/views/room_selection_view.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_card.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_header.dart';
import 'package:hall_manager/features/devices/presentation/widgets/emergency_warning.dart';
import 'package:hall_manager/features/devices/presentation/widgets/room_card.dart';

class DeviceItemData {
  final String id;
  final String name;
  final String category;
  final String activeSubtitle;
  final String inactiveSubtitle;
  final IconData icon;
  bool isOn;

  DeviceItemData({
    required this.id,
    required this.name,
    required this.category,
    required this.activeSubtitle,
    required this.inactiveSubtitle,
    required this.icon,
    this.isOn = false,
  });

  String get currentSubtitle => isOn ? activeSubtitle : inactiveSubtitle;
}

class DevicesView extends StatefulWidget {
  const DevicesView({super.key});

  @override
  State<DevicesView> createState() => _DevicesViewState();
}

class _DevicesViewState extends State<DevicesView> {
  String _selectedCategory = 'All devices';

  final List<String> _categories = ['All devices', 'Lighting', 'Climate'];

  late final List<DeviceItemData> _devices;

  @override
  void initState() {
    super.initState();
    _devices = [
      DeviceItemData(
        id: '1',
        name: 'Main lights',
        category: 'Lighting',
        activeSubtitle: '68% brightness',
        inactiveSubtitle: 'Powered off',
        icon: Icons.lightbulb_rounded,
        isOn: true,
      ),
      DeviceItemData(
        id: '2',
        name: 'Ventilation',
        category: 'Climate',
        activeSubtitle: 'Auto · level 2',
        inactiveSubtitle: 'Powered off',
        icon: Icons.toys_outlined,
        isOn: true,
      ),
      DeviceItemData(
        id: '3',
        name: 'Projector',
        category: 'Media',
        activeSubtitle: '4K Projection',
        inactiveSubtitle: 'Powered off',
        icon: Icons.co_present_outlined,
        isOn: false,
      ),
      DeviceItemData(
        id: '4',
        name: 'Door lock',
        category: 'Security',
        activeSubtitle: 'Secured',
        inactiveSubtitle: 'Unlocked',
        icon: Icons.lock_rounded,
        isOn: true,
      ),
      DeviceItemData(
        id: '5',
        name: 'Air conditioning',
        category: 'Climate',
        activeSubtitle: 'Target - 23°C',
        inactiveSubtitle: 'Powered off',
        icon: Icons.ac_unit_rounded,
        isOn: true,
      ),
      DeviceItemData(
        id: '6',
        name: 'Window blinds',
        category: 'Lighting',
        activeSubtitle: 'Closed',
        inactiveSubtitle: 'Fully open',
        icon: Icons.blinds_rounded,
        isOn: false,
      ),
    ];
  }

  List<DeviceItemData> get _filteredDevices {
    if (_selectedCategory == 'All devices') {
      return _devices;
    }
    return _devices
        .where((device) => device.category == _selectedCategory)
        .toList();
  }

  int get _poweredOnCount {
    return _devices.where((d) => d.isOn).length;
  }

  void _toggleDevice(DeviceItemData device) {
    setState(() {
      device.isOn = !device.isOn;
    });
  }

  void _openRoomSelection() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const RoomSelectionView()));
  }

  void _openEmergencyControl() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const EmergencyControlView()));
  }

  void _openDeviceDetails(DeviceItemData device) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DeviceDetailsView(
          deviceName: device.name,
          category: device.category,
          initialIsOn: device.isOn,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: "Devices",
                onNotificationsTap: _openEmergencyControl,
              ),

              const SizedBox(height: 20),
              RoomCard(
                roomName: 'Hall A-204',
                totalDevices: _devices.length,
                poweredOnCount: _poweredOnCount,
                onTap: _openRoomSelection,
                onFilterTap: _openRoomSelection,
              ),
              const SizedBox(height: 18),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: _categories.map((category) {
                    final isSelected = _selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: 14,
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
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Room devices',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Dynamic mode toggled'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    child: const Text(
                      'Dynamic mode',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.25,
                ),
                itemCount: _filteredDevices.length,
                itemBuilder: (context, index) {
                  final device = _filteredDevices[index];
                  return DeviceCard(
                    name: device.name,
                    statusText: device.currentSubtitle,
                    isOn: device.isOn,
                    icon: device.icon,
                    onChanged: (_) => _toggleDevice(device),
                    onTap: () => _openDeviceDetails(device),
                  );
                },
              ),
              const SizedBox(height: 24),
              const EmergencyWarning(),
            ],
          ),
        ),
      ),
    );
  }
}
