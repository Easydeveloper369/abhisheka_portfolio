// ============================================
// FILE: lib/widgets/modern_drawer.dart
// ============================================
import 'package:flutter/material.dart';
import 'dart:html' as html;
import '../utils/constants.dart';

class ModernDrawer extends StatelessWidget {
  final ScrollController scrollController;
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey educationKey;
  final GlobalKey contactKey;
  final Function(GlobalKey) onScrollToSection;

  const ModernDrawer({
    Key? key,
    required this.scrollController,
    required this.aboutKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.educationKey,
    required this.contactKey,
    required this.onScrollToSection,
  }) : super(key: key);

  void _downloadResume() {
    html.AnchorElement(href: 'assets/Resume_ABHISHEK_A.pdf')
      ..setAttribute('download', 'Resume_ABHISHEK_A.pdf')
      ..click();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.cardBackground,
        child: Column(
          children: [
         
          
            const SizedBox(height: 30),
            const Text(
              'Portfolio',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            _buildDrawerItem(context, Icons.home, 'Home', () {
              Navigator.pop(context);
              scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            }),
            _buildDrawerItem(context, Icons.person, 'About', () {
              Navigator.pop(context);
              onScrollToSection(aboutKey);
            }),
            _buildDrawerItem(context, Icons.code, 'Skills', () {
              Navigator.pop(context);
              onScrollToSection(skillsKey);
            }),
            _buildDrawerItem(context, Icons.work, 'Projects', () {
              Navigator.pop(context);
              onScrollToSection(projectsKey);
            }),
            _buildDrawerItem(context, Icons.school, 'Education', () {
              Navigator.pop(context);
              onScrollToSection(educationKey);
            }),
            _buildDrawerItem(context, Icons.contact_mail, 'Contact', () {
              Navigator.pop(context);
              onScrollToSection(contactKey);
            }),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _downloadResume();
                },
                icon: const Icon(Icons.download),
                label: const Text('Download Resume'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      hoverColor: AppColors.primary.withOpacity(0.1),
    );
  }
}