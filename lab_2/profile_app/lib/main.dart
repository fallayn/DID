import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE8A598)),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color _bg = Color(0xFF1C1C1E);
  static const Color _accent = Color(0xFFE8A598);
  static const Color _accentLight = Color(0xFFF2C4B8);
  static const Color _accentBg = Color(0xFFF5D5CC);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0xFFAAAAAA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.arrow_back_ios, color: _accent, size: 20),
                  ),
                  const Text(
                    'My Profile',
                    style: TextStyle(
                      color: _accent,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.edit_outlined, color: _accent, size: 20),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Avatar
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: _accent, width: 2.5),
                        color: Colors.grey[800],
                      ),
                      child: ClipOval(
                        child: Image.network(
                          'https://i.pravatar.cc/200?img=47',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.person,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Name
                    const Text(
                      'Madison Smith',
                      style: TextStyle(
                        color: _textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // ID
                    const Text(
                      'ID: 200319924',
                      style: TextStyle(
                        color: _textSecondary,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Shortcut tabs
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        decoration: BoxDecoration(
                          color: _accentBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildShortcut(Icons.person_outline, 'Profile'),
                            _buildShortcutDivider(),
                            _buildShortcut(Icons.favorite_border, 'Wishlist'),
                            _buildShortcutDivider(),
                            _buildShortcut(Icons.shopping_bag_outlined, 'My Orders'),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Menu items
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          _buildMenuItem(Icons.lock_outline, 'Privacy Policy'),
                          _buildMenuItem(Icons.credit_card_outlined, 'Payment Methods'),
                          _buildMenuItem(Icons.notifications_none_outlined, 'Notification'),
                          _buildMenuItem(Icons.settings_outlined, 'Settings'),
                          _buildMenuItem(Icons.help_outline, 'Help'),
                          _buildMenuItem(Icons.logout, 'Logout'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildShortcut(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF8B4A3C), size: 26),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF8B4A3C),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildShortcutDivider() {
    return Container(
      width: 1,
      height: 36,
      color: const Color(0xFFE8A598).withOpacity(0.5),
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF2C4B8).withOpacity(0.25),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFFE8A598), size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFFEEEEEE),
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildBottomNav() {
    const Color navActive = Color(0xFFE8A598);
    const Color navInactive = Color(0xFF666666);

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF252527),
        border: Border(top: BorderSide(color: Color(0xFF333333), width: 0.5)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_outlined, navInactive),
          _buildNavItem(Icons.grid_view_outlined, navInactive),
          _buildNavItem(Icons.shopping_cart_outlined, navInactive),
          _buildNavItem(Icons.favorite_border, navInactive),
          _buildNavItem(Icons.person_outline, navActive, active: true),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, Color color, {bool active = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 24),
        if (active)
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: Color(0xFFE8A598),
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}