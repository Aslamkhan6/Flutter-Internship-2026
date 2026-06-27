import 'package:flutter/material.dart';
import 'package:profile_card_app/widgets/Info_row.dart';
import 'package:profile_card_app/widgets/skill_chip.dart';

class Profilecardapp extends StatelessWidget {
  const Profilecardapp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Card App')),

      body: Container(
        width: double.infinity,
        color: theme.colorScheme.secondary.withValues(alpha: 0.1),

        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Avatar
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: theme.colorScheme.primary),
                    ),
                    child: const CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage(
                        'lib/assets/images/aslamimg.png',
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text("Aslam Khan", style: theme.textTheme.headlineSmall),

                  const SizedBox(height: 5),

                  Text(
                    "Flutter Intern Developer",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  const SizedBox(height: 10),

                  // Info Section
                  const BuildInfoRow(
                    icon: Icons.email,
                    text: "akkkhan7862345@gmail.com",
                  ),
                  const SizedBox(height: 12),

                  const BuildInfoRow(icon: Icons.call, text: "+92 313 562350"),
                  const SizedBox(height: 12),

                  const BuildInfoRow(icon: Icons.location_on, text: "Pakistan"),

                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),

                  // About
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "About",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const BuildInfoRow(
                    text:
                        "I am a passionate Flutter developer focused on building clean, scalable mobile applications with modern UI and smooth UX.",
                  ),

                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),

                  // Skills
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Skills",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      SkillChip(label: "Flutter"),
                      SkillChip(label: "Dart"),
                      SkillChip(label: "Firebase"),
                      SkillChip(label: "UI/UX"),
                      SkillChip(label: "Problem Solving"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Button
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Edit Profile"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
