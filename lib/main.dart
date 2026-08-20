import 'package:flutter/material.dart';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(
        primaryColor: const Color(0xFF3F51B5), 
        scaffoldBackgroundColor: const Color(0xFFF4F5FA),
        fontFamily: 'Roboto',
      ),
      home: const ProfileScreen(),
    );
  }
}


class AppColors {
  static const Color primary = Color(0xFF3F51B5); 
  static const Color accent = Color(0xFFFF7043); 
  static const Color cardBg = Colors.white;
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Color(0xFF757575);
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: const Text(
          'Student Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
        elevation: 2,
        centerTitle: true,
      ),

      // ---------------- Scrollable Body ----------------
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildPersonalInfoCard(),
            const SizedBox(height: 16),
            _buildAcademicInfoCard(),
            const SizedBox(height: 16),
            _buildActionButtons(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
      
          const CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFE0E0E0),
             
              child: Icon(Icons.person, size: 60, color: AppColors.textLight),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Alner Jr A. Crisostomo', 
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '"Aj"', 
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.school, color: Colors.white70, size: 16),
              SizedBox(width: 6),
              Text(
                'BSIT - 3IT-A',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildPersonalInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 3,
        color: AppColors.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.badge, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text(
                    'Personal Information',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, thickness: 1),

         
              _infoTile(Icons.cake, 'Age', '20 years old'),
              _infoTile(Icons.calendar_today, 'Birthday', 'October 27, 2005'),
              _infoTile(Icons.home, 'Address', 'Cabuyao, Laguna'),
              _infoTile(Icons.favorite, 'Hobby', 'Gaming & Coding'),
              _infoTile(Icons.format_quote, 'Motto', '"Code. Debug. Repeat."'),
              _infoTile(Icons.menu_book, 'Course/Program',
                  'BS Information Technology'),
              _infoTile(Icons.stairs, 'Year Level', '3rd Year'),
              _infoTile(Icons.groups, 'Section', '3IT-A'),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildAcademicInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 3,
        color: AppColors.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.emoji_events, color: AppColors.accent),
                  SizedBox(width: 8),
                  Text(
                    'Academic Information',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, thickness: 1),

              _infoTile(Icons.subject, 'Favorite Subject',
                  'Mobile Application Development'),
              _infoTile(Icons.code, 'Programming Language', 'Dart / Kotlin'),
              _infoTile(Icons.build, 'Technical Skill', 'UI/UX Design'),
              _infoTile(Icons.flag, 'Career Goal', 'Mobile App Developer'),
            ],
          ),
        ),
      ),
    );
  }


  Widget _infoTile(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.textLight,
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Contact info coming soon!')),
                );
              },
              icon: const Icon(Icons.email, color: Colors.white),
              label: const Text('Contact Me'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Thanks for viewing my profile!')),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('About App'),
            ),
          ),
        ],
      ),
    );
  }
}