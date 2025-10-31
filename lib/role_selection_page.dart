import 'package:flutter/material.dart';
import 'auth_page.dart'; // Placeholder for the authentication page

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({Key? key}) : super(key: key);

  void _navigateToAuthPage(BuildContext context, String role) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AuthPage(role: role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Role'),
        automaticallyImplyLeading: false, // Removes the back button
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'How will you be using TeleDerma?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 48),
              _RoleButton(
                role: 'Patient',
                icon: Icons.personal_injury_outlined,
                onPressed: () => _navigateToAuthPage(context, 'Patient'),
              ),
              const SizedBox(height: 16),
              _RoleButton(
                role: 'Doctor',
                icon: Icons.medical_services_outlined,
                onPressed: () => _navigateToAuthPage(context, 'Doctor'),
              ),
              const SizedBox(height: 16),
              _RoleButton(
                role: 'Pharmacist',
                icon: Icons.local_pharmacy_outlined,
                onPressed: () => _navigateToAuthPage(context, 'Pharmacist'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleButton extends StatelessWidget {
  final String role;
  final IconData icon;
  final VoidCallback onPressed;

  const _RoleButton({
    Key? key,
    required this.role,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(icon, size: 28),
      label: Text(
        'I am a $role',
        style: const TextStyle(fontSize: 18),
      ),
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
