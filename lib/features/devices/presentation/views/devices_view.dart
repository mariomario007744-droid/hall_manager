import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/screen_header.dart';
import 'package:hall_manager/features/devices/presentation/views/device_details_view.dart';
import 'package:hall_manager/features/devices/presentation/views/emergency_control_view.dart';
import 'package:hall_manager/features/devices/presentation/views/room_selection_view.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_card.dart';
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
  static const List<String> _categories = ['All devices', 'Lighting', 'Climate'];

  String _selectedCategory = 'All devices';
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
    if (_selectedCategory == 'All devices') return _devices;
    return _devices.where((d) => d.category == _selectedCategory).toList();
  }

  int get _poweredOnCount => _devices.where((d) => d.isOn).length;

  void _toggleDevice(DeviceItemData device) {
    setState(() => device.isOn = !device.isOn);
  }

  void _navigateTo(Widget targetView) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => targetView),
    );
  }

  void _openDeviceDetails(DeviceItemData device) {
    _navigateTo(
      DeviceDetailsView(
        deviceName: device.name,
        category: device.category,
        initialIsOn: device.isOn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ScreenHeader(
                    title: 'Devices',
                    onNotificationsTap: () => _navigateTo(const EmergencyControlView()),
                  ),
                  const SizedBox(height: 20),
                  RoomCard(
                    roomName: 'Hall A-204',
                    totalDevices: _devices.length,
                    poweredOnCount: _poweredOnCount,
                    onTap: () => _navigateTo(const RoomSelectionView()),
                    onFilterTap: () => _navigateTo(const RoomSelectionView()),
                  ),
                  const SizedBox(height: 18),
                  _CategoryFilterBar(
                    categories: _categories,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(
                    title: 'Room devices',
                    actionText: 'Dynamic mode',
                    onActionTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Dynamic mode toggled'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  _DevicesGrid(
                    devices: _filteredDevices,
                    onToggleDevice: _toggleDevice,
                    onDeviceTap: _openDeviceDetails,
                  ),
                  const SizedBox(height: 24),
                  const EmergencyWarning(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryFilterBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const _CategoryFilterBar({
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.map((category) {
          final isSelected = selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: InkWell(
              onTap: () => onCategorySelected(category),
              borderRadius: BorderRadius.circular(24),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback onActionTap;

  const _SectionHeader({
    required this.title,
    required this.actionText,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        InkWell(
          onTap: onActionTap,
          borderRadius: BorderRadius.circular(8),
          child: Text(
            actionText,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _DevicesGrid extends StatelessWidget {
  final List<DeviceItemData> devices;
  final ValueChanged<DeviceItemData> onToggleDevice;
  final ValueChanged<DeviceItemData> onDeviceTap;

  const _DevicesGrid({
    required this.devices,
    required this.onToggleDevice,
    required this.onDeviceTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
        final childAspectRatio = constraints.maxWidth > 600 ? 1.35 : 1.25;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: devices.length,
          itemBuilder: (context, index) {
            final device = devices[index];
            return DeviceCard(
              name: device.name,
              statusText: device.currentSubtitle,
              isOn: device.isOn,
              icon: device.icon,
              onChanged: (_) => onToggleDevice(device),
              onTap: () => onDeviceTap(device),
            );
          },
        );
      },
    );
  }
}
