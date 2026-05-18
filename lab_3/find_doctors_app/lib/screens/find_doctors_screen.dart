import 'package:flutter/material.dart';
import '../data/doctors_data.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';
import '../widgets/doctor_card.dart';
import 'select_time_screen.dart';

class FindDoctorsScreen extends StatefulWidget {
  const FindDoctorsScreen({super.key});

  @override
  State<FindDoctorsScreen> createState() => _FindDoctorsScreenState();
}

class _FindDoctorsScreenState extends State<FindDoctorsScreen> {
  final List<Doctor> _doctors = buildDoctors();
  final TextEditingController _searchController = TextEditingController(text: 'Dentist');

  Future<void> _openSelectTime(Doctor doc) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SelectTimeScreen(doctor: doc),
      ),
    );
    setState(() {}); // refresh booked time shown on card
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.arrow_back_ios_new, size: 18),
          ),
        ),
        title: const Text('Find Doctors'),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search, color: AppTheme.textGrey),
                  suffixIcon: Icon(Icons.close, color: AppTheme.textGrey),
                  hintText: 'Search doctor, specialty...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          // Doctors list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 20),
              itemCount: _doctors.length,
              itemBuilder: (_, i) => DoctorCard(
                doctor: _doctors[i],
                onBook: () => _openSelectTime(_doctors[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}