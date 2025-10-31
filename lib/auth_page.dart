import 'package:flutter/material.dart';
// These imports are placeholders for real Firebase services.
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// Placeholders for home pages to allow navigation
import 'patient_home_page.dart';
import 'doctor_home_page.dart';
import 'pharmacist_home_page.dart';


class AuthPage extends StatefulWidget {
  final String role;
  const AuthPage({Key? key, required this.role}) : super(key: key);

  @override
  _AuthPageState createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLogin = false; // Toggle between login and register
  bool _isLoading = false;

  // Form field controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _specializationController = TextEditingController(); // Doctor specific
  final _pharmacyNameController = TextEditingController(); // Pharmacist specific

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate network request
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, you would call your Firebase auth methods here.
      // For example:
      // if (_isLogin) {
      //   await FirebaseAuth.instance.signInWithEmailAndPassword(...);
      // } else {
      //   final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(...);
      //   await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
      //     'role': widget.role,
      //     'fullName': _fullNameController.text,
      //     // ... other fields
      //   });
      // }

      // After successful auth, navigate to the correct home page
      _navigateToHomePage();

      setState(() {
        _isLoading = false;
      });
    }
  }

  void _navigateToHomePage() {
      Widget homePage;
      switch (widget.role) {
        case 'Patient':
          homePage = const PatientHomePage();
          break;
        case 'Doctor':
          homePage = const DoctorHomePage();
          break;
        case 'Pharmacist':
          homePage = const PharmacistHomePage();
          break;
        default:
          // Fallback to a generic page or show an error
          homePage = const Scaffold(body: Center(child: Text("Error: Invalid Role")));
      }
       Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => homePage),
        (Route<dynamic> route) => false, // Removes all previous routes
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.role} ${_isLogin ? "Login" : "Registration"}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => (value == null || !value.contains('@')) ? 'Please enter a valid email' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (value) => (value == null || value.length < 6) ? 'Password must be at least 6 characters' : null,
              ),
              if (!_isLogin) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                   validator: (value) => (value == null || value.isEmpty) ? 'Please enter your full name' : null,
                ),
                if (widget.role == 'Doctor') ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _specializationController,
                    decoration: const InputDecoration(labelText: 'Specialization'),
                    validator: (value) => (value == null || value.isEmpty) ? 'Please enter your specialization' : null,
                  ),
                ],
                if (widget.role == 'Pharmacist') ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _pharmacyNameController,
                    decoration: const InputDecoration(labelText: 'Pharmacy Name'),
                     validator: (value) => (value == null || value.isEmpty) ? 'Please enter your pharmacy name' : null,
                  ),
                ],
              ],
              const SizedBox(height: 32),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                ElevatedButton(
                  onPressed: _submitForm,
                  child: Text(_isLogin ? 'Login' : 'Register'),
                   style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  setState(() {
                    _isLogin = !_isLogin;
                  });
                },
                child: Text(_isLogin ? 'Need an account? Register' : 'Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
