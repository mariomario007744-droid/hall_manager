import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';

class HistoryEventData {
  final String title;
  final String triggerInfo;
  final String timestamp;
  final bool isON;

  HistoryEventData({
    required this.title,
    required this.triggerInfo,
    required this.timestamp,
    required this.isON,
  });
}

class HistoryGroupData {
  final String dateTitle;
  final List<HistoryEventData> events;

  HistoryGroupData({
    required this.dateTitle,
    required this.events,
  });
}

class DeviceHistoryView extends StatefulWidget {
  const DeviceHistoryView({
    super.key,
    this.deviceName = 'Main lights',
    this.hallName = 'Hall A-204',
  });

  final String deviceName;
  final String hallName;

  @override
  State<DeviceHistoryView> createState() => _DeviceHistoryViewState();
}

class _DeviceHistoryViewState extends State<DeviceHistoryView> {
  String _selectedFilter = 'All events';
  final List<String> _filters = ['All events', 'ON', 'OFF'];

  final List<HistoryGroupData> _historyGroups = [
    HistoryGroupData(
      dateTitle: 'Today · 26 October',
      events: [
        HistoryEventData(
          title: 'Turned ON',
          triggerInfo: 'Manual · Dr. Lina Ali',
          timestamp: '08:55',
          isON: true,
        ),
        HistoryEventData(
          title: 'Turned OFF',
          triggerInfo: 'Automation · Hall empty',
          timestamp: '08:40',
          isON: false,
        ),
      ],
    ),
    HistoryGroupData(
      dateTitle: 'Yesterday · 25 October',
      events: [
        HistoryEventData(
          title: 'Turned OFF',
          triggerInfo: 'Automation · Hall empty',
          timestamp: '17:08',
          isON: false,
        ),
        HistoryEventData(
          title: 'Turned ON',
          triggerInfo: 'Automation · Presence detected',
          timestamp: '14:52',
          isON: true,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubHeader(
                title: 'Device history',
                subtitle: '${widget.deviceName} · ${widget.hallName}',
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: _filters.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            filter,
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
              const SizedBox(height: 22),
              ..._historyGroups.map((group) {
                final filteredEvents = group.events.where((e) {
                  if (_selectedFilter == 'ON') return e.isON;
                  if (_selectedFilter == 'OFF') return !e.isON;
                  return true;
                }).toList();

                if (filteredEvents.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.dateTitle,
                      style: const TextStyle(
                        fontSize: 16,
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
                      child: Column(
                        children: List.generate(filteredEvents.length, (index) {
                          final event = filteredEvents[index];
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF3F0FF),
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.power_settings_new_rounded,
                                        color: AppColors.primary,
                                        size: 22,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            event.title,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            event.triggerInfo,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      event.timestamp,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (index < filteredEvents.length - 1)
                                const Divider(
                                  height: 1,
                                  indent: 74,
                                  endIndent: 16,
                                  color: AppColors.border,
                                ),
                            ],
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F0FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      color: AppColors.primary,
                      size: 22,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Simulated events',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Activity reflects actions in the app, not verified hardware events.',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
