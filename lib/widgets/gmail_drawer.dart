import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GmailDrawer extends StatelessWidget {
  final VoidCallback onClose;

  const GmailDrawer({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.82,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1D1F2A),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 4),
            _buildDrawerItem(Icons.circle, 'Active', null, iconColor: const Color(0xFF81C995), trailingIcon: Icons.arrow_drop_down, iconSize: 12, iconPadding: 4),
            _buildDrawerItem(Icons.edit_outlined, 'Add a status', null),
            const Divider(color: Color(0xFF353642), thickness: 1, height: 16),
            _buildDrawerItem(Icons.all_inbox_rounded, 'All inboxes', null),
            const Divider(color: Color(0xFF353642), thickness: 1, height: 16),
            _buildInboxRow(),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 16, bottom: 8),
              child: Text(
                'All labels',
                style: GoogleFonts.roboto(
                  color: const Color(0xFF9E9E9E),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDrawerItem(Icons.star_border_rounded, 'Starred', '4'),
                    _buildDrawerItem(Icons.access_time_rounded, 'Snoozed', null),
                    _buildDrawerItem(Icons.label_important_outline_rounded, 'Important', '99+'),
                    _buildDrawerItem(Icons.send_outlined, 'Sent', null),
                    _buildDrawerItem(Icons.schedule_send_outlined, 'Scheduled', null),
                    _buildDrawerItem(Icons.outbox_rounded, 'Outbox', null),
                    _buildDrawerItem(Icons.drafts_outlined, 'Drafts', '6'),
                    _buildDrawerItem(Icons.mail_outline_rounded, 'All mail', '99+'),
                    _buildDrawerItem(Icons.report_gmailerrorred_rounded, 'Spam', null),
                    _buildDrawerItem(Icons.delete_outline_rounded, 'Bin', '2'),
                    _buildDrawerItem(Icons.mark_email_read_outlined, 'Manage subscriptions', 'New', isBadge: true),
                    _buildDrawerItem(Icons.add, 'Create label', 'New', isBadge: true),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, top: 16, bottom: 8),
                      child: Text(
                        'Google apps',
                        style: GoogleFonts.roboto(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    _buildDrawerItem(Icons.calendar_today_rounded, 'Calendar', null),
                    _buildDrawerItem(Icons.account_circle_outlined, 'Contacts', null),
                    const Divider(color: Color(0xFF353642), thickness: 1, height: 24),
                    _buildDrawerItem(Icons.settings_outlined, 'Settings', null),
                    _buildDrawerItem(Icons.help_outline_rounded, 'Help and feedback', null),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 12),
      child: Text(
        'Gmail',
        style: GoogleFonts.roboto(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildInboxRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF3A3B55),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.inbox_rounded, color: Color(0xFFDDE1FF), size: 22),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  'Inbox',
                  style: GoogleFonts.roboto(
                    color: const Color(0xFFDDE1FF),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '99+',
                style: GoogleFonts.roboto(
                  color: const Color(0xFFDDE1FF),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon, 
    String label, 
    String? badgeText, {
    bool isBadge = false, 
    Color? iconColor, 
    IconData? trailingIcon,
    double iconSize = 22,
    double iconPadding = 0,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: iconPadding),
                  child: Icon(icon, color: iconColor ?? Colors.white70, size: iconSize),
                ),
                SizedBox(width: 18 + (22 - iconSize) - (iconPadding * 2)),
                Expanded(
                  child: Text(
                    label,
                    style: GoogleFonts.roboto(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (badgeText != null && !isBadge)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      badgeText,
                      style: GoogleFonts.roboto(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ),
                if (badgeText != null && isBadge)
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8AB4F8).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badgeText,
                      style: GoogleFonts.roboto(
                        color: const Color(0xFF8AB4F8),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (trailingIcon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Icon(trailingIcon, color: Colors.white70, size: 20),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
