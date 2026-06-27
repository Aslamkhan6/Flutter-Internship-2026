import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:profile_card_app/widgets/Info_row.dart';
import 'package:profile_card_app/widgets/skill_chip.dart';

class Profilecardapp extends StatelessWidget {
  const Profilecardapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        title: const Text("Profile Card App"),
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Avatar
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF22C55E)],
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(
                      "lib/assets/images/aslamimg.png",
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// Name
                const Text(
                  "Aslam Khan",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Flutter Intern Developer",
                  style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
                ),

                const SizedBox(height: 20),
                const Divider(),

                const SizedBox(height: 15),

                BuildInfoRow(
                  icon: Icons.email,
                  text: "akkkhan7862345@gmail.com",
                  onTap: () {
                    Clipboard.setData(
                      const ClipboardData(text: "akkkhan7862345@gmail.com"),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Email copied")),
                    );
                  },
                ),
                const SizedBox(height: 10),

                BuildInfoRow(
                  icon: Icons.call,
                  text: "+92 313 562350",
                  onTap: () {
                    Clipboard.setData(
                      const ClipboardData(text: "+92 313 562350"),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Phone copied")),
                    );
                  },
                ),
                const SizedBox(height: 10),

                BuildInfoRow(
                  icon: Icons.location_on,
                  text: "Pakistan",
                  onTap: () {
                    Clipboard.setData(const ClipboardData(text: "Pakistan"));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Location copied")),
                    );
                  },
                ),

                const SizedBox(height: 20),
                const Divider(),

                const SizedBox(height: 15),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "About",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "I am a passionate Flutter developer focused on building clean, scalable mobile applications with modern UI and smooth UX.",
                  style: TextStyle(color: Color(0xFF6B7280), height: 1.4),
                  textAlign: TextAlign.justify,
                ),

                const SizedBox(height: 20),
                const Divider(),

                const SizedBox(height: 15),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Skills",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    SkillChip(label: "Flutter"),
                    SkillChip(label: "Dart"),
                    SkillChip(label: "Firebase"),
                    SkillChip(label: "UI/UX"),
                    SkillChip(label: "Problem Solving"),
                  ],
                ),

                const SizedBox(height: 25),

                /// Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text("Edit Profile"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
