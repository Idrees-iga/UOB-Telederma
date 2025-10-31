import 'package:flutter/material.dart';
import 'role_selection_page.dart'; // Placeholder for the next page

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({Key? key}) : super(key: key);

  @override
  _IntroductionPageState createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _introSlides = [
    const _IntroSlide(
      icon: Icons.search,
      title: 'Find Dermatologists Easily',
      description: 'Search for specialized dermatologists and book appointments directly through the app.',
    ),
    const _IntroSlide(
      icon: Icons.chat_bubble_outline,
      title: 'Connect with Your Doctor',
      description: 'Engage in online consultations and communicate securely with your healthcare provider.',
    ),
    const _IntroSlide(
      icon: Icons.people_outline,
      title: 'Join a Supportive Community',
      description: 'Share experiences and get advice from a community of people who care about skin health.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: _introSlides,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _introSlides.length,
                (index) => _buildDot(index, context),
              ),
            ),
            const SizedBox(height: 20),
            if (_currentPage == _introSlides.length - 1)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const RoleSelectionPage()),
                    );
                  },
                   style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50), // Make button wide
                  ),
                  child: const Text('Continue'),
                ),
              )
            else
              const SizedBox(height: 70), // Placeholder to keep layout consistent
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      width: 10,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: _currentPage == index ? Theme.of(context).primaryColor : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _IntroSlide extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _IntroSlide({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100, color: Theme.of(context).primaryColor),
          const SizedBox(height: 30),
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Text(
            description,
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
