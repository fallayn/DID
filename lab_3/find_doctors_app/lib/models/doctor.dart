class TimeSlot {
  final String time;
  bool isSelected;

  TimeSlot({required this.time, this.isSelected = false});
}

class DaySchedule {
  final String label;      // "Today, 23 Feb"
  final String shortLabel; // "Today, 23 Feb" for tab
  final int slotsCount;
  final List<SlotGroup> groups;

  DaySchedule({
    required this.label,
    required this.shortLabel,
    required this.slotsCount,
    required this.groups,
  });
}

class SlotGroup {
  final String title; // "Afternoon 7 slots"
  final List<TimeSlot> slots;

  SlotGroup({required this.title, required this.slots});
}

class Doctor {
  final String name;
  final String clinic;
  final double rating;
  final int experience;
  final int recommendPercent;
  final int patientStories;
  final String imagePath;
  bool isFavorite;
  final List<DaySchedule> schedule;
  String? bookedTime;
  String? bookedDay;

  Doctor({
    required this.name,
    required this.clinic,
    required this.rating,
    required this.experience,
    required this.recommendPercent,
    required this.patientStories,
    required this.imagePath,
    this.isFavorite = false,
    required this.schedule,
    this.bookedTime,
    this.bookedDay,
  });

  String get nextAvailable {
    for (final day in schedule) {
      if (day.slotsCount > 0) return day.shortLabel;
    }
    return 'No slots';
  }
}