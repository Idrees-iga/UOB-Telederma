import 'package:flutter/material.dart';

class PatientHomePage extends StatefulWidget {
  const PatientHomePage({Key? key}) : super(key: key);

  @override
  _PatientHomePageState createState() => _PatientHomePageState();
}

class _PatientHomePageState extends State<PatientHomePage> {
  // In a real app, this list would be fetched from Firestore
  final List<Map<String, String>> _doctors = [
    {'name': 'Dr. Evelyn Reed', 'specialization': 'Acne, Rosacea'},
    {'name': 'Dr. Samuel Chen', 'specialization': 'Eczema, Psoriasis'},
    {'name': 'Dr. Maria Garcia', 'specialization': 'Hair Loss, Scalp Conditions'},
  ];

  List<Map<String, String>> _filteredDoctors = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredDoctors = _doctors;
    _searchController.addListener(_filterDoctors);
  }

  void _filterDoctors() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredDoctors = _doctors.where((doctor) {
        return doctor['name']!.toLowerCase().contains(query) ||
               doctor['specialization']!.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient Dashboard'),
        automaticallyImplyLeading: false, // Disables the back button
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSearchBar(),
          const SizedBox(height: 24),
          _buildAnnouncements(),
          const SizedBox(height: 24),
          _buildDoctorList(),
          const SizedBox(height: 24),
          _buildCommunityForumLink(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        labelText: 'Search doctors or specializations...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildAnnouncements() {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Special Announcements',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'A visiting dermatologist from Kuwait will be in Bahrain for one week. Book your appointment now!',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dermatologists',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        _filteredDoctors.isEmpty
            ? const Text('No doctors found.')
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // To prevent nested scrolling
                itemCount: _filteredDoctors.length,
                itemBuilder: (context, index) {
                  final doctor = _filteredDoctors[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: Text(doctor['name']!),
                      subtitle: Text(doctor['specialization']!),
                      trailing: ElevatedButton(
                        child: const Text('Book'),
                        onPressed: () {
                          // Placeholder for booking functionality
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Booking appointment with ${doctor['name']}')),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
      ],
    );
  }

  Widget _buildCommunityForumLink() {
    return Card(
      elevation: 2.0,
       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
         padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              child: Text(
                'Share experiences and skincare tips with others.',
                style: TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Placeholder for navigating to a community forum page
              },
              child: const Text('Join Forum'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
