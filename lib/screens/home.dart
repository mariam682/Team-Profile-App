import 'package:flutter/material.dart';
import 'package:week2/widgets/member_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B0B1F),

      appBar: AppBar(
        backgroundColor: const Color(0xff0B0B1F),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Team Profile App",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Image.asset("assets/images/logo.png"),

            const Text(
              "Team Profile App",
              style: TextStyle(color: Colors.blue, letterSpacing: 2),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: const [
                  MemberCard(
                    name: "Mariam",
                    role: "Senior Flutter Developer",
                    skills: ["Flutter", "Dart", "UI Design", "Firebase"],
                  ),

                  SizedBox(height: 15),

                  MemberCard(
                    name: "Sarah",
                    role: "Product Designer",
                    skills: ["Figma", "Prototyping", "UX Research"],
                  ),

                  SizedBox(height: 15),

                  MemberCard(
                    name: "Ahmed",
                    role: "Backend Architect",
                    skills: ["Node.js", "PostgreSQL", "AWS", "Microservices"],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
