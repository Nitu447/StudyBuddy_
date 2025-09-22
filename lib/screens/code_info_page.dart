import 'package:flutter/material.dart';

class CodeInfoPage extends StatelessWidget {
  const CodeInfoPage({super.key});
  static const routeName = '/codeinfo';

  static const String appName = 'StudyBuddy';
  static const String version = '1.0.0';
  static const String buildNumber = '100';
  static const String description =
      'A minimal learning companion with Login, Registration, Profile, '
      'Splash and Home screens, plus this Code/Version info page.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Code / Version Info'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Card(
          color: Colors.white.withOpacity(0.95),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ListTile(
                  leading: Icon(Icons.apps, color: Colors.deepPurple),
                  title: Text('App Name'),
                  subtitle: Text(appName),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.tag, color: Colors.deepPurple),
                  title: Text('Version'),
                  subtitle: Text(version),
                ),
                Divider(),
                ListTile(
                  leading: Icon(
                    Icons.confirmation_number_outlined,
                    color: Colors.deepPurple,
                  ),
                  title: Text('Build Number'),
                  subtitle: Text(buildNumber),
                ),
                Divider(),
                ListTile(
                  leading: Icon(
                    Icons.description_outlined,
                    color: Colors.deepPurple,
                  ),
                  title: Text('Description'),
                  subtitle: Text(description),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
