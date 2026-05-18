import '../models/doctor.dart';

List<Doctor> buildDoctors() => [
      Doctor(
        name: 'Dr. Shruti Kedia',
        clinic: 'Upasana Dental Clinic, salt lake',
        rating: 3.5,
        experience: 7,
        recommendPercent: 87,
        patientStories: 69,
        imagePath: 'assets/images/doctor1.jpg',
        isFavorite: true,
        schedule: [
          DaySchedule(
            label: 'Today, 23 Feb',
            shortLabel: 'Today, 23 Feb',
            slotsCount: 0,
            groups: [],
          ),
          DaySchedule(
            label: 'Tomorrow, 24 Feb',
            shortLabel: 'Tomorrow, 24 Feb',
            slotsCount: 9,
            groups: [
              SlotGroup(
                title: 'Afternoon 7 slots',
                slots: [
                  TimeSlot(time: '1:00 PM'),
                  TimeSlot(time: '1:30 PM'),
                  TimeSlot(time: '2:00 PM', isSelected: true),
                  TimeSlot(time: '2:30 PM'),
                  TimeSlot(time: '3:00 PM'),
                  TimeSlot(time: '3:30 PM'),
                  TimeSlot(time: '4:00 PM'),
                ],
              ),
              SlotGroup(
                title: 'Evening 5 slots',
                slots: [
                  TimeSlot(time: '5:00 PM'),
                  TimeSlot(time: '5:30 PM', isSelected: true),
                  TimeSlot(time: '6:00 PM'),
                  TimeSlot(time: '6:30 PM'),
                  TimeSlot(time: '7:00 PM'),
                ],
              ),
            ],
          ),
          DaySchedule(
            label: 'Thu, 25 Feb',
            shortLabel: 'Thu, 25 Feb',
            slotsCount: 10,
            groups: [
              SlotGroup(
                title: 'Morning 5 slots',
                slots: [
                  TimeSlot(time: '9:00 AM'),
                  TimeSlot(time: '9:30 AM'),
                  TimeSlot(time: '10:00 AM'),
                  TimeSlot(time: '10:30 AM'),
                  TimeSlot(time: '11:00 AM'),
                ],
              ),
              SlotGroup(
                title: 'Afternoon 5 slots',
                slots: [
                  TimeSlot(time: '1:00 PM'),
                  TimeSlot(time: '2:00 PM'),
                  TimeSlot(time: '3:00 PM'),
                  TimeSlot(time: '4:00 PM'),
                  TimeSlot(time: '4:30 PM'),
                ],
              ),
            ],
          ),
        ],
      ),
      Doctor(
        name: 'Dr. Watamaniuk',
        clinic: 'Tooths Dentist',
        rating: 4.0,
        experience: 9,
        recommendPercent: 74,
        patientStories: 78,
        imagePath: 'assets/images/doctor2.jpg',
        isFavorite: false,
        schedule: [
          DaySchedule(
            label: 'Today, 23 Feb',
            shortLabel: 'Today, 23 Feb',
            slotsCount: 0,
            groups: [],
          ),
          DaySchedule(
            label: 'Tomorrow, 24 Feb',
            shortLabel: 'Tomorrow, 24 Feb',
            slotsCount: 5,
            groups: [
              SlotGroup(
                title: 'Morning 3 slots',
                slots: [
                  TimeSlot(time: '10:00 AM'),
                  TimeSlot(time: '11:00 AM'),
                  TimeSlot(time: '11:30 AM'),
                ],
              ),
              SlotGroup(
                title: 'Afternoon 2 slots',
                slots: [
                  TimeSlot(time: '2:00 PM'),
                  TimeSlot(time: '3:00 PM'),
                ],
              ),
            ],
          ),
          DaySchedule(
            label: 'Thu, 25 Feb',
            shortLabel: 'Thu, 25 Feb',
            slotsCount: 6,
            groups: [
              SlotGroup(
                title: 'Afternoon 6 slots',
                slots: [
                  TimeSlot(time: '12:00 PM'),
                  TimeSlot(time: '1:00 PM'),
                  TimeSlot(time: '2:00 PM'),
                  TimeSlot(time: '3:00 PM'),
                  TimeSlot(time: '3:30 PM'),
                  TimeSlot(time: '4:00 PM'),
                ],
              ),
            ],
          ),
        ],
      ),
      Doctor(
        name: 'Dr. Crownover',
        clinic: 'Tooths Dentist',
        rating: 4.5,
        experience: 5,
        recommendPercent: 59,
        patientStories: 86,
        imagePath: 'assets/images/doctor3.jpg',
        isFavorite: true,
        schedule: [
          DaySchedule(
            label: 'Today, 23 Feb',
            shortLabel: 'Today, 23 Feb',
            slotsCount: 0,
            groups: [],
          ),
          DaySchedule(
            label: 'Tomorrow, 24 Feb',
            shortLabel: 'Tomorrow, 24 Feb',
            slotsCount: 4,
            groups: [
              SlotGroup(
                title: 'Morning 4 slots',
                slots: [
                  TimeSlot(time: '9:00 AM'),
                  TimeSlot(time: '9:30 AM'),
                  TimeSlot(time: '10:00 AM'),
                  TimeSlot(time: '11:00 AM'),
                ],
              ),
            ],
          ),
          DaySchedule(
            label: 'Thu, 25 Feb',
            shortLabel: 'Thu, 25 Feb',
            slotsCount: 3,
            groups: [
              SlotGroup(
                title: 'Evening 3 slots',
                slots: [
                  TimeSlot(time: '5:00 PM'),
                  TimeSlot(time: '6:00 PM'),
                  TimeSlot(time: '7:00 PM'),
                ],
              ),
            ],
          ),
        ],
      ),
      Doctor(
        name: 'Dr. Balestra',
        clinic: 'Tooths Dentist',
        rating: 4.0,
        experience: 6,
        recommendPercent: 81,
        patientStories: 42,
        imagePath: 'assets/images/doctor4.jpg',
        isFavorite: false,
        schedule: [
          DaySchedule(
            label: 'Today, 23 Feb',
            shortLabel: 'Today, 23 Feb',
            slotsCount: 2,
            groups: [
              SlotGroup(
                title: 'Evening 2 slots',
                slots: [
                  TimeSlot(time: '6:00 PM'),
                  TimeSlot(time: '7:00 PM'),
                ],
              ),
            ],
          ),
          DaySchedule(
            label: 'Tomorrow, 24 Feb',
            shortLabel: 'Tomorrow, 24 Feb',
            slotsCount: 7,
            groups: [
              SlotGroup(
                title: 'Morning 3 slots',
                slots: [
                  TimeSlot(time: '9:00 AM'),
                  TimeSlot(time: '10:00 AM'),
                  TimeSlot(time: '11:00 AM'),
                ],
              ),
              SlotGroup(
                title: 'Afternoon 4 slots',
                slots: [
                  TimeSlot(time: '1:00 PM'),
                  TimeSlot(time: '2:00 PM'),
                  TimeSlot(time: '3:00 PM'),
                  TimeSlot(time: '4:00 PM'),
                ],
              ),
            ],
          ),
          DaySchedule(
            label: 'Thu, 25 Feb',
            shortLabel: 'Thu, 25 Feb',
            slotsCount: 5,
            groups: [
              SlotGroup(
                title: 'Afternoon 5 slots',
                slots: [
                  TimeSlot(time: '12:00 PM'),
                  TimeSlot(time: '1:00 PM'),
                  TimeSlot(time: '2:00 PM'),
                  TimeSlot(time: '3:00 PM'),
                  TimeSlot(time: '4:00 PM'),
                ],
              ),
            ],
          ),
        ],
      ),
    ];