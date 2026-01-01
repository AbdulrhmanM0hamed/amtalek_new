// import 'package:flutter/material.dart';
// import '../../errors/api_exception.dart';
// import '../../../generated/app_localizations.dart';

// class ErrorMessageTranslator {
//   /// ترجمة رسالة الخطأ من ApiException
//   static String translateErrorMessage(BuildContext context, ApiException exception) {
//     // إذا كانت الرسالة من الـ server، أعدها كما هي
//     if (!exception.isTranslationKey) {
//       return exception.message;
//     }
    
//     // إذا كانت مفتاح ترجمة، ترجمها
//     return _translateKey(context, exception.message);
//   }
  
//   /// ترجمة رسالة خطأ عامة
//   static String translateErrorMessage2(BuildContext context, dynamic error) {
//     if (error is ApiException) {
//       return translateErrorMessage(context, error);
//     }
    
//     // للأخطاء الأخرى، أعد النص كما هو
//     return error.toString();
//   }
  
//   /// ترجمة مفتاح الترجمة
//   static String _translateKey(BuildContext context, String key) {
//     final localizations = AppLocalizations.of(context);
    
//     // قائمة بجميع مفاتيح الترجمة المتاحة
//     switch (key) {
//       case 'error_no_internet_connection':
//         return localizations.error_no_internet_connection;
//       case 'error_connection_timeout':
//         return localizations.error_connection_timeout;
//       case 'error_receive_timeout':
//         return localizations.error_receive_timeout;
//       case 'error_send_timeout':
//         return localizations.error_send_timeout;
//       case 'error_server_error':
//         return localizations.error_server_error;
//       case 'error_internal_server_error':
//         return localizations.error_internal_server_error;
//       case 'error_bad_gateway':
//         return localizations.error_bad_gateway;
//       case 'error_service_unavailable':
//         return localizations.error_service_unavailable;
//       case 'error_gateway_timeout':
//         return localizations.error_gateway_timeout;
//       case 'error_bad_request':
//         return localizations.error_bad_request;
//       case 'error_unauthorized':
//         return localizations.error_unauthorized;
//       case 'error_forbidden':
//         return localizations.error_forbidden;
//       case 'error_not_found':
//         return localizations.error_not_found;
//       case 'error_method_not_allowed':
//         return localizations.error_method_not_allowed;
//       case 'error_not_acceptable':
//         return localizations.error_not_acceptable;
//       case 'error_request_timeout':
//         return localizations.error_request_timeout;
//       case 'error_conflict':
//         return localizations.error_conflict;
//       case 'error_gone':
//         return localizations.error_gone;
//       case 'error_length_required':
//         return localizations.error_length_required;
//       case 'error_precondition_failed':
//         return localizations.error_precondition_failed;
//       case 'error_payload_too_large':
//         return localizations.error_payload_too_large;
//       case 'error_uri_too_long':
//         return localizations.error_uri_too_long;
//       case 'error_unsupported_media_type':
//         return localizations.error_unsupported_media_type;
//       case 'error_range_not_satisfiable':
//         return localizations.error_range_not_satisfiable;
//       case 'error_expectation_failed':
//         return localizations.error_expectation_failed;
//       case 'error_too_many_requests':
//         return localizations.error_too_many_requests;
//       case 'error_unknown':
//         return localizations.error_unknown;
//       case 'error_cancelled':
//         return localizations.error_cancelled;
//       case 'error_other':
//         return localizations.error_other;
//       default:
//         // إذا لم يتم العثور على الترجمة، أعد المفتاح كما هو
//         return key;
//     }
//   }
// }
