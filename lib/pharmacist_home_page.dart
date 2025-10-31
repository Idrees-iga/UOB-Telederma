import 'package.flutter/material.dart';

class PharmacistHomePage extends StatelessWidget {
  const PharmacistHomePage({Key? key}) : super(key: key);

  // Placeholder data that would be fetched from a 'prescriptions' collection
  final List<Map<String, dynamic>> _prescriptions = const [
    {
      'patientName': 'Alex Ray',
      'doctorName': 'Dr. Evelyn Reed',
      'dateIssued': '2023-11-04',
      'medications': ['Tretinoin Cream 0.05%', 'Doxycycline 100mg'],
      'instructions': 'Apply cream at night. Take one pill daily with food.',
    },
    {
      'patientName': 'Jordan Smith',
      'doctorName': 'Dr. Samuel Chen',
      'dateIssued': '2023-11-03',
      'medications': ['Clobetasol Propionate Foam', 'Cetirizine 10mg'],
       'instructions': 'Apply foam to affected areas twice daily. Take antihistamine as needed for itching.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pharmacist Dashboard'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _prescriptions.length,
        itemBuilder: (context, index) {
          final prescription = _prescriptions[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patient: ${prescription['patientName']}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text('Prescribed by: ${prescription['doctorName']}'),
                  const SizedBox(height: 4),
                  Text('Date: ${prescription['dateIssued']}'),
                  const Divider(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      _showPrescriptionDetails(context, prescription);
                    },
                    child: const Text('View Details'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showPrescriptionDetails(BuildContext context, Map<String, dynamic> prescription) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Prescription for ${prescription['patientName']}'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                _buildDetailRow('Doctor:', prescription['doctorName']),
                _buildDetailRow('Date:', prescription['dateIssued']),
                const SizedBox(height: 16),
                Text('Medications:', style: Theme.of(context).textTheme.titleMedium),
                for (var med in prescription['medications']) Text('- $med'),
                const SizedBox(height: 16),
                 Text('Instructions:', style: Theme.of(context).textTheme.titleMedium),
                Text(prescription['instructions']),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
             TextButton(
              child: const Text('Contact Doctor'),
              onPressed: () {
                // Placeholder for communication feature
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
