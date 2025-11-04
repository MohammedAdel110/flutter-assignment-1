import 'package:flutter/material.dart';
import 'profile_screen.dart'; 


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _navigateToProfile() {
    final String userName = _nameController.text.trim();

    if (userName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your name first."),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(userName: userName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            
            image: AssetImage('assets/Images/backg.jpg'),
            fit: BoxFit.cover,
            opacity: 0.95, 
          ),
        ),
        
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
             
              const Material(
                color: Color.fromARGB(0, 243, 242, 242),
                child: Text(
                  'Welcome! Let\'s personalize your profile.',
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.w900,
                    color: Color.fromARGB(221, 253, 254, 255), 
                    shadows: [
                      Shadow(
                        blurRadius: 2.0,
                        color: Color.fromARGB(179, 0, 0, 0),
                        offset: Offset(0, 0)
                      )
                    ]
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Your Full Name',
                  hintText: 'e.g., Jane Doe',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                 
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.85),
                ),
                
                onSubmitted: (_) => _navigateToProfile(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _navigateToProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 81, 87, 90),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'View My Profile',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
      
    );
  }
}
