
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // Email function
  Future<void> openEmail() async {
    final Uri emailUri = Uri.parse(
      'https://mail.google.com/mail/?view=cm&fs=1&to=devisahana98@gmail.com',
    );

    await launchUrl(emailUri);
  }

  // LinkedIn function
  Future<void> openLinkedIn() async {
    final Uri linkedInUri = Uri.parse(
      'https://www.linkedin.com/in/devi-sahana-m-8249ab370/',
    );

    await launchUrl(
      linkedInUri,
      webOnlyWindowName: '_self',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Baby Pink Theme
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8A6B8),
        ),
      ),

      home: Scaffold(
        backgroundColor: const Color(0xFFFCEEF3),

        body: Center(
          child: SingleChildScrollView(
          child: Card(
                elevation: 5,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(
                    color: Color(0xFFF8C8D8),
                    width: 1.5,
                  ),
                ),

            child: Padding(
              padding: const EdgeInsets.all(24),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // Profile Avatar
                                    CircleAvatar(
                    radius: 50,
                    backgroundImage: const AssetImage(
                      'assets/avatar.jpeg',
                    ),
                  ),

                  SizedBox(height: 16),

                  // Name
                  Text(
                    "Devi Sahana M",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  // Bio
                  Text(
                    "B.Tech CSE Student",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: 16),

                  // Skills Heading
                  Text(
                    "My Skills",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  // Skill Chips
                 Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        Chip(
                          label: const Text("Java"),
                          backgroundColor: const Color(0xFFFCE4EC),
                        ),
                        Chip(
                          label: const Text("HTML"),
                          backgroundColor: const Color(0xFFFCE4EC),
                        ),
                        Chip(
                          label: const Text("Python"),
                          backgroundColor: const Color(0xFFFCE4EC),
                        ),
                        Chip(
                          label: const Text("Flutter"),
                          backgroundColor: const Color(0xFFFCE4EC),
                        ),
                      ],
                    ),

                  SizedBox(height: 20),

                  // Email Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFCE4EC),
                      foregroundColor: const Color(0xFFAD526F),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    onPressed: openEmail,
                    icon: const Icon(Icons.email),
                    label: const Text("Email Me"),
                  ),

                  SizedBox(height: 10),

                  // LinkedIn Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFCE4EC),
                      foregroundColor: const Color(0xFFAD526F),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    onPressed: openLinkedIn,
                    icon: const Icon(Icons.work),
                    label: const Text("LinkedIn"),
                  ),

                  SizedBox(height: 20),
                  Text(
                    "© 2026 Devi Sahana | All Rights Reserved",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ),
        ),
      ),
    );
  }
}
