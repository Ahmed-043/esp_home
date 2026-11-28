import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'home_controller.dart';
import 'widgets/device_card.dart';
import 'widgets/home_buttons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.controller, this.initController = true});

  final HomeController? controller;
  final bool initController;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController _controller;
  int _selectedCategoryIndex = 0;
  int _navIndex = 0;

  final List<String> _categories = ['All Devices', 'Lights', 'Sensors'];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? HomeController();
    if (widget.initController && !_controller.isInitialized) {
      _controller.init();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  Future<void> _showTimeoutPicker() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;

    final presets = [
      {'label': '10s', 'seconds': 10},
      {'label': '30s', 'seconds': 30},
      {'label': '1m', 'seconds': 60},
      {'label': '2m', 'seconds': 120},
      {'label': '5m', 'seconds': 300},
      {'label': '10m', 'seconds': 600},
      {'label': '30m', 'seconds': 1800},
      {'label': '1h', 'seconds': 3600},
    ];

    Duration selectedDuration = Duration(seconds: _controller.timeoutSec);

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final currentSecs = selectedDuration.inSeconds;

            return SafeArea(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF131B2E) : Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.black12,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Set Off Timeout',
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF0F172A),
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: primary.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            _controller.formatTimeoutLabel(currentSecs),
                            style: TextStyle(
                              color: primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: presets.map((preset) {
                          final label = preset['label'] as String;
                          final secs = preset['seconds'] as int;
                          final isSelected = currentSecs == secs;

                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(label),
                              selected: isSelected,
                              selectedColor: primary,
                              backgroundColor: isDark
                                  ? const Color(0xFF161D2F)
                                  : const Color(0xFFF1F5F9),
                              labelStyle: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : (isDark
                                        ? Colors.white70
                                        : const Color(0xFF0F172A)),
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(
                                  color: isSelected
                                      ? primary
                                      : (isDark
                                          ? const Color(0xFF24304A)
                                          : const Color(0xFFCBD5E1)),
                                ),
                              ),
                              showCheckmark: false,
                              onSelected: (_) {
                                setModalState(() {
                                  selectedDuration = Duration(seconds: secs);
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 180,
                      child: CupertinoTheme(
                        data: CupertinoThemeData(
                          brightness:
                              isDark ? Brightness.dark : Brightness.light,
                        ),
                        child: CupertinoTimerPicker(
                          key: ValueKey(selectedDuration.inSeconds),
                          mode: CupertinoTimerPickerMode.hms,
                          initialTimerDuration: selectedDuration,
                          onTimerDurationChanged: (d) {
                            setModalState(() {
                              selectedDuration = d;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                              side: BorderSide(
                                color: isDark
                                    ? const Color(0xFF24304A)
                                    : const Color(0xFFCBD5E1),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () async {
                              final secs = selectedDuration.inSeconds;
                              await _controller.setTimeoutSeconds(secs);
                              if (ctx.mounted) Navigator.pop(ctx);
                            },
                            child: const Text(
                              'Save',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _editDeviceName(String key) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textController =
        TextEditingController(text: _controller.deviceNames[key]);

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF131B2E) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Rename Device',
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF0F172A),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: TextField(
            controller: textController,
            autofocus: true,
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: isDark
                  ? const Color(0xFF090D16)
                  : const Color(0xFFF1F5F9),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              hintText: 'Device Name',
              hintStyle: TextStyle(
                color: isDark ? Colors.white38 : Colors.black38,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: isDark ? Colors.white60 : const Color(0xFF64748B),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                final newName = textController.text.trim();
                await _controller.updateDeviceName(key, newName);
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        if (_controller.loading) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(primary),
              ),
            ),
          );
        }

        final allDevices = _controller.relayStatus.keys.map((key) {
          return {
            'key': key,
            'name': _controller.deviceNames[key] ?? key,
            'status': _controller.relayStatus[key]! ? 'Online' : 'Offline',
            'isOn': _controller.relayStatus[key]!,
            'isSensorControlled':
                _controller.sensorsSet.contains(key.toLowerCase()),
          };
        }).toList();

        final filteredDevices = allDevices.where((d) {
          final isSensor = d['isSensorControlled'] as bool;
          if (_selectedCategoryIndex == 1) return !isSensor;
          if (_selectedCategoryIndex == 2) return isSensor;
          return true;
        }).toList();

        final activeCount =
            allDevices.where((d) => d['isOn'] == true).length;
        final sensorCount =
            allDevices.where((d) => d['isSensorControlled'] == true).length;

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Bar
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20 , vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              Icons.home_max_rounded,
                              color: primary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getGreeting(),
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFF94A3B8)
                                      : const Color(0xFF64748B),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                'Smart Home',
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF0F172A),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // Theme Switch Button
                          Container(
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF131B2E)
                                  : const Color(0xFFE2E8F0),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isDark
                                    ? const Color(0xFF233048)
                                    : const Color(0xFFCBD5E1),
                              ),
                            ),
                            child: IconButton(
                              icon: Icon(
                                _controller.isDarkMode
                                    ? Icons.light_mode_rounded
                                    : Icons.dark_mode_rounded,
                                color: _controller.isDarkMode
                                    ? const Color(0xFFFBBF24)
                                    : const Color(0xFF0F172A),
                                size: 20,
                              ),
                              onPressed: _controller.toggleTheme,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Hero Summary Cards Bar
                SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        const SizedBox(width: 10),

                        _buildSummaryChip(
                          context,
                          title: 'Active Devices',
                          value: '$activeCount / ${allDevices.length}',
                          icon: Icons.power_rounded,
                          accentColor: activeCount > 0
                              ? const Color(0xFF10B981)
                              : Colors.grey,
                        ),
                        const SizedBox(width: 10),
                        _buildSummaryChip(
                          context,
                          title: 'Auto Sensors',
                          value: '$sensorCount Active',
                          icon: Icons.sensors_rounded,
                          accentColor: const Color(0xFF06B6D4),
                        ),
                        const SizedBox(width: 10),
                        _buildSummaryChip(
                          context,
                          title: 'Off Timeout',
                          value: _controller.formatTimeoutLabel(_controller.timeoutSec),
                          icon: Icons.timer_rounded,
                          accentColor: primary,
                          onTap: _showTimeoutPicker,
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 16),

                // Category Filter Chips

                // SingleChildScrollView(
                //     scrollDirection: Axis.horizontal,
                //     child: Row(
                //       children: List.generate(_categories.length, (i) {
                //         final IconData icon = i == 0
                //             ? Icons.grid_view_rounded
                //             : (i == 1
                //                 ? Icons.lightbulb_rounded
                //                 : Icons.sensors_rounded);
                //         final List<Color> customColors = [
                //           const Color(0xFF6366F1), // Electric Indigo for All
                //           const Color(0xFFF59E0B), // Warm Gold Amber for Lights
                //           const Color(0xFF10B981), // Emerald Teal for Sensors
                //         ];
                //         return Padding(
                //           padding: EdgeInsets.only(left: i == 0 ? 10: 0, right: 10),
                //           child: tabButton(
                //             context,
                //             _categories[i],
                //             icon,
                //             selected: _selectedCategoryIndex == i,
                //             customColor: customColors[i],
                //             onTap: () {
                //               setState(() {
                //                 _selectedCategoryIndex = i;
                //               });
                //             },
                //           ),
                //         );
                //       }),
                //     ),
                //   ),


                const SizedBox(height: 14),

                // Devices Grid (Using MaxCrossAxisExtent & MainAxisExtent so it NEVER stretches!)
                Expanded(
                  child: filteredDevices.isEmpty
                      ? Center(
                          child: Text(
                            'No devices found in this category',
                            style: TextStyle(
                              color: isDark ? Colors.white38 : Colors.black38,
                              fontSize: 14,
                            ),
                          ),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 220,
                            mainAxisExtent: 110,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                          ),
                          itemCount: filteredDevices.length,
                          itemBuilder: (context, i) {
                            final device = filteredDevices[i];
                            final String key = device['key'] as String;
                            final String name = device['name'] as String;
                            final String status = device['status'] as String;
                            final bool isOn = device['isOn'] as bool;
                            final bool isSensor =
                                device['isSensorControlled'] as bool;

                            return DeviceCard(
                              name: name,
                              status: status,
                              isOn: isOn,
                              isSensorControlled: isSensor,
                              isEditMode: _controller.editMode,
                              onTap: () {
                                if (_controller.editMode) {
                                  _editDeviceName(key);
                                } else {
                                  _controller.toggleRelay(key, !isOn);
                                }
                              },
                              onLongPress: () {
                                _controller.toggleSensorForRelay(key);
                              },
                              onEditTap: () => _editDeviceName(key),
                            );
                          },
                        ),
                ),

                // Bottom Quick Controls Bar
                Container(
                  padding:
                      const EdgeInsets.only(top: 8, bottom: 2,left: 8,right: 6),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF090D16)
                        : const Color(0xFFF5F7FA),
                    border: Border(
                      top: BorderSide(
                        color: isDark
                            ? const Color(0xFF1E293B)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const SizedBox(width: 8),

                          quickActionButton(
                            context,
                            'TIMEOUT (${_controller.formatTimeoutLabel(_controller.timeoutSec)})',
                            Icons.timer_rounded,
                            accentColor: primary,
                            onTap: _showTimeoutPicker,
                          ),
                          const SizedBox(width: 8),
                          quickActionButton(
                            context,
                            'ALL ON',
                            Icons.power_rounded,
                            isPrimary: allDevices.isNotEmpty &&
                                activeCount == allDevices.length,
                            accentColor: const Color(0xFF10B981),
                            onTap: () => _controller.toggleAll(true),
                          ),
                          const SizedBox(width: 8),
                          quickActionButton(
                            context,
                            'ALL OFF',
                            Icons.power_settings_new_rounded,
                            isPrimary:
                                allDevices.isNotEmpty && activeCount == 0,
                            accentColor: const Color(0xFFEF4444),
                            onTap: () => _controller.toggleAll(false),
                          ),
                          const SizedBox(width: 8),
                          quickActionButton(
                            context,
                            _controller.editMode ? 'Done' : 'Edit Names',
                            _controller.editMode
                                ? Icons.check_rounded
                                : Icons.edit_note_rounded,
                            isPrimary: _controller.editMode,
                            onTap: () =>
                                _controller.setEditMode(!_controller.editMode),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryChip(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color accentColor,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF131B2E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF233048) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 16, color: accentColor),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: isDark
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF64748B),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

