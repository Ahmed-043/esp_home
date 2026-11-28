import 'package:flutter/material.dart';

Widget tabButton(
  BuildContext context,
  String title,
  IconData icon, {
  bool selected = false,
  Color? customColor,
  VoidCallback? onTap,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final accent = customColor ?? Theme.of(context).colorScheme.primary;

  final activeBg = accent;
  const activeFg = Colors.white;

  final inactiveBg =
      isDark ? const Color(0xFF161D2F) : const Color(0xFFFFFFFF);
  final inactiveFg = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
  final borderColor = isDark
      ? (selected ? accent : const Color(0xFF24304A))
      : (selected ? accent : const Color(0xFFCBD5E1));

  return AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    decoration: BoxDecoration(
      color: selected ? activeBg : inactiveBg,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: borderColor, width: selected ? 1.5 : 1.0),
      boxShadow: [
        if (selected)
          BoxShadow(
            color: accent.withValues(alpha: isDark ? 0.35 : 0.25),
            blurRadius: 12,
            offset: const Offset(0, 3),
          )
        else if (!isDark)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        splashColor: accent.withValues(alpha: 0.15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? activeFg : inactiveFg,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  color: selected ? activeFg : inactiveFg,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget quickActionButton(
  BuildContext context,
  String title,
  IconData icon, {
  bool isPrimary = false,
  Color? accentColor,
  VoidCallback? onTap,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final accent = accentColor ?? Theme.of(context).colorScheme.primary;

  final bg = isPrimary
      ? accent
      : (isDark ? const Color(0xFF161D2F) : Colors.white);
  final fg = isPrimary
      ? Colors.white
      : (isDark ? Colors.white : const Color(0xFF0F172A));
  final borderColor = isPrimary
      ? accent
      : (isDark ? const Color(0xFF24304A) : const Color(0xFFCBD5E1));

  return AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: borderColor),
      boxShadow: [
        if (isPrimary)
          BoxShadow(
            color: accent.withValues(alpha: isDark ? 0.3 : 0.2),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        else if (!isDark)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        splashColor: accent.withValues(alpha: 0.15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  color: fg,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget bottomButton(String title, IconData icon, {VoidCallback? onTap}) {
  return Builder(
    builder: (context) => quickActionButton(context, title, icon, onTap: onTap),
  );
}
