import 'package:flutter/material.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final String name;
  final String role;
  final List<String> skills;

  const ProfileDetailsScreen({
    super.key,
    required this.name,
    required this.role,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0B0B1F),
      appBar: AppBar(
        backgroundColor: const Color(0xff0B0B1F),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile Details",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xff3211D4),
                      width: 3,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    child: Icon(Icons.person, color: Colors.grey, size: 55),
                  ),
                ),
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(role, style: const TextStyle(color: Colors.blue)),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff3211D4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Follow",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.mail_outline, color: Colors.white),
              ],
            ),
            const SizedBox(height: 30),

            /// BIO title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "BIO",
                style: TextStyle(color: Colors.blue, letterSpacing: 1),
              ),
            ),
            const SizedBox(height: 10),

            /// BIO card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xff16163A),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                "This is a sample bio for the member.",
                style: TextStyle(color: Colors.white70, height: 1.6),
              ),
            ),
            const SizedBox(height: 25),

            /// Skills title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("SKILLS", style: TextStyle(color: Colors.blue)),
            ),
            const SizedBox(height: 12),

            /// Skills
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: skills.map((skill) => SkillChip(skill)).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String text;

  const SkillChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),

      backgroundColor: const Color(0xff16163A),

      labelStyle: const TextStyle(color: Colors.blue),
    );
  }
}

class StatCard extends StatelessWidget {
  final String number;
  final String label;

  const StatCard(this.number, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xff16163A),
        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
