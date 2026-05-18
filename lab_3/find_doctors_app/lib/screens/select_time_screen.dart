import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';
import '../widgets/date_tab.dart';
import '../widgets/time_slot_chip.dart';

class SelectTimeScreen extends StatefulWidget {
  final Doctor doctor;
  const SelectTimeScreen({super.key, required this.doctor});

  @override
  State<SelectTimeScreen> createState() => _SelectTimeScreenState();
}

class _SelectTimeScreenState extends State<SelectTimeScreen> {
  int _selectedDayIndex = 0;
  String? _selectedSlotTime;

  @override
  void initState() {
    super.initState();
    // Pre-select the first day that has slots
    for (int i = 0; i < widget.doctor.schedule.length; i++) {
      if (widget.doctor.schedule[i].slotsCount > 0) {
        _selectedDayIndex = i;
        break;
      }
    }
    _selectedSlotTime = widget.doctor.bookedTime;
  }

  DaySchedule get _currentDay => widget.doctor.schedule[_selectedDayIndex];

  bool get _hasSlots => _currentDay.slotsCount > 0;

  String get _nextDayWithSlots {
    for (final d in widget.doctor.schedule) {
      if (d.slotsCount > 0) return d.label;
    }
    return '';
  }

  void _selectSlot(String time) {
    setState(() => _selectedSlotTime = time);
  }

  void _confirmBooking() {
    if (_selectedSlotTime == null) return;
    setState(() {
      widget.doctor.bookedTime = _selectedSlotTime;
      widget.doctor.bookedDay = _currentDay.shortLabel;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booked $_selectedSlotTime on ${_currentDay.label}'),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final doc = widget.doctor;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 18),
            ),
          ),
          
        ),
        title: const Text('Select Time'),
      ),
      body: Column(
        children: [
          // Doctor info card
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 64,
                    height: 64,
                    color: AppTheme.primaryLight,
                    child: const Icon(Icons.person, size: 40, color: AppTheme.primary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark),
                      ),
                      const SizedBox(height: 2),
                      Text(doc.clinic,
                          style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
                      const SizedBox(height: 6),
                      _StarRating(rating: doc.rating),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => doc.isFavorite = !doc.isFavorite),
                  child: Icon(
                    doc.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: doc.isFavorite ? AppTheme.heartRed : AppTheme.textGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Date tabs (horizontal scroll)
          SizedBox(
            height: 68,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: doc.schedule.length,
              itemBuilder: (_, i) => DateTab(
                label: doc.schedule[i].shortLabel,
                slotsCount: doc.schedule[i].slotsCount,
                isSelected: _selectedDayIndex == i,
                onTap: () => setState(() => _selectedDayIndex = i),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Day label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _currentDay.label,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Slots or empty state
          Expanded(
            child: _hasSlots
                ? _buildSlots()
                : _buildNoSlots(),
          ),

          // Book button
          if (_selectedSlotTime != null)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _confirmBooking,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(
                      'Book $_selectedSlotTime',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSlots() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: _currentDay.groups.map((group) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              group.title,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.textDark),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: group.slots.map((slot) {
                final isSel = slot.time == _selectedSlotTime;
                return TimeSlotChip(
                  time: slot.time,
                  isSelected: isSel,
                  onTap: () => _selectSlot(slot.time),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildNoSlots() {
    return Column(
      children: [
        const SizedBox(height: 16),
        const Text(
          'No slots available',
          style: TextStyle(color: AppTheme.textGrey, fontSize: 14),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Find next available day and switch to it
                for (int i = 0; i < widget.doctor.schedule.length; i++) {
                  if (widget.doctor.schedule[i].slotsCount > 0) {
                    setState(() => _selectedDayIndex = i);
                    break;
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Text(
                'Next availability on ${_nextDayWithSlots}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('OR', style: TextStyle(color: AppTheme.textGrey, fontSize: 13)),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primary,
                side: const BorderSide(color: AppTheme.primary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text(
                'Contact Clinic',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StarRating extends StatelessWidget {
  final double rating;
  const _StarRating({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return const Icon(Icons.star, size: 16, color: AppTheme.starColor);
        } else if (i < rating) {
          return const Icon(Icons.star_half, size: 16, color: AppTheme.starColor);
        } else {
          return const Icon(Icons.star_border, size: 16, color: AppTheme.starColor);
        }
      }),
    );
  }
}