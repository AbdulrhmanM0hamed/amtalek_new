// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get error_no_internet_connection => 'No internet connection';

  @override
  String get error_no_internet_connection_desc =>
      'Please check your internet connection and try again';

  @override
  String get error_connection_timeout => 'Connection timeout';

  @override
  String get error_connection_timeout_desc =>
      'The connection took too long to establish. Please try again';

  @override
  String get error_receive_timeout => 'Receive timeout';

  @override
  String get error_receive_timeout_desc =>
      'The server took too long to respond. Please try again';

  @override
  String get error_send_timeout => 'Send timeout';

  @override
  String get error_send_timeout_desc =>
      'Failed to send data to the server. Please try again';

  @override
  String get error_server_error => 'Server error';

  @override
  String get error_server_error_desc =>
      'Something went wrong on the server. Please try again later';

  @override
  String get error_internal_server_error => 'Internal server error';

  @override
  String get error_internal_server_error_desc =>
      'The server encountered an internal error. Please try again later';

  @override
  String get error_bad_gateway => 'Bad gateway';

  @override
  String get error_bad_gateway_desc =>
      'The server received an invalid response. Please try again later';

  @override
  String get error_service_unavailable => 'Service unavailable';

  @override
  String get error_service_unavailable_desc =>
      'The service is temporarily unavailable. Please try again later';

  @override
  String get error_gateway_timeout => 'Gateway timeout';

  @override
  String get error_gateway_timeout_desc =>
      'The gateway timed out. Please try again later';

  @override
  String get error_bad_request => 'Bad request';

  @override
  String get properties_empty_message_favourite =>
      'You have not added any properties to your favorites.';

  @override
  String get error_bad_request_desc =>
      'The request contains invalid data. Please check your input';

  @override
  String get error_unauthorized => 'Unauthorized';

  @override
  String get error_unauthorized_desc =>
      'You are not authorized to access this resource. Please login again';

  @override
  String get error_forbidden => 'Access denied';

  @override
  String get error_forbidden_desc =>
      'You don\'t have permission to access this resource';

  @override
  String get error_not_found => 'Not found';

  @override
  String get error_not_found_desc => 'The requested resource was not found';

  @override
  String get error_method_not_allowed => 'Method not allowed';

  @override
  String get error_method_not_allowed_desc =>
      'This method is not allowed for this resource';

  @override
  String get error_not_acceptable => 'Not acceptable';

  @override
  String get error_not_acceptable_desc => 'The request is not acceptable';

  @override
  String get error_request_timeout => 'Request timeout';

  @override
  String get error_request_timeout_desc =>
      'The request timed out. Please try again';

  @override
  String get error_conflict => 'Conflict';

  @override
  String get error_conflict_desc =>
      'There is a conflict with the current state of the resource';

  @override
  String get error_gone => 'Resource gone';

  @override
  String get error_gone_desc => 'The requested resource is no longer available';

  @override
  String get error_length_required => 'Length required';

  @override
  String get error_length_required_desc =>
      'The request must specify the content length';

  @override
  String get error_precondition_failed => 'Precondition failed';

  @override
  String get error_precondition_failed_desc =>
      'One or more preconditions failed';

  @override
  String get error_payload_too_large => 'Payload too large';

  @override
  String get error_payload_too_large_desc => 'The request payload is too large';

  @override
  String get error_uri_too_long => 'URI too long';

  @override
  String get error_uri_too_long_desc => 'The request URI is too long';

  @override
  String get lead_send_error =>
      'An error occurred while sending the contact request';

  @override
  String get lead_info_collected => 'Lead information collected successfully';

  @override
  String get lead_offline_mode => 'Contact information saved offline';

  @override
  String get error_unsupported_media_type => 'Unsupported media type';

  @override
  String get error_unsupported_media_type_desc =>
      'The media type is not supported';

  @override
  String get error_range_not_satisfiable => 'Range not satisfiable';

  @override
  String get error_range_not_satisfiable_desc =>
      'The requested range cannot be satisfied';

  @override
  String get error_expectation_failed => 'Expectation failed';

  @override
  String get error_expectation_failed_desc =>
      'The expectation given in the request header field could not be met';

  @override
  String get error_too_many_requests => 'Too many requests';

  @override
  String get error_too_many_requests_desc =>
      'You have sent too many requests. Please try again later';

  @override
  String get error_unknown => 'Unknown error';

  @override
  String get error_unknown_desc =>
      'An unknown error occurred. Please try again';

  @override
  String get error_cancelled => 'Request cancelled';

  @override
  String get error_cancelled_desc => 'The request was cancelled';

  @override
  String get error_other => 'Error occurred';

  @override
  String get error_other_desc => 'An error occurred. Please try again';

  @override
  String get retry => 'Retry';

  @override
  String get contact_support => 'Contact Support';

  @override
  String get go_back => 'Go Back';

  @override
  String get refresh => 'Refresh';

  @override
  String get check_connection => 'Check Connection';

  @override
  String get propertySpecs => 'Property Specifications';

  @override
  String get bedrooms => 'Bedrooms';

  @override
  String get bathrooms => 'Bathrooms';

  @override
  String get area => 'Area';

  @override
  String get floor => 'Floor';

  @override
  String get furnished => 'Furnished';

  @override
  String get propertyType => 'Property Type';

  @override
  String get finishingLevel => 'Finishing Level';

  @override
  String get finishingType => 'Finishing Type';

  @override
  String get featuresAndServices => 'Features & Services';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get call => 'Call';

  @override
  String get email => 'Email';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get contactAgency => 'Contact Agency';

  @override
  String get submitOffer => 'Submit Offer';

  @override
  String get sendMessageTab => 'Send Message';

  @override
  String get rating => 'Rating';

  @override
  String get submitOfferNow => 'Submit Your Offer Now';

  @override
  String get fullName => 'Full Name';

  @override
  String get enterFullName => 'Enter your full name';

  @override
  String get pleaseEnterName => 'Please enter your name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get enterPhoneNumber => 'Enter your phone number';

  @override
  String get pleaseEnterPhone => 'Please enter phone number';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get enterEmail => 'Enter your email address';

  @override
  String get pleaseEnterEmail => 'Please enter email address';

  @override
  String get property => 'Property';

  @override
  String get project_properties => 'Project Properties';

  @override
  String get favourite_companies => 'Favourite Companies';

  @override
  String get favourite_properties => 'Favourite Properties';

  @override
  String get offerAmount => 'Offer Amount';

  @override
  String get enterOfferAmount => 'Enter your offer amount';

  @override
  String get pleaseEnterOffer => 'Please enter offer amount';

  @override
  String get sendOffer => 'Send Offer';

  @override
  String get offerSentSuccessfully => 'Offer sent successfully';

  @override
  String get sendYourMessage => 'Send Your Message';

  @override
  String get name => 'Name';

  @override
  String get enterName => 'Enter your name';

  @override
  String get message => 'Message';

  @override
  String get writeMessageHere => 'Write your message here...';

  @override
  String get pleaseWriteMessage => 'Please write a message';

  @override
  String get sendMessageButton => 'Send Message';

  @override
  String get messageSentSuccessfully => 'Message sent successfully';

  @override
  String get rateThisProperty => 'Rate This Property';

  @override
  String get chooseRating => 'Choose Rating';

  @override
  String get outOf5 => 'out of 5';

  @override
  String get yourComment => 'Your Comment';

  @override
  String get writeCommentHere => 'Write your comment here...';

  @override
  String get pleaseWriteComment => 'Please write a comment';

  @override
  String get sendRating => 'Send Rating';

  @override
  String get ratingSentSuccessfully => 'Rating sent successfully';

  @override
  String get pleaseChooseRating => 'Please choose a rating';

  @override
  String get forSale => 'For Sale';

  @override
  String get forRent => 'For Rent';

  @override
  String get similarProperties => 'Similar Properties';

  @override
  String get propertyDescription => 'Property Description';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get contactOwner => 'Contact Broker';

  @override
  String get locationNotAvailable => 'Location not available';

  @override
  String get openInMaps => 'Open in Maps';

  @override
  String get autocad => 'AutoCAD';

  @override
  String get autocadNotAvailable => 'AutoCAD images not available';

  @override
  String get video => 'Video';

  @override
  String get videoNotAvailable => 'Video not available';

  @override
  String get cannotOpenVideo => 'Cannot open video';

  @override
  String get tapToZoom => 'Tap to zoom';

  @override
  String get watchVideo => 'Watch Video';

  @override
  String get monthly3Months => '3 Months';

  @override
  String get monthly6Months => '6 Months';

  @override
  String get monthly9Months => '9 Months';

  @override
  String get monthly12Months => '12 Months';

  @override
  String get featured => 'Featured';

  @override
  String get views => 'Views';

  @override
  String get location => 'Location';

  @override
  String get calculator => 'Calculator';

  @override
  String get virtualTour => 'Virtual Tour';

  @override
  String get share => 'Share';

  @override
  String get description => 'Description';

  @override
  String get propertyDetails => 'Property Details';

  @override
  String get propertyOwner => 'Property Owner';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get sqm => 'sqm';

  @override
  String get listingNumber => 'Listing Number';

  @override
  String get currency => 'EGP';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get emailExample => 'example@gmail.com';

  @override
  String get phoneExample => '01xxxxxxxxx';

  @override
  String get nameExample => 'Ahmed Mohamed Ali';

  @override
  String get offerAmountExample => '5000000';

  @override
  String get messageExample => 'Hello, I\'m interested in this property...';

  @override
  String get commentExample => 'Excellent property in a prime location...';

  @override
  String get sendMessage => 'Send Message';

  @override
  String get ratingOutOfFive => 'out of 5';

  @override
  String get appTitle => 'Amtalek - Real Estate';

  @override
  String get search => 'Search for property, location, or developer...';

  @override
  String get featuredProperties => 'Featured Properties';

  @override
  String get seeAll => 'See All';

  @override
  String get luxuryProjects => 'Luxury Projects';

  @override
  String get latestProperties => 'Latest Properties';

  @override
  String get propertiesByCity => 'Properties by City';

  @override
  String get rentProperties => 'Rental Properties';

  @override
  String get residentialApartments => 'Residential Apartments';

  @override
  String get allProperties => 'All Properties';

  @override
  String get commercialShops => 'Commercial Shops';

  @override
  String get specialChoices => 'Special choices for you';

  @override
  String get latestLuxuryProjects => 'Latest luxury real estate projects';

  @override
  String get latestApartments => 'Latest real estate apartments';

  @override
  String get discoverInYourCity => 'Discover properties in your city';

  @override
  String get bestRentalOffers => 'Best rental offers';

  @override
  String get modernDesignVillas => 'Modern design villas';

  @override
  String get browseAllProperties => 'Browse all available properties';

  @override
  String get exceptionalInvestments => 'Exceptional investment opportunities';

  @override
  String get categories => 'Categories';

  @override
  String get apartments => 'Apartments';

  @override
  String get footer_amtalek2025 => 'Amtalek 2025';

  @override
  String get footer_developed_by_eramo => 'Developed by e-RAMO V 2.1.18';

  @override
  String get villas => 'Villas';

  @override
  String get lands => 'Lands';

  @override
  String get shops => 'Shops';

  @override
  String get offer => 'Offer';

  @override
  String get drawer_add_property => 'Add Your Property';

  @override
  String get drawer_packages => 'Packages';

  @override
  String get drawer_jobs => 'Jobs';

  @override
  String get drawer_projects => 'Projects';

  @override
  String get drawer_news => 'News';

  @override
  String get drawer_profile => 'Profile';

  @override
  String get drawer_favorites => 'Favorites';

  @override
  String get drawer_notifications => 'Notifications';

  @override
  String get drawer_faq => 'FAQ';

  @override
  String get drawer_privacy_policy => 'Privacy Policy';

  @override
  String get drawer_terms_conditions => 'Terms & Conditions';

  @override
  String get drawer_login => 'Login';

  @override
  String get auth_subtitle_login => 'Property in your pocket';

  @override
  String get auth_subtitle_register => 'Start your real estate journey with us';

  @override
  String get auth_subtitle_forgot_password => 'Recover your account';

  @override
  String get auth_subtitle_otp => 'Identity verification';

  @override
  String get auth_subtitle_reset_password => 'New password';

  @override
  String get login_title => 'Login';

  @override
  String get login_subtitle => 'Welcome back to Amtalek';

  @override
  String get email_hint => 'Email';

  @override
  String get password_hint => 'Password';

  @override
  String get remember_me => 'Remember me';

  @override
  String get forgot_password => 'Forgot password?';

  @override
  String get login_button => 'Login';

  @override
  String get or_continue_with => 'Or continue with';

  @override
  String get no_account => 'Don\'t have an account? ';

  @override
  String get register_now => 'Register now';

  @override
  String get register_title => 'Create New Account';

  @override
  String get register_subtitle => 'Create your account to access all features';

  @override
  String get account_type_step => 'Account Type';

  @override
  String get personal_info_step => 'Information';

  @override
  String get security_step => 'Security';

  @override
  String get next_button => 'Next';

  @override
  String get back_button => 'Back';

  @override
  String get register_button => 'Register';

  @override
  String get account_type_individual => 'Individual';

  @override
  String get account_type_individual_desc => 'Personal account for individuals';

  @override
  String get account_type_company => 'Company';

  @override
  String get account_type_company_desc =>
      'Account for companies and developers';

  @override
  String get company_type_title => 'Company Type';

  @override
  String get company_type_developer => 'Real Estate Developer';

  @override
  String get company_type_broker => 'Real Estate Broker';

  @override
  String get full_name_hint => 'Full Name';

  @override
  String get email_hint_register => 'Email';

  @override
  String get country_hint => 'Select Country';

  @override
  String get country_egypt => 'Egypt';

  @override
  String get country_saudi => 'Saudi Arabia';

  @override
  String get country_uae => 'UAE';

  @override
  String get country_kuwait => 'Kuwait';

  @override
  String get country_oman => 'Oman';

  @override
  String get phone_hint => 'Phone Number';

  @override
  String get gender_label => 'Gender';

  @override
  String get gender_male => 'Male';

  @override
  String get gender_female => 'Female';

  @override
  String get birth_date_hint => 'Birth Date';

  @override
  String get company_name_hint => 'Company Name';

  @override
  String get company_logo_title => 'Company Logo';

  @override
  String get company_logo_hint => 'Tap to select logo';

  @override
  String get company_logo_selected => 'Logo selected';

  @override
  String get company_logo_placeholder => 'Image selection will be added soon';

  @override
  String get password_hint_register => 'Password';

  @override
  String get confirm_password_hint => 'Confirm Password';

  @override
  String get password_requirements => 'Password requirements:';

  @override
  String get password_req_length => 'At least 8 characters';

  @override
  String get password_req_uppercase => 'At least one uppercase letter';

  @override
  String get password_req_number => 'At least one number';

  @override
  String get password_req_special => 'At least one special character';

  @override
  String get agree_to => 'I agree to ';

  @override
  String get terms_and_conditions => 'Terms & Conditions';

  @override
  String get and => ' and ';

  @override
  String get privacy_policy => 'Privacy Policy';

  @override
  String get already_have_account => 'Already have an account? ';

  @override
  String get login_link => 'Login';

  @override
  String get error_fill_all_fields => 'Please fill all fields';

  @override
  String get error_select_company_type => 'Please select company type';

  @override
  String get error_select_country => 'Please select country';

  @override
  String get error_select_gender => 'Please select gender';

  @override
  String get error_select_birth_date => 'Please select birth date';

  @override
  String get error_enter_company_name => 'Please enter company name';

  @override
  String get error_agree_terms => 'You must agree to terms and conditions';

  @override
  String get forgot_password_title => 'Forgot Password';

  @override
  String get forgot_password_subtitle => 'Enter your email to reset password';

  @override
  String get send_reset_link => 'Send Reset Link';

  @override
  String get reset_link_sent => 'Reset link sent!';

  @override
  String get reset_link_sent_desc => 'Check your email';

  @override
  String get back_to_login => 'Back to Login';

  @override
  String get otp_title => 'Code Verification';

  @override
  String get otp_subtitle => 'Enter the code sent to';

  @override
  String get enter_code => 'Enter Code';

  @override
  String get verify_button => 'Verify';

  @override
  String get didnt_receive_code => 'Didn\'t receive code? ';

  @override
  String get resend_code => 'Resend';

  @override
  String get resend_in => 'Resend in ';

  @override
  String get seconds => 'seconds';

  @override
  String get verification_success => 'Verified successfully!';

  @override
  String get redirecting => 'Redirecting...';

  @override
  String get reset_password_title => 'Reset Password';

  @override
  String get reset_password_subtitle => 'Enter new password';

  @override
  String get new_password_hint => 'New Password';

  @override
  String get confirm_new_password_hint => 'Confirm New Password';

  @override
  String get reset_password_button => 'Reset Password';

  @override
  String get password_reset_success => 'Password reset successfully!';

  @override
  String get password_reset_success_desc =>
      'You can now login with your new password';

  @override
  String get validation_enter_name => 'Please enter name';

  @override
  String get validation_enter_email => 'Please enter email';

  @override
  String get validation_invalid_email => 'Invalid email';

  @override
  String get validation_enter_phone => 'Please enter phone number';

  @override
  String get validation_enter_password => 'Please enter password';

  @override
  String get validation_password_length =>
      'Password must be at least 8 characters';

  @override
  String get validation_confirm_password => 'Please confirm password';

  @override
  String get validation_password_mismatch => 'Passwords do not match';

  @override
  String get otp_error_invalid_code =>
      'Please enter the 6-digit verification code';

  @override
  String get otp_verification_success_title => 'Verified Successfully!';

  @override
  String get otp_verification_success_message =>
      'Your account has been activated successfully';

  @override
  String get otp_go_to_home => 'Go to Home';

  @override
  String get otp_go_to_login => 'Go to Login';

  @override
  String get otp_verify_email => 'Verify your email';

  @override
  String get otp_email_verification => 'Email Verification';

  @override
  String get otp_code_sent_to => 'Verification code sent to';

  @override
  String get otp_resend_after => 'Resend after';

  @override
  String get otp_resend_code => 'Resend Code';

  @override
  String get otp_code_resent => 'Code resent';

  @override
  String get otp_verify => 'Verify';

  @override
  String get otp_second => 'second';

  @override
  String get register_company_info => 'Company Information';

  @override
  String get register_city => 'City';

  @override
  String get register_company_name_note =>
      'Company name will be used from the next step';

  @override
  String get register_enter_company_name_both_langs =>
      'Please enter company name in both languages';

  @override
  String get register_individual_user => 'Individual User';

  @override
  String get register_individual_user_desc => 'For property seekers';

  @override
  String get register_real_estate_developer => 'Real Estate Developer';

  @override
  String get register_developer_desc => 'For developers and project owners';

  @override
  String get register_real_estate_broker => 'Real Estate Broker';

  @override
  String get register_broker_desc => 'For brokers and marketers';

  @override
  String get register_first_name => 'First Name';

  @override
  String get register_last_name => 'Last Name';

  @override
  String get register_company_name_english => 'Company Name (English)';

  @override
  String get register_company_name_arabic => 'Company Name (Arabic)';

  @override
  String get register_company_email => 'Company Email';

  @override
  String get register_company_phone => 'Company Phone';

  @override
  String get register_company_bio_english => 'Company Bio (English)';

  @override
  String get register_company_bio_arabic => 'Company Bio (Arabic)';

  @override
  String get register_company_logo => 'Company Logo';

  @override
  String get register_choose_company_logo => 'Choose Company Logo';

  @override
  String get register_profile_image => 'Profile Image (Optional)';

  @override
  String get register_choose_profile_image => 'Choose Profile Image';

  @override
  String get register_image_selected => 'Image Selected';

  @override
  String get register_image_picker_error =>
      'An error occurred while selecting the image. Make sure permissions are enabled.';

  @override
  String get register_now_button => 'Register Now';

  @override
  String get notLoggedIn => 'You are not logged in';

  @override
  String get loginToAccessAccount =>
      'Login to your account to access all features and benefits';

  @override
  String get dontHaveAccountQuestion => 'Don\'t have an account?';

  @override
  String get createNewAccount => 'Create a new account';

  @override
  String get profile_edit_profile => 'Edit Profile';

  @override
  String get profile_settings => 'Settings';

  @override
  String get profile_security => 'Security';

  @override
  String get profile_logout => 'Logout';

  @override
  String get profile_my_offers => 'My Offers';

  @override
  String get profile_received_offers => 'Received Offers';

  @override
  String get profile_my_properties => 'My Properties';

  @override
  String get profile_favourite_properties => 'Favourite Properties';

  @override
  String get profile_favourite_projects => 'Favourite Projects';

  @override
  String get profile_favourite_vendors => 'Favourite Vendors';

  @override
  String get profile_current_package => 'Current Package';

  @override
  String get profile_personal_information => 'Personal Information';

  @override
  String get profile_phone => 'Phone';

  @override
  String get profile_email => 'Email';

  @override
  String get profile_birthday => 'Birthday';

  @override
  String get profile_gender => 'Gender';

  @override
  String get profile_city => 'City';

  @override
  String get profile_country => 'Country';

  @override
  String get profile_bio => 'Bio';

  @override
  String get profile_unknown => 'Unknown';

  @override
  String get profile_not_specified => 'Not specified';

  @override
  String get offers_total => 'Total Offers';

  @override
  String get offers_properties_count => 'Properties Count';

  @override
  String get offers_received_total => 'Total Received Offers';

  @override
  String get offers_your_properties => 'Your Properties';

  @override
  String get offers_empty_title => 'No Offers';

  @override
  String get offers_empty_message => 'You haven\'t sent any offers yet';

  @override
  String get offers_received_empty_title => 'No Received Offers';

  @override
  String get offers_received_empty_message =>
      'You haven\'t received any offers on your properties yet';

  @override
  String get properties_empty_title => 'No Properties';

  @override
  String get properties_empty_message =>
      'You haven\'t added any properties yet';

  @override
  String get unlock_contact_details => 'Show Contact Details';

  @override
  String get offer_value => 'Offer Value';

  @override
  String get my_favourite_properties => 'My Favorite Properties';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmationTitle => 'Logout';

  @override
  String get logoutConfirmationMessage => 'Are you sure you want to logout?';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get logoutButton => 'Logout';

  @override
  String get login_success_message => 'Welcome back!';

  @override
  String get logout_success_message => 'Logged out successfully';

  @override
  String get profile_pick_from_gallery => 'Pick from Gallery';

  @override
  String get profile_take_photo => 'Take Photo';

  @override
  String get profile_image_updated => 'Profile image updated successfully';

  @override
  String get edit_profile_title => 'Edit Profile';

  @override
  String get edit_profile_success => 'Profile updated successfully';

  @override
  String get edit_profile_personal_info => 'Personal Information';

  @override
  String get edit_profile_first_name => 'First Name';

  @override
  String get edit_profile_last_name => 'Last Name';

  @override
  String get edit_profile_email => 'Email';

  @override
  String get edit_profile_phone => 'Phone';

  @override
  String get edit_profile_bio => 'Bio';

  @override
  String get edit_profile_change_password => 'Change Password (Optional)';

  @override
  String get edit_profile_old_password => 'Old Password';

  @override
  String get edit_profile_new_password => 'New Password';

  @override
  String get edit_profile_confirm_password => 'Confirm Password';

  @override
  String get edit_profile_save_button => 'Save Changes';

  @override
  String get location_select_location => 'Select Location';

  @override
  String get location_select_your_location => 'Select Your Location';

  @override
  String get location_select_country_then_city => 'Select country then city';

  @override
  String get location_select_country => 'Select Country';

  @override
  String get location_select_city => 'Select City';

  @override
  String get location_loading_cities => 'Loading cities...';

  @override
  String get location_no_cities_available => 'No cities available';

  @override
  String get location_confirm => 'Confirm';

  @override
  String get reviewsFor => 'Reviews for';

  @override
  String get property_featured => 'Featured';

  @override
  String get property_room => 'Room';

  @override
  String get property_bathroom => 'Bathroom';

  @override
  String get property_sqm => 'sqm';

  @override
  String get property_egp => 'EGP';

  @override
  String get property_egp_sale => 'EGP (Sale)';

  @override
  String get property_egp_rent => 'EGP (Rent)';

  @override
  String get property_egp_monthly => 'EGP / Month';

  @override
  String get property_total_properties => 'Total Properties';

  @override
  String get property_for_both => 'Sale / Rent';

  @override
  String get profile_broker => 'Real Estate Broker';

  @override
  String get profile_developer => 'Real Estate Developer';

  @override
  String get profile_company => 'Real Estate Company';

  @override
  String get profile_user => 'Property Owner';

  @override
  String get profile_total => 'Total';

  @override
  String get profile_brokers => 'Brokers';

  @override
  String get profile_developers => 'Developers';

  @override
  String get profile_no_favourite_vendors =>
      'You haven\'t added any vendors to favourites yet';

  @override
  String get profile_no_favourite_properties =>
      'You haven\'t added any properties to favourites yet';

  @override
  String get profile_no_favourite_projects =>
      'You haven\'t added any projects to favourites yet';

  @override
  String get profile_developer_price => 'Developer Price';

  @override
  String get profile_resale_price => 'Resale Price';

  @override
  String get profile_units => 'Unit';

  @override
  String get security_title => 'Security';

  @override
  String get security_info_title => 'Change Password';

  @override
  String get security_info_subtitle =>
      'Update your password to keep your account secure';

  @override
  String get security_old_password => 'Current Password';

  @override
  String get security_new_password => 'New Password';

  @override
  String get security_confirm_password => 'Confirm Password';

  @override
  String get security_change_button => 'Change Password';

  @override
  String get security_success => 'Password changed successfully';

  @override
  String get security_error_current_password =>
      'Please enter your current password';

  @override
  String get security_error_new_password => 'Please enter a new password';

  @override
  String get security_error_confirm_password =>
      'Please confirm your new password';

  @override
  String get security_error_password_mismatch => 'Passwords do not match';

  @override
  String get security_error_password_length =>
      'Password must be at least 8 characters';

  @override
  String get security_req_length => 'At least 8 characters';

  @override
  String get security_req_case => 'Mix of uppercase and lowercase letters';

  @override
  String get security_req_number => 'At least one number';

  @override
  String get security_req_special => 'At least one special character';

  @override
  String get security_req_title => 'Password Requirements';

  @override
  String get package_my_package => 'My Package';

  @override
  String get package_featured => 'Featured';

  @override
  String get package_price => 'Price';

  @override
  String get currency_egp => 'EGP';

  @override
  String get package_valid_until => 'Valid Until';

  @override
  String get package_status_expired => 'Expired';

  @override
  String get package_status_expiring => 'Expiring Soon';

  @override
  String get package_status_active => 'Active';

  @override
  String get package_remaining_days => 'Remaining Days';

  @override
  String get package_days => 'days';

  @override
  String get package_usage_title => 'Usage Details';

  @override
  String get package_usage_subtitle => 'Track your package consumption';

  @override
  String get package_used => 'Used';

  @override
  String get package_remaining => 'Remaining';

  @override
  String get package_total => 'Total';

  @override
  String get package_error_title => 'Error Loading Package';

  @override
  String get package_no_package_title => 'No Active Package';

  @override
  String get package_no_package_subtitle =>
      'You haven\'t subscribed to any package yet. Browse available packages and choose the best one for you.';

  @override
  String get package_browse_packages => 'Browse Packages';

  @override
  String get package_views => 'Views';

  @override
  String get package_most_popular => 'Most Popular';

  @override
  String get package_free => 'Free';

  @override
  String get package_year => 'Year';

  @override
  String get package_month => 'Month';

  @override
  String get package_save => 'Save';

  @override
  String get package_get_started => 'Get Started';

  @override
  String get package_subscribe_now => 'Subscribe Now';

  @override
  String get checkout_title => 'Complete Subscription';

  @override
  String get checkout_package_details => 'Package Details';

  @override
  String get checkout_billing_period => 'Billing Period';

  @override
  String get checkout_monthly => 'Monthly';

  @override
  String get checkout_yearly => 'Yearly';

  @override
  String get checkout_payment_method => 'Payment Method';

  @override
  String get checkout_visa => 'Credit Card';

  @override
  String get checkout_cash => 'Cash Payment';

  @override
  String get checkout_promo_code => 'Promo Code';

  @override
  String get checkout_promo_placeholder => 'Enter promo code';

  @override
  String get checkout_apply => 'Apply';

  @override
  String get checkout_order_summary => 'Order Summary';

  @override
  String get checkout_subtotal => 'Subtotal';

  @override
  String get checkout_discount => 'Discount';

  @override
  String get checkout_total => 'Total';

  @override
  String get checkout_confirm => 'Confirm Subscription';

  @override
  String get checkout_free_package => 'Free Package';

  @override
  String get checkout_success_title => 'Subscription Successful!';

  @override
  String get checkout_success_message =>
      'Start adding your properties now and begin your real estate journey.';

  @override
  String get checkout_go_home => 'Go to Home';

  @override
  String get checkout_view_package => 'View My Package';

  @override
  String get checkout_processing => 'Processing your order...';

  @override
  String get checkout_secure_payment => 'Secure & Encrypted Payment';

  @override
  String get packages_title => 'Packages';

  @override
  String get packages_monthly => 'Monthly';

  @override
  String get packages_yearly => 'Yearly';

  @override
  String get packages_save_up_to => 'Save 20%';

  @override
  String get packages_brokers => 'Brokers';

  @override
  String get packages_individuals => 'Individuals';

  @override
  String get packages_no_packages => 'No packages available';

  @override
  String get projects => 'Projects';

  @override
  String get jobs => 'Jobs';

  @override
  String get agencies => 'Agencies';

  @override
  String get offers => 'Offers';

  @override
  String get project => 'Project';

  @override
  String get property_starts_from => 'Starts from';

  @override
  String get all => 'All';

  @override
  String get property_offers_title => 'Featured Offers';

  @override
  String get property_no_offers => 'No offers available';

  @override
  String get property_try_different_filter =>
      'Try changing your filter or check back later';

  @override
  String get search_projects_hint => 'Search for projects ...';

  @override
  String get performance_statistics => 'Performance Statistics';

  @override
  String get property_label => 'Property';

  @override
  String get property_for_sale => 'Property for Sale';

  @override
  String get property_for_rent => 'Property for Rent';

  @override
  String get project_label => 'Project';

  @override
  String get for_sale_label => 'For Sale';

  @override
  String get for_rent_label => 'For Rent';

  @override
  String get job_label => 'Job';

  @override
  String get about_agent => 'About Company';

  @override
  String get about_developer => 'About Developer';

  @override
  String get about_owner => 'About Owner';

  @override
  String get no_agent_info_available =>
      'No information available about the agent';

  @override
  String get verified_label => 'Verified';

  @override
  String get developer_projects => 'Developer Projects';

  @override
  String get view_all => 'View All';

  @override
  String get prices => 'Prices';

  @override
  String get initial_price => 'Initial price';

  @override
  String get resale_price => 'Resale Price';

  @override
  String get error_occurred => 'An Error Occurred';

  @override
  String get failed_load_projects =>
      'Could not load projects, please try again';

  @override
  String get no_projects => 'No Projects';

  @override
  String get no_projects_available =>
      'No projects currently available from this developer';

  @override
  String get choose_region => 'Choose Region';

  @override
  String get all_regions => 'All Regions';

  @override
  String get property_type => 'Property Type';

  @override
  String get all_label => 'All';

  @override
  String get agent_properties => 'Company Properties';

  @override
  String get developer_properties => 'Developer Properties';

  @override
  String get owner_properties => 'Owner Properties';

  @override
  String get failed_load_properties =>
      'Could not load properties, please try again';

  @override
  String get no_properties => 'No Properties';

  @override
  String get no_properties_available =>
      'No properties currently available from this agent';

  @override
  String get customer_reviews => 'Customer Reviews';

  @override
  String get previous_customer_ratings => 'Previous Customer Ratings';

  @override
  String get add_your_rating => 'Add Your Rating';

  @override
  String get share_your_experience => 'Share your experience...';

  @override
  String get send_rating => 'Send Rating';

  @override
  String get rating_sent_successfully => 'Rating sent successfully';

  @override
  String get excellent_five_stars => 'Excellent! ⭐';

  @override
  String get excellent_thumbs_up => 'Excellent 👍';

  @override
  String get good_ok_sign => 'Good 👌';

  @override
  String get acceptable_neutral => 'Acceptable 😐';

  @override
  String get poor_thumbs_down => 'Poor 👎';

  @override
  String get unit_label => 'Unit';

  @override
  String get developer_price => 'Developer Price';

  @override
  String get resale_label => 'Resale';

  @override
  String get price_not_specified => 'Price not specified';

  @override
  String get loading_text => 'Loading...';

  @override
  String get error_text => 'Error';

  @override
  String get no_data_available => 'No data available';

  @override
  String get contact_developer => 'Contact Developer';

  @override
  String get contact_company => 'Contact Company';

  @override
  String get featured_label => 'Featured';

  @override
  String get no_results => 'No Results';

  @override
  String get no_companies => 'No Companies';

  @override
  String no_search_results(Object keyword) {
    return 'We couldn\'t find results for \"$keyword\"\nTry searching with different words';
  }

  @override
  String get buy_addons => 'Buy Addons';

  @override
  String get buy_package => 'Buy Package';

  @override
  String get please_select_rating => 'Please select a rating from 1 to 5 stars';

  @override
  String get please_write_comment => 'Please write a comment or review';

  @override
  String get login_required_title => 'Login Required';

  @override
  String get login_required_for_rating =>
      'You must log in first to add a rating or review for the agent';

  @override
  String get rating_submission_error =>
      'An error occurred while submitting the rating';

  @override
  String get no_reviews_yet => 'No reviews yet';

  @override
  String get be_first_to_review => 'Be the first to review this agent';

  @override
  String get error_loading_reviews => 'Error loading reviews';

  @override
  String get retry_button => 'Retry';

  @override
  String get no_companies_available =>
      'No companies available currently\nPlease try again later';

  @override
  String get clear_search => 'Clear Search';

  @override
  String get real_estate_developer => 'Real Estate Developer';

  @override
  String get real_estate_broker => 'Real Estate Broker';

  @override
  String get loading_more => 'Loading more...';

  @override
  String get search_agent_developer => 'Search for agent or developer...';

  @override
  String get agents_developers => 'Agents & Developers';

  @override
  String get agents_label => 'Agents';

  @override
  String get developers_label => 'Developers';

  @override
  String get featured_agents => 'Featured Agents';

  @override
  String get featured_developers => 'Featured Developers';

  @override
  String added_to_favorites(String name) {
    return '$name added to favorites';
  }

  @override
  String removed_from_favorites(String name) {
    return '$name removed from favorites';
  }

  @override
  String get company_added_to_favorites => 'Company added to favorites';

  @override
  String get company_removed_from_favorites => 'Company removed from favorites';

  @override
  String get agent_added_to_favorites => 'Agent added to favorites';

  @override
  String get agent_removed_from_favorites => 'Agent removed from favorites';

  @override
  String get developer_added_to_favorites => 'Developer added to favorites';

  @override
  String get developer_removed_from_favorites =>
      'Developer removed from favorites';

  @override
  String get favorites_update_error =>
      'Error occurred while updating favorites';

  @override
  String get contact_via_whatsapp => 'Contact via WhatsApp';

  @override
  String get contact_via_phone => 'Contact via Phone';

  @override
  String get contact_via_email => 'Contact via Email';

  @override
  String get contact_form_subtitle =>
      'Please fill the following information to contact the company';

  @override
  String get contact_as_guest => 'Show data without login';

  @override
  String get continue_as_guest_subtitle =>
      'Enter your details to contact the company';

  @override
  String get login_first_title => 'Login';

  @override
  String get login_first_subtitle =>
      'Login to your account for a better experience';

  @override
  String get or_text => 'OR';

  @override
  String get choose_contact_method => 'Choose how you want to contact';

  @override
  String get or_login_first => 'Or login first';

  @override
  String get login_to_continue => 'Login';

  @override
  String get confirm_your_data => 'Confirm Your Data';

  @override
  String get confirm_data_subtitle =>
      'Please review your information before sending';

  @override
  String get your_name => 'Your Name';

  @override
  String get your_phone => 'Your Phone';

  @override
  String get edit_data => 'Edit';

  @override
  String get confirm_and_send => 'Confirm & Send';

  @override
  String get request_sent_successfully => 'Request Sent Successfully!';

  @override
  String get redirecting_now => 'Redirecting you now...';

  @override
  String get full_name => 'Full Name';

  @override
  String get country_code => 'Country Code';

  @override
  String get mobile_number => 'Mobile Number';

  @override
  String get name_required => 'Name is required';

  @override
  String get country_code_required => 'Country code is required';

  @override
  String get mobile_required => 'Mobile number is required';

  @override
  String get invalid_phone_number =>
      'Invalid phone number for selected country';

  @override
  String get send => 'Send';

  @override
  String get send_contact_request => 'Send Contact Request';

  @override
  String get cancel => 'Cancel';

  @override
  String get email_dialog_title => 'Email Address';

  @override
  String get email_dialog_subtitle =>
      'You can contact us via the following email';

  @override
  String get email_copied => 'Email copied to clipboard';

  @override
  String get copy_email => 'Copy';

  @override
  String get ok => 'OK';

  @override
  String get lead_sent_success => 'Contact request sent successfully';

  @override
  String get lead_sent_error =>
      'An error occurred while sending the contact request';

  @override
  String get lead_already_sent => 'Already sent before';

  @override
  String get contact_open_error => 'An error occurred while opening the app';

  @override
  String get phone_number_with_country => 'Phone Number with Country Code';

  @override
  String get offer_type => 'Offer Type';

  @override
  String get select_offer_type => 'Select Offer Type';

  @override
  String get please_select_offer_type => 'Please select offer type';

  @override
  String get sending => 'Sending...';

  @override
  String get offer_sent_successfully => 'Offer sent successfully';

  @override
  String get please_enter_phone_number => 'Please enter phone number';

  @override
  String get property_added_to_wishlist =>
      'Property added to wishlist successfully';

  @override
  String get property_removed_from_wishlist => 'Property removed from wishlist';

  @override
  String get project_added_to_wishlist =>
      'Project added to wishlist successfully';

  @override
  String get project_removed_from_wishlist => 'Project removed from wishlist';

  @override
  String get offer_submit_success =>
      'Your offer has been submitted successfully';

  @override
  String get message_submit_success =>
      'Your message has been sent successfully';

  @override
  String get rating_submit_success =>
      'Your rating has been submitted successfully';

  @override
  String get dashboard_banner_title_developer => 'Developer Dashboard';

  @override
  String get dashboard_banner_title_broker => 'Broker Dashboard';

  @override
  String get dashboard_banner_subtitle =>
      'Manage your properties, projects, and track your performance from the control panel';

  @override
  String get dashboard_banner_button => 'Go to Dashboard';

  @override
  String get favorites_not_available_for_vendors =>
      'Favorites feature is not available for developer and broker accounts';

  @override
  String get payment_plans => 'Payment Plans';

  @override
  String get installment_plan_1 => 'First Installment Plan';

  @override
  String get installment_plan_2 => 'Second Installment Plan';

  @override
  String get installment_plan_3 => 'Third Installment Plan';

  @override
  String get installment_plan_4 => 'Fourth Installment Plan';

  @override
  String get installment_plan_5 => 'Fifth Installment Plan';

  @override
  String get installment_plan_6 => 'Sixth Installment Plan';

  @override
  String get installment_plan_7 => 'Seventh Installment Plan';

  @override
  String get installment_plan_8 => 'Eighth Installment Plan';

  @override
  String get installment_plan_9 => 'Ninth Installment Plan';

  @override
  String get installment_plan_10 => 'Tenth Installment Plan';

  @override
  String get down_payment => 'Down Payment';

  @override
  String get installment_period => 'Installment Period';

  @override
  String get years => 'years';

  @override
  String get premium => 'Premium';

  @override
  String get view_map => 'View Map';

  @override
  String get master_plan => 'Master Plan';

  @override
  String get map_not_available => 'Map not available';

  @override
  String get cannot_open_map => 'Cannot open map';

  @override
  String get master_plan_not_available => 'Master plan not available';

  @override
  String get image_load_error => 'Failed to load image';

  @override
  String get project_status => 'Project Status';

  @override
  String get delivery_date => 'Delivery Date';

  @override
  String get total_units => 'Total Units';

  @override
  String get unit => 'Unit';

  @override
  String get green_area => 'Green Area';

  @override
  String get available_properties => 'Available Properties';

  @override
  String get project_details => 'Project Details';

  @override
  String get status_completed => 'Completed';

  @override
  String get status_under_construction => 'Under Construction';

  @override
  String get status_upcoming => 'Upcoming';

  @override
  String get amenities => 'Amenities';

  @override
  String get read_more => 'Read More';

  @override
  String get read_less => 'Read Less';

  @override
  String get confedential => 'Confedential';

  @override
  String get step => 'Step';

  @override
  String get of_text => 'of';

  @override
  String get select_purpose => 'Select Purpose';

  @override
  String get select_purpose_desc => 'Choose the purpose of adding the property';

  @override
  String get select_category => 'Select Category';

  @override
  String get select_category_desc => 'Choose the appropriate property category';

  @override
  String get select_property_type => 'Select Property Type';

  @override
  String get select_property_type_desc =>
      'Choose the type of property you want to add';

  @override
  String get select_location => 'Select Location';

  @override
  String get select_location_desc => 'Specify the property location accurately';

  @override
  String get country => 'Country';

  @override
  String get select_country => 'Select Country';

  @override
  String get city => 'City';

  @override
  String get select_city => 'Select City';

  @override
  String get region => 'Region';

  @override
  String get select_region => 'Select Region';

  @override
  String get sub_region => 'Sub Region';

  @override
  String get select_sub_region => 'Select Sub Region';

  @override
  String get optional => 'Optional';

  @override
  String get property_details => 'Property Details';

  @override
  String get property_details_desc =>
      'Enter property details in both languages';

  @override
  String get title_en => 'Title (English)';

  @override
  String get enter_title_en => 'Enter title in English';

  @override
  String get title_ar => 'Title (Arabic)';

  @override
  String get enter_title_ar => 'Enter title in Arabic';

  @override
  String get address_en => 'Address (English)';

  @override
  String get enter_address_en => 'Enter address in English';

  @override
  String get address_ar => 'Address (Arabic)';

  @override
  String get enter_address_ar => 'Enter address in Arabic';

  @override
  String get description_en => 'Description (English)';

  @override
  String get enter_description_en => 'Enter property description in English';

  @override
  String get description_ar => 'Description (Arabic)';

  @override
  String get enter_description_ar => 'Enter property description in Arabic';

  @override
  String get video_url => 'Video URL';

  @override
  String get enter_video_url => 'Enter YouTube video URL';

  @override
  String get location_iframe => 'Location Code';

  @override
  String get enter_location_iframe => 'Enter location iframe code';

  @override
  String get property_specs => 'Property Specifications';

  @override
  String get property_specs_desc => 'Enter detailed property specifications';

  @override
  String get no_inputs_required => 'No specifications required for this type';

  @override
  String get finishing_type => 'Finishing Type';

  @override
  String get reception_floor_type => 'Reception Floor Type';

  @override
  String get amenities_desc =>
      'Select the amenities and services available in the property';

  @override
  String get property_images => 'Property Images';

  @override
  String get property_images_desc => 'Add property images to attract buyers';

  @override
  String get primary_image => 'Primary Image';

  @override
  String get slider_images => 'Additional Images';

  @override
  String get select_image_source => 'Select Image Source';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get tap_to_add_image => 'Tap to add image';

  @override
  String get add => 'Add';

  @override
  String get pricing => 'Pricing';

  @override
  String get pricing_desc => 'Set the property price and sale method';

  @override
  String get for_what => 'Offer Type';

  @override
  String get for_sale => 'For Sale';

  @override
  String get for_rent => 'For Rent';

  @override
  String get for_both => 'Sale & Rent';

  @override
  String get select_currency => 'Select Currency';

  @override
  String get sale_price => 'Sale Price';

  @override
  String get rent_price => 'Rent Price';

  @override
  String get rent_duration => 'Rent Duration';

  @override
  String get priority => 'Priority';

  @override
  String get normal => 'Normal';

  @override
  String get review_property => 'Review Property';

  @override
  String get review_property_desc => 'Review property data before submission';

  @override
  String get property_info => 'Property Info';

  @override
  String get purpose => 'Purpose';

  @override
  String get category => 'Category';

  @override
  String get details => 'Details';

  @override
  String get finishing => 'Finishing';

  @override
  String get selected_amenities => 'Selected Amenities';

  @override
  String get amenities_selected => 'amenities selected';

  @override
  String get images => 'Images';

  @override
  String get uploaded => 'Uploaded';

  @override
  String get not_uploaded => 'Not Uploaded';

  @override
  String get images_uploaded => 'images uploaded';

  @override
  String get ready_to_submit =>
      'Property is ready to submit, press Submit to continue';

  @override
  String get most_searched_this_week => 'Most searched this week';

  @override
  String get quick_search_suggestions => 'Quick search suggestions';

  @override
  String get trending_now => 'Trending Now';

  @override
  String get add_property => 'Add Property';

  @override
  String get login_to_add_property => 'Login to Add Property';

  @override
  String get login_to_add_property_desc =>
      'You need to login first to add your property and access all features';

  @override
  String get add_properties_easily => 'Add your properties easily';

  @override
  String get show_to_thousands => 'Show your properties to thousands';

  @override
  String get track_property_stats => 'Track your property stats';

  @override
  String get normal_properties => 'Normal';

  @override
  String get featured_properties => 'Featured';

  @override
  String get no_active_package => 'No active package';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get submit => 'Submit';

  @override
  String get fill_all_details => 'Fill all details';

  @override
  String get check_title_validity => 'Check title validity';

  @override
  String get check_address_validity => 'Check address validity';

  @override
  String get check_description_validity => 'Check description validity';

  @override
  String get select_location_error => 'Select location';

  @override
  String get select_purpose_error => 'Select purpose';

  @override
  String get select_category_error => 'Select category';

  @override
  String get select_property_type_error => 'Select property type';

  @override
  String get select_finishing_error => 'Select finishing';

  @override
  String get select_primary_image_error => 'Select primary image';

  @override
  String get fill_pricing_error => 'Fill pricing';

  @override
  String get property_location => 'Property Location';

  @override
  String get select_property_location => 'Select Property Location';

  @override
  String get location_selected => 'Location Selected';

  @override
  String get select_location_from_map => 'Select property location from map';

  @override
  String get tap_to_change_location => 'Tap to change location';

  @override
  String get tap_to_open_map => 'Tap to open map';

  @override
  String get remove_location => 'Remove Location';

  @override
  String get selected_coordinates => 'Selected Coordinates';

  @override
  String get move_map_to_select => 'Move the map to select location';

  @override
  String get confirm_location => 'Confirm Location';

  @override
  String get arabic_only_error => 'This field accepts Arabic only';

  @override
  String get english_only_error => 'This field accepts English only';

  @override
  String get title_min_length_error => 'Title must be at least 5 characters';

  @override
  String get title_max_length_error => 'Title must not exceed 100 characters';

  @override
  String get address_min_length_error =>
      'Address must be at least 5 characters';

  @override
  String get address_max_length_error =>
      'Address must not exceed 200 characters';

  @override
  String get description_min_length_error =>
      'Description must be at least 20 characters';

  @override
  String get description_max_length_error =>
      'Description must not exceed 2000 characters';

  @override
  String get no_sub_regions_available => 'No sub-regions available';

  @override
  String get rent_3_months => '3 Months';

  @override
  String get rent_6_months => '6 Months';

  @override
  String get rent_9_months => '9 Months';

  @override
  String get remaining_count => 'Left';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get success_title => 'Success!';

  @override
  String get property_review_notice =>
      'Property will be reviewed by admin before publishing';

  @override
  String get add_another => 'Add Another';

  @override
  String get home => 'Home';

  @override
  String get quota_exhausted_title => 'Property Quota Exhausted';

  @override
  String get quota_exhausted_message =>
      'You have used all available properties in your current package. Upgrade your package to add more properties.';

  @override
  String get upgrade_package => 'Upgrade Package';

  @override
  String get no_quota_available => 'No properties available to add';

  @override
  String get drawer_addons => 'Buy Addons';

  @override
  String get addons_header_title => 'Boost Your Package';

  @override
  String get addons_header_subtitle =>
      'Add more features to your current package';

  @override
  String get items => 'items';

  @override
  String get per_unit => 'unit';

  @override
  String get checkout => 'Checkout';

  @override
  String get order_summary => 'Order Summary';

  @override
  String get total => 'Total';

  @override
  String get payment_method => 'Payment Method';

  @override
  String get cash => 'Cash';

  @override
  String get visa => 'Visa';

  @override
  String get confirm_purchase => 'Confirm Purchase';

  @override
  String get addons_purchase_success_title => 'Purchase Successful!';

  @override
  String get addons_purchase_success_message =>
      'Your addons have been purchased successfully. Please wait for admin review to activate them.';

  @override
  String get addons_review_notice =>
      'Your request is under review. Addons will be activated after admin approval.';

  @override
  String get done => 'Done';

  @override
  String get search_properties_hint => 'Search properties...';

  @override
  String get no_properties_found => 'No Properties Found';

  @override
  String get searchJobs => 'Search Jobs';

  @override
  String get searchJobsHint => 'Search for a job...';

  @override
  String get jobDetails => 'Job Details';

  @override
  String get jobDescription => 'Job Description';

  @override
  String get jobType => 'Job Type';

  @override
  String get workPlace => 'Work Place';

  @override
  String get experience => 'Experience';

  @override
  String get jobSector => 'Job Sector';

  @override
  String get responsibilities => 'Responsibilities';

  @override
  String get qualifications => 'Qualifications';

  @override
  String get companyInfo => 'Company Information';

  @override
  String get companyLocation => 'Company Location';

  @override
  String get applyForJob => 'Apply for Job';

  @override
  String get alreadyApplied => 'Already Applied';

  @override
  String get enterYourName => 'Enter your full name';

  @override
  String get enterYourPhone => 'Enter your phone number';

  @override
  String get enterYourEmail => 'Enter your email address';

  @override
  String get yearsOfExperience => 'Years of Experience';

  @override
  String get enterYearsOfExperience => 'Enter years of experience';

  @override
  String get uploadCV => 'Upload CV';

  @override
  String get selectCVFile => 'Select CV file';

  @override
  String get supportedFormats => 'PDF, DOC, DOCX';

  @override
  String get pleaseUploadCV => 'Please upload your CV';

  @override
  String get submitApplication => 'Submit Application';

  @override
  String get applicationSubmitted => 'Application Submitted!';

  @override
  String get applicationSuccessMessage =>
      'Your application has been submitted successfully. We will contact you soon.';

  @override
  String get applicationFailed =>
      'Failed to submit application. Please try again.';

  @override
  String get invalidEmail => 'Please enter a valid email address';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get moreJobsFrom => 'More Jobs from';

  @override
  String get salary => 'Salary';

  @override
  String get negotiableSalary => 'Negotiable Salary';

  @override
  String get allWorkPlaces => 'All Work Places';

  @override
  String get allCategories => 'All Categories';

  @override
  String get allJobTypes => 'All Job Types';

  @override
  String get filterJobs => 'Filter Jobs';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get clearAll => 'Clear All';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String get experienceRange => 'Experience Range';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get noJobsFound => 'No jobs found';

  @override
  String get noMatchingJobs => 'No matching jobs found';

  @override
  String get tryDifferentSearch =>
      'Try adjusting your search criteria or filters';

  @override
  String get clearAllFilters => 'Clear All Filters';

  @override
  String jobsFoundCount(int count) {
    return 'Found $count jobs';
  }

  @override
  String jobsCount(int count) {
    return '$count jobs';
  }

  @override
  String get properties => 'Properties';

  @override
  String get viewDetails => 'View Details';

  @override
  String get jobCategory => 'Job Category';

  @override
  String get noOptionsAvailable => 'No options available';

  @override
  String get errorLoadingJobs => 'Error loading jobs';

  @override
  String get jobApplicationTitle => 'Job Application';

  @override
  String get jobApplicationSuccess =>
      'Your application has been submitted successfully!\nWe will contact you soon.';

  @override
  String get selectCountry => 'Select Country';

  @override
  String get selectCity => 'Select City';

  @override
  String get selectRegion => 'Select Region';

  @override
  String get number_of_applicants => 'Number of Applicants';

  @override
  String get urgent => 'Urgent';

  @override
  String get since => 'Since';

  @override
  String get skills => 'Skills';

  @override
  String get egp => 'EGP';

  @override
  String get datePosted => 'Date Posted';

  @override
  String get lastHour => 'Last Hour';

  @override
  String get last24Hours => 'Last 24 Hours';

  @override
  String get last2Days => 'Last 2 Days';

  @override
  String get lastWeek => 'Last Week';

  @override
  String get lastMonth => 'Last Month';

  @override
  String get last3Months => 'Last 3 Months';

  @override
  String get last6Months => 'Last 6 Months';

  @override
  String get lastYear => 'Last Year';

  @override
  String get cannot_contact_own_property =>
      'You cannot contact yourself on your own property';

  @override
  String get chat_title => 'Chats';

  @override
  String get guest => 'Guest';

  @override
  String get chat_locked_message => 'Locked chat';

  @override
  String get chat_property_inquiry => 'Property inquiry';

  @override
  String get chat_no_messages => 'No messages';

  @override
  String get chat_type_message => 'Type your message...';

  @override
  String get chat_cannot_reply => 'You cannot reply to this chat';

  @override
  String get chat_unlock_title => 'Unlock Chat';

  @override
  String get chat_unlock_description =>
      'A credit will be deducted from your package to unlock this chat and access client details';

  @override
  String get chat_unlock_warning =>
      'One credit will be deducted from your package';

  @override
  String get chat_unlock_button => 'Unlock';

  @override
  String get chat_unlocked_success => 'Chat unlocked successfully';

  @override
  String get chat_locked_banner =>
      'This chat is locked. Unlock it to access client details';

  @override
  String get chat_no_conversations => 'No conversations';

  @override
  String get chat_no_conversations_desc =>
      'Conversations with clients interested in your properties will appear here';

  @override
  String get chat_no_messages_yet => 'No messages yet';

  @override
  String get chat_start_conversation =>
      'Start the conversation by sending a message';

  @override
  String get chat_new_messages => 'New messages';

  @override
  String get no_package_for_chat =>
      'You need to subscribe to a package to unlock chats and access client details';

  @override
  String get no_messages_quota_title => 'Messages Quota Exhausted';

  @override
  String get no_messages_quota_description =>
      'You have used all available messages in your package. Upgrade your package to get more';

  @override
  String get view_packages => 'View Packages';

  @override
  String get login_required => 'Please login first';

  @override
  String get no_package_title => 'No Active Package';

  @override
  String get no_package_addons_description =>
      'You need to subscribe to a package to purchase add-ons. Subscribe now and enjoy exclusive features!';

  @override
  String get package_feature_properties => 'Add multiple properties';

  @override
  String get package_feature_featured => 'Featured properties on homepage';

  @override
  String get package_feature_addons => 'Purchase add-ons to boost visibility';

  @override
  String get buy_package_now => 'Subscribe to a Package Now';

  @override
  String get browse_packages => 'Browse Available Packages';

  @override
  String get search_results => 'Search Results';

  @override
  String get advanced_filters => 'Advanced Filters';

  @override
  String get clear_filters => 'Clear Filters';

  @override
  String get clear_all => 'Clear All';

  @override
  String get apply_filters => 'Apply Filters';

  @override
  String get try_different_filters =>
      'Try changing filters or search with different keywords';

  @override
  String get no_more_results => 'No more results';

  @override
  String get listing_type => 'Listing Type';

  @override
  String get price_range => 'Price Range';

  @override
  String get min_price => 'Min Price';

  @override
  String get max_price => 'Max Price';

  @override
  String get area_range => 'Area Range';

  @override
  String get min_area => 'Min Area';

  @override
  String get max_area => 'Max Area';

  @override
  String get search_for_your_property => 'Search for your property';

  @override
  String get total_label => 'Total';

  @override
  String get featured_label_search => 'Featured';

  @override
  String get normal_label => 'Normal';

  @override
  String get search_results_title => 'Search Results';

  @override
  String get properties_available => 'properties available';

  @override
  String get clear_label => 'Clear';

  @override
  String get no_results_found => 'No results';

  @override
  String get try_changing_search_criteria =>
      'Try changing search criteria for more results';

  @override
  String get edit_search => 'Edit search';

  @override
  String get error_occurred_label => 'Error occurred';

  @override
  String get retry_label => 'Retry';

  @override
  String get advanced_filter => 'Advanced filter';

  @override
  String get advanced_search_title => 'Advanced Search';

  @override
  String get property_label_search => 'Property';

  @override
  String get search_by_keyword => 'Search by keyword...';

  @override
  String get property_type_label => 'Property Type';

  @override
  String get loading_label => 'Loading...';

  @override
  String get offer_type_label => 'Offer Type';

  @override
  String get region_label => 'Region';

  @override
  String get select_region_label => 'Select Region';

  @override
  String get finishing_label => 'Finishing';

  @override
  String get currency_label => 'Currency';

  @override
  String get purpose_label => 'Purpose';

  @override
  String get amenities_label => 'Amenities';

  @override
  String get select_amenities => 'Select Amenities';

  @override
  String amenities_selected_count(int count) {
    return '$count amenities selected';
  }

  @override
  String get area_sqm => 'Area (sqm)';

  @override
  String get from_label => 'From';

  @override
  String get to_label => 'To';

  @override
  String get price_label => 'Price';

  @override
  String get clear_all_label => 'Clear All';

  @override
  String get show_results => 'Show Results';

  @override
  String get clear_selection => 'Clear Selection';

  @override
  String get search_for_region => 'Search for region...';

  @override
  String get confirm_label => 'Confirm';

  @override
  String get one_room => 'One';

  @override
  String get two_rooms => 'Two';

  @override
  String get three_rooms => 'Three';

  @override
  String get four_rooms => 'Four';

  @override
  String get five_rooms => 'Five';

  @override
  String get more_than_six => 'More than 6';
}
