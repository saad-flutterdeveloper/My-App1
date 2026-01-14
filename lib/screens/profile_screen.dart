import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _launchPhone() async {
    final Uri url = Uri.parse('tel:+923059377778');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _launchEmail() async {
    final Uri email = Uri(
      scheme: 'mailto',
      path: 'mrzezopizzaburger@gmail.com',
      query: 'subject=Feedback for Mr. Zezo App',
    );
    if (await canLaunchUrl(email)) {
      await launchUrl(email);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: themeProvider.isDarkMode,
              onChanged: (value) => themeProvider.toggleTheme(value),
              secondary: const Icon(Icons.dark_mode),
            ),
            const SizedBox(height: 20),
            const ListTile(
              title: Text('Mr. Zezo – Pizza & Burger House'),
              subtitle: Text(
                '84-B Near Muslim Boys College,\nShah Shams Colony, Vehari Road, Multan',
              ),
              leading: Icon(Icons.location_on),
            ),
            const ListTile(
              title: Text('Open Hours'),
              subtitle: Text('4:30 PM to 2:00 AM'),
              leading: Icon(Icons.access_time),
            ),
            ListTile(
              title: const Text('Call Us'),
              subtitle: const Text('0305 9377778'),
              leading: const Icon(Icons.phone),
              onTap: _launchPhone,
            ),
            ListTile(
              title: const Text('Email'),
              subtitle: const Text('mrzezopizzaburger@gmail.com'),
              leading: const Icon(Icons.email),
              onTap: _launchEmail,
            ),
          ],
        ),
      ),
    );
  }
}
