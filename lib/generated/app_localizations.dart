import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @error_no_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get error_no_internet_connection;

  /// No description provided for @error_no_internet_connection_desc.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again'**
  String get error_no_internet_connection_desc;

  /// No description provided for @error_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timeout'**
  String get error_connection_timeout;

  /// No description provided for @error_connection_timeout_desc.
  ///
  /// In en, this message translates to:
  /// **'The connection took too long to establish. Please try again'**
  String get error_connection_timeout_desc;

  /// No description provided for @error_receive_timeout.
  ///
  /// In en, this message translates to:
  /// **'Receive timeout'**
  String get error_receive_timeout;

  /// No description provided for @error_receive_timeout_desc.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Please try again'**
  String get error_receive_timeout_desc;

  /// No description provided for @error_send_timeout.
  ///
  /// In en, this message translates to:
  /// **'Send timeout'**
  String get error_send_timeout;

  /// No description provided for @error_send_timeout_desc.
  ///
  /// In en, this message translates to:
  /// **'Failed to send data to the server. Please try again'**
  String get error_send_timeout_desc;

  /// No description provided for @error_server_error.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get error_server_error;

  /// No description provided for @error_server_error_desc.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server. Please try again later'**
  String get error_server_error_desc;

  /// No description provided for @error_internal_server_error.
  ///
  /// In en, this message translates to:
  /// **'Internal server error'**
  String get error_internal_server_error;

  /// No description provided for @error_internal_server_error_desc.
  ///
  /// In en, this message translates to:
  /// **'The server encountered an internal error. Please try again later'**
  String get error_internal_server_error_desc;

  /// No description provided for @error_bad_gateway.
  ///
  /// In en, this message translates to:
  /// **'Bad gateway'**
  String get error_bad_gateway;

  /// No description provided for @error_bad_gateway_desc.
  ///
  /// In en, this message translates to:
  /// **'The server received an invalid response. Please try again later'**
  String get error_bad_gateway_desc;

  /// No description provided for @error_service_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Service unavailable'**
  String get error_service_unavailable;

  /// No description provided for @error_service_unavailable_desc.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Please try again later'**
  String get error_service_unavailable_desc;

  /// No description provided for @error_gateway_timeout.
  ///
  /// In en, this message translates to:
  /// **'Gateway timeout'**
  String get error_gateway_timeout;

  /// No description provided for @error_gateway_timeout_desc.
  ///
  /// In en, this message translates to:
  /// **'The gateway timed out. Please try again later'**
  String get error_gateway_timeout_desc;

  /// No description provided for @error_bad_request.
  ///
  /// In en, this message translates to:
  /// **'Bad request'**
  String get error_bad_request;

  /// No description provided for @properties_empty_message_favourite.
  ///
  /// In en, this message translates to:
  /// **'You have not added any properties to your favorites.'**
  String get properties_empty_message_favourite;

  /// No description provided for @error_bad_request_desc.
  ///
  /// In en, this message translates to:
  /// **'The request contains invalid data. Please check your input'**
  String get error_bad_request_desc;

  /// No description provided for @error_unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get error_unauthorized;

  /// No description provided for @error_unauthorized_desc.
  ///
  /// In en, this message translates to:
  /// **'You are not authorized to access this resource. Please login again'**
  String get error_unauthorized_desc;

  /// No description provided for @error_forbidden.
  ///
  /// In en, this message translates to:
  /// **'Access denied'**
  String get error_forbidden;

  /// No description provided for @error_forbidden_desc.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to access this resource'**
  String get error_forbidden_desc;

  /// No description provided for @error_not_found.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get error_not_found;

  /// No description provided for @error_not_found_desc.
  ///
  /// In en, this message translates to:
  /// **'The requested resource was not found'**
  String get error_not_found_desc;

  /// No description provided for @error_method_not_allowed.
  ///
  /// In en, this message translates to:
  /// **'Method not allowed'**
  String get error_method_not_allowed;

  /// No description provided for @error_method_not_allowed_desc.
  ///
  /// In en, this message translates to:
  /// **'This method is not allowed for this resource'**
  String get error_method_not_allowed_desc;

  /// No description provided for @error_not_acceptable.
  ///
  /// In en, this message translates to:
  /// **'Not acceptable'**
  String get error_not_acceptable;

  /// No description provided for @error_not_acceptable_desc.
  ///
  /// In en, this message translates to:
  /// **'The request is not acceptable'**
  String get error_not_acceptable_desc;

  /// No description provided for @error_request_timeout.
  ///
  /// In en, this message translates to:
  /// **'Request timeout'**
  String get error_request_timeout;

  /// No description provided for @error_request_timeout_desc.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Please try again'**
  String get error_request_timeout_desc;

  /// No description provided for @error_conflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get error_conflict;

  /// No description provided for @error_conflict_desc.
  ///
  /// In en, this message translates to:
  /// **'There is a conflict with the current state of the resource'**
  String get error_conflict_desc;

  /// No description provided for @error_gone.
  ///
  /// In en, this message translates to:
  /// **'Resource gone'**
  String get error_gone;

  /// No description provided for @error_gone_desc.
  ///
  /// In en, this message translates to:
  /// **'The requested resource is no longer available'**
  String get error_gone_desc;

  /// No description provided for @error_length_required.
  ///
  /// In en, this message translates to:
  /// **'Length required'**
  String get error_length_required;

  /// No description provided for @error_length_required_desc.
  ///
  /// In en, this message translates to:
  /// **'The request must specify the content length'**
  String get error_length_required_desc;

  /// No description provided for @error_precondition_failed.
  ///
  /// In en, this message translates to:
  /// **'Precondition failed'**
  String get error_precondition_failed;

  /// No description provided for @error_precondition_failed_desc.
  ///
  /// In en, this message translates to:
  /// **'One or more preconditions failed'**
  String get error_precondition_failed_desc;

  /// No description provided for @error_payload_too_large.
  ///
  /// In en, this message translates to:
  /// **'Payload too large'**
  String get error_payload_too_large;

  /// No description provided for @error_payload_too_large_desc.
  ///
  /// In en, this message translates to:
  /// **'The request payload is too large'**
  String get error_payload_too_large_desc;

  /// No description provided for @error_uri_too_long.
  ///
  /// In en, this message translates to:
  /// **'URI too long'**
  String get error_uri_too_long;

  /// No description provided for @error_uri_too_long_desc.
  ///
  /// In en, this message translates to:
  /// **'The request URI is too long'**
  String get error_uri_too_long_desc;

  /// No description provided for @lead_send_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while sending the contact request'**
  String get lead_send_error;

  /// No description provided for @lead_info_collected.
  ///
  /// In en, this message translates to:
  /// **'Lead information collected successfully'**
  String get lead_info_collected;

  /// No description provided for @lead_offline_mode.
  ///
  /// In en, this message translates to:
  /// **'Contact information saved offline'**
  String get lead_offline_mode;

  /// No description provided for @error_unsupported_media_type.
  ///
  /// In en, this message translates to:
  /// **'Unsupported media type'**
  String get error_unsupported_media_type;

  /// No description provided for @error_unsupported_media_type_desc.
  ///
  /// In en, this message translates to:
  /// **'The media type is not supported'**
  String get error_unsupported_media_type_desc;

  /// No description provided for @error_range_not_satisfiable.
  ///
  /// In en, this message translates to:
  /// **'Range not satisfiable'**
  String get error_range_not_satisfiable;

  /// No description provided for @error_range_not_satisfiable_desc.
  ///
  /// In en, this message translates to:
  /// **'The requested range cannot be satisfied'**
  String get error_range_not_satisfiable_desc;

  /// No description provided for @error_expectation_failed.
  ///
  /// In en, this message translates to:
  /// **'Expectation failed'**
  String get error_expectation_failed;

  /// No description provided for @error_expectation_failed_desc.
  ///
  /// In en, this message translates to:
  /// **'The expectation given in the request header field could not be met'**
  String get error_expectation_failed_desc;

  /// No description provided for @error_too_many_requests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests'**
  String get error_too_many_requests;

  /// No description provided for @error_too_many_requests_desc.
  ///
  /// In en, this message translates to:
  /// **'You have sent too many requests. Please try again later'**
  String get error_too_many_requests_desc;

  /// No description provided for @error_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get error_unknown;

  /// No description provided for @error_unknown_desc.
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred. Please try again'**
  String get error_unknown_desc;

  /// No description provided for @error_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get error_cancelled;

  /// No description provided for @error_cancelled_desc.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled'**
  String get error_cancelled_desc;

  /// No description provided for @error_other.
  ///
  /// In en, this message translates to:
  /// **'Error occurred'**
  String get error_other;

  /// No description provided for @error_other_desc.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again'**
  String get error_other_desc;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @contact_support.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contact_support;

  /// No description provided for @go_back.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get go_back;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @check_connection.
  ///
  /// In en, this message translates to:
  /// **'Check Connection'**
  String get check_connection;

  /// No description provided for @propertySpecs.
  ///
  /// In en, this message translates to:
  /// **'Property Specifications'**
  String get propertySpecs;

  /// No description provided for @bedrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get bedrooms;

  /// No description provided for @bathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get bathrooms;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor;

  /// No description provided for @furnished.
  ///
  /// In en, this message translates to:
  /// **'Furnished'**
  String get furnished;

  /// No description provided for @propertyType.
  ///
  /// In en, this message translates to:
  /// **'Property Type'**
  String get propertyType;

  /// No description provided for @finishingLevel.
  ///
  /// In en, this message translates to:
  /// **'Finishing Level'**
  String get finishingLevel;

  /// No description provided for @finishingType.
  ///
  /// In en, this message translates to:
  /// **'Finishing Type'**
  String get finishingType;

  /// No description provided for @featuresAndServices.
  ///
  /// In en, this message translates to:
  /// **'Features & Services'**
  String get featuresAndServices;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @contactAgency.
  ///
  /// In en, this message translates to:
  /// **'Contact Agency'**
  String get contactAgency;

  /// No description provided for @submitOffer.
  ///
  /// In en, this message translates to:
  /// **'Submit Offer'**
  String get submitOffer;

  /// No description provided for @sendMessageTab.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessageTab;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @submitOfferNow.
  ///
  /// In en, this message translates to:
  /// **'Submit Your Offer Now'**
  String get submitOfferNow;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterPhoneNumber;

  /// No description provided for @pleaseEnterPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter phone number'**
  String get pleaseEnterPhone;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterEmail;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter email address'**
  String get pleaseEnterEmail;

  /// No description provided for @property.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get property;

  /// No description provided for @project_properties.
  ///
  /// In en, this message translates to:
  /// **'Project Properties'**
  String get project_properties;

  /// No description provided for @favourite_companies.
  ///
  /// In en, this message translates to:
  /// **'Favourite Companies'**
  String get favourite_companies;

  /// No description provided for @favourite_properties.
  ///
  /// In en, this message translates to:
  /// **'Favourite Properties'**
  String get favourite_properties;

  /// No description provided for @offerAmount.
  ///
  /// In en, this message translates to:
  /// **'Offer Amount'**
  String get offerAmount;

  /// No description provided for @enterOfferAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter your offer amount'**
  String get enterOfferAmount;

  /// No description provided for @pleaseEnterOffer.
  ///
  /// In en, this message translates to:
  /// **'Please enter offer amount'**
  String get pleaseEnterOffer;

  /// No description provided for @sendOffer.
  ///
  /// In en, this message translates to:
  /// **'Send Offer'**
  String get sendOffer;

  /// No description provided for @offerSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Offer sent successfully'**
  String get offerSentSuccessfully;

  /// No description provided for @sendYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Your Message'**
  String get sendYourMessage;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterName;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @writeMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get writeMessageHere;

  /// No description provided for @pleaseWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'Please write a message'**
  String get pleaseWriteMessage;

  /// No description provided for @sendMessageButton.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessageButton;

  /// No description provided for @messageSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Message sent successfully'**
  String get messageSentSuccessfully;

  /// No description provided for @rateThisProperty.
  ///
  /// In en, this message translates to:
  /// **'Rate This Property'**
  String get rateThisProperty;

  /// No description provided for @chooseRating.
  ///
  /// In en, this message translates to:
  /// **'Choose Rating'**
  String get chooseRating;

  /// No description provided for @outOf5.
  ///
  /// In en, this message translates to:
  /// **'out of 5'**
  String get outOf5;

  /// No description provided for @yourComment.
  ///
  /// In en, this message translates to:
  /// **'Your Comment'**
  String get yourComment;

  /// No description provided for @writeCommentHere.
  ///
  /// In en, this message translates to:
  /// **'Write your comment here...'**
  String get writeCommentHere;

  /// No description provided for @pleaseWriteComment.
  ///
  /// In en, this message translates to:
  /// **'Please write a comment'**
  String get pleaseWriteComment;

  /// No description provided for @sendRating.
  ///
  /// In en, this message translates to:
  /// **'Send Rating'**
  String get sendRating;

  /// No description provided for @ratingSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Rating sent successfully'**
  String get ratingSentSuccessfully;

  /// No description provided for @pleaseChooseRating.
  ///
  /// In en, this message translates to:
  /// **'Please choose a rating'**
  String get pleaseChooseRating;

  /// No description provided for @forSale.
  ///
  /// In en, this message translates to:
  /// **'For Sale'**
  String get forSale;

  /// No description provided for @forRent.
  ///
  /// In en, this message translates to:
  /// **'For Rent'**
  String get forRent;

  /// No description provided for @similarProperties.
  ///
  /// In en, this message translates to:
  /// **'Similar Properties'**
  String get similarProperties;

  /// No description provided for @propertyDescription.
  ///
  /// In en, this message translates to:
  /// **'Property Description'**
  String get propertyDescription;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @contactOwner.
  ///
  /// In en, this message translates to:
  /// **'Contact Broker'**
  String get contactOwner;

  /// No description provided for @locationNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Location not available'**
  String get locationNotAvailable;

  /// No description provided for @openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get openInMaps;

  /// No description provided for @autocad.
  ///
  /// In en, this message translates to:
  /// **'AutoCAD'**
  String get autocad;

  /// No description provided for @autocadNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'AutoCAD images not available'**
  String get autocadNotAvailable;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @videoNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Video not available'**
  String get videoNotAvailable;

  /// No description provided for @cannotOpenVideo.
  ///
  /// In en, this message translates to:
  /// **'Cannot open video'**
  String get cannotOpenVideo;

  /// No description provided for @tapToZoom.
  ///
  /// In en, this message translates to:
  /// **'Tap to zoom'**
  String get tapToZoom;

  /// No description provided for @watchVideo.
  ///
  /// In en, this message translates to:
  /// **'Watch Video'**
  String get watchVideo;

  /// No description provided for @monthly3Months.
  ///
  /// In en, this message translates to:
  /// **'3 Months'**
  String get monthly3Months;

  /// No description provided for @monthly6Months.
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get monthly6Months;

  /// No description provided for @monthly9Months.
  ///
  /// In en, this message translates to:
  /// **'9 Months'**
  String get monthly9Months;

  /// No description provided for @monthly12Months.
  ///
  /// In en, this message translates to:
  /// **'12 Months'**
  String get monthly12Months;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @views.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get views;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator;

  /// No description provided for @virtualTour.
  ///
  /// In en, this message translates to:
  /// **'Virtual Tour'**
  String get virtualTour;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @propertyDetails.
  ///
  /// In en, this message translates to:
  /// **'Property Details'**
  String get propertyDetails;

  /// No description provided for @propertyOwner.
  ///
  /// In en, this message translates to:
  /// **'Property Owner'**
  String get propertyOwner;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @sqm.
  ///
  /// In en, this message translates to:
  /// **'sqm'**
  String get sqm;

  /// No description provided for @listingNumber.
  ///
  /// In en, this message translates to:
  /// **'Listing Number'**
  String get listingNumber;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currency;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @emailExample.
  ///
  /// In en, this message translates to:
  /// **'example@gmail.com'**
  String get emailExample;

  /// No description provided for @phoneExample.
  ///
  /// In en, this message translates to:
  /// **'01xxxxxxxxx'**
  String get phoneExample;

  /// No description provided for @nameExample.
  ///
  /// In en, this message translates to:
  /// **'Ahmed Mohamed Ali'**
  String get nameExample;

  /// No description provided for @offerAmountExample.
  ///
  /// In en, this message translates to:
  /// **'5000000'**
  String get offerAmountExample;

  /// No description provided for @messageExample.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m interested in this property...'**
  String get messageExample;

  /// No description provided for @commentExample.
  ///
  /// In en, this message translates to:
  /// **'Excellent property in a prime location...'**
  String get commentExample;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessage;

  /// No description provided for @ratingOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'out of 5'**
  String get ratingOutOfFive;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Amtalek - Real Estate'**
  String get appTitle;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search for property, location, or developer...'**
  String get search;

  /// No description provided for @featuredProperties.
  ///
  /// In en, this message translates to:
  /// **'Featured Properties'**
  String get featuredProperties;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @luxuryProjects.
  ///
  /// In en, this message translates to:
  /// **'Luxury Projects'**
  String get luxuryProjects;

  /// No description provided for @latestProperties.
  ///
  /// In en, this message translates to:
  /// **'Latest Properties'**
  String get latestProperties;

  /// No description provided for @propertiesByCity.
  ///
  /// In en, this message translates to:
  /// **'Properties by City'**
  String get propertiesByCity;

  /// No description provided for @rentProperties.
  ///
  /// In en, this message translates to:
  /// **'Rental Properties'**
  String get rentProperties;

  /// No description provided for @residentialApartments.
  ///
  /// In en, this message translates to:
  /// **'Residential Apartments'**
  String get residentialApartments;

  /// No description provided for @allProperties.
  ///
  /// In en, this message translates to:
  /// **'All Properties'**
  String get allProperties;

  /// No description provided for @commercialShops.
  ///
  /// In en, this message translates to:
  /// **'Commercial Shops'**
  String get commercialShops;

  /// No description provided for @specialChoices.
  ///
  /// In en, this message translates to:
  /// **'Special choices for you'**
  String get specialChoices;

  /// No description provided for @latestLuxuryProjects.
  ///
  /// In en, this message translates to:
  /// **'Latest luxury real estate projects'**
  String get latestLuxuryProjects;

  /// No description provided for @latestApartments.
  ///
  /// In en, this message translates to:
  /// **'Latest real estate apartments'**
  String get latestApartments;

  /// No description provided for @discoverInYourCity.
  ///
  /// In en, this message translates to:
  /// **'Discover properties in your city'**
  String get discoverInYourCity;

  /// No description provided for @bestRentalOffers.
  ///
  /// In en, this message translates to:
  /// **'Best rental offers'**
  String get bestRentalOffers;

  /// No description provided for @modernDesignVillas.
  ///
  /// In en, this message translates to:
  /// **'Modern design villas'**
  String get modernDesignVillas;

  /// No description provided for @browseAllProperties.
  ///
  /// In en, this message translates to:
  /// **'Browse all available properties'**
  String get browseAllProperties;

  /// No description provided for @exceptionalInvestments.
  ///
  /// In en, this message translates to:
  /// **'Exceptional investment opportunities'**
  String get exceptionalInvestments;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @apartments.
  ///
  /// In en, this message translates to:
  /// **'Apartments'**
  String get apartments;

  /// No description provided for @footer_amtalek2025.
  ///
  /// In en, this message translates to:
  /// **'Amtalek 2025'**
  String get footer_amtalek2025;

  /// No description provided for @footer_developed_by_eramo.
  ///
  /// In en, this message translates to:
  /// **'Developed by e-RAMO V 2.1.18'**
  String get footer_developed_by_eramo;

  /// No description provided for @villas.
  ///
  /// In en, this message translates to:
  /// **'Villas'**
  String get villas;

  /// No description provided for @lands.
  ///
  /// In en, this message translates to:
  /// **'Lands'**
  String get lands;

  /// No description provided for @shops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get shops;

  /// No description provided for @offer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get offer;

  /// No description provided for @drawer_add_property.
  ///
  /// In en, this message translates to:
  /// **'Add Your Property'**
  String get drawer_add_property;

  /// No description provided for @drawer_packages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get drawer_packages;

  /// No description provided for @drawer_jobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get drawer_jobs;

  /// No description provided for @drawer_projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get drawer_projects;

  /// No description provided for @drawer_news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get drawer_news;

  /// No description provided for @drawer_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get drawer_profile;

  /// No description provided for @drawer_favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get drawer_favorites;

  /// No description provided for @drawer_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get drawer_notifications;

  /// No description provided for @drawer_faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get drawer_faq;

  /// No description provided for @drawer_privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get drawer_privacy_policy;

  /// No description provided for @drawer_terms_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get drawer_terms_conditions;

  /// No description provided for @drawer_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get drawer_login;

  /// No description provided for @auth_subtitle_login.
  ///
  /// In en, this message translates to:
  /// **'Property in your pocket'**
  String get auth_subtitle_login;

  /// No description provided for @auth_subtitle_register.
  ///
  /// In en, this message translates to:
  /// **'Start your real estate journey with us'**
  String get auth_subtitle_register;

  /// No description provided for @auth_subtitle_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Recover your account'**
  String get auth_subtitle_forgot_password;

  /// No description provided for @auth_subtitle_otp.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get auth_subtitle_otp;

  /// No description provided for @auth_subtitle_reset_password.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get auth_subtitle_reset_password;

  /// No description provided for @login_title.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_title;

  /// No description provided for @login_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back to Amtalek'**
  String get login_subtitle;

  /// No description provided for @email_hint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email_hint;

  /// No description provided for @password_hint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_hint;

  /// No description provided for @remember_me.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get remember_me;

  /// No description provided for @forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgot_password;

  /// No description provided for @login_button.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_button;

  /// No description provided for @or_continue_with.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get or_continue_with;

  /// No description provided for @no_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get no_account;

  /// No description provided for @register_now.
  ///
  /// In en, this message translates to:
  /// **'Register now'**
  String get register_now;

  /// No description provided for @register_title.
  ///
  /// In en, this message translates to:
  /// **'Create New Account'**
  String get register_title;

  /// No description provided for @register_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account to access all features'**
  String get register_subtitle;

  /// No description provided for @account_type_step.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get account_type_step;

  /// No description provided for @personal_info_step.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get personal_info_step;

  /// No description provided for @security_step.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security_step;

  /// No description provided for @next_button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next_button;

  /// No description provided for @back_button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back_button;

  /// No description provided for @register_button.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register_button;

  /// No description provided for @account_type_individual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get account_type_individual;

  /// No description provided for @account_type_individual_desc.
  ///
  /// In en, this message translates to:
  /// **'Personal account for individuals'**
  String get account_type_individual_desc;

  /// No description provided for @account_type_company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get account_type_company;

  /// No description provided for @account_type_company_desc.
  ///
  /// In en, this message translates to:
  /// **'Account for companies and developers'**
  String get account_type_company_desc;

  /// No description provided for @company_type_title.
  ///
  /// In en, this message translates to:
  /// **'Company Type'**
  String get company_type_title;

  /// No description provided for @company_type_developer.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Developer'**
  String get company_type_developer;

  /// No description provided for @company_type_broker.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Broker'**
  String get company_type_broker;

  /// No description provided for @full_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get full_name_hint;

  /// No description provided for @email_hint_register.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email_hint_register;

  /// No description provided for @country_hint.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get country_hint;

  /// No description provided for @country_egypt.
  ///
  /// In en, this message translates to:
  /// **'Egypt'**
  String get country_egypt;

  /// No description provided for @country_saudi.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get country_saudi;

  /// No description provided for @country_uae.
  ///
  /// In en, this message translates to:
  /// **'UAE'**
  String get country_uae;

  /// No description provided for @country_kuwait.
  ///
  /// In en, this message translates to:
  /// **'Kuwait'**
  String get country_kuwait;

  /// No description provided for @country_oman.
  ///
  /// In en, this message translates to:
  /// **'Oman'**
  String get country_oman;

  /// No description provided for @phone_hint.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_hint;

  /// No description provided for @gender_label.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender_label;

  /// No description provided for @gender_male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get gender_male;

  /// No description provided for @gender_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get gender_female;

  /// No description provided for @birth_date_hint.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birth_date_hint;

  /// No description provided for @company_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get company_name_hint;

  /// No description provided for @company_logo_title.
  ///
  /// In en, this message translates to:
  /// **'Company Logo'**
  String get company_logo_title;

  /// No description provided for @company_logo_hint.
  ///
  /// In en, this message translates to:
  /// **'Tap to select logo'**
  String get company_logo_hint;

  /// No description provided for @company_logo_selected.
  ///
  /// In en, this message translates to:
  /// **'Logo selected'**
  String get company_logo_selected;

  /// No description provided for @company_logo_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Image selection will be added soon'**
  String get company_logo_placeholder;

  /// No description provided for @password_hint_register.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_hint_register;

  /// No description provided for @confirm_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirm_password_hint;

  /// No description provided for @password_requirements.
  ///
  /// In en, this message translates to:
  /// **'Password requirements:'**
  String get password_requirements;

  /// No description provided for @password_req_length.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get password_req_length;

  /// No description provided for @password_req_uppercase.
  ///
  /// In en, this message translates to:
  /// **'At least one uppercase letter'**
  String get password_req_uppercase;

  /// No description provided for @password_req_number.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get password_req_number;

  /// No description provided for @password_req_special.
  ///
  /// In en, this message translates to:
  /// **'At least one special character'**
  String get password_req_special;

  /// No description provided for @agree_to.
  ///
  /// In en, this message translates to:
  /// **'I agree to '**
  String get agree_to;

  /// No description provided for @terms_and_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get terms_and_conditions;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get and;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @already_have_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get already_have_account;

  /// No description provided for @login_link.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_link;

  /// No description provided for @error_fill_all_fields.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields'**
  String get error_fill_all_fields;

  /// No description provided for @error_select_company_type.
  ///
  /// In en, this message translates to:
  /// **'Please select company type'**
  String get error_select_company_type;

  /// No description provided for @error_select_country.
  ///
  /// In en, this message translates to:
  /// **'Please select country'**
  String get error_select_country;

  /// No description provided for @error_select_gender.
  ///
  /// In en, this message translates to:
  /// **'Please select gender'**
  String get error_select_gender;

  /// No description provided for @error_select_birth_date.
  ///
  /// In en, this message translates to:
  /// **'Please select birth date'**
  String get error_select_birth_date;

  /// No description provided for @error_enter_company_name.
  ///
  /// In en, this message translates to:
  /// **'Please enter company name'**
  String get error_enter_company_name;

  /// No description provided for @error_agree_terms.
  ///
  /// In en, this message translates to:
  /// **'You must agree to terms and conditions'**
  String get error_agree_terms;

  /// No description provided for @forgot_password_title.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgot_password_title;

  /// No description provided for @forgot_password_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to reset password'**
  String get forgot_password_subtitle;

  /// No description provided for @send_reset_link.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get send_reset_link;

  /// No description provided for @reset_link_sent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent!'**
  String get reset_link_sent;

  /// No description provided for @reset_link_sent_desc.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get reset_link_sent_desc;

  /// No description provided for @back_to_login.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get back_to_login;

  /// No description provided for @otp_title.
  ///
  /// In en, this message translates to:
  /// **'Code Verification'**
  String get otp_title;

  /// No description provided for @otp_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to'**
  String get otp_subtitle;

  /// No description provided for @enter_code.
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get enter_code;

  /// No description provided for @verify_button.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify_button;

  /// No description provided for @didnt_receive_code.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive code? '**
  String get didnt_receive_code;

  /// No description provided for @resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend_code;

  /// No description provided for @resend_in.
  ///
  /// In en, this message translates to:
  /// **'Resend in '**
  String get resend_in;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @verification_success.
  ///
  /// In en, this message translates to:
  /// **'Verified successfully!'**
  String get verification_success;

  /// No description provided for @redirecting.
  ///
  /// In en, this message translates to:
  /// **'Redirecting...'**
  String get redirecting;

  /// No description provided for @reset_password_title.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get reset_password_title;

  /// No description provided for @reset_password_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get reset_password_subtitle;

  /// No description provided for @new_password_hint.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get new_password_hint;

  /// No description provided for @confirm_new_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirm_new_password_hint;

  /// No description provided for @reset_password_button.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get reset_password_button;

  /// No description provided for @password_reset_success.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully!'**
  String get password_reset_success;

  /// No description provided for @password_reset_success_desc.
  ///
  /// In en, this message translates to:
  /// **'You can now login with your new password'**
  String get password_reset_success_desc;

  /// No description provided for @validation_enter_name.
  ///
  /// In en, this message translates to:
  /// **'Please enter name'**
  String get validation_enter_name;

  /// No description provided for @validation_enter_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter email'**
  String get validation_enter_email;

  /// No description provided for @validation_invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get validation_invalid_email;

  /// No description provided for @validation_enter_phone.
  ///
  /// In en, this message translates to:
  /// **'Please enter phone number'**
  String get validation_enter_phone;

  /// No description provided for @validation_enter_password.
  ///
  /// In en, this message translates to:
  /// **'Please enter password'**
  String get validation_enter_password;

  /// No description provided for @validation_password_length.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get validation_password_length;

  /// No description provided for @validation_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Please confirm password'**
  String get validation_confirm_password;

  /// No description provided for @validation_password_mismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validation_password_mismatch;

  /// No description provided for @otp_error_invalid_code.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 6-digit verification code'**
  String get otp_error_invalid_code;

  /// No description provided for @otp_verification_success_title.
  ///
  /// In en, this message translates to:
  /// **'Verified Successfully!'**
  String get otp_verification_success_title;

  /// No description provided for @otp_verification_success_message.
  ///
  /// In en, this message translates to:
  /// **'Your account has been activated successfully'**
  String get otp_verification_success_message;

  /// No description provided for @otp_go_to_home.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get otp_go_to_home;

  /// No description provided for @otp_go_to_login.
  ///
  /// In en, this message translates to:
  /// **'Go to Login'**
  String get otp_go_to_login;

  /// No description provided for @otp_verify_email.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get otp_verify_email;

  /// No description provided for @otp_email_verification.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get otp_email_verification;

  /// No description provided for @otp_code_sent_to.
  ///
  /// In en, this message translates to:
  /// **'Verification code sent to'**
  String get otp_code_sent_to;

  /// No description provided for @otp_resend_after.
  ///
  /// In en, this message translates to:
  /// **'Resend after'**
  String get otp_resend_after;

  /// No description provided for @otp_resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get otp_resend_code;

  /// No description provided for @otp_code_resent.
  ///
  /// In en, this message translates to:
  /// **'Code resent'**
  String get otp_code_resent;

  /// No description provided for @otp_verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get otp_verify;

  /// No description provided for @otp_second.
  ///
  /// In en, this message translates to:
  /// **'second'**
  String get otp_second;

  /// No description provided for @register_company_info.
  ///
  /// In en, this message translates to:
  /// **'Company Information'**
  String get register_company_info;

  /// No description provided for @register_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get register_city;

  /// No description provided for @register_company_name_note.
  ///
  /// In en, this message translates to:
  /// **'Company name will be used from the next step'**
  String get register_company_name_note;

  /// No description provided for @register_enter_company_name_both_langs.
  ///
  /// In en, this message translates to:
  /// **'Please enter company name in both languages'**
  String get register_enter_company_name_both_langs;

  /// No description provided for @register_individual_user.
  ///
  /// In en, this message translates to:
  /// **'Individual User'**
  String get register_individual_user;

  /// No description provided for @register_individual_user_desc.
  ///
  /// In en, this message translates to:
  /// **'For property seekers'**
  String get register_individual_user_desc;

  /// No description provided for @register_real_estate_developer.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Developer'**
  String get register_real_estate_developer;

  /// No description provided for @register_developer_desc.
  ///
  /// In en, this message translates to:
  /// **'For developers and project owners'**
  String get register_developer_desc;

  /// No description provided for @register_real_estate_broker.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Broker'**
  String get register_real_estate_broker;

  /// No description provided for @register_broker_desc.
  ///
  /// In en, this message translates to:
  /// **'For brokers and marketers'**
  String get register_broker_desc;

  /// No description provided for @register_first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get register_first_name;

  /// No description provided for @register_last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get register_last_name;

  /// No description provided for @register_company_name_english.
  ///
  /// In en, this message translates to:
  /// **'Company Name (English)'**
  String get register_company_name_english;

  /// No description provided for @register_company_name_arabic.
  ///
  /// In en, this message translates to:
  /// **'Company Name (Arabic)'**
  String get register_company_name_arabic;

  /// No description provided for @register_company_email.
  ///
  /// In en, this message translates to:
  /// **'Company Email'**
  String get register_company_email;

  /// No description provided for @register_company_phone.
  ///
  /// In en, this message translates to:
  /// **'Company Phone'**
  String get register_company_phone;

  /// No description provided for @register_company_bio_english.
  ///
  /// In en, this message translates to:
  /// **'Company Bio (English)'**
  String get register_company_bio_english;

  /// No description provided for @register_company_bio_arabic.
  ///
  /// In en, this message translates to:
  /// **'Company Bio (Arabic)'**
  String get register_company_bio_arabic;

  /// No description provided for @register_company_logo.
  ///
  /// In en, this message translates to:
  /// **'Company Logo'**
  String get register_company_logo;

  /// No description provided for @register_choose_company_logo.
  ///
  /// In en, this message translates to:
  /// **'Choose Company Logo'**
  String get register_choose_company_logo;

  /// No description provided for @register_profile_image.
  ///
  /// In en, this message translates to:
  /// **'Profile Image (Optional)'**
  String get register_profile_image;

  /// No description provided for @register_choose_profile_image.
  ///
  /// In en, this message translates to:
  /// **'Choose Profile Image'**
  String get register_choose_profile_image;

  /// No description provided for @register_image_selected.
  ///
  /// In en, this message translates to:
  /// **'Image Selected'**
  String get register_image_selected;

  /// No description provided for @register_image_picker_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while selecting the image. Make sure permissions are enabled.'**
  String get register_image_picker_error;

  /// No description provided for @register_now_button.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get register_now_button;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not logged in'**
  String get notLoggedIn;

  /// No description provided for @loginToAccessAccount.
  ///
  /// In en, this message translates to:
  /// **'Login to your account to access all features and benefits'**
  String get loginToAccessAccount;

  /// No description provided for @dontHaveAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccountQuestion;

  /// No description provided for @createNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a new account'**
  String get createNewAccount;

  /// No description provided for @profile_edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profile_edit_profile;

  /// No description provided for @profile_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profile_settings;

  /// No description provided for @profile_security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get profile_security;

  /// No description provided for @profile_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profile_logout;

  /// No description provided for @profile_my_offers.
  ///
  /// In en, this message translates to:
  /// **'My Offers'**
  String get profile_my_offers;

  /// No description provided for @profile_received_offers.
  ///
  /// In en, this message translates to:
  /// **'Received Offers'**
  String get profile_received_offers;

  /// No description provided for @profile_my_properties.
  ///
  /// In en, this message translates to:
  /// **'My Properties'**
  String get profile_my_properties;

  /// No description provided for @profile_favourite_properties.
  ///
  /// In en, this message translates to:
  /// **'Favourite Properties'**
  String get profile_favourite_properties;

  /// No description provided for @profile_favourite_projects.
  ///
  /// In en, this message translates to:
  /// **'Favourite Projects'**
  String get profile_favourite_projects;

  /// No description provided for @profile_favourite_vendors.
  ///
  /// In en, this message translates to:
  /// **'Favourite Vendors'**
  String get profile_favourite_vendors;

  /// No description provided for @profile_current_package.
  ///
  /// In en, this message translates to:
  /// **'Current Package'**
  String get profile_current_package;

  /// No description provided for @profile_personal_information.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get profile_personal_information;

  /// No description provided for @profile_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profile_phone;

  /// No description provided for @profile_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profile_email;

  /// No description provided for @profile_birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get profile_birthday;

  /// No description provided for @profile_gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profile_gender;

  /// No description provided for @profile_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get profile_city;

  /// No description provided for @profile_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get profile_country;

  /// No description provided for @profile_bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profile_bio;

  /// No description provided for @profile_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get profile_unknown;

  /// No description provided for @profile_not_specified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get profile_not_specified;

  /// No description provided for @offers_total.
  ///
  /// In en, this message translates to:
  /// **'Total Offers'**
  String get offers_total;

  /// No description provided for @offers_properties_count.
  ///
  /// In en, this message translates to:
  /// **'Properties Count'**
  String get offers_properties_count;

  /// No description provided for @offers_received_total.
  ///
  /// In en, this message translates to:
  /// **'Total Received Offers'**
  String get offers_received_total;

  /// No description provided for @offers_your_properties.
  ///
  /// In en, this message translates to:
  /// **'Your Properties'**
  String get offers_your_properties;

  /// No description provided for @offers_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No Offers'**
  String get offers_empty_title;

  /// No description provided for @offers_empty_message.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t sent any offers yet'**
  String get offers_empty_message;

  /// No description provided for @offers_received_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No Received Offers'**
  String get offers_received_empty_title;

  /// No description provided for @offers_received_empty_message.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t received any offers on your properties yet'**
  String get offers_received_empty_message;

  /// No description provided for @properties_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No Properties'**
  String get properties_empty_title;

  /// No description provided for @properties_empty_message.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any properties yet'**
  String get properties_empty_message;

  /// No description provided for @unlock_contact_details.
  ///
  /// In en, this message translates to:
  /// **'Show Contact Details'**
  String get unlock_contact_details;

  /// No description provided for @offer_value.
  ///
  /// In en, this message translates to:
  /// **'Offer Value'**
  String get offer_value;

  /// No description provided for @my_favourite_properties.
  ///
  /// In en, this message translates to:
  /// **'My Favorite Properties'**
  String get my_favourite_properties;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutConfirmationTitle;

  /// No description provided for @logoutConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmationMessage;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutButton;

  /// No description provided for @login_success_message.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get login_success_message;

  /// No description provided for @logout_success_message.
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully'**
  String get logout_success_message;

  /// No description provided for @profile_pick_from_gallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from Gallery'**
  String get profile_pick_from_gallery;

  /// No description provided for @profile_take_photo.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get profile_take_photo;

  /// No description provided for @profile_image_updated.
  ///
  /// In en, this message translates to:
  /// **'Profile image updated successfully'**
  String get profile_image_updated;

  /// No description provided for @edit_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get edit_profile_title;

  /// No description provided for @edit_profile_success.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get edit_profile_success;

  /// No description provided for @edit_profile_personal_info.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get edit_profile_personal_info;

  /// No description provided for @edit_profile_first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get edit_profile_first_name;

  /// No description provided for @edit_profile_last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get edit_profile_last_name;

  /// No description provided for @edit_profile_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get edit_profile_email;

  /// No description provided for @edit_profile_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get edit_profile_phone;

  /// No description provided for @edit_profile_bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get edit_profile_bio;

  /// No description provided for @edit_profile_change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password (Optional)'**
  String get edit_profile_change_password;

  /// No description provided for @edit_profile_old_password.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get edit_profile_old_password;

  /// No description provided for @edit_profile_new_password.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get edit_profile_new_password;

  /// No description provided for @edit_profile_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get edit_profile_confirm_password;

  /// No description provided for @edit_profile_save_button.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get edit_profile_save_button;

  /// No description provided for @location_select_location.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get location_select_location;

  /// No description provided for @location_select_your_location.
  ///
  /// In en, this message translates to:
  /// **'Select Your Location'**
  String get location_select_your_location;

  /// No description provided for @location_select_country_then_city.
  ///
  /// In en, this message translates to:
  /// **'Select country then city'**
  String get location_select_country_then_city;

  /// No description provided for @location_select_country.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get location_select_country;

  /// No description provided for @location_select_city.
  ///
  /// In en, this message translates to:
  /// **'Select City'**
  String get location_select_city;

  /// No description provided for @location_loading_cities.
  ///
  /// In en, this message translates to:
  /// **'Loading cities...'**
  String get location_loading_cities;

  /// No description provided for @location_no_cities_available.
  ///
  /// In en, this message translates to:
  /// **'No cities available'**
  String get location_no_cities_available;

  /// No description provided for @location_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get location_confirm;

  /// No description provided for @reviewsFor.
  ///
  /// In en, this message translates to:
  /// **'Reviews for'**
  String get reviewsFor;

  /// No description provided for @property_featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get property_featured;

  /// No description provided for @property_room.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get property_room;

  /// No description provided for @property_bathroom.
  ///
  /// In en, this message translates to:
  /// **'Bathroom'**
  String get property_bathroom;

  /// No description provided for @property_sqm.
  ///
  /// In en, this message translates to:
  /// **'sqm'**
  String get property_sqm;

  /// No description provided for @property_egp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get property_egp;

  /// No description provided for @property_egp_sale.
  ///
  /// In en, this message translates to:
  /// **'EGP (Sale)'**
  String get property_egp_sale;

  /// No description provided for @property_egp_rent.
  ///
  /// In en, this message translates to:
  /// **'EGP (Rent)'**
  String get property_egp_rent;

  /// No description provided for @property_egp_monthly.
  ///
  /// In en, this message translates to:
  /// **'EGP / Month'**
  String get property_egp_monthly;

  /// No description provided for @property_total_properties.
  ///
  /// In en, this message translates to:
  /// **'Total Properties'**
  String get property_total_properties;

  /// No description provided for @property_for_both.
  ///
  /// In en, this message translates to:
  /// **'Sale / Rent'**
  String get property_for_both;

  /// No description provided for @profile_broker.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Broker'**
  String get profile_broker;

  /// No description provided for @profile_developer.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Developer'**
  String get profile_developer;

  /// No description provided for @profile_company.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Company'**
  String get profile_company;

  /// No description provided for @profile_user.
  ///
  /// In en, this message translates to:
  /// **'Property Owner'**
  String get profile_user;

  /// No description provided for @profile_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get profile_total;

  /// No description provided for @profile_brokers.
  ///
  /// In en, this message translates to:
  /// **'Brokers'**
  String get profile_brokers;

  /// No description provided for @profile_developers.
  ///
  /// In en, this message translates to:
  /// **'Developers'**
  String get profile_developers;

  /// No description provided for @profile_no_favourite_vendors.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any vendors to favourites yet'**
  String get profile_no_favourite_vendors;

  /// No description provided for @profile_no_favourite_properties.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any properties to favourites yet'**
  String get profile_no_favourite_properties;

  /// No description provided for @profile_no_favourite_projects.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any projects to favourites yet'**
  String get profile_no_favourite_projects;

  /// No description provided for @profile_developer_price.
  ///
  /// In en, this message translates to:
  /// **'Developer Price'**
  String get profile_developer_price;

  /// No description provided for @profile_resale_price.
  ///
  /// In en, this message translates to:
  /// **'Resale Price'**
  String get profile_resale_price;

  /// No description provided for @profile_units.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get profile_units;

  /// No description provided for @security_title.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security_title;

  /// No description provided for @security_info_title.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get security_info_title;

  /// No description provided for @security_info_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your password to keep your account secure'**
  String get security_info_subtitle;

  /// No description provided for @security_old_password.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get security_old_password;

  /// No description provided for @security_new_password.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get security_new_password;

  /// No description provided for @security_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get security_confirm_password;

  /// No description provided for @security_change_button.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get security_change_button;

  /// No description provided for @security_success.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get security_success;

  /// No description provided for @security_error_current_password.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password'**
  String get security_error_current_password;

  /// No description provided for @security_error_new_password.
  ///
  /// In en, this message translates to:
  /// **'Please enter a new password'**
  String get security_error_new_password;

  /// No description provided for @security_error_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your new password'**
  String get security_error_confirm_password;

  /// No description provided for @security_error_password_mismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get security_error_password_mismatch;

  /// No description provided for @security_error_password_length.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get security_error_password_length;

  /// No description provided for @security_req_length.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get security_req_length;

  /// No description provided for @security_req_case.
  ///
  /// In en, this message translates to:
  /// **'Mix of uppercase and lowercase letters'**
  String get security_req_case;

  /// No description provided for @security_req_number.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get security_req_number;

  /// No description provided for @security_req_special.
  ///
  /// In en, this message translates to:
  /// **'At least one special character'**
  String get security_req_special;

  /// No description provided for @security_req_title.
  ///
  /// In en, this message translates to:
  /// **'Password Requirements'**
  String get security_req_title;

  /// No description provided for @package_my_package.
  ///
  /// In en, this message translates to:
  /// **'My Package'**
  String get package_my_package;

  /// No description provided for @package_featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get package_featured;

  /// No description provided for @package_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get package_price;

  /// No description provided for @currency_egp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currency_egp;

  /// No description provided for @package_valid_until.
  ///
  /// In en, this message translates to:
  /// **'Valid Until'**
  String get package_valid_until;

  /// No description provided for @package_status_expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get package_status_expired;

  /// No description provided for @package_status_expiring.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get package_status_expiring;

  /// No description provided for @package_status_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get package_status_active;

  /// No description provided for @package_remaining_days.
  ///
  /// In en, this message translates to:
  /// **'Remaining Days'**
  String get package_remaining_days;

  /// No description provided for @package_days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get package_days;

  /// No description provided for @package_usage_title.
  ///
  /// In en, this message translates to:
  /// **'Usage Details'**
  String get package_usage_title;

  /// No description provided for @package_usage_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your package consumption'**
  String get package_usage_subtitle;

  /// No description provided for @package_used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get package_used;

  /// No description provided for @package_remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get package_remaining;

  /// No description provided for @package_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get package_total;

  /// No description provided for @package_error_title.
  ///
  /// In en, this message translates to:
  /// **'Error Loading Package'**
  String get package_error_title;

  /// No description provided for @package_no_package_title.
  ///
  /// In en, this message translates to:
  /// **'No Active Package'**
  String get package_no_package_title;

  /// No description provided for @package_no_package_subtitle.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t subscribed to any package yet. Browse available packages and choose the best one for you.'**
  String get package_no_package_subtitle;

  /// No description provided for @package_browse_packages.
  ///
  /// In en, this message translates to:
  /// **'Browse Packages'**
  String get package_browse_packages;

  /// No description provided for @package_views.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get package_views;

  /// No description provided for @package_most_popular.
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get package_most_popular;

  /// No description provided for @package_free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get package_free;

  /// No description provided for @package_year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get package_year;

  /// No description provided for @package_month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get package_month;

  /// No description provided for @package_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get package_save;

  /// No description provided for @package_get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get package_get_started;

  /// No description provided for @package_subscribe_now.
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get package_subscribe_now;

  /// No description provided for @checkout_title.
  ///
  /// In en, this message translates to:
  /// **'Complete Subscription'**
  String get checkout_title;

  /// No description provided for @checkout_package_details.
  ///
  /// In en, this message translates to:
  /// **'Package Details'**
  String get checkout_package_details;

  /// No description provided for @checkout_billing_period.
  ///
  /// In en, this message translates to:
  /// **'Billing Period'**
  String get checkout_billing_period;

  /// No description provided for @checkout_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get checkout_monthly;

  /// No description provided for @checkout_yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get checkout_yearly;

  /// No description provided for @checkout_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get checkout_payment_method;

  /// No description provided for @checkout_visa.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get checkout_visa;

  /// No description provided for @checkout_cash.
  ///
  /// In en, this message translates to:
  /// **'Cash Payment'**
  String get checkout_cash;

  /// No description provided for @checkout_promo_code.
  ///
  /// In en, this message translates to:
  /// **'Promo Code'**
  String get checkout_promo_code;

  /// No description provided for @checkout_promo_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Enter promo code'**
  String get checkout_promo_placeholder;

  /// No description provided for @checkout_apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get checkout_apply;

  /// No description provided for @checkout_order_summary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get checkout_order_summary;

  /// No description provided for @checkout_subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get checkout_subtotal;

  /// No description provided for @checkout_discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get checkout_discount;

  /// No description provided for @checkout_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get checkout_total;

  /// No description provided for @checkout_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm Subscription'**
  String get checkout_confirm;

  /// No description provided for @checkout_free_package.
  ///
  /// In en, this message translates to:
  /// **'Free Package'**
  String get checkout_free_package;

  /// No description provided for @checkout_success_title.
  ///
  /// In en, this message translates to:
  /// **'Subscription Successful!'**
  String get checkout_success_title;

  /// No description provided for @checkout_success_message.
  ///
  /// In en, this message translates to:
  /// **'Start adding your properties now and begin your real estate journey.'**
  String get checkout_success_message;

  /// No description provided for @checkout_go_home.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get checkout_go_home;

  /// No description provided for @checkout_view_package.
  ///
  /// In en, this message translates to:
  /// **'View My Package'**
  String get checkout_view_package;

  /// No description provided for @checkout_processing.
  ///
  /// In en, this message translates to:
  /// **'Processing your order...'**
  String get checkout_processing;

  /// No description provided for @checkout_secure_payment.
  ///
  /// In en, this message translates to:
  /// **'Secure & Encrypted Payment'**
  String get checkout_secure_payment;

  /// No description provided for @packages_title.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get packages_title;

  /// No description provided for @packages_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get packages_monthly;

  /// No description provided for @packages_yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get packages_yearly;

  /// No description provided for @packages_save_up_to.
  ///
  /// In en, this message translates to:
  /// **'Save 20%'**
  String get packages_save_up_to;

  /// No description provided for @packages_brokers.
  ///
  /// In en, this message translates to:
  /// **'Brokers'**
  String get packages_brokers;

  /// No description provided for @packages_individuals.
  ///
  /// In en, this message translates to:
  /// **'Individuals'**
  String get packages_individuals;

  /// No description provided for @packages_no_packages.
  ///
  /// In en, this message translates to:
  /// **'No packages available'**
  String get packages_no_packages;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @jobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get jobs;

  /// No description provided for @agencies.
  ///
  /// In en, this message translates to:
  /// **'Agencies'**
  String get agencies;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @property_starts_from.
  ///
  /// In en, this message translates to:
  /// **'Starts from'**
  String get property_starts_from;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @property_offers_title.
  ///
  /// In en, this message translates to:
  /// **'Featured Offers'**
  String get property_offers_title;

  /// No description provided for @property_no_offers.
  ///
  /// In en, this message translates to:
  /// **'No offers available'**
  String get property_no_offers;

  /// No description provided for @property_try_different_filter.
  ///
  /// In en, this message translates to:
  /// **'Try changing your filter or check back later'**
  String get property_try_different_filter;

  /// No description provided for @search_projects_hint.
  ///
  /// In en, this message translates to:
  /// **'Search for projects ...'**
  String get search_projects_hint;

  /// No description provided for @performance_statistics.
  ///
  /// In en, this message translates to:
  /// **'Performance Statistics'**
  String get performance_statistics;

  /// No description provided for @property_label.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get property_label;

  /// No description provided for @property_for_sale.
  ///
  /// In en, this message translates to:
  /// **'Property for Sale'**
  String get property_for_sale;

  /// No description provided for @property_for_rent.
  ///
  /// In en, this message translates to:
  /// **'Property for Rent'**
  String get property_for_rent;

  /// No description provided for @project_label.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project_label;

  /// No description provided for @for_sale_label.
  ///
  /// In en, this message translates to:
  /// **'For Sale'**
  String get for_sale_label;

  /// No description provided for @for_rent_label.
  ///
  /// In en, this message translates to:
  /// **'For Rent'**
  String get for_rent_label;

  /// No description provided for @job_label.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get job_label;

  /// No description provided for @about_agent.
  ///
  /// In en, this message translates to:
  /// **'About Company'**
  String get about_agent;

  /// No description provided for @about_developer.
  ///
  /// In en, this message translates to:
  /// **'About Developer'**
  String get about_developer;

  /// No description provided for @about_owner.
  ///
  /// In en, this message translates to:
  /// **'About Owner'**
  String get about_owner;

  /// No description provided for @no_agent_info_available.
  ///
  /// In en, this message translates to:
  /// **'No information available about the agent'**
  String get no_agent_info_available;

  /// No description provided for @verified_label.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified_label;

  /// No description provided for @developer_projects.
  ///
  /// In en, this message translates to:
  /// **'Developer Projects'**
  String get developer_projects;

  /// No description provided for @view_all.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get view_all;

  /// No description provided for @prices.
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get prices;

  /// No description provided for @initial_price.
  ///
  /// In en, this message translates to:
  /// **'Initial price'**
  String get initial_price;

  /// No description provided for @resale_price.
  ///
  /// In en, this message translates to:
  /// **'Resale Price'**
  String get resale_price;

  /// No description provided for @error_occurred.
  ///
  /// In en, this message translates to:
  /// **'An Error Occurred'**
  String get error_occurred;

  /// No description provided for @failed_load_projects.
  ///
  /// In en, this message translates to:
  /// **'Could not load projects, please try again'**
  String get failed_load_projects;

  /// No description provided for @no_projects.
  ///
  /// In en, this message translates to:
  /// **'No Projects'**
  String get no_projects;

  /// No description provided for @no_projects_available.
  ///
  /// In en, this message translates to:
  /// **'No projects currently available from this developer'**
  String get no_projects_available;

  /// No description provided for @choose_region.
  ///
  /// In en, this message translates to:
  /// **'Choose Region'**
  String get choose_region;

  /// No description provided for @all_regions.
  ///
  /// In en, this message translates to:
  /// **'All Regions'**
  String get all_regions;

  /// No description provided for @property_type.
  ///
  /// In en, this message translates to:
  /// **'Property Type'**
  String get property_type;

  /// No description provided for @all_label.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all_label;

  /// No description provided for @agent_properties.
  ///
  /// In en, this message translates to:
  /// **'Company Properties'**
  String get agent_properties;

  /// No description provided for @developer_properties.
  ///
  /// In en, this message translates to:
  /// **'Developer Properties'**
  String get developer_properties;

  /// No description provided for @owner_properties.
  ///
  /// In en, this message translates to:
  /// **'Owner Properties'**
  String get owner_properties;

  /// No description provided for @failed_load_properties.
  ///
  /// In en, this message translates to:
  /// **'Could not load properties, please try again'**
  String get failed_load_properties;

  /// No description provided for @no_properties.
  ///
  /// In en, this message translates to:
  /// **'No Properties'**
  String get no_properties;

  /// No description provided for @no_properties_available.
  ///
  /// In en, this message translates to:
  /// **'No properties currently available from this agent'**
  String get no_properties_available;

  /// No description provided for @customer_reviews.
  ///
  /// In en, this message translates to:
  /// **'Customer Reviews'**
  String get customer_reviews;

  /// No description provided for @previous_customer_ratings.
  ///
  /// In en, this message translates to:
  /// **'Previous Customer Ratings'**
  String get previous_customer_ratings;

  /// No description provided for @add_your_rating.
  ///
  /// In en, this message translates to:
  /// **'Add Your Rating'**
  String get add_your_rating;

  /// No description provided for @share_your_experience.
  ///
  /// In en, this message translates to:
  /// **'Share your experience...'**
  String get share_your_experience;

  /// No description provided for @send_rating.
  ///
  /// In en, this message translates to:
  /// **'Send Rating'**
  String get send_rating;

  /// No description provided for @rating_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Rating sent successfully'**
  String get rating_sent_successfully;

  /// No description provided for @excellent_five_stars.
  ///
  /// In en, this message translates to:
  /// **'Excellent! ⭐'**
  String get excellent_five_stars;

  /// No description provided for @excellent_thumbs_up.
  ///
  /// In en, this message translates to:
  /// **'Excellent 👍'**
  String get excellent_thumbs_up;

  /// No description provided for @good_ok_sign.
  ///
  /// In en, this message translates to:
  /// **'Good 👌'**
  String get good_ok_sign;

  /// No description provided for @acceptable_neutral.
  ///
  /// In en, this message translates to:
  /// **'Acceptable 😐'**
  String get acceptable_neutral;

  /// No description provided for @poor_thumbs_down.
  ///
  /// In en, this message translates to:
  /// **'Poor 👎'**
  String get poor_thumbs_down;

  /// No description provided for @unit_label.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit_label;

  /// No description provided for @developer_price.
  ///
  /// In en, this message translates to:
  /// **'Developer Price'**
  String get developer_price;

  /// No description provided for @resale_label.
  ///
  /// In en, this message translates to:
  /// **'Resale'**
  String get resale_label;

  /// No description provided for @price_not_specified.
  ///
  /// In en, this message translates to:
  /// **'Price not specified'**
  String get price_not_specified;

  /// No description provided for @loading_text.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading_text;

  /// No description provided for @error_text.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error_text;

  /// No description provided for @no_data_available.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get no_data_available;

  /// No description provided for @contact_developer.
  ///
  /// In en, this message translates to:
  /// **'Contact Developer'**
  String get contact_developer;

  /// No description provided for @contact_company.
  ///
  /// In en, this message translates to:
  /// **'Contact Company'**
  String get contact_company;

  /// No description provided for @featured_label.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured_label;

  /// No description provided for @no_results.
  ///
  /// In en, this message translates to:
  /// **'No Results'**
  String get no_results;

  /// No description provided for @no_companies.
  ///
  /// In en, this message translates to:
  /// **'No Companies'**
  String get no_companies;

  /// No description provided for @no_search_results.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find results for \"{keyword}\"\nTry searching with different words'**
  String no_search_results(Object keyword);

  /// No description provided for @buy_addons.
  ///
  /// In en, this message translates to:
  /// **'Buy Addons'**
  String get buy_addons;

  /// No description provided for @buy_package.
  ///
  /// In en, this message translates to:
  /// **'Buy Package'**
  String get buy_package;

  /// No description provided for @please_select_rating.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating from 1 to 5 stars'**
  String get please_select_rating;

  /// No description provided for @please_write_comment.
  ///
  /// In en, this message translates to:
  /// **'Please write a comment or review'**
  String get please_write_comment;

  /// No description provided for @login_required_title.
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get login_required_title;

  /// No description provided for @login_required_for_rating.
  ///
  /// In en, this message translates to:
  /// **'You must log in first to add a rating or review for the agent'**
  String get login_required_for_rating;

  /// No description provided for @rating_submission_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while submitting the rating'**
  String get rating_submission_error;

  /// No description provided for @no_reviews_yet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get no_reviews_yet;

  /// No description provided for @be_first_to_review.
  ///
  /// In en, this message translates to:
  /// **'Be the first to review this agent'**
  String get be_first_to_review;

  /// No description provided for @error_loading_reviews.
  ///
  /// In en, this message translates to:
  /// **'Error loading reviews'**
  String get error_loading_reviews;

  /// No description provided for @retry_button.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry_button;

  /// No description provided for @no_companies_available.
  ///
  /// In en, this message translates to:
  /// **'No companies available currently\nPlease try again later'**
  String get no_companies_available;

  /// No description provided for @clear_search.
  ///
  /// In en, this message translates to:
  /// **'Clear Search'**
  String get clear_search;

  /// No description provided for @real_estate_developer.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Developer'**
  String get real_estate_developer;

  /// No description provided for @real_estate_broker.
  ///
  /// In en, this message translates to:
  /// **'Real Estate Broker'**
  String get real_estate_broker;

  /// No description provided for @loading_more.
  ///
  /// In en, this message translates to:
  /// **'Loading more...'**
  String get loading_more;

  /// No description provided for @search_agent_developer.
  ///
  /// In en, this message translates to:
  /// **'Search for agent or developer...'**
  String get search_agent_developer;

  /// No description provided for @agents_developers.
  ///
  /// In en, this message translates to:
  /// **'Agents & Developers'**
  String get agents_developers;

  /// No description provided for @agents_label.
  ///
  /// In en, this message translates to:
  /// **'Agents'**
  String get agents_label;

  /// No description provided for @developers_label.
  ///
  /// In en, this message translates to:
  /// **'Developers'**
  String get developers_label;

  /// No description provided for @featured_agents.
  ///
  /// In en, this message translates to:
  /// **'Featured Agents'**
  String get featured_agents;

  /// No description provided for @featured_developers.
  ///
  /// In en, this message translates to:
  /// **'Featured Developers'**
  String get featured_developers;

  /// No description provided for @added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'{name} added to favorites'**
  String added_to_favorites(String name);

  /// No description provided for @removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from favorites'**
  String removed_from_favorites(String name);

  /// No description provided for @company_added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Company added to favorites'**
  String get company_added_to_favorites;

  /// No description provided for @company_removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'Company removed from favorites'**
  String get company_removed_from_favorites;

  /// No description provided for @agent_added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Agent added to favorites'**
  String get agent_added_to_favorites;

  /// No description provided for @agent_removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'Agent removed from favorites'**
  String get agent_removed_from_favorites;

  /// No description provided for @developer_added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Developer added to favorites'**
  String get developer_added_to_favorites;

  /// No description provided for @developer_removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'Developer removed from favorites'**
  String get developer_removed_from_favorites;

  /// No description provided for @favorites_update_error.
  ///
  /// In en, this message translates to:
  /// **'Error occurred while updating favorites'**
  String get favorites_update_error;

  /// No description provided for @contact_via_whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Contact via WhatsApp'**
  String get contact_via_whatsapp;

  /// No description provided for @contact_via_phone.
  ///
  /// In en, this message translates to:
  /// **'Contact via Phone'**
  String get contact_via_phone;

  /// No description provided for @contact_via_email.
  ///
  /// In en, this message translates to:
  /// **'Contact via Email'**
  String get contact_via_email;

  /// No description provided for @contact_form_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please fill the following information to contact the company'**
  String get contact_form_subtitle;

  /// No description provided for @contact_as_guest.
  ///
  /// In en, this message translates to:
  /// **'Show data without login'**
  String get contact_as_guest;

  /// No description provided for @continue_as_guest_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your details to contact the company'**
  String get continue_as_guest_subtitle;

  /// No description provided for @login_first_title.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_first_title;

  /// No description provided for @login_first_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Login to your account for a better experience'**
  String get login_first_subtitle;

  /// No description provided for @or_text.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or_text;

  /// No description provided for @choose_contact_method.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to contact'**
  String get choose_contact_method;

  /// No description provided for @or_login_first.
  ///
  /// In en, this message translates to:
  /// **'Or login first'**
  String get or_login_first;

  /// No description provided for @login_to_continue.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_to_continue;

  /// No description provided for @confirm_your_data.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your Data'**
  String get confirm_your_data;

  /// No description provided for @confirm_data_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please review your information before sending'**
  String get confirm_data_subtitle;

  /// No description provided for @your_name.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get your_name;

  /// No description provided for @your_phone.
  ///
  /// In en, this message translates to:
  /// **'Your Phone'**
  String get your_phone;

  /// No description provided for @edit_data.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit_data;

  /// No description provided for @confirm_and_send.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Send'**
  String get confirm_and_send;

  /// No description provided for @request_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Request Sent Successfully!'**
  String get request_sent_successfully;

  /// No description provided for @redirecting_now.
  ///
  /// In en, this message translates to:
  /// **'Redirecting you now...'**
  String get redirecting_now;

  /// No description provided for @full_name.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get full_name;

  /// No description provided for @country_code.
  ///
  /// In en, this message translates to:
  /// **'Country Code'**
  String get country_code;

  /// No description provided for @mobile_number.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobile_number;

  /// No description provided for @name_required.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get name_required;

  /// No description provided for @country_code_required.
  ///
  /// In en, this message translates to:
  /// **'Country code is required'**
  String get country_code_required;

  /// No description provided for @mobile_required.
  ///
  /// In en, this message translates to:
  /// **'Mobile number is required'**
  String get mobile_required;

  /// No description provided for @invalid_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number for selected country'**
  String get invalid_phone_number;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @send_contact_request.
  ///
  /// In en, this message translates to:
  /// **'Send Contact Request'**
  String get send_contact_request;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @email_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email_dialog_title;

  /// No description provided for @email_dialog_subtitle.
  ///
  /// In en, this message translates to:
  /// **'You can contact us via the following email'**
  String get email_dialog_subtitle;

  /// No description provided for @email_copied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get email_copied;

  /// No description provided for @copy_email.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy_email;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @lead_sent_success.
  ///
  /// In en, this message translates to:
  /// **'Contact request sent successfully'**
  String get lead_sent_success;

  /// No description provided for @lead_sent_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while sending the contact request'**
  String get lead_sent_error;

  /// No description provided for @lead_already_sent.
  ///
  /// In en, this message translates to:
  /// **'Already sent before'**
  String get lead_already_sent;

  /// No description provided for @contact_open_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while opening the app'**
  String get contact_open_error;

  /// No description provided for @phone_number_with_country.
  ///
  /// In en, this message translates to:
  /// **'Phone Number with Country Code'**
  String get phone_number_with_country;

  /// No description provided for @offer_type.
  ///
  /// In en, this message translates to:
  /// **'Offer Type'**
  String get offer_type;

  /// No description provided for @select_offer_type.
  ///
  /// In en, this message translates to:
  /// **'Select Offer Type'**
  String get select_offer_type;

  /// No description provided for @please_select_offer_type.
  ///
  /// In en, this message translates to:
  /// **'Please select offer type'**
  String get please_select_offer_type;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @offer_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Offer sent successfully'**
  String get offer_sent_successfully;

  /// No description provided for @please_enter_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter phone number'**
  String get please_enter_phone_number;

  /// No description provided for @property_added_to_wishlist.
  ///
  /// In en, this message translates to:
  /// **'Property added to wishlist successfully'**
  String get property_added_to_wishlist;

  /// No description provided for @property_removed_from_wishlist.
  ///
  /// In en, this message translates to:
  /// **'Property removed from wishlist'**
  String get property_removed_from_wishlist;

  /// No description provided for @project_added_to_wishlist.
  ///
  /// In en, this message translates to:
  /// **'Project added to wishlist successfully'**
  String get project_added_to_wishlist;

  /// No description provided for @project_removed_from_wishlist.
  ///
  /// In en, this message translates to:
  /// **'Project removed from wishlist'**
  String get project_removed_from_wishlist;

  /// No description provided for @offer_submit_success.
  ///
  /// In en, this message translates to:
  /// **'Your offer has been submitted successfully'**
  String get offer_submit_success;

  /// No description provided for @message_submit_success.
  ///
  /// In en, this message translates to:
  /// **'Your message has been sent successfully'**
  String get message_submit_success;

  /// No description provided for @rating_submit_success.
  ///
  /// In en, this message translates to:
  /// **'Your rating has been submitted successfully'**
  String get rating_submit_success;

  /// No description provided for @dashboard_banner_title_developer.
  ///
  /// In en, this message translates to:
  /// **'Developer Dashboard'**
  String get dashboard_banner_title_developer;

  /// No description provided for @dashboard_banner_title_broker.
  ///
  /// In en, this message translates to:
  /// **'Broker Dashboard'**
  String get dashboard_banner_title_broker;

  /// No description provided for @dashboard_banner_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your properties, projects, and track your performance from the control panel'**
  String get dashboard_banner_subtitle;

  /// No description provided for @dashboard_banner_button.
  ///
  /// In en, this message translates to:
  /// **'Go to Dashboard'**
  String get dashboard_banner_button;

  /// No description provided for @favorites_not_available_for_vendors.
  ///
  /// In en, this message translates to:
  /// **'Favorites feature is not available for developer and broker accounts'**
  String get favorites_not_available_for_vendors;

  /// No description provided for @payment_plans.
  ///
  /// In en, this message translates to:
  /// **'Payment Plans'**
  String get payment_plans;

  /// No description provided for @installment_plan_1.
  ///
  /// In en, this message translates to:
  /// **'First Installment Plan'**
  String get installment_plan_1;

  /// No description provided for @installment_plan_2.
  ///
  /// In en, this message translates to:
  /// **'Second Installment Plan'**
  String get installment_plan_2;

  /// No description provided for @installment_plan_3.
  ///
  /// In en, this message translates to:
  /// **'Third Installment Plan'**
  String get installment_plan_3;

  /// No description provided for @installment_plan_4.
  ///
  /// In en, this message translates to:
  /// **'Fourth Installment Plan'**
  String get installment_plan_4;

  /// No description provided for @installment_plan_5.
  ///
  /// In en, this message translates to:
  /// **'Fifth Installment Plan'**
  String get installment_plan_5;

  /// No description provided for @installment_plan_6.
  ///
  /// In en, this message translates to:
  /// **'Sixth Installment Plan'**
  String get installment_plan_6;

  /// No description provided for @installment_plan_7.
  ///
  /// In en, this message translates to:
  /// **'Seventh Installment Plan'**
  String get installment_plan_7;

  /// No description provided for @installment_plan_8.
  ///
  /// In en, this message translates to:
  /// **'Eighth Installment Plan'**
  String get installment_plan_8;

  /// No description provided for @installment_plan_9.
  ///
  /// In en, this message translates to:
  /// **'Ninth Installment Plan'**
  String get installment_plan_9;

  /// No description provided for @installment_plan_10.
  ///
  /// In en, this message translates to:
  /// **'Tenth Installment Plan'**
  String get installment_plan_10;

  /// No description provided for @down_payment.
  ///
  /// In en, this message translates to:
  /// **'Down Payment'**
  String get down_payment;

  /// No description provided for @installment_period.
  ///
  /// In en, this message translates to:
  /// **'Installment Period'**
  String get installment_period;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @view_map.
  ///
  /// In en, this message translates to:
  /// **'View Map'**
  String get view_map;

  /// No description provided for @master_plan.
  ///
  /// In en, this message translates to:
  /// **'Master Plan'**
  String get master_plan;

  /// No description provided for @map_not_available.
  ///
  /// In en, this message translates to:
  /// **'Map not available'**
  String get map_not_available;

  /// No description provided for @cannot_open_map.
  ///
  /// In en, this message translates to:
  /// **'Cannot open map'**
  String get cannot_open_map;

  /// No description provided for @master_plan_not_available.
  ///
  /// In en, this message translates to:
  /// **'Master plan not available'**
  String get master_plan_not_available;

  /// No description provided for @image_load_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get image_load_error;

  /// No description provided for @project_status.
  ///
  /// In en, this message translates to:
  /// **'Project Status'**
  String get project_status;

  /// No description provided for @delivery_date.
  ///
  /// In en, this message translates to:
  /// **'Delivery Date'**
  String get delivery_date;

  /// No description provided for @total_units.
  ///
  /// In en, this message translates to:
  /// **'Total Units'**
  String get total_units;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @green_area.
  ///
  /// In en, this message translates to:
  /// **'Green Area'**
  String get green_area;

  /// No description provided for @available_properties.
  ///
  /// In en, this message translates to:
  /// **'Available Properties'**
  String get available_properties;

  /// No description provided for @project_details.
  ///
  /// In en, this message translates to:
  /// **'Project Details'**
  String get project_details;

  /// No description provided for @status_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get status_completed;

  /// No description provided for @status_under_construction.
  ///
  /// In en, this message translates to:
  /// **'Under Construction'**
  String get status_under_construction;

  /// No description provided for @status_upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get status_upcoming;

  /// No description provided for @amenities.
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get amenities;

  /// No description provided for @read_more.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get read_more;

  /// No description provided for @read_less.
  ///
  /// In en, this message translates to:
  /// **'Read Less'**
  String get read_less;

  /// No description provided for @confedential.
  ///
  /// In en, this message translates to:
  /// **'Confedential'**
  String get confedential;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get step;

  /// No description provided for @of_text.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get of_text;

  /// No description provided for @select_purpose.
  ///
  /// In en, this message translates to:
  /// **'Select Purpose'**
  String get select_purpose;

  /// No description provided for @select_purpose_desc.
  ///
  /// In en, this message translates to:
  /// **'Choose the purpose of adding the property'**
  String get select_purpose_desc;

  /// No description provided for @select_category.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get select_category;

  /// No description provided for @select_category_desc.
  ///
  /// In en, this message translates to:
  /// **'Choose the appropriate property category'**
  String get select_category_desc;

  /// No description provided for @select_property_type.
  ///
  /// In en, this message translates to:
  /// **'Select Property Type'**
  String get select_property_type;

  /// No description provided for @select_property_type_desc.
  ///
  /// In en, this message translates to:
  /// **'Choose the type of property you want to add'**
  String get select_property_type_desc;

  /// No description provided for @select_location.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get select_location;

  /// No description provided for @select_location_desc.
  ///
  /// In en, this message translates to:
  /// **'Specify the property location accurately'**
  String get select_location_desc;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @select_country.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get select_country;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @select_city.
  ///
  /// In en, this message translates to:
  /// **'Select City'**
  String get select_city;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @select_region.
  ///
  /// In en, this message translates to:
  /// **'Select Region'**
  String get select_region;

  /// No description provided for @sub_region.
  ///
  /// In en, this message translates to:
  /// **'Sub Region'**
  String get sub_region;

  /// No description provided for @select_sub_region.
  ///
  /// In en, this message translates to:
  /// **'Select Sub Region'**
  String get select_sub_region;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @property_details.
  ///
  /// In en, this message translates to:
  /// **'Property Details'**
  String get property_details;

  /// No description provided for @property_details_desc.
  ///
  /// In en, this message translates to:
  /// **'Enter property details in both languages'**
  String get property_details_desc;

  /// No description provided for @title_en.
  ///
  /// In en, this message translates to:
  /// **'Title (English)'**
  String get title_en;

  /// No description provided for @enter_title_en.
  ///
  /// In en, this message translates to:
  /// **'Enter title in English'**
  String get enter_title_en;

  /// No description provided for @title_ar.
  ///
  /// In en, this message translates to:
  /// **'Title (Arabic)'**
  String get title_ar;

  /// No description provided for @enter_title_ar.
  ///
  /// In en, this message translates to:
  /// **'Enter title in Arabic'**
  String get enter_title_ar;

  /// No description provided for @address_en.
  ///
  /// In en, this message translates to:
  /// **'Address (English)'**
  String get address_en;

  /// No description provided for @enter_address_en.
  ///
  /// In en, this message translates to:
  /// **'Enter address in English'**
  String get enter_address_en;

  /// No description provided for @address_ar.
  ///
  /// In en, this message translates to:
  /// **'Address (Arabic)'**
  String get address_ar;

  /// No description provided for @enter_address_ar.
  ///
  /// In en, this message translates to:
  /// **'Enter address in Arabic'**
  String get enter_address_ar;

  /// No description provided for @description_en.
  ///
  /// In en, this message translates to:
  /// **'Description (English)'**
  String get description_en;

  /// No description provided for @enter_description_en.
  ///
  /// In en, this message translates to:
  /// **'Enter property description in English'**
  String get enter_description_en;

  /// No description provided for @description_ar.
  ///
  /// In en, this message translates to:
  /// **'Description (Arabic)'**
  String get description_ar;

  /// No description provided for @enter_description_ar.
  ///
  /// In en, this message translates to:
  /// **'Enter property description in Arabic'**
  String get enter_description_ar;

  /// No description provided for @video_url.
  ///
  /// In en, this message translates to:
  /// **'Video URL'**
  String get video_url;

  /// No description provided for @enter_video_url.
  ///
  /// In en, this message translates to:
  /// **'Enter YouTube video URL'**
  String get enter_video_url;

  /// No description provided for @location_iframe.
  ///
  /// In en, this message translates to:
  /// **'Location Code'**
  String get location_iframe;

  /// No description provided for @enter_location_iframe.
  ///
  /// In en, this message translates to:
  /// **'Enter location iframe code'**
  String get enter_location_iframe;

  /// No description provided for @property_specs.
  ///
  /// In en, this message translates to:
  /// **'Property Specifications'**
  String get property_specs;

  /// No description provided for @property_specs_desc.
  ///
  /// In en, this message translates to:
  /// **'Enter detailed property specifications'**
  String get property_specs_desc;

  /// No description provided for @no_inputs_required.
  ///
  /// In en, this message translates to:
  /// **'No specifications required for this type'**
  String get no_inputs_required;

  /// No description provided for @finishing_type.
  ///
  /// In en, this message translates to:
  /// **'Finishing Type'**
  String get finishing_type;

  /// No description provided for @reception_floor_type.
  ///
  /// In en, this message translates to:
  /// **'Reception Floor Type'**
  String get reception_floor_type;

  /// No description provided for @amenities_desc.
  ///
  /// In en, this message translates to:
  /// **'Select the amenities and services available in the property'**
  String get amenities_desc;

  /// No description provided for @property_images.
  ///
  /// In en, this message translates to:
  /// **'Property Images'**
  String get property_images;

  /// No description provided for @property_images_desc.
  ///
  /// In en, this message translates to:
  /// **'Add property images to attract buyers'**
  String get property_images_desc;

  /// No description provided for @primary_image.
  ///
  /// In en, this message translates to:
  /// **'Primary Image'**
  String get primary_image;

  /// No description provided for @slider_images.
  ///
  /// In en, this message translates to:
  /// **'Additional Images'**
  String get slider_images;

  /// No description provided for @select_image_source.
  ///
  /// In en, this message translates to:
  /// **'Select Image Source'**
  String get select_image_source;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @tap_to_add_image.
  ///
  /// In en, this message translates to:
  /// **'Tap to add image'**
  String get tap_to_add_image;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricing;

  /// No description provided for @pricing_desc.
  ///
  /// In en, this message translates to:
  /// **'Set the property price and sale method'**
  String get pricing_desc;

  /// No description provided for @for_what.
  ///
  /// In en, this message translates to:
  /// **'Offer Type'**
  String get for_what;

  /// No description provided for @for_sale.
  ///
  /// In en, this message translates to:
  /// **'For Sale'**
  String get for_sale;

  /// No description provided for @for_rent.
  ///
  /// In en, this message translates to:
  /// **'For Rent'**
  String get for_rent;

  /// No description provided for @for_both.
  ///
  /// In en, this message translates to:
  /// **'Sale & Rent'**
  String get for_both;

  /// No description provided for @select_currency.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get select_currency;

  /// No description provided for @sale_price.
  ///
  /// In en, this message translates to:
  /// **'Sale Price'**
  String get sale_price;

  /// No description provided for @rent_price.
  ///
  /// In en, this message translates to:
  /// **'Rent Price'**
  String get rent_price;

  /// No description provided for @rent_duration.
  ///
  /// In en, this message translates to:
  /// **'Rent Duration'**
  String get rent_duration;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @review_property.
  ///
  /// In en, this message translates to:
  /// **'Review Property'**
  String get review_property;

  /// No description provided for @review_property_desc.
  ///
  /// In en, this message translates to:
  /// **'Review property data before submission'**
  String get review_property_desc;

  /// No description provided for @property_info.
  ///
  /// In en, this message translates to:
  /// **'Property Info'**
  String get property_info;

  /// No description provided for @purpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @finishing.
  ///
  /// In en, this message translates to:
  /// **'Finishing'**
  String get finishing;

  /// No description provided for @selected_amenities.
  ///
  /// In en, this message translates to:
  /// **'Selected Amenities'**
  String get selected_amenities;

  /// No description provided for @amenities_selected.
  ///
  /// In en, this message translates to:
  /// **'amenities selected'**
  String get amenities_selected;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @uploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get uploaded;

  /// No description provided for @not_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Not Uploaded'**
  String get not_uploaded;

  /// No description provided for @images_uploaded.
  ///
  /// In en, this message translates to:
  /// **'images uploaded'**
  String get images_uploaded;

  /// No description provided for @ready_to_submit.
  ///
  /// In en, this message translates to:
  /// **'Property is ready to submit, press Submit to continue'**
  String get ready_to_submit;

  /// No description provided for @most_searched_this_week.
  ///
  /// In en, this message translates to:
  /// **'Most searched this week'**
  String get most_searched_this_week;

  /// No description provided for @quick_search_suggestions.
  ///
  /// In en, this message translates to:
  /// **'Quick search suggestions'**
  String get quick_search_suggestions;

  /// No description provided for @trending_now.
  ///
  /// In en, this message translates to:
  /// **'Trending Now'**
  String get trending_now;

  /// No description provided for @add_property.
  ///
  /// In en, this message translates to:
  /// **'Add Property'**
  String get add_property;

  /// No description provided for @login_to_add_property.
  ///
  /// In en, this message translates to:
  /// **'Login to Add Property'**
  String get login_to_add_property;

  /// No description provided for @login_to_add_property_desc.
  ///
  /// In en, this message translates to:
  /// **'You need to login first to add your property and access all features'**
  String get login_to_add_property_desc;

  /// No description provided for @add_properties_easily.
  ///
  /// In en, this message translates to:
  /// **'Add your properties easily'**
  String get add_properties_easily;

  /// No description provided for @show_to_thousands.
  ///
  /// In en, this message translates to:
  /// **'Show your properties to thousands'**
  String get show_to_thousands;

  /// No description provided for @track_property_stats.
  ///
  /// In en, this message translates to:
  /// **'Track your property stats'**
  String get track_property_stats;

  /// No description provided for @normal_properties.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal_properties;

  /// No description provided for @featured_properties.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured_properties;

  /// No description provided for @no_active_package.
  ///
  /// In en, this message translates to:
  /// **'No active package'**
  String get no_active_package;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @fill_all_details.
  ///
  /// In en, this message translates to:
  /// **'Fill all details'**
  String get fill_all_details;

  /// No description provided for @check_title_validity.
  ///
  /// In en, this message translates to:
  /// **'Check title validity'**
  String get check_title_validity;

  /// No description provided for @check_address_validity.
  ///
  /// In en, this message translates to:
  /// **'Check address validity'**
  String get check_address_validity;

  /// No description provided for @check_description_validity.
  ///
  /// In en, this message translates to:
  /// **'Check description validity'**
  String get check_description_validity;

  /// No description provided for @select_location_error.
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get select_location_error;

  /// No description provided for @select_purpose_error.
  ///
  /// In en, this message translates to:
  /// **'Select purpose'**
  String get select_purpose_error;

  /// No description provided for @select_category_error.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get select_category_error;

  /// No description provided for @select_property_type_error.
  ///
  /// In en, this message translates to:
  /// **'Select property type'**
  String get select_property_type_error;

  /// No description provided for @select_finishing_error.
  ///
  /// In en, this message translates to:
  /// **'Select finishing'**
  String get select_finishing_error;

  /// No description provided for @select_primary_image_error.
  ///
  /// In en, this message translates to:
  /// **'Select primary image'**
  String get select_primary_image_error;

  /// No description provided for @fill_pricing_error.
  ///
  /// In en, this message translates to:
  /// **'Fill pricing'**
  String get fill_pricing_error;

  /// No description provided for @property_location.
  ///
  /// In en, this message translates to:
  /// **'Property Location'**
  String get property_location;

  /// No description provided for @select_property_location.
  ///
  /// In en, this message translates to:
  /// **'Select Property Location'**
  String get select_property_location;

  /// No description provided for @location_selected.
  ///
  /// In en, this message translates to:
  /// **'Location Selected'**
  String get location_selected;

  /// No description provided for @select_location_from_map.
  ///
  /// In en, this message translates to:
  /// **'Select property location from map'**
  String get select_location_from_map;

  /// No description provided for @tap_to_change_location.
  ///
  /// In en, this message translates to:
  /// **'Tap to change location'**
  String get tap_to_change_location;

  /// No description provided for @tap_to_open_map.
  ///
  /// In en, this message translates to:
  /// **'Tap to open map'**
  String get tap_to_open_map;

  /// No description provided for @remove_location.
  ///
  /// In en, this message translates to:
  /// **'Remove Location'**
  String get remove_location;

  /// No description provided for @selected_coordinates.
  ///
  /// In en, this message translates to:
  /// **'Selected Coordinates'**
  String get selected_coordinates;

  /// No description provided for @move_map_to_select.
  ///
  /// In en, this message translates to:
  /// **'Move the map to select location'**
  String get move_map_to_select;

  /// No description provided for @confirm_location.
  ///
  /// In en, this message translates to:
  /// **'Confirm Location'**
  String get confirm_location;

  /// No description provided for @arabic_only_error.
  ///
  /// In en, this message translates to:
  /// **'This field accepts Arabic only'**
  String get arabic_only_error;

  /// No description provided for @english_only_error.
  ///
  /// In en, this message translates to:
  /// **'This field accepts English only'**
  String get english_only_error;

  /// No description provided for @title_min_length_error.
  ///
  /// In en, this message translates to:
  /// **'Title must be at least 5 characters'**
  String get title_min_length_error;

  /// No description provided for @title_max_length_error.
  ///
  /// In en, this message translates to:
  /// **'Title must not exceed 100 characters'**
  String get title_max_length_error;

  /// No description provided for @address_min_length_error.
  ///
  /// In en, this message translates to:
  /// **'Address must be at least 5 characters'**
  String get address_min_length_error;

  /// No description provided for @address_max_length_error.
  ///
  /// In en, this message translates to:
  /// **'Address must not exceed 200 characters'**
  String get address_max_length_error;

  /// No description provided for @description_min_length_error.
  ///
  /// In en, this message translates to:
  /// **'Description must be at least 20 characters'**
  String get description_min_length_error;

  /// No description provided for @description_max_length_error.
  ///
  /// In en, this message translates to:
  /// **'Description must not exceed 2000 characters'**
  String get description_max_length_error;

  /// No description provided for @no_sub_regions_available.
  ///
  /// In en, this message translates to:
  /// **'No sub-regions available'**
  String get no_sub_regions_available;

  /// No description provided for @rent_3_months.
  ///
  /// In en, this message translates to:
  /// **'3 Months'**
  String get rent_3_months;

  /// No description provided for @rent_6_months.
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get rent_6_months;

  /// No description provided for @rent_9_months.
  ///
  /// In en, this message translates to:
  /// **'9 Months'**
  String get rent_9_months;

  /// No description provided for @remaining_count.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get remaining_count;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @success_title.
  ///
  /// In en, this message translates to:
  /// **'Success!'**
  String get success_title;

  /// No description provided for @property_review_notice.
  ///
  /// In en, this message translates to:
  /// **'Property will be reviewed by admin before publishing'**
  String get property_review_notice;

  /// No description provided for @add_another.
  ///
  /// In en, this message translates to:
  /// **'Add Another'**
  String get add_another;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @quota_exhausted_title.
  ///
  /// In en, this message translates to:
  /// **'Property Quota Exhausted'**
  String get quota_exhausted_title;

  /// No description provided for @quota_exhausted_message.
  ///
  /// In en, this message translates to:
  /// **'You have used all available properties in your current package. Upgrade your package to add more properties.'**
  String get quota_exhausted_message;

  /// No description provided for @upgrade_package.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Package'**
  String get upgrade_package;

  /// No description provided for @no_quota_available.
  ///
  /// In en, this message translates to:
  /// **'No properties available to add'**
  String get no_quota_available;

  /// No description provided for @drawer_addons.
  ///
  /// In en, this message translates to:
  /// **'Buy Addons'**
  String get drawer_addons;

  /// No description provided for @addons_header_title.
  ///
  /// In en, this message translates to:
  /// **'Boost Your Package'**
  String get addons_header_title;

  /// No description provided for @addons_header_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Add more features to your current package'**
  String get addons_header_subtitle;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'items'**
  String get items;

  /// No description provided for @per_unit.
  ///
  /// In en, this message translates to:
  /// **'unit'**
  String get per_unit;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @order_summary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get order_summary;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @payment_method.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get payment_method;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @visa.
  ///
  /// In en, this message translates to:
  /// **'Visa'**
  String get visa;

  /// No description provided for @confirm_purchase.
  ///
  /// In en, this message translates to:
  /// **'Confirm Purchase'**
  String get confirm_purchase;

  /// No description provided for @addons_purchase_success_title.
  ///
  /// In en, this message translates to:
  /// **'Purchase Successful!'**
  String get addons_purchase_success_title;

  /// No description provided for @addons_purchase_success_message.
  ///
  /// In en, this message translates to:
  /// **'Your addons have been purchased successfully. Please wait for admin review to activate them.'**
  String get addons_purchase_success_message;

  /// No description provided for @addons_review_notice.
  ///
  /// In en, this message translates to:
  /// **'Your request is under review. Addons will be activated after admin approval.'**
  String get addons_review_notice;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @search_properties_hint.
  ///
  /// In en, this message translates to:
  /// **'Search properties...'**
  String get search_properties_hint;

  /// No description provided for @no_properties_found.
  ///
  /// In en, this message translates to:
  /// **'No Properties Found'**
  String get no_properties_found;

  /// No description provided for @searchJobs.
  ///
  /// In en, this message translates to:
  /// **'Search Jobs'**
  String get searchJobs;

  /// No description provided for @searchJobsHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a job...'**
  String get searchJobsHint;

  /// No description provided for @jobDetails.
  ///
  /// In en, this message translates to:
  /// **'Job Details'**
  String get jobDetails;

  /// No description provided for @jobDescription.
  ///
  /// In en, this message translates to:
  /// **'Job Description'**
  String get jobDescription;

  /// No description provided for @jobType.
  ///
  /// In en, this message translates to:
  /// **'Job Type'**
  String get jobType;

  /// No description provided for @workPlace.
  ///
  /// In en, this message translates to:
  /// **'Work Place'**
  String get workPlace;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @jobSector.
  ///
  /// In en, this message translates to:
  /// **'Job Sector'**
  String get jobSector;

  /// No description provided for @responsibilities.
  ///
  /// In en, this message translates to:
  /// **'Responsibilities'**
  String get responsibilities;

  /// No description provided for @qualifications.
  ///
  /// In en, this message translates to:
  /// **'Qualifications'**
  String get qualifications;

  /// No description provided for @companyInfo.
  ///
  /// In en, this message translates to:
  /// **'Company Information'**
  String get companyInfo;

  /// No description provided for @companyLocation.
  ///
  /// In en, this message translates to:
  /// **'Company Location'**
  String get companyLocation;

  /// No description provided for @applyForJob.
  ///
  /// In en, this message translates to:
  /// **'Apply for Job'**
  String get applyForJob;

  /// No description provided for @alreadyApplied.
  ///
  /// In en, this message translates to:
  /// **'Already Applied'**
  String get alreadyApplied;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterYourName;

  /// No description provided for @enterYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhone;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmail;

  /// No description provided for @yearsOfExperience.
  ///
  /// In en, this message translates to:
  /// **'Years of Experience'**
  String get yearsOfExperience;

  /// No description provided for @enterYearsOfExperience.
  ///
  /// In en, this message translates to:
  /// **'Enter years of experience'**
  String get enterYearsOfExperience;

  /// No description provided for @uploadCV.
  ///
  /// In en, this message translates to:
  /// **'Upload CV'**
  String get uploadCV;

  /// No description provided for @selectCVFile.
  ///
  /// In en, this message translates to:
  /// **'Select CV file'**
  String get selectCVFile;

  /// No description provided for @supportedFormats.
  ///
  /// In en, this message translates to:
  /// **'PDF, DOC, DOCX'**
  String get supportedFormats;

  /// No description provided for @pleaseUploadCV.
  ///
  /// In en, this message translates to:
  /// **'Please upload your CV'**
  String get pleaseUploadCV;

  /// No description provided for @submitApplication.
  ///
  /// In en, this message translates to:
  /// **'Submit Application'**
  String get submitApplication;

  /// No description provided for @applicationSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Application Submitted!'**
  String get applicationSubmitted;

  /// No description provided for @applicationSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your application has been submitted successfully. We will contact you soon.'**
  String get applicationSuccessMessage;

  /// No description provided for @applicationFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit application. Please try again.'**
  String get applicationFailed;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get invalidEmail;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @moreJobsFrom.
  ///
  /// In en, this message translates to:
  /// **'More Jobs from'**
  String get moreJobsFrom;

  /// No description provided for @salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salary;

  /// No description provided for @negotiableSalary.
  ///
  /// In en, this message translates to:
  /// **'Negotiable Salary'**
  String get negotiableSalary;

  /// No description provided for @allWorkPlaces.
  ///
  /// In en, this message translates to:
  /// **'All Work Places'**
  String get allWorkPlaces;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @allJobTypes.
  ///
  /// In en, this message translates to:
  /// **'All Job Types'**
  String get allJobTypes;

  /// No description provided for @filterJobs.
  ///
  /// In en, this message translates to:
  /// **'Filter Jobs'**
  String get filterJobs;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @experienceRange.
  ///
  /// In en, this message translates to:
  /// **'Experience Range'**
  String get experienceRange;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @noJobsFound.
  ///
  /// In en, this message translates to:
  /// **'No jobs found'**
  String get noJobsFound;

  /// No description provided for @noMatchingJobs.
  ///
  /// In en, this message translates to:
  /// **'No matching jobs found'**
  String get noMatchingJobs;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search criteria or filters'**
  String get tryDifferentSearch;

  /// No description provided for @clearAllFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear All Filters'**
  String get clearAllFilters;

  /// No description provided for @jobsFoundCount.
  ///
  /// In en, this message translates to:
  /// **'Found {count} jobs'**
  String jobsFoundCount(int count);

  /// No description provided for @jobsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} jobs'**
  String jobsCount(int count);

  /// No description provided for @properties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get properties;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @jobCategory.
  ///
  /// In en, this message translates to:
  /// **'Job Category'**
  String get jobCategory;

  /// No description provided for @noOptionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No options available'**
  String get noOptionsAvailable;

  /// No description provided for @errorLoadingJobs.
  ///
  /// In en, this message translates to:
  /// **'Error loading jobs'**
  String get errorLoadingJobs;

  /// No description provided for @jobApplicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Application'**
  String get jobApplicationTitle;

  /// No description provided for @jobApplicationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your application has been submitted successfully!\nWe will contact you soon.'**
  String get jobApplicationSuccess;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @selectCity.
  ///
  /// In en, this message translates to:
  /// **'Select City'**
  String get selectCity;

  /// No description provided for @selectRegion.
  ///
  /// In en, this message translates to:
  /// **'Select Region'**
  String get selectRegion;

  /// No description provided for @number_of_applicants.
  ///
  /// In en, this message translates to:
  /// **'Number of Applicants'**
  String get number_of_applicants;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @since.
  ///
  /// In en, this message translates to:
  /// **'Since'**
  String get since;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @egp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get egp;

  /// No description provided for @datePosted.
  ///
  /// In en, this message translates to:
  /// **'Date Posted'**
  String get datePosted;

  /// No description provided for @lastHour.
  ///
  /// In en, this message translates to:
  /// **'Last Hour'**
  String get lastHour;

  /// No description provided for @last24Hours.
  ///
  /// In en, this message translates to:
  /// **'Last 24 Hours'**
  String get last24Hours;

  /// No description provided for @last2Days.
  ///
  /// In en, this message translates to:
  /// **'Last 2 Days'**
  String get last2Days;

  /// No description provided for @lastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last Week'**
  String get lastWeek;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get lastMonth;

  /// No description provided for @last3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 Months'**
  String get last3Months;

  /// No description provided for @last6Months.
  ///
  /// In en, this message translates to:
  /// **'Last 6 Months'**
  String get last6Months;

  /// No description provided for @lastYear.
  ///
  /// In en, this message translates to:
  /// **'Last Year'**
  String get lastYear;

  /// No description provided for @cannot_contact_own_property.
  ///
  /// In en, this message translates to:
  /// **'You cannot contact yourself on your own property'**
  String get cannot_contact_own_property;

  /// No description provided for @chat_title.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chat_title;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @chat_locked_message.
  ///
  /// In en, this message translates to:
  /// **'Locked chat'**
  String get chat_locked_message;

  /// No description provided for @chat_property_inquiry.
  ///
  /// In en, this message translates to:
  /// **'Property inquiry'**
  String get chat_property_inquiry;

  /// No description provided for @chat_no_messages.
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get chat_no_messages;

  /// No description provided for @chat_type_message.
  ///
  /// In en, this message translates to:
  /// **'Type your message...'**
  String get chat_type_message;

  /// No description provided for @chat_cannot_reply.
  ///
  /// In en, this message translates to:
  /// **'You cannot reply to this chat'**
  String get chat_cannot_reply;

  /// No description provided for @chat_unlock_title.
  ///
  /// In en, this message translates to:
  /// **'Unlock Chat'**
  String get chat_unlock_title;

  /// No description provided for @chat_unlock_description.
  ///
  /// In en, this message translates to:
  /// **'A credit will be deducted from your package to unlock this chat and access client details'**
  String get chat_unlock_description;

  /// No description provided for @chat_unlock_warning.
  ///
  /// In en, this message translates to:
  /// **'One credit will be deducted from your package'**
  String get chat_unlock_warning;

  /// No description provided for @chat_unlock_button.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get chat_unlock_button;

  /// No description provided for @chat_unlocked_success.
  ///
  /// In en, this message translates to:
  /// **'Chat unlocked successfully'**
  String get chat_unlocked_success;

  /// No description provided for @chat_locked_banner.
  ///
  /// In en, this message translates to:
  /// **'This chat is locked. Unlock it to access client details'**
  String get chat_locked_banner;

  /// No description provided for @chat_no_conversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations'**
  String get chat_no_conversations;

  /// No description provided for @chat_no_conversations_desc.
  ///
  /// In en, this message translates to:
  /// **'Conversations with clients interested in your properties will appear here'**
  String get chat_no_conversations_desc;

  /// No description provided for @chat_no_messages_yet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chat_no_messages_yet;

  /// No description provided for @chat_start_conversation.
  ///
  /// In en, this message translates to:
  /// **'Start the conversation by sending a message'**
  String get chat_start_conversation;

  /// No description provided for @chat_new_messages.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chat_new_messages;

  /// No description provided for @no_package_for_chat.
  ///
  /// In en, this message translates to:
  /// **'You need to subscribe to a package to unlock chats and access client details'**
  String get no_package_for_chat;

  /// No description provided for @no_messages_quota_title.
  ///
  /// In en, this message translates to:
  /// **'Messages Quota Exhausted'**
  String get no_messages_quota_title;

  /// No description provided for @no_messages_quota_description.
  ///
  /// In en, this message translates to:
  /// **'You have used all available messages in your package. Upgrade your package to get more'**
  String get no_messages_quota_description;

  /// No description provided for @view_packages.
  ///
  /// In en, this message translates to:
  /// **'View Packages'**
  String get view_packages;

  /// No description provided for @login_required.
  ///
  /// In en, this message translates to:
  /// **'Please login first'**
  String get login_required;

  /// No description provided for @no_package_title.
  ///
  /// In en, this message translates to:
  /// **'No Active Package'**
  String get no_package_title;

  /// No description provided for @no_package_addons_description.
  ///
  /// In en, this message translates to:
  /// **'You need to subscribe to a package to purchase add-ons. Subscribe now and enjoy exclusive features!'**
  String get no_package_addons_description;

  /// No description provided for @package_feature_properties.
  ///
  /// In en, this message translates to:
  /// **'Add multiple properties'**
  String get package_feature_properties;

  /// No description provided for @package_feature_featured.
  ///
  /// In en, this message translates to:
  /// **'Featured properties on homepage'**
  String get package_feature_featured;

  /// No description provided for @package_feature_addons.
  ///
  /// In en, this message translates to:
  /// **'Purchase add-ons to boost visibility'**
  String get package_feature_addons;

  /// No description provided for @buy_package_now.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to a Package Now'**
  String get buy_package_now;

  /// No description provided for @browse_packages.
  ///
  /// In en, this message translates to:
  /// **'Browse Available Packages'**
  String get browse_packages;

  /// No description provided for @search_results.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get search_results;

  /// No description provided for @advanced_filters.
  ///
  /// In en, this message translates to:
  /// **'Advanced Filters'**
  String get advanced_filters;

  /// No description provided for @clear_filters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clear_filters;

  /// No description provided for @clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clear_all;

  /// No description provided for @apply_filters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get apply_filters;

  /// No description provided for @try_different_filters.
  ///
  /// In en, this message translates to:
  /// **'Try changing filters or search with different keywords'**
  String get try_different_filters;

  /// No description provided for @no_more_results.
  ///
  /// In en, this message translates to:
  /// **'No more results'**
  String get no_more_results;

  /// No description provided for @listing_type.
  ///
  /// In en, this message translates to:
  /// **'Listing Type'**
  String get listing_type;

  /// No description provided for @price_range.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get price_range;

  /// No description provided for @min_price.
  ///
  /// In en, this message translates to:
  /// **'Min Price'**
  String get min_price;

  /// No description provided for @max_price.
  ///
  /// In en, this message translates to:
  /// **'Max Price'**
  String get max_price;

  /// No description provided for @area_range.
  ///
  /// In en, this message translates to:
  /// **'Area Range'**
  String get area_range;

  /// No description provided for @min_area.
  ///
  /// In en, this message translates to:
  /// **'Min Area'**
  String get min_area;

  /// No description provided for @max_area.
  ///
  /// In en, this message translates to:
  /// **'Max Area'**
  String get max_area;

  /// No description provided for @search_for_your_property.
  ///
  /// In en, this message translates to:
  /// **'Search for your property'**
  String get search_for_your_property;

  /// No description provided for @total_label.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total_label;

  /// No description provided for @featured_label_search.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured_label_search;

  /// No description provided for @normal_label.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal_label;

  /// No description provided for @search_results_title.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get search_results_title;

  /// No description provided for @properties_available.
  ///
  /// In en, this message translates to:
  /// **'properties available'**
  String get properties_available;

  /// No description provided for @clear_label.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear_label;

  /// No description provided for @no_results_found.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get no_results_found;

  /// No description provided for @try_changing_search_criteria.
  ///
  /// In en, this message translates to:
  /// **'Try changing search criteria for more results'**
  String get try_changing_search_criteria;

  /// No description provided for @edit_search.
  ///
  /// In en, this message translates to:
  /// **'Edit search'**
  String get edit_search;

  /// No description provided for @error_occurred_label.
  ///
  /// In en, this message translates to:
  /// **'Error occurred'**
  String get error_occurred_label;

  /// No description provided for @retry_label.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry_label;

  /// No description provided for @advanced_filter.
  ///
  /// In en, this message translates to:
  /// **'Advanced filter'**
  String get advanced_filter;

  /// No description provided for @advanced_search_title.
  ///
  /// In en, this message translates to:
  /// **'Advanced Search'**
  String get advanced_search_title;

  /// No description provided for @property_label_search.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get property_label_search;

  /// No description provided for @search_by_keyword.
  ///
  /// In en, this message translates to:
  /// **'Search by keyword...'**
  String get search_by_keyword;

  /// No description provided for @property_type_label.
  ///
  /// In en, this message translates to:
  /// **'Property Type'**
  String get property_type_label;

  /// No description provided for @loading_label.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading_label;

  /// No description provided for @offer_type_label.
  ///
  /// In en, this message translates to:
  /// **'Offer Type'**
  String get offer_type_label;

  /// No description provided for @region_label.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region_label;

  /// No description provided for @select_region_label.
  ///
  /// In en, this message translates to:
  /// **'Select Region'**
  String get select_region_label;

  /// No description provided for @finishing_label.
  ///
  /// In en, this message translates to:
  /// **'Finishing'**
  String get finishing_label;

  /// No description provided for @currency_label.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency_label;

  /// No description provided for @purpose_label.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose_label;

  /// No description provided for @amenities_label.
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get amenities_label;

  /// No description provided for @select_amenities.
  ///
  /// In en, this message translates to:
  /// **'Select Amenities'**
  String get select_amenities;

  /// No description provided for @amenities_selected_count.
  ///
  /// In en, this message translates to:
  /// **'{count} amenities selected'**
  String amenities_selected_count(int count);

  /// No description provided for @area_sqm.
  ///
  /// In en, this message translates to:
  /// **'Area (sqm)'**
  String get area_sqm;

  /// No description provided for @from_label.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from_label;

  /// No description provided for @to_label.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to_label;

  /// No description provided for @price_label.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price_label;

  /// No description provided for @clear_all_label.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clear_all_label;

  /// No description provided for @show_results.
  ///
  /// In en, this message translates to:
  /// **'Show Results'**
  String get show_results;

  /// No description provided for @clear_selection.
  ///
  /// In en, this message translates to:
  /// **'Clear Selection'**
  String get clear_selection;

  /// No description provided for @search_for_region.
  ///
  /// In en, this message translates to:
  /// **'Search for region...'**
  String get search_for_region;

  /// No description provided for @confirm_label.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm_label;

  /// No description provided for @one_room.
  ///
  /// In en, this message translates to:
  /// **'One'**
  String get one_room;

  /// No description provided for @two_rooms.
  ///
  /// In en, this message translates to:
  /// **'Two'**
  String get two_rooms;

  /// No description provided for @three_rooms.
  ///
  /// In en, this message translates to:
  /// **'Three'**
  String get three_rooms;

  /// No description provided for @four_rooms.
  ///
  /// In en, this message translates to:
  /// **'Four'**
  String get four_rooms;

  /// No description provided for @five_rooms.
  ///
  /// In en, this message translates to:
  /// **'Five'**
  String get five_rooms;

  /// No description provided for @more_than_six.
  ///
  /// In en, this message translates to:
  /// **'More than 6'**
  String get more_than_six;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
