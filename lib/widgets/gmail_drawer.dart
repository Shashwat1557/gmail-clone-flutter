import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'account_modal.dart';

class GmailDrawer extends StatelessWidget {
  final VoidCallback onClose;

  const GmailDrawer({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.82,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1C1C1E),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 4),
            _buildStatusRow(),
            _buildAddStatusRow(),
            const Divider(color: Color(0xFF2A2A2A), thickness: 1, height: 1),
            const SizedBox(height: 8),
            _buildAllInboxesRow(),
            _buildInboxRow(),
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 16, bottom: 8),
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
                child: Column(
                  children: [
                    _buildDrawerItem(Icons.star_border_rounded, 'Starred', null),
                    _buildDrawerItem(Icons.access_time_rounded, 'Snoozed', null),
                    _buildDrawerItem(Icons.label_important_outline_rounded, 'Important', '787'),
                    _buildDrawerItem(Icons.send_rounded, 'Sent', null),
                    _buildDrawerItem(Icons.schedule_send_rounded, 'Scheduled', null),
                    _buildDrawerItem(Icons.outbox_rounded, 'Outbox', null),
                    _buildDrawerItem(Icons.drafts_outlined, 'Drafts', null),
                    _buildDrawerItem(Icons.mail_outline_rounded, 'All mail', '99+'),
                    _buildDrawerItem(Icons.report_gmailerrorred_rounded, 'Spam', null),
                    _buildDrawerItem(Icons.delete_outline_rounded, 'Bin', '2'),
                    const Divider(color: Color(0xFF2A2A2A), thickness: 1, height: 24),
                    _buildDrawerItem(Icons.manage_accounts_outlined, 'Manage subscriptions', null),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Gmail 'G' colored logo
              RichText(
                text: TextSpan(
                  style: GoogleFonts.roboto(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                  ),
                  children: const [
                    TextSpan(text: 'G', style: TextStyle(color: Color(0xFF4285F4))),
                    TextSpan(text: 'm', style: TextStyle(color: Color(0xFFEA4335))),
                    TextSpan(text: 'a', style: TextStyle(color: Color(0xFFFBBC05))),
                    TextSpan(text: 'i', style: TextStyle(color: Color(0xFF4285F4))),
                    TextSpan(text: 'l', style: TextStyle(color: Color(0xFF34A853))),
                  ],
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              showAccountModal(context);
            },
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
        ],
      ),
    );
  }

  Widget _buildStatusRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF34A853),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Active',
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.arrow_drop_down, color: Colors.white70, size: 20),
        ],
      ),
    );
  }

  Widget _buildAddStatusRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.edit_outlined, color: Colors.white70, size: 20),
          const SizedBox(width: 16),
          Text(
            'Add a status',
            style: GoogleFonts.roboto(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllInboxesRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.inbox_outlined, color: Colors.white70, size: 22),
                const SizedBox(width: 20),
                Text(
                  'All inboxes',
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInboxRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D3A),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.inbox_rounded, color: Colors.white, size: 22),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  'Inbox',
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '99+',
                style: GoogleFonts.roboto(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String label, String? badge) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(
              children: [
                Icon(icon, color: Colors.white70, size: 22),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    label,
                    style: GoogleFonts.roboto(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (badge != null)
                  Text(
                    badge,
                    style: GoogleFonts.roboto(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
