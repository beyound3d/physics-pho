import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<String, bool> _expandedSections = {
    'Experience': true,
    'Education': true,
    'Skills': true,
    'Accomplishments': true,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Profile Header
            _buildProfileHeader(),
            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Experience Section
                    _buildExpandableSection(
                      'Experience',
                      _buildExperienceItems(),
                    ),
                    // Education Section
                    _buildExpandableSection(
                      'Education',
                      _buildEducationItems(),
                    ),
                    // Skills Section
                    _buildExpandableSection(
                      'Skills',
                      _buildSkillsItems(),
                    ),
                    // Accomplishments Section
                    _buildExpandableSection(
                      'Accomplishments',
                      _buildAccomplishmentsItems(),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey[300],
            child: const Icon(Icons.person, size: 50, color: Colors.grey),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aman Singh Thakur',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'MachPrinciple',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.grey),
            onPressed: () {
              // TODO: Implement edit profile
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection(String title, Widget content) {
    final isExpanded = _expandedSections[title] ?? false;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _expandedSections[title] = !isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) content,
        ],
      ),
    );
  }

  Widget _buildExperienceItems() {
    return Column(
      children: List.generate(3, (index) {
        return _ExperienceItem(
          title: 'Subhead of Artificial Intelligence Team',
          organization: 'Indian Institute of Technology',
          dateRange: 'Dec 14, 2005 - Aug 15, 2007',
          description: 'Subhead of AI team in KRAIG (Kharag Robotics and Artificial Intelligence Group)',
        );
      }),
    );
  }

  Widget _buildEducationItems() {
    return Column(
      children: [
        _EducationItem(
          title: 'SGRR',
          subtitle: 'Secondary',
          dateRange: 'Dec 14, 2005 - Aug 15, 2007',
          fieldOfStudy: 'Field of Study: Grade A',
          description: 'Just took it as nothing cricket badminton.',
        ),
        _EducationItem(
          title: 'Imperial College, London',
          subtitle: 'Research Associate',
          dateRange: 'Dec 14, 2005 - Aug 15, 2007',
          description: 'Just took it as nothing cricket badminton.',
        ),
        _EducationItem(
          title: 'SGRR',
          subtitle: 'Secondary',
          dateRange: 'Dec 14, 2005 - Aug 15, 2007',
          fieldOfStudy: 'Field of Study: Grade A',
          description: 'Just took it as nothing cricket badminton.',
        ),
      ],
    );
  }

  Widget _buildSkillsItems() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          _SkillItem('HTML'),
          _SkillItem('PHP'),
          _SkillItem('CSS'),
          _SkillItem('JAVA SCRIPT'),
        ],
      ),
    );
  }

  Widget _buildAccomplishmentsItems() {
    return Column(
      children: [
        _AccomplishmentItem(title: 'Projects'),
        _AccomplishmentItem(title: 'Honors & Awards'),
        _AccomplishmentItem(title: 'Publications'),
        _AccomplishmentItem(title: 'Publications'),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _BottomNavItem(
                icon: Icons.home,
                label: 'Home',
                isSelected: false,
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
              _BottomNavItem(
                icon: Icons.people,
                label: 'People',
                isSelected: false,
                onTap: () {},
              ),
              _BottomNavItem(
                icon: Icons.chat_bubble_outline,
                label: 'Chat',
                isSelected: false,
                onTap: () {},
              ),
              _BottomNavItem(
                icon: Icons.message_outlined,
                label: 'Messages',
                isSelected: false,
                onTap: () {},
              ),
              _BottomNavItem(
                icon: Icons.people_outline,
                label: 'Connections',
                isSelected: false,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExperienceItem extends StatelessWidget {
  final String title;
  final String organization;
  final String dateRange;
  final String description;

  const _ExperienceItem({
    required this.title,
    required this.organization,
    required this.dateRange,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[200]!, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  organization,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dateRange,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.check_circle, color: Colors.green[600], size: 24),
        ],
      ),
    );
  }
}

class _EducationItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String dateRange;
  final String? fieldOfStudy;
  final String description;

  const _EducationItem({
    required this.title,
    required this.subtitle,
    required this.dateRange,
    this.fieldOfStudy,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[200]!, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '($subtitle)',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  dateRange,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                if (fieldOfStudy != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    fieldOfStudy!,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.edit, color: Colors.grey[600], size: 20),
        ],
      ),
    );
  }
}

class _SkillItem extends StatelessWidget {
  final String skill;

  const _SkillItem(this.skill);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            skill,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.blue[700],
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.edit, size: 16, color: Colors.blue[700]),
        ],
      ),
    );
  }
}

class _AccomplishmentItem extends StatelessWidget {
  final String title;

  const _AccomplishmentItem({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[200]!, width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[600]),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
            color: isSelected ? Colors.blue[600] : Colors.grey[600],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: isSelected ? Colors.blue[600] : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

