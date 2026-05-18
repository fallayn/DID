import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DateTab extends StatelessWidget {
  final String label;
  final int slotsCount;
  final bool isSelected;
  final VoidCallback onTap;

  const DateTab({
    super.key,
    required this.label,
    required this.slotsCount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primary : const Color(0xFFE0E0E0),
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))]
              : [],
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              slotsCount == 0 ? 'No slots available' : '$slotsCount slots available',
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? Colors.white70 : AppTheme.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}