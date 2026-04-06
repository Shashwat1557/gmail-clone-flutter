import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/mock_emails.dart';
import '../models/email_model.dart';
import '../widgets/gmail_drawer.dart';
import '../widgets/email_tile.dart';
import '../widgets/account_modal.dart';
import 'email_detail_screen.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen>
    with SingleTickerProviderStateMixin {
  bool _isDrawerOpen = false;
  int _selectedNavIndex = 0;
  late AnimationController _drawerController;
  late Animation<double> _drawerAnimation;
  late Animation<double> _overlayAnimation;

  List<EmailModel> _emails = [];

  @override
  void initState() {
    super.initState();
    _emails = List.from(mockEmails);
    _drawerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _drawerAnimation = CurvedAnimation(
      parent: _drawerController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _overlayAnimation = CurvedAnimation(
      parent: _drawerController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _drawerController.dispose();
    super.dispose();
  }

  void _openDrawer() {
    setState(() => _isDrawerOpen = true);
    _drawerController.forward();
  }

  void _closeDrawer() {
    _drawerController.reverse().then((_) {
      setState(() => _isDrawerOpen = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111113),
      body: Stack(
        children: [
          // Main content
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search bar
                _buildSearchBar(),
                // Inbox label
                Padding(
                  padding:
                      const EdgeInsets.only(left: 16, top: 12, bottom: 4),
                  child: Text(
                    'Inbox',
                    style: GoogleFonts.roboto(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                // Email list
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: _emails.length,
                    itemBuilder: (context, index) {
                      final email = _emails[index];
                      return EmailTile(
                        email: email,
                        onTap: () => _openEmail(email),
                        onStarToggle: () {
                          // star toggle is handled inside the tile
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Drawer overlay + drawer
          if (_isDrawerOpen) ...[
            AnimatedBuilder(
              animation: _overlayAnimation,
              builder: (_, __) => GestureDetector(
                onTap: _closeDrawer,
                child: Container(
                  color: Colors.black.withOpacity(0.5 * _overlayAnimation.value),
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _drawerAnimation,
              builder: (_, child) {
                final dx = -1.0 + _drawerAnimation.value;
                return Transform.translate(
                  offset: Offset(
                    MediaQuery.of(context).size.width * 0.82 * (dx),
                    0,
                  ),
                  child: child,
                );
              },
              child: Align(
                alignment: Alignment.centerLeft,
                child: GmailDrawer(onClose: _closeDrawer),
              ),
            ),
          ],
          // Compose FAB
          Positioned(
            bottom: 88,
            right: 16,
            child: _buildComposeFAB(),
          ),
          // Bottom navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C2E),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Row(
          children: [
            // Hamburger
            GestureDetector(
              onTap: _openDrawer,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Icon(Icons.menu_rounded, color: Colors.white70, size: 24),
              ),
            ),
            // Search text
            Expanded(
              child: Text(
                'Search in emails',
                style: GoogleFonts.roboto(
                  color: const Color(0xFF9E9E9E),
                  fontSize: 15,
                ),
              ),
            ),
            // Avatar
            GestureDetector(
              onTap: () => showAccountModal(context),
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF1A73E8),
                  ),
                  child: Center(
                    child: Text(
                      'S',
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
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

  Widget _buildComposeFAB() {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(50),
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: () {},
        splashColor: Colors.white24,
        child: Ink(
          decoration: BoxDecoration(
            color: const Color(0xFF4A6CF7),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3D5AF1).withOpacity(0.45),
                blurRadius: 16,
                spreadRadius: 0,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.edit_outlined, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Text(
                  'Compose',
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1C1C1E),
        border: Border(
          top: BorderSide(color: Color(0xFF2A2A2A), width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.mail_rounded, null, '99+'),
              _buildNavItem(1, Icons.chat_bubble_outline_rounded, null, null),
              _buildNavItem(2, Icons.videocam_outlined, null, null),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      int index, IconData icon, String? label, String? badge) {
    final isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedNavIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF2D3A5F)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected ? const Color(0xFF8AB4F8) : Colors.white54,
                    size: 26,
                  ),
                ),
                if (badge != null)
                  Positioned(
                    top: -4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEA4335),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: const Color(0xFF1C1C1E), width: 1.5),
                      ),
                      child: Text(
                        badge,
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openEmail(EmailModel email) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => EmailDetailScreen(email: email),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.05, 0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 250),
      ),
    );
  }
}
