import 'package:flutter/material.dart';

class DeviceCard extends StatelessWidget {
  final String name;
  final String status;
  final bool isOn;
  final bool isSensorControlled;
  final bool isEditMode;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onEditTap;

  const DeviceCard({
    super.key,
    required this.name,
    required this.status,
    required this.isOn,
    required this.isSensorControlled,
    this.isEditMode = false,
    this.onTap,
    this.onLongPress,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const amberGold = Color(0xFFF59E0B);
    const emeraldTeal = Color(0xFF10B981);
    const electricIndigo = Color(0xFF6366F1);

    final isDualState = isOn && isSensorControlled;

    final cardBg = isDark
        ? (isDualState
            ? const Color(0xFF1E2824)
            : (isSensorControlled
                ? const Color(0xFF0D2A24)
                : (isOn ? const Color(0xFF281F15) : const Color(0xFF161D2F))))
        : (isDualState
            ? const Color(0xFFFFFBEB)
            : (isSensorControlled
                ? const Color(0xFFECFDF5)
                : (isOn ? const Color(0xFFFFF7ED) : Colors.white)));

    final borderColor = isDark
        ? (isDualState
            ? emeraldTeal.withValues(alpha: 0.7)
            : (isSensorControlled
                ? emeraldTeal.withValues(alpha: 0.6)
                : (isOn
                    ? amberGold.withValues(alpha: 0.6)
                    : const Color(0xFF24304A))))
        : (isDualState
            ? emeraldTeal.withValues(alpha: 0.6)
            : (isSensorControlled
                ? emeraldTeal.withValues(alpha: 0.5)
                : (isOn
                    ? amberGold.withValues(alpha: 0.5)
                    : const Color(0xFFCBD5E1))));

    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subtextColor = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    final List<Color> iconGradientColors = isDualState
        ? [amberGold, emeraldTeal]
        : (isSensorControlled
            ? [emeraldTeal, const Color(0xFF059669)]
            : (isOn
                ? [amberGold, const Color(0xFFD97706)]
                : [subtextColor.withValues(alpha: 0.2), subtextColor.withValues(alpha: 0.1)]));

    final iconColor = (isOn || isSensorControlled)
        ? Colors.white
        : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B));

    final displayStatus = isDualState
        ? 'ON • AUTO SENSOR'
        : (isSensorControlled
            ? 'OFF • AUTO SENSOR'
            : (isOn ? 'ON' : 'OFF'));

    final statusColor = isDualState
        ? emeraldTeal
        : (isSensorControlled
            ? emeraldTeal
            : (isOn ? amberGold : subtextColor));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
          width: isOn || isSensorControlled ? 1.65 : 1.5,
        ),
        boxShadow: [
          if (isOn || isSensorControlled)
            BoxShadow(
              color: (isDualState
                      ? emeraldTeal
                      : (isSensorControlled ? emeraldTeal : amberGold))
                  .withValues(alpha: isDark ? 0.25 : 0.15),
              blurRadius: 14,
              offset: const Offset(0, 4),
            )
          else if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: isEditMode ? onEditTap : onTap,
          onLongPress: onLongPress,
          splashColor: amberGold.withValues(alpha: 0.12),
          child: Padding(
            padding: const EdgeInsets.only(left: 14, right: 5, top: 10,bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        gradient: (isOn || isSensorControlled)
                            ? LinearGradient(
                                colors: iconGradientColors,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: (isOn || isSensorControlled)
                            ? null
                            : (isDark
                                ? const Color(0xFF1E293B)
                                : const Color(0xFFF1F5F9)),
                        shape: BoxShape.circle,
                        boxShadow: (isOn || isSensorControlled)
                            ? [
                                BoxShadow(
                                  color: (isDualState
                                          ? emeraldTeal
                                          : (isSensorControlled
                                              ? emeraldTeal
                                              : amberGold))
                                      .withValues(alpha: 0.35),
                                  blurRadius: 10,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(
                        isOn
                            ? Icons.lightbulb_rounded
                            : Icons.lightbulb_outline_rounded,
                        size: 20,
                        color: iconColor,
                      ),
                    ),
                    if (isEditMode)
                      IconButton(
                        constraints: const BoxConstraints(),
                        padding: const EdgeInsets.all(6),
                        icon: const Icon(Icons.edit_rounded,
                            size: 18, color: electricIndigo),
                        onPressed: onEditTap,
                      )
                    else
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isSensorControlled)
                            Container(
                              margin: const EdgeInsets.only(right: 6),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 3),
                              decoration: BoxDecoration(
                                color: emeraldTeal.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: emeraldTeal.withValues(alpha: 0.3)),
                              ),
                              child: const Text(
                                'AUTO',
                                style: TextStyle(
                                  color: emeraldTeal,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          Transform.scale(
                            scale: 0.78,
                            child: Switch.adaptive(
                              value: isOn,
                              activeTrackColor: amberGold,
                              activeThumbColor: Colors.white,
                              onChanged: (_) => onTap?.call(),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: statusColor,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            displayStatus,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 11,
                              fontWeight: isOn || isSensorControlled
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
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
