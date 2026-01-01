import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/chat_models.dart';

class ChatContactCard extends StatelessWidget {
  final ChatContact contact;
  final VoidCallback onTap;

  const ChatContactCard({
    super.key,
    required this.contact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              color: Colors.grey[200]!,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            // Avatar
            _buildAvatar(),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and time row
                  Row(
                    children: [
                      Expanded(
                        child: _buildName(),
                      ),
                      if (contact.isGuest)
                        _buildGuestBadge(loc),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Last message
                  _buildLastMessage(loc),
                ],
              ),
            ),
            // Unread badge
            if (contact.unreadCount > 0)
              _buildUnreadBadge(),
            // Lock icon for locked chats
            if (contact.isLocked)
              _buildLockIcon(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (contact.isLocked) {
      // Blurred avatar for locked contacts
      return Stack(
        children: [
          ClipOval(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[300],
                ),
                child: contact.userImage != null
                    ? CachedNetworkImage(
                        imageUrl: contact.userImage!,
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => _defaultAvatar(),
                      )
                    : _defaultAvatar(),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.3),
              ),
              child: const Icon(
                Icons.lock,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: contact.userImage != null && contact.userImage!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: contact.userImage!,
                fit: BoxFit.cover,
                placeholder: (_, __) => _defaultAvatar(),
                errorWidget: (_, __, ___) => _defaultAvatar(),
              )
            : _defaultAvatar(),
      ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      color: AppColors.primary.withValues(alpha: 0.1),
      child: Icon(
        contact.isGuest ? Icons.person_outline : Icons.person,
        color: AppColors.primary,
        size: 28,
      ),
    );
  }

  Widget _buildName() {
    if (contact.isLocked) {
      return Text(
        '••••••••••',
        style: getBoldStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size16,
          color: Colors.grey[400]!,
        ),
      );
    }

    return Text(
      contact.userName,
      style: getBoldStyle(
        fontFamily: FontConstant.cairo,
        fontSize: FontSize.size16,
        color: AppColors.textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildGuestBadge(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        loc.guest,
        style: getMediumStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size10,
          color: Colors.orange[700]!,
        ),
      ),
    );
  }

  Widget _buildLastMessage(AppLocalizations loc) {
    if (contact.isLocked) {
      return Row(
        children: [
          Icon(Icons.lock_outline, size: 14, color: Colors.grey[400]),
          const SizedBox(width: 4),
          Text(
            loc.chat_locked_message,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size13,
              color: Colors.grey[400]!,
            ),
          ),
        ],
      );
    }

    // Show message content if available
    if (contact.messageContent != null && contact.messageContent!.isNotEmpty) {
      return Text(
        contact.messageContent!,
        style: getRegularStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size13,
          color: contact.unreadCount > 0 
              ? AppColors.textPrimary 
              : AppColors.textSecondary,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
    
    // Show property inquiry if property slug exists
    if (contact.propertySlug != null && contact.propertySlug!.isNotEmpty) {
      return Row(
        children: [
          Icon(Icons.home_outlined, size: 14, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              loc.chat_property_inquiry,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size13,
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }
    
    // If there are unread messages, show "new messages" instead of "no messages"
    if (contact.unreadCount > 0) {
      return Text(
        loc.chat_new_messages,
        style: getMediumStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size13,
          color: AppColors.primary,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
    
    // Empty state - don't show anything
    return const SizedBox.shrink();
  }

  Widget _buildUnreadBadge() {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        contact.unreadCount > 99 ? '99+' : '${contact.unreadCount}',
        style: getBoldStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size11,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildLockIcon() {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.lock,
        size: 18,
        color: Colors.amber[700],
      ),
    );
  }
}
