import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../property_details/presentation/pages/property_details_wrapper.dart';
import '../../data/models/chat_models.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool showTail;

  const ChatMessageBubble({
    super.key,
    required this.message,
    this.showTail = true,
  });

  @override
  Widget build(BuildContext context) {
    final isMe = message.isSentByMe;
    
    // Colors: sent = primary color, received = white
    final bubbleColor = isMe ? AppColors.primary : Colors.white;
    final textColor = isMe ? Colors.white : AppColors.textPrimary;
    final timeColor = isMe ? Colors.white.withOpacity(0.7) : AppColors.textLight70;
    
    return Align(
      alignment: isMe ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        margin: EdgeInsetsDirectional.only(
          start: isMe ? 60 : 12,
          end: isMe ? 12 : 60,
          top: 2,
          bottom: 2,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : (showTail ? 4 : 16)),
            bottomRight: Radius.circular(isMe ? (showTail ? 4 : 16) : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property link if exists (clickable)
            if (message.hasPropertyLink)
              _buildPropertyLink(context, isMe),
            // Message content
            Text(
              message.messageContent,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: textColor,
              ),
            ),
            const SizedBox(height: 2),
            // Time and status row
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  _formatTime(message.dateTime),
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size10,
                    color: timeColor,
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.isSeen ? Icons.done_all : Icons.done,
                    size: 16,
                    color: message.isSeen 
                        ? const Color(0xFF53BDEB) // Blue tick for seen
                        : Colors.white.withOpacity(0.7),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyLink(BuildContext context, bool isMe) {
    final linkBgColor = isMe 
        ? Colors.white.withOpacity(0.15) 
        : AppColors.primary.withOpacity(0.1);
    final linkTextColor = isMe ? Colors.white : AppColors.primary;
    
    return GestureDetector(
      onTap: () => _navigateToProperty(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: linkBgColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.home_outlined,
              size: 14,
              color: linkTextColor,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                message.propertySlug!,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size11,
                  color: linkTextColor,
                ).copyWith(
                  decoration: TextDecoration.underline,
                  decorationColor: linkTextColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.open_in_new,
              size: 12,
              color: linkTextColor,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToProperty(BuildContext context) {
    if (message.propertyId == null) return;
    
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: PropertyDetailsWrapper(propertyId: message.propertyId!),
        context: context,
      ),
    );
  }

  String _formatTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    return DateFormat('h:mm a', 'ar').format(dateTime);
  }
}

/// Date separator widget
class ChatDateSeparator extends StatelessWidget {
  final DateTime date;

  const ChatDateSeparator({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          _formatDate(date),
          style: getMediumStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size11,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return 'اليوم';
    } else if (messageDate == yesterday) {
      return 'أمس';
    } else {
      return DateFormat('dd/MM/yyyy').format(date);
    }
  }
}
