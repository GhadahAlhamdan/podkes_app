import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:podkes_app/screens/page_view_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  XFile? _profileImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _confirmLogout() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF252836),
        title: Text(
          'Logout',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              'No',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              'Yes',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (result == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PageViewScreen()),
      );
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = XFile(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Profile", style: textTheme.titleMedium),
        backgroundColor: const Color(0xFF1F1D2B),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                color: Color(0xFF252836),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: _profileImage != null
                    ? Image.file(File(_profileImage!.path), fit: BoxFit.cover)
                    : Image.asset("assets/image 1.png", fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: _pickImage,
              child: Text("Change Profile", style: textTheme.titleMedium),
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF252836),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  buildListTile(
                    "assets/Group 112.png",
                    "Change Theme",
                    textTheme,
                    onTap: _pickImage,
                  ),
                  buildListTile("assets/Group 113.png", "Privacy", textTheme),
                  buildListTile("assets/Group 112-2.png", "About", textTheme),
                  buildListTile(
                    "assets/Group 113-2.png",
                    "Logout",
                    textTheme,
                    onTap: _confirmLogout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFF1F1D2B),
    );
  }

  Widget buildListTile(
    String imagePath,
    String title,
    TextTheme textTheme, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(imagePath, width: 40, height: 40, fit: BoxFit.cover),
      ),
      title: Text(title, style: textTheme.titleMedium),
      contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
      onTap: onTap ?? () => print("$title tapped"),
    );
  }
}
