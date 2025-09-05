import 'package:flutter/material.dart';
import 'about.dart';
import 'contact.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Outer circle with border
              Container(
                padding: const EdgeInsets.all(5), // border thickness
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.blue, // border color
                    width: 4,           // border width
                  ),
                ),
                child: const CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage(
                    "Assets/Swapna.jpeg ", // <-- your local asset image
                  ),
                  backgroundColor: Colors.transparent,
                ),
              ),

              const SizedBox(height: 20),

              // Name Text
              const Text(
                "SWAPNA VARGHESE",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 20),

              // Divider bar
              const Divider(
                color: Colors.black,
                thickness: 2,
                indent: 40,
                endIndent: 40,
              ),

              const SizedBox(height: 20),

              // About button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ScreenOne()),
                  );
                },
                child: const Text("About Myself"),
              ),

              const SizedBox(height: 12),

              // Contact button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ContactPage()),
                  );
                },
                child: const Text("Contact Details"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}