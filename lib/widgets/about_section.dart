
// ============================================
// FILE: lib/widgets/about_section.dart
// ============================================
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AboutSection extends StatelessWidget {
  final GlobalKey aboutKey;

  const AboutSection({Key? key, required this.aboutKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Container(
      key: aboutKey,
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 20,
        vertical: 100,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildAboutContent()),
                const SizedBox(width: 80),
                Expanded(child: _buildSkillBars()),
              ],
            )
          : Column(
              children: [
                _buildAboutContent(),
                const SizedBox(height: 60),
                _buildSkillBars(),
              ],
            ),
    );
  }

  Widget _buildAboutContent() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'About Me',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: 100,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.accent],
              ),
            ),
          ),
          const SizedBox(height: 40),
        Text(
  'I\'m a passionate Flutter developer eager to create engaging and high-performance mobile applications. I have experience building projects with clean UI, proper state management, and integrating APIs, and I enjoy turning ideas into interactive apps.',
  style: TextStyle(
    fontSize: 16,
    height: 1.8,
    color: AppColors.textSecondary,
  ),
),
const SizedBox(height: 20),
Text(
  'I enjoy learning new Flutter packages and experimenting with animations, responsive layouts, and OpenStreetMap integration to build real-world apps. I focus on writing readable and maintainable code while following best practices.',
  style: TextStyle(
    fontSize: 16,
    height: 1.8,
    color: AppColors.textSecondary,
  ),
),
const SizedBox(height: 20),
Text(
  'When I\'m not coding, I like exploring tech tutorials, and working on personal projects to sharpen my skills and stay updated with the latest mobile development trends.',
  style: TextStyle(
    fontSize: 16,
    height: 1.8,
    color: AppColors.textSecondary,
  ),
),

        ],
      ),
    );
  }

  Widget _buildSkillBars() {
    final skills = [
      {'name': 'Flutter', 'level': 95},
      {'name': 'Dart', 'level': 90},
      {'name': 'Firebase', 'level': 85},
      {'name': 'UI/UX Design', 'level': 80},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: skills.map((skill) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        skill['name'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '${((skill['level'] as int) * value).toInt()}%',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: ((skill['level'] as int) / 100) * value,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.accent],
                          ),
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.5),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      }).toList(),
    );
  }
}
