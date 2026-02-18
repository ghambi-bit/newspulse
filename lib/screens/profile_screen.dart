import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;
  const ProfileScreen({Key? key, required this.onThemeChanged, required Null Function(dynamic interests) onInterestsChanged}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 12),
        const Center(child: Text('User Profile', style: TextStyle(fontSize: 18))),
        const Divider(),
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: _isDark,
          onChanged: (value) {
            setState(() => _isDark = value);
            widget.onThemeChanged(value);
          },
        ),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('About'),
          subtitle: Text('NewsPulse brings you the latest global stories.'),
        ),
      ],
    );
  }
}
