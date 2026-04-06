import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/email_model.dart';

class EmailDetailScreen extends StatelessWidget {
  final EmailModel email;

  const EmailDetailScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111113),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111113),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.archive_outlined, color: Colors.white70),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.white70),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.mail_outline, color: Colors.white70),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white70),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subject
            Text(
              email.subject,
              style: GoogleFonts.roboto(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 16),
            // Sender info row
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: email.avatarColor == Colors.transparent
                        ? const Color(0xFF2C2C2E)
                        : email.avatarColor,
                  ),
                  child: Center(
                    child: Text(
                      email.senderInitial,
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        email.senderName,
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'to me',
                        style: GoogleFonts.roboto(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  email.time,
                  style: GoogleFonts.roboto(
                    color: const Color(0xFF9E9E9E),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.star_border_rounded, color: Color(0xFF8E8E8E), size: 20),
                const SizedBox(width: 8),
                const Icon(Icons.reply, color: Color(0xFF8E8E8E), size: 20),
                const SizedBox(width: 4),
                const Icon(Icons.more_vert, color: Color(0xFF8E8E8E), size: 20),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: Color(0xFF2A2A2A)),
            const SizedBox(height: 16),
            // Email body placeholder
            Text(
              'Dear Student,\n\n${email.preview}\n\nThis is a placeholder email body for the Gmail clone. The actual content would appear here with full formatting support.\n\nBest Regards,\n${email.senderName}',
              style: GoogleFonts.roboto(
                color: const Color(0xFFCCCCCC),
                fontSize: 14,
                height: 1.6,
              ),
            ),
            if (email.attachments.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Divider(color: Color(0xFF2A2A2A)),
              const SizedBox(height: 12),
              Text(
                '${email.attachments.length} Attachment${email.attachments.length > 1 ? 's' : ''}',
                style: GoogleFonts.roboto(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 8),
              ...email.attachments.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2E),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEA4335),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(
                              'PDF',
                              style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              a.name,
                              style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const Icon(Icons.download_outlined,
                              color: Colors.white54, size: 20),
                        ],
                      ),
                    ),
                  )),
            ],
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1C1C1E),
          border: Border(
            top: BorderSide(color: Color(0xFF2A2A2A), width: 0.5),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.reply_outlined, 'Reply'),
                _buildActionButton(Icons.reply_all_outlined, 'Reply all'),
                _buildActionButton(Icons.forward_outlined, 'Forward'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white70, size: 20),
      label: Text(
        label,
        style: GoogleFonts.roboto(color: Colors.white70, fontSize: 13),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
}
