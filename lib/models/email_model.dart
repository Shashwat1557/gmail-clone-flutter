import 'package:flutter/material.dart';

class EmailModel {
  final String id;
  final String senderName;
  final String senderEmail;
  final String senderInitial;
  final Color avatarColor;
  final String subject;
  final String preview;
  final String time;
  final bool isUnread;
  final bool isStarred;
  final int? threadCount;
  final List<AttachmentChip> attachments;
  final bool? hasAvatar; // whether to show image avatar
  final String? avatarImagePath;

  const EmailModel({
    required this.id,
    required this.senderName,
    required this.senderEmail,
    required this.senderInitial,
    required this.avatarColor,
    required this.subject,
    required this.preview,
    required this.time,
    this.isUnread = false,
    this.isStarred = false,
    this.threadCount,
    this.attachments = const [],
    this.hasAvatar = false,
    this.avatarImagePath,
  });
}

class AttachmentChip {
  final String name;
  final String type; // 'pdf', 'doc', etc.

  const AttachmentChip({required this.name, required this.type});
}
