import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'create_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import 'article_detail_screen.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0; // 0 = My Home, 1 = New Articles
  bool _isMenuOpen = false;
  bool _isCategoriesMenuOpen = false;
  String _selectedMenuOption = 'Shared Posts';
  String _selectedCategory = 'Biology';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(context),
                // Navigation Tabs
                _buildNavigationTabs(),
                // Feed Content
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _buildSavedPostsSection();
                      }
                      return _ArticleCard(index: index);
                    },
                  ),
                ),
              ],
            ),
          ),
          // Categories Menu Overlay (Left Side)
          if (_isCategoriesMenuOpen) _buildCategoriesMenuOverlay(),
          // Bottom Menu Overlay
          if (_isMenuOpen) _buildBottomMenuOverlay(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
          // Hamburger menu
          IconButton(
            icon: Icon(Icons.menu, color: Colors.grey[800]),
            onPressed: () {
              setState(() {
                _isCategoriesMenuOpen = !_isCategoriesMenuOpen;
              });
            },
          ),
          const SizedBox(width: 8),
          // Search bar
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, size: 20, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Search',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Vertical ellipsis menu
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.grey[800]),
            onPressed: () {
              setState(() {
                _isMenuOpen = !_isMenuOpen;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationTabs() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              text: 'My Home',
              isSelected: _selectedTab == 0,
              onTap: () {
                setState(() {
                  _selectedTab = 0;
                });
              },
            ),
          ),
          Expanded(
            child: _TabButton(
              text: 'New Articles',
              isSelected: _selectedTab == 1,
              onTap: () {
                setState(() {
                  _selectedTab = 1;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedPostsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(Icons.arrow_drop_down, color: Colors.grey[700], size: 24),
              const SizedBox(width: 8),
              Text(
                'Saved Posts',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: Icon(Icons.menu, color: Colors.grey[700], size: 20),
                onPressed: () {
                  // TODO: Implement saved posts menu
                },
              ),
            ],
          ),
        ),
        _ArticleCard(index: 0, showFullUrl: true),
      ],
    );
  }

  Widget _buildCategoriesMenuOverlay() {
    return Positioned(
      left: 0,
      top: 0,
      bottom: 0,
      right: 0,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isCategoriesMenuOpen = false;
          });
        },
        child: Stack(
          children: [
            // Backdrop
            Container(color: Colors.black.withOpacity(0.5)),
            // Menu Panel
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {}, // Prevent closing when tapping on menu
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.67,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(2, 0),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        // Header
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'All Categories',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Divider(),
                        // Category List
                        Expanded(
                          child: ListView(
                            padding: EdgeInsets.zero,
                            children: [
                              _CategoryMenuItem(
                                icon: Icons.rocket_launch,
                                text: 'Astronomy',
                                isSelected: _selectedCategory == 'Astronomy',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Astronomy';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.dangerous,
                                text: 'Biology',
                                isSelected: _selectedCategory == 'Biology',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Biology';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.public,
                                text: 'Geology',
                                isSelected: _selectedCategory == 'Geology',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Geology';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.camera_alt,
                                text: 'Medical',
                                isSelected: _selectedCategory == 'Medical',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Medical';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.search,
                                text: 'New Research',
                                isSelected: _selectedCategory == 'New Research',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'New Research';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.science,
                                text: 'Physics',
                                isSelected: _selectedCategory == 'Physics',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Physics';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.psychology,
                                text: 'Psychology',
                                isSelected: _selectedCategory == 'Psychology',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Psychology';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.article,
                                text: 'Science News',
                                isSelected: _selectedCategory == 'Science News',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Science News';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.settings,
                                text: 'Sci-Tech',
                                isSelected: _selectedCategory == 'Sci-Tech',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Sci-Tech';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                              _CategoryMenuItem(
                                icon: Icons.notifications_outlined,
                                text: 'Others',
                                isSelected: _selectedCategory == 'Others',
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = 'Others';
                                    _isCategoriesMenuOpen = false;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomMenuOverlay() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 60, // Above bottom navigation
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isMenuOpen = false;
          });
        },
        child: Container(
          color: Colors.black.withOpacity(0.3),
          child: GestureDetector(
            onTap: () {}, // Prevent closing when tapping on menu
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  _MenuOption(
                    icon: Icons.menu,
                    text: 'Scrapbook',
                    isSelected: _selectedMenuOption == 'Scrapbook',
                    onTap: () {
                      setState(() {
                        _selectedMenuOption = 'Scrapbook';
                        _isMenuOpen = false;
                      });
                    },
                  ),
                  _MenuOption(
                    icon: Icons.thumb_up_outlined,
                    text: 'Liked Posts',
                    isSelected: _selectedMenuOption == 'Liked Posts',
                    onTap: () {
                      setState(() {
                        _selectedMenuOption = 'Liked Posts';
                        _isMenuOpen = false;
                      });
                    },
                  ),
                  _MenuOption(
                    icon: Icons.share_outlined,
                    text: 'Shared Posts',
                    isSelected: _selectedMenuOption == 'Shared Posts',
                    onTap: () {
                      setState(() {
                        _selectedMenuOption = 'Shared Posts';
                        _isMenuOpen = false;
                      });
                    },
                  ),
                  _MenuOption(
                    icon: Icons.bookmark_outline,
                    text: 'Saved Posts',
                    isSelected: _selectedMenuOption == 'Saved Posts',
                    onTap: () {
                      setState(() {
                        _selectedMenuOption = 'Saved Posts';
                        _isMenuOpen = false;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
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
              _BottomNavItem(icon: Icons.home, label: 'Home', isSelected: true),
              _BottomNavItem(
                icon: Icons.search,
                label: 'Search',
                isSelected: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
              ),
              _BottomNavItem(
                icon: Icons.add_circle_outline,
                label: 'New',
                isSelected: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreateScreen(),
                    ),
                  );
                },
              ),
              _BottomNavItem(
                icon: Icons.message_outlined,
                label: 'Messages',
                isSelected: false,
              ),
              _BottomNavItem(
                icon: Icons.person_outline,
                label: 'Profile',
                isSelected: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? Colors.blue[600]! : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? Colors.blue[600] : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuOption extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _MenuOption({
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        color: isSelected ? Colors.grey[100] : Colors.transparent,
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? Colors.blue[600] : Colors.grey[700],
            ),
            const SizedBox(width: 16),
            Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.blue[600] : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryMenuItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryMenuItem({
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        color: isSelected ? Colors.grey[200] : Colors.transparent,
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? Colors.blue[600] : Colors.grey[700],
            ),
            const SizedBox(width: 16),
            Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.blue[600] : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final int index;
  final bool showFullUrl;

  const _ArticleCard({required this.index, this.showFullUrl = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleDetailScreen(
              articleTitle:
                  'New age in resource consumption as electric vehicle manufacturing is set to accelerate - Miningmx',
              location: 'Oxford, United Kingdom',
              imageUrl:
                  'https://images.unsplash.com/photo-1593941707882-a5bac6861d75?w=800',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Author and timestamp with profile picture
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey[300],
                    child: ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/150?img=$index',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.person, color: Colors.grey[600]);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          'Mining Leaders',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('•', style: TextStyle(color: Colors.grey[400])),
                        const SizedBox(width: 8),
                        Text(
                          '24 Minutes ago',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.more_vert,
                      size: 20,
                      color: Colors.grey[600],
                    ),
                    onPressed: () {
                      // TODO: Implement article menu
                    },
                  ),
                ],
              ),
            ),
            // Article image
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: ClipRRect(
                child: Image.network(
                  'https://images.unsplash.com/photo-1593941707882-a5bac6861d75?w=800',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.image,
                        size: 64,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
            ),
            // Full URL (if showFullUrl is true)
            if (showFullUrl)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Text(
                  'https://www.miningmx.com/opinion/metal-heads/48458-new-age-in-resource-consumption-as-electric-vehicle-manufacturing-is-set-to-accelerate/',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.blue[700],
                    decoration: TextDecoration.underline,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            // Article content
            Padding(
              padding: EdgeInsets.fromLTRB(16, showFullUrl ? 8 : 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Headline
                  Text(
                    'New age in resource consumption as electric vehicle manufacturing is set to accelerate - Miningmx',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  // Engagement metrics
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 20,
                            color: Colors.grey[700],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '2 Likes',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      Row(
                        children: [
                          Icon(
                            Icons.comment_outlined,
                            size: 20,
                            color: Colors.grey[700],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Comment',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Icon(
                        Icons.share_outlined,
                        size: 20,
                        color: Colors.grey[700],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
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
      onTap:
          onTap ??
          () {
            // TODO: Implement navigation
          },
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
