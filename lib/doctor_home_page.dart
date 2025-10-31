import 'package.flutter/material.dart';

class DoctorHomePage extends StatefulWidget {
  const DoctorHomePage({Key? key}) : super(key: key);

  @override
  _DoctorHomePageState createState() => _DoctorHomePageState();
}

class _DoctorHomePageState extends State<DoctorHomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.calendar_today), text: 'Appointments'),
            Tab(icon: Icon(Icons.edit_note), text: 'Share Tips'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _AppointmentsView(),
          _ShareTipsView(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

// Tab for viewing and managing patient appointments
class _AppointmentsView extends StatelessWidget {
  const _AppointmentsView({Key? key}) : super(key: key);

  // Placeholder data
  final List<Map<String, String>> _appointments = const [
    {'patient': 'Alex Ray', 'time': '2023-11-05 10:00 AM'},
    {'patient': 'Jordan Smith', 'time': '2023-11-05 11:30 AM'},
    {'patient': 'Casey Brown', 'time': '2023-11-06 02:00 PM'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _appointments.length,
      itemBuilder: (context, index) {
        final appointment = _appointments[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person_outline)),
            title: Text(appointment['patient']!),
            subtitle: Text(appointment['time']!),
            trailing: ElevatedButton(
              onPressed: () {
                // Placeholder for joining online consultation
              },
              child: const Text('Join'),
            ),
          ),
        );
      },
    );
  }
}

// Tab for sharing daily dermatology tips
class _ShareTipsView extends StatefulWidget {
  const _ShareTipsView({Key? key}) : super(key: key);

  @override
  _ShareTipsViewState createState() => _ShareTipsViewState();
}

class _ShareTipsViewState extends State<_ShareTipsView> {
  final TextEditingController _tipController = TextEditingController();

  void _postTip() {
    if (_tipController.text.isNotEmpty) {
      // In a real app, this would save to a 'posts' collection in Firestore
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tip Posted: ${_tipController.text}')),
      );
      _tipController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Share a Skincare Tip',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _tipController,
            decoration: InputDecoration(
              hintText: 'e.g., Always wear sunscreen...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            maxLines: 5,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _postTip,
            child: const Text('Post Tip'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Your Recent Tips',
             style: Theme.of(context).textTheme.headlineSmall,
          ),
          // In a real app, a ListView would display past tips from Firestore
          const Card(
            child: ListTile(
              title: Text('Remember to moisturize daily to maintain your skin\'s protective barrier.'),
               subtitle: Text('Posted 2 days ago'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tipController.dispose();
    super.dispose();
  }
}
