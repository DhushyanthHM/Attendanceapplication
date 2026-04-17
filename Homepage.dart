import 'package:attendance/Attendance.dart';
import 'package:attendance/Checkoutpage.dart' show Checkout;
import 'package:attendance/Facewithgalleryandcamera.dart';
import 'package:attendance/ListViewdatabuilder.dart';
import 'package:attendance/Checkinpage.dart';
import 'package:flutter/material.dart';


//import 'RegisteredFacesScreen.dart';

/// Home screen for the Face Recognition app — elegant, polished, and functional
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;


    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF141E30), Color(0xFF243B55)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 30),

                /// Title
                Text(
                  'Face Detection',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  'Smart Attendance',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white70,
                    letterSpacing: 1.1,
                  ),
                ),

                const SizedBox(height: 24),

                /// Image
                Expanded(
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'lib/Images/img.jpg',
                        width: size.width * 0.55,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                /// Buttons
                Column(
                  children: [
                    _AppButton(
                      label: 'Registration',
                      icon: Icons.person_add_alt_1,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Home(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    _AppButton(
                      label: 'Check-In',
                      icon: Icons.login,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PasscodeScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _AppButton(
                      label: 'Check-Out',
                      icon: Icons.login,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Checkout(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16,),

                    _AppButton(
                      label: 'Registered Faces',
                      icon: Icons.list_alt,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Homepages(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable elegant button with icon
class _AppButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _AppButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          elevation: 8,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: Colors.black38,
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 22),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}

