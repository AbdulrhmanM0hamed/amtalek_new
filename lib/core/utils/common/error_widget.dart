// import 'package:flutter/material.dart';
// import '../theme/app_colors.dart';
// import '../constant/styles_manger.dart';
// import '../constant/font_manger.dart';
// import 'custom_button.dart';

// class CustomErrorWidget extends StatelessWidget {
//   final String? message;
//   final VoidCallback? onRetry;
//   final String? retryText;
//   final Widget? icon;

//   const CustomErrorWidget({
//     super.key,
//     this.message,
//     this.onRetry,
//     this.retryText,
//     this.icon,
//   });

//   /// Get user-friendly error message based on the technical error
//   String _getUserFriendlyMessage(BuildContext context, String? technicalMessage) {
//     final locale = Localizations.localeOf(context).languageCode;
//     final isArabic = locale == 'ar';
    
//     // If no message, return generic error
//     if (technicalMessage == null || technicalMessage.isEmpty) {
//       return isArabic ? 'حدث خطأ ما' : 'Something went wrong';
//     }
    
//     final lowerMessage = technicalMessage.toLowerCase();
    
//     // Check for common error patterns and return user-friendly messages
    
//     // Server errors (500, SQL, database errors)
//     if (lowerMessage.contains('500') || 
//         lowerMessage.contains('sql') || 
//         lowerMessage.contains('database') ||
//         lowerMessage.contains('internal server') ||
//         lowerMessage.contains('خطأ داخلي')) {
//       return isArabic 
//           ? 'عذراً، حدث خطأ في الخادم. يرجى المحاولة لاحقاً'
//           : 'Sorry, a server error occurred. Please try again later';
//     }
    
//     // No internet connection
//     if (lowerMessage.contains('no internet') || 
//         lowerMessage.contains('connection') ||
//         lowerMessage.contains('network') ||
//         lowerMessage.contains('لا يوجد اتصال')) {
//       return isArabic 
//           ? 'لا يوجد اتصال بالإنترنت. تحقق من اتصالك وحاول مرة أخرى'
//           : 'No internet connection. Check your connection and try again';
//     }
    
//     // Timeout errors
//     if (lowerMessage.contains('timeout') || lowerMessage.contains('انتهت المهلة')) {
//       return isArabic 
//           ? 'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى'
//           : 'Connection timed out. Please try again';
//     }
    
//     // Not found (404)
//     if (lowerMessage.contains('404') || lowerMessage.contains('not found')) {
//       return isArabic 
//           ? 'المحتوى المطلوب غير موجود'
//           : 'The requested content was not found';
//     }
    
//     // Unauthorized (401)
//     if (lowerMessage.contains('401') || lowerMessage.contains('unauthorized')) {
//       return isArabic 
//           ? 'يرجى تسجيل الدخول للمتابعة'
//           : 'Please login to continue';
//     }
    
//     // Forbidden (403)
//     if (lowerMessage.contains('403') || lowerMessage.contains('forbidden')) {
//       return isArabic 
//           ? 'ليس لديك صلاحية للوصول لهذا المحتوى'
//           : 'You don\'t have permission to access this content';
//     }
    
//     // Too many requests (429)
//     if (lowerMessage.contains('429') || lowerMessage.contains('too many')) {
//       return isArabic 
//           ? 'طلبات كثيرة جداً. يرجى الانتظار قليلاً'
//           : 'Too many requests. Please wait a moment';
//     }
    
//     // Service unavailable (503)
//     if (lowerMessage.contains('503') || lowerMessage.contains('unavailable')) {
//       return isArabic 
//           ? 'الخدمة غير متاحة حالياً. يرجى المحاولة لاحقاً'
//           : 'Service is currently unavailable. Please try again later';
//     }
    
//     // If message looks like a technical error (contains code, SQL, file paths, etc.)
//     if (_isTechnicalError(technicalMessage)) {
//       return isArabic 
//           ? 'حدث خطأ غير متوقع. يرجى المحاولة لاحقاً'
//           : 'An unexpected error occurred. Please try again later';
//     }
    
//     // If message is already user-friendly (short and doesn't contain technical terms)
//     if (technicalMessage.length < 100 && !_isTechnicalError(technicalMessage)) {
//       return technicalMessage;
//     }
    
//     // Default fallback
//     return isArabic ? 'حدث خطأ ما. يرجى المحاولة مرة أخرى' : 'Something went wrong. Please try again';
//   }
  
//   /// Check if the message contains technical error details
//   bool _isTechnicalError(String message) {
//     final technicalPatterns = [
//       'exception',
//       'error:',
//       'stack',
//       'trace',
//       'file:',
//       'line:',
//       '/tmp/',
//       'mysql',
//       'sqlstate',
//       'errcode',
//       'connection:',
//       'select ',
//       'insert ',
//       'update ',
//       'delete ',
//       'from ',
//       'where ',
//       'null and',
//       'is null',
//       '.php',
//       '.dart',
//       '.java',
//       'laravel',
//       'eloquent',
//       RegExp(r'\d{3,}').pattern, // Long numbers (error codes)
//     ];
    
//     final lowerMessage = message.toLowerCase();
//     return technicalPatterns.any((pattern) => lowerMessage.contains(pattern.toLowerCase()));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final userFriendlyMessage = _getUserFriendlyMessage(context, message);
//     final locale = Localizations.localeOf(context).languageCode;
//     final isArabic = locale == 'ar';
    
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             icon ??
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: AppColors.error.withValues(alpha:0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.error_outline_rounded,
//                     color: AppColors.error,
//                     size: 50,
//                   ),
//                 ),
//             const SizedBox(height: 20),
//             Text(
//               userFriendlyMessage,
//               textAlign: TextAlign.center,
//               style: getMediumStyle(
//                 fontSize: FontSize.size16,
//                 fontFamily: FontConstant.cairo,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             if (onRetry != null) ...[
//               const SizedBox(height: 24),
//               CustomButton(
//                 text: retryText ?? (isArabic ? 'إعادة المحاولة' : 'Try Again'),
//                 onPressed: onRetry!,
//                 width: 200,
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
