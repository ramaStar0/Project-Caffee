import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_cafee.dart';
import '../service/auth_service.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Pengguna"),
        centerTitle: true,
        backgroundColor: const Color(0xff7a001f), // warna sama seperti login
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("lib/images/profile.png"), 
            ),

            const SizedBox(height: 20),

            Text(
              "Email:",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),

            Text(
              user?.email ?? "Tidak ada email",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 45),
              ),
              onPressed: () async {
                await AuthService().logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginCafee()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
