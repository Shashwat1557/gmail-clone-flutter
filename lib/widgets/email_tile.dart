import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/email_model.dart';

class EmailTile extends StatefulWidget {
  final EmailModel email;
  final VoidCallback onTap;
  final VoidCallback onStarToggle;

  const EmailTile({
    super.key,
    required this.email,
    required this.onTap,
    required this.onStarToggle,
  });

  @override
  State<EmailTile> createState() => _EmailTileState();
}

class _EmailTileState extends State<EmailTile> {
  bool _isStarred = false;

  @override
  void initState() {
    super.initState();
    _isStarred = widget.email.isStarred;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        splashColor: Colors.white.withOpacity(0.05),
        highlightColor: Colors.white.withOpacity(0.03),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              _buildAvatar(),
              const SizedBox(width: 12),
              // Email content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sender + date + unread dot
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  _buildSenderName(),
                                  style: GoogleFonts.roboto(
                                    color: widget.email.isUnread
                                        ? Colors.white
                                        : const Color(0xFFBBBBBB),
                                    fontSize: 14,
                                    fontWeight: widget.email.isUnread
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.email.time,
                          style: GoogleFonts.roboto(
                            color: widget.email.isUnread
                                ? const Color(0xFF4285F4)
                                : const Color(0xFF9E9E9E),
                            fontSize: 12,
                          ),
                        ),
                        if (widget.email.isUnread) ...[
                          const SizedBox(width: 4),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF4285F4),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    // Subject
                    Text(
                      widget.email.subject,
                      style: GoogleFonts.roboto(
                        color: widget.email.isUnread
                            ? Colors.white
                            : const Color(0xFFBBBBBB),
                        fontSize: 13,
                        fontWeight: widget.email.isUnread
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Preview
                    Text(
                      widget.email.preview,
                      style: GoogleFonts.roboto(
                        color: const Color(0xFF9E9E9E),
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Attachments
                    if (widget.email.attachments.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        children: widget.email.attachments
                            .map((a) => _buildAttachmentChip(a))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),
              // Star button
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isStarred = !_isStarred;
                  });
                  widget.onStarToggle();
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 2, left: 4),
                  child: Icon(
                    _isStarred ? Icons.star_rounded : Icons.star_border_rounded,
                    color: _isStarred
                        ? const Color(0xFFFBBC05)
                        : const Color(0xFF8E8E8E),
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _buildSenderName() {
    if (widget.email.threadCount != null) {
      return '${widget.email.senderName} ${widget.email.threadCount}';
    }
    return widget.email.senderName;
  }

  Widget _buildAvatar() {
    if (widget.email.hasAvatar == true) {
      // Placement Office custom image avatar
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF2C2C2E),
          border: Border.all(color: const Color(0xFF3C3C3E), width: 1),
        ),
        child: ClipOval(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Work Hard',
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 6,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Success',
                  style: GoogleFonts.roboto(
                    color: Colors.yellow,
                    fontSize: 5,
                  ),
                ),
                Text(
                  'is Yours',
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: 6,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (widget.email.senderInitial == 'N') {
      // NPTEL has a snowflake-like icon
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF2C2C2E),
          border: Border.all(color: const Color(0xFF444444), width: 1),
        ),
        child: const Center(
          child: Icon(Icons.ac_unit_rounded, color: Colors.white60, size: 22),
        ),
      );
    }

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.email.avatarColor,
      ),
      child: Center(
        child: Text(
          widget.email.senderInitial,
          style: GoogleFonts.roboto(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildAttachmentChip(AttachmentChip attachment) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFF3C3C3E), width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
            decoration: BoxDecoration(
              color: const Color(0xFFEA4335),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Text(
              'PDF',
              style: GoogleFonts.roboto(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            attachment.name,
            style: GoogleFonts.roboto(
              color: const Color(0xFF9E9E9E),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
