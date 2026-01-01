// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `No internet connection`
  String get error_no_internet_connection {
    return Intl.message(
      'No internet connection',
      name: 'error_no_internet_connection',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection and try again`
  String get error_no_internet_connection_desc {
    return Intl.message(
      'Please check your internet connection and try again',
      name: 'error_no_internet_connection_desc',
      desc: '',
      args: [],
    );
  }

  /// `Connection timeout`
  String get error_connection_timeout {
    return Intl.message(
      'Connection timeout',
      name: 'error_connection_timeout',
      desc: '',
      args: [],
    );
  }

  /// `The connection took too long to establish. Please try again`
  String get error_connection_timeout_desc {
    return Intl.message(
      'The connection took too long to establish. Please try again',
      name: 'error_connection_timeout_desc',
      desc: '',
      args: [],
    );
  }

  /// `Receive timeout`
  String get error_receive_timeout {
    return Intl.message(
      'Receive timeout',
      name: 'error_receive_timeout',
      desc: '',
      args: [],
    );
  }

  /// `The server took too long to respond. Please try again`
  String get error_receive_timeout_desc {
    return Intl.message(
      'The server took too long to respond. Please try again',
      name: 'error_receive_timeout_desc',
      desc: '',
      args: [],
    );
  }

  /// `Send timeout`
  String get error_send_timeout {
    return Intl.message(
      'Send timeout',
      name: 'error_send_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Failed to send data to the server. Please try again`
  String get error_send_timeout_desc {
    return Intl.message(
      'Failed to send data to the server. Please try again',
      name: 'error_send_timeout_desc',
      desc: '',
      args: [],
    );
  }

  /// `Server error`
  String get error_server_error {
    return Intl.message(
      'Server error',
      name: 'error_server_error',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong on the server. Please try again later`
  String get error_server_error_desc {
    return Intl.message(
      'Something went wrong on the server. Please try again later',
      name: 'error_server_error_desc',
      desc: '',
      args: [],
    );
  }

  /// `Internal server error`
  String get error_internal_server_error {
    return Intl.message(
      'Internal server error',
      name: 'error_internal_server_error',
      desc: '',
      args: [],
    );
  }

  /// `The server encountered an internal error. Please try again later`
  String get error_internal_server_error_desc {
    return Intl.message(
      'The server encountered an internal error. Please try again later',
      name: 'error_internal_server_error_desc',
      desc: '',
      args: [],
    );
  }

  /// `Bad gateway`
  String get error_bad_gateway {
    return Intl.message(
      'Bad gateway',
      name: 'error_bad_gateway',
      desc: '',
      args: [],
    );
  }

  /// `The server received an invalid response. Please try again later`
  String get error_bad_gateway_desc {
    return Intl.message(
      'The server received an invalid response. Please try again later',
      name: 'error_bad_gateway_desc',
      desc: '',
      args: [],
    );
  }

  /// `Service unavailable`
  String get error_service_unavailable {
    return Intl.message(
      'Service unavailable',
      name: 'error_service_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `The service is temporarily unavailable. Please try again later`
  String get error_service_unavailable_desc {
    return Intl.message(
      'The service is temporarily unavailable. Please try again later',
      name: 'error_service_unavailable_desc',
      desc: '',
      args: [],
    );
  }

  /// `Gateway timeout`
  String get error_gateway_timeout {
    return Intl.message(
      'Gateway timeout',
      name: 'error_gateway_timeout',
      desc: '',
      args: [],
    );
  }

  /// `The gateway timed out. Please try again later`
  String get error_gateway_timeout_desc {
    return Intl.message(
      'The gateway timed out. Please try again later',
      name: 'error_gateway_timeout_desc',
      desc: '',
      args: [],
    );
  }

  /// `Bad request`
  String get error_bad_request {
    return Intl.message(
      'Bad request',
      name: 'error_bad_request',
      desc: '',
      args: [],
    );
  }

  /// `You have not added any properties to your favorites.`
  String get properties_empty_message_favourite {
    return Intl.message(
      'You have not added any properties to your favorites.',
      name: 'properties_empty_message_favourite',
      desc: '',
      args: [],
    );
  }

  /// `The request contains invalid data. Please check your input`
  String get error_bad_request_desc {
    return Intl.message(
      'The request contains invalid data. Please check your input',
      name: 'error_bad_request_desc',
      desc: '',
      args: [],
    );
  }

  /// `Unauthorized`
  String get error_unauthorized {
    return Intl.message(
      'Unauthorized',
      name: 'error_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `You are not authorized to access this resource. Please login again`
  String get error_unauthorized_desc {
    return Intl.message(
      'You are not authorized to access this resource. Please login again',
      name: 'error_unauthorized_desc',
      desc: '',
      args: [],
    );
  }

  /// `Access denied`
  String get error_forbidden {
    return Intl.message(
      'Access denied',
      name: 'error_forbidden',
      desc: '',
      args: [],
    );
  }

  /// `You don't have permission to access this resource`
  String get error_forbidden_desc {
    return Intl.message(
      'You don\'t have permission to access this resource',
      name: 'error_forbidden_desc',
      desc: '',
      args: [],
    );
  }

  /// `Not found`
  String get error_not_found {
    return Intl.message(
      'Not found',
      name: 'error_not_found',
      desc: '',
      args: [],
    );
  }

  /// `The requested resource was not found`
  String get error_not_found_desc {
    return Intl.message(
      'The requested resource was not found',
      name: 'error_not_found_desc',
      desc: '',
      args: [],
    );
  }

  /// `Method not allowed`
  String get error_method_not_allowed {
    return Intl.message(
      'Method not allowed',
      name: 'error_method_not_allowed',
      desc: '',
      args: [],
    );
  }

  /// `This method is not allowed for this resource`
  String get error_method_not_allowed_desc {
    return Intl.message(
      'This method is not allowed for this resource',
      name: 'error_method_not_allowed_desc',
      desc: '',
      args: [],
    );
  }

  /// `Not acceptable`
  String get error_not_acceptable {
    return Intl.message(
      'Not acceptable',
      name: 'error_not_acceptable',
      desc: '',
      args: [],
    );
  }

  /// `The request is not acceptable`
  String get error_not_acceptable_desc {
    return Intl.message(
      'The request is not acceptable',
      name: 'error_not_acceptable_desc',
      desc: '',
      args: [],
    );
  }

  /// `Request timeout`
  String get error_request_timeout {
    return Intl.message(
      'Request timeout',
      name: 'error_request_timeout',
      desc: '',
      args: [],
    );
  }

  /// `The request timed out. Please try again`
  String get error_request_timeout_desc {
    return Intl.message(
      'The request timed out. Please try again',
      name: 'error_request_timeout_desc',
      desc: '',
      args: [],
    );
  }

  /// `Conflict`
  String get error_conflict {
    return Intl.message('Conflict', name: 'error_conflict', desc: '', args: []);
  }

  /// `There is a conflict with the current state of the resource`
  String get error_conflict_desc {
    return Intl.message(
      'There is a conflict with the current state of the resource',
      name: 'error_conflict_desc',
      desc: '',
      args: [],
    );
  }

  /// `Resource gone`
  String get error_gone {
    return Intl.message(
      'Resource gone',
      name: 'error_gone',
      desc: '',
      args: [],
    );
  }

  /// `The requested resource is no longer available`
  String get error_gone_desc {
    return Intl.message(
      'The requested resource is no longer available',
      name: 'error_gone_desc',
      desc: '',
      args: [],
    );
  }

  /// `Length required`
  String get error_length_required {
    return Intl.message(
      'Length required',
      name: 'error_length_required',
      desc: '',
      args: [],
    );
  }

  /// `The request must specify the content length`
  String get error_length_required_desc {
    return Intl.message(
      'The request must specify the content length',
      name: 'error_length_required_desc',
      desc: '',
      args: [],
    );
  }

  /// `Precondition failed`
  String get error_precondition_failed {
    return Intl.message(
      'Precondition failed',
      name: 'error_precondition_failed',
      desc: '',
      args: [],
    );
  }

  /// `One or more preconditions failed`
  String get error_precondition_failed_desc {
    return Intl.message(
      'One or more preconditions failed',
      name: 'error_precondition_failed_desc',
      desc: '',
      args: [],
    );
  }

  /// `Payload too large`
  String get error_payload_too_large {
    return Intl.message(
      'Payload too large',
      name: 'error_payload_too_large',
      desc: '',
      args: [],
    );
  }

  /// `The request payload is too large`
  String get error_payload_too_large_desc {
    return Intl.message(
      'The request payload is too large',
      name: 'error_payload_too_large_desc',
      desc: '',
      args: [],
    );
  }

  /// `URI too long`
  String get error_uri_too_long {
    return Intl.message(
      'URI too long',
      name: 'error_uri_too_long',
      desc: '',
      args: [],
    );
  }

  /// `The request URI is too long`
  String get error_uri_too_long_desc {
    return Intl.message(
      'The request URI is too long',
      name: 'error_uri_too_long_desc',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while sending the contact request`
  String get lead_send_error {
    return Intl.message(
      'An error occurred while sending the contact request',
      name: 'lead_send_error',
      desc: '',
      args: [],
    );
  }

  /// `Lead information collected successfully`
  String get lead_info_collected {
    return Intl.message(
      'Lead information collected successfully',
      name: 'lead_info_collected',
      desc: '',
      args: [],
    );
  }

  /// `Contact information saved offline`
  String get lead_offline_mode {
    return Intl.message(
      'Contact information saved offline',
      name: 'lead_offline_mode',
      desc: '',
      args: [],
    );
  }

  /// `Unsupported media type`
  String get error_unsupported_media_type {
    return Intl.message(
      'Unsupported media type',
      name: 'error_unsupported_media_type',
      desc: '',
      args: [],
    );
  }

  /// `The media type is not supported`
  String get error_unsupported_media_type_desc {
    return Intl.message(
      'The media type is not supported',
      name: 'error_unsupported_media_type_desc',
      desc: '',
      args: [],
    );
  }

  /// `Range not satisfiable`
  String get error_range_not_satisfiable {
    return Intl.message(
      'Range not satisfiable',
      name: 'error_range_not_satisfiable',
      desc: '',
      args: [],
    );
  }

  /// `The requested range cannot be satisfied`
  String get error_range_not_satisfiable_desc {
    return Intl.message(
      'The requested range cannot be satisfied',
      name: 'error_range_not_satisfiable_desc',
      desc: '',
      args: [],
    );
  }

  /// `Expectation failed`
  String get error_expectation_failed {
    return Intl.message(
      'Expectation failed',
      name: 'error_expectation_failed',
      desc: '',
      args: [],
    );
  }

  /// `The expectation given in the request header field could not be met`
  String get error_expectation_failed_desc {
    return Intl.message(
      'The expectation given in the request header field could not be met',
      name: 'error_expectation_failed_desc',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests`
  String get error_too_many_requests {
    return Intl.message(
      'Too many requests',
      name: 'error_too_many_requests',
      desc: '',
      args: [],
    );
  }

  /// `You have sent too many requests. Please try again later`
  String get error_too_many_requests_desc {
    return Intl.message(
      'You have sent too many requests. Please try again later',
      name: 'error_too_many_requests_desc',
      desc: '',
      args: [],
    );
  }

  /// `Unknown error`
  String get error_unknown {
    return Intl.message(
      'Unknown error',
      name: 'error_unknown',
      desc: '',
      args: [],
    );
  }

  /// `An unknown error occurred. Please try again`
  String get error_unknown_desc {
    return Intl.message(
      'An unknown error occurred. Please try again',
      name: 'error_unknown_desc',
      desc: '',
      args: [],
    );
  }

  /// `Request cancelled`
  String get error_cancelled {
    return Intl.message(
      'Request cancelled',
      name: 'error_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `The request was cancelled`
  String get error_cancelled_desc {
    return Intl.message(
      'The request was cancelled',
      name: 'error_cancelled_desc',
      desc: '',
      args: [],
    );
  }

  /// `Error occurred`
  String get error_other {
    return Intl.message(
      'Error occurred',
      name: 'error_other',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred. Please try again`
  String get error_other_desc {
    return Intl.message(
      'An error occurred. Please try again',
      name: 'error_other_desc',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Contact Support`
  String get contact_support {
    return Intl.message(
      'Contact Support',
      name: 'contact_support',
      desc: '',
      args: [],
    );
  }

  /// `Go Back`
  String get go_back {
    return Intl.message('Go Back', name: 'go_back', desc: '', args: []);
  }

  /// `Refresh`
  String get refresh {
    return Intl.message('Refresh', name: 'refresh', desc: '', args: []);
  }

  /// `Check Connection`
  String get check_connection {
    return Intl.message(
      'Check Connection',
      name: 'check_connection',
      desc: '',
      args: [],
    );
  }

  /// `Property Specifications`
  String get propertySpecs {
    return Intl.message(
      'Property Specifications',
      name: 'propertySpecs',
      desc: '',
      args: [],
    );
  }

  /// `Bedrooms`
  String get bedrooms {
    return Intl.message('Bedrooms', name: 'bedrooms', desc: '', args: []);
  }

  /// `Bathrooms`
  String get bathrooms {
    return Intl.message('Bathrooms', name: 'bathrooms', desc: '', args: []);
  }

  /// `Area`
  String get area {
    return Intl.message('Area', name: 'area', desc: '', args: []);
  }

  /// `Floor`
  String get floor {
    return Intl.message('Floor', name: 'floor', desc: '', args: []);
  }

  /// `Furnished`
  String get furnished {
    return Intl.message('Furnished', name: 'furnished', desc: '', args: []);
  }

  /// `Property Type`
  String get propertyType {
    return Intl.message(
      'Property Type',
      name: 'propertyType',
      desc: '',
      args: [],
    );
  }

  /// `Finishing Level`
  String get finishingLevel {
    return Intl.message(
      'Finishing Level',
      name: 'finishingLevel',
      desc: '',
      args: [],
    );
  }

  /// `Finishing Type`
  String get finishingType {
    return Intl.message(
      'Finishing Type',
      name: 'finishingType',
      desc: '',
      args: [],
    );
  }

  /// `Features & Services`
  String get featuresAndServices {
    return Intl.message(
      'Features & Services',
      name: 'featuresAndServices',
      desc: '',
      args: [],
    );
  }

  /// `View Profile`
  String get viewProfile {
    return Intl.message(
      'View Profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call {
    return Intl.message('Call', name: 'call', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `WhatsApp`
  String get whatsapp {
    return Intl.message('WhatsApp', name: 'whatsapp', desc: '', args: []);
  }

  /// `Contact Agency`
  String get contactAgency {
    return Intl.message(
      'Contact Agency',
      name: 'contactAgency',
      desc: '',
      args: [],
    );
  }

  /// `Submit Offer`
  String get submitOffer {
    return Intl.message(
      'Submit Offer',
      name: 'submitOffer',
      desc: '',
      args: [],
    );
  }

  /// `Send Message`
  String get sendMessageTab {
    return Intl.message(
      'Send Message',
      name: 'sendMessageTab',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get rating {
    return Intl.message('Rating', name: 'rating', desc: '', args: []);
  }

  /// `Submit Your Offer Now`
  String get submitOfferNow {
    return Intl.message(
      'Submit Your Offer Now',
      name: 'submitOfferNow',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Enter your full name`
  String get enterFullName {
    return Intl.message(
      'Enter your full name',
      name: 'enterFullName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get pleaseEnterName {
    return Intl.message(
      'Please enter your name',
      name: 'pleaseEnterName',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enterPhoneNumber {
    return Intl.message(
      'Enter your phone number',
      name: 'enterPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter phone number`
  String get pleaseEnterPhone {
    return Intl.message(
      'Please enter phone number',
      name: 'pleaseEnterPhone',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address`
  String get enterEmail {
    return Intl.message(
      'Enter your email address',
      name: 'enterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter email address`
  String get pleaseEnterEmail {
    return Intl.message(
      'Please enter email address',
      name: 'pleaseEnterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Property`
  String get property {
    return Intl.message('Property', name: 'property', desc: '', args: []);
  }

  /// `Project Properties`
  String get project_properties {
    return Intl.message(
      'Project Properties',
      name: 'project_properties',
      desc: '',
      args: [],
    );
  }

  /// `Favourite Companies`
  String get favourite_companies {
    return Intl.message(
      'Favourite Companies',
      name: 'favourite_companies',
      desc: '',
      args: [],
    );
  }

  /// `Favourite Properties`
  String get favourite_properties {
    return Intl.message(
      'Favourite Properties',
      name: 'favourite_properties',
      desc: '',
      args: [],
    );
  }

  /// `Offer Amount`
  String get offerAmount {
    return Intl.message(
      'Offer Amount',
      name: 'offerAmount',
      desc: '',
      args: [],
    );
  }

  /// `Enter your offer amount`
  String get enterOfferAmount {
    return Intl.message(
      'Enter your offer amount',
      name: 'enterOfferAmount',
      desc: '',
      args: [],
    );
  }

  /// `Please enter offer amount`
  String get pleaseEnterOffer {
    return Intl.message(
      'Please enter offer amount',
      name: 'pleaseEnterOffer',
      desc: '',
      args: [],
    );
  }

  /// `Send Offer`
  String get sendOffer {
    return Intl.message('Send Offer', name: 'sendOffer', desc: '', args: []);
  }

  /// `Offer sent successfully`
  String get offerSentSuccessfully {
    return Intl.message(
      'Offer sent successfully',
      name: 'offerSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Send Your Message`
  String get sendYourMessage {
    return Intl.message(
      'Send Your Message',
      name: 'sendYourMessage',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Enter your name`
  String get enterName {
    return Intl.message(
      'Enter your name',
      name: 'enterName',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get message {
    return Intl.message('Message', name: 'message', desc: '', args: []);
  }

  /// `Write your message here...`
  String get writeMessageHere {
    return Intl.message(
      'Write your message here...',
      name: 'writeMessageHere',
      desc: '',
      args: [],
    );
  }

  /// `Please write a message`
  String get pleaseWriteMessage {
    return Intl.message(
      'Please write a message',
      name: 'pleaseWriteMessage',
      desc: '',
      args: [],
    );
  }

  /// `Send Message`
  String get sendMessageButton {
    return Intl.message(
      'Send Message',
      name: 'sendMessageButton',
      desc: '',
      args: [],
    );
  }

  /// `Message sent successfully`
  String get messageSentSuccessfully {
    return Intl.message(
      'Message sent successfully',
      name: 'messageSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Rate This Property`
  String get rateThisProperty {
    return Intl.message(
      'Rate This Property',
      name: 'rateThisProperty',
      desc: '',
      args: [],
    );
  }

  /// `Choose Rating`
  String get chooseRating {
    return Intl.message(
      'Choose Rating',
      name: 'chooseRating',
      desc: '',
      args: [],
    );
  }

  /// `out of 5`
  String get outOf5 {
    return Intl.message('out of 5', name: 'outOf5', desc: '', args: []);
  }

  /// `Your Comment`
  String get yourComment {
    return Intl.message(
      'Your Comment',
      name: 'yourComment',
      desc: '',
      args: [],
    );
  }

  /// `Write your comment here...`
  String get writeCommentHere {
    return Intl.message(
      'Write your comment here...',
      name: 'writeCommentHere',
      desc: '',
      args: [],
    );
  }

  /// `Please write a comment`
  String get pleaseWriteComment {
    return Intl.message(
      'Please write a comment',
      name: 'pleaseWriteComment',
      desc: '',
      args: [],
    );
  }

  /// `Send Rating`
  String get sendRating {
    return Intl.message('Send Rating', name: 'sendRating', desc: '', args: []);
  }

  /// `Rating sent successfully`
  String get ratingSentSuccessfully {
    return Intl.message(
      'Rating sent successfully',
      name: 'ratingSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a rating`
  String get pleaseChooseRating {
    return Intl.message(
      'Please choose a rating',
      name: 'pleaseChooseRating',
      desc: '',
      args: [],
    );
  }

  /// `For Sale`
  String get forSale {
    return Intl.message('For Sale', name: 'forSale', desc: '', args: []);
  }

  /// `For Rent`
  String get forRent {
    return Intl.message('For Rent', name: 'forRent', desc: '', args: []);
  }

  /// `Similar Properties`
  String get similarProperties {
    return Intl.message(
      'Similar Properties',
      name: 'similarProperties',
      desc: '',
      args: [],
    );
  }

  /// `Property Description`
  String get propertyDescription {
    return Intl.message(
      'Property Description',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Monthly`
  String get monthly {
    return Intl.message('Monthly', name: 'monthly', desc: '', args: []);
  }

  /// `Yearly`
  String get yearly {
    return Intl.message('Yearly', name: 'yearly', desc: '', args: []);
  }

  /// `Daily`
  String get daily {
    return Intl.message('Daily', name: 'daily', desc: '', args: []);
  }

  /// `Weekly`
  String get weekly {
    return Intl.message('Weekly', name: 'weekly', desc: '', args: []);
  }

  /// `Contact Broker`
  String get contactOwner {
    return Intl.message(
      'Contact Broker',
      name: 'contactOwner',
      desc: '',
      args: [],
    );
  }

  /// `Location not available`
  String get locationNotAvailable {
    return Intl.message(
      'Location not available',
      name: 'locationNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Open in Maps`
  String get openInMaps {
    return Intl.message('Open in Maps', name: 'openInMaps', desc: '', args: []);
  }

  /// `AutoCAD`
  String get autocad {
    return Intl.message('AutoCAD', name: 'autocad', desc: '', args: []);
  }

  /// `AutoCAD images not available`
  String get autocadNotAvailable {
    return Intl.message(
      'AutoCAD images not available',
      name: 'autocadNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Video`
  String get video {
    return Intl.message('Video', name: 'video', desc: '', args: []);
  }

  /// `Video not available`
  String get videoNotAvailable {
    return Intl.message(
      'Video not available',
      name: 'videoNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Cannot open video`
  String get cannotOpenVideo {
    return Intl.message(
      'Cannot open video',
      name: 'cannotOpenVideo',
      desc: '',
      args: [],
    );
  }

  /// `Tap to zoom`
  String get tapToZoom {
    return Intl.message('Tap to zoom', name: 'tapToZoom', desc: '', args: []);
  }

  /// `Watch Video`
  String get watchVideo {
    return Intl.message('Watch Video', name: 'watchVideo', desc: '', args: []);
  }

  /// `3 Months`
  String get monthly3Months {
    return Intl.message('3 Months', name: 'monthly3Months', desc: '', args: []);
  }

  /// `6 Months`
  String get monthly6Months {
    return Intl.message('6 Months', name: 'monthly6Months', desc: '', args: []);
  }

  /// `9 Months`
  String get monthly9Months {
    return Intl.message('9 Months', name: 'monthly9Months', desc: '', args: []);
  }

  /// `12 Months`
  String get monthly12Months {
    return Intl.message(
      '12 Months',
      name: 'monthly12Months',
      desc: '',
      args: [],
    );
  }

  /// `Featured`
  String get featured {
    return Intl.message('Featured', name: 'featured', desc: '', args: []);
  }

  /// `Views`
  String get views {
    return Intl.message('Views', name: 'views', desc: '', args: []);
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `Calculator`
  String get calculator {
    return Intl.message('Calculator', name: 'calculator', desc: '', args: []);
  }

  /// `Virtual Tour`
  String get virtualTour {
    return Intl.message(
      'Virtual Tour',
      name: 'virtualTour',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Property Details`
  String get propertyDetails {
    return Intl.message(
      'Property Details',
      name: 'propertyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Property Owner`
  String get propertyOwner {
    return Intl.message(
      'Property Owner',
      name: 'propertyOwner',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `sqm`
  String get sqm {
    return Intl.message('sqm', name: 'sqm', desc: '', args: []);
  }

  /// `Listing Number`
  String get listingNumber {
    return Intl.message(
      'Listing Number',
      name: 'listingNumber',
      desc: '',
      args: [],
    );
  }

  /// `EGP`
  String get currency {
    return Intl.message('EGP', name: 'currency', desc: '', args: []);
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message('Contact Us', name: 'contactUs', desc: '', args: []);
  }

  /// `example@gmail.com`
  String get emailExample {
    return Intl.message(
      'example@gmail.com',
      name: 'emailExample',
      desc: '',
      args: [],
    );
  }

  /// `01xxxxxxxxx`
  String get phoneExample {
    return Intl.message(
      '01xxxxxxxxx',
      name: 'phoneExample',
      desc: '',
      args: [],
    );
  }

  /// `Ahmed Mohamed Ali`
  String get nameExample {
    return Intl.message(
      'Ahmed Mohamed Ali',
      name: 'nameExample',
      desc: '',
      args: [],
    );
  }

  /// `5000000`
  String get offerAmountExample {
    return Intl.message(
      '5000000',
      name: 'offerAmountExample',
      desc: '',
      args: [],
    );
  }

  /// `Hello, I'm interested in this property...`
  String get messageExample {
    return Intl.message(
      'Hello, I\'m interested in this property...',
      name: 'messageExample',
      desc: '',
      args: [],
    );
  }

  /// `Excellent property in a prime location...`
  String get commentExample {
    return Intl.message(
      'Excellent property in a prime location...',
      name: 'commentExample',
      desc: '',
      args: [],
    );
  }

  /// `Send Message`
  String get sendMessage {
    return Intl.message(
      'Send Message',
      name: 'sendMessage',
      desc: '',
      args: [],
    );
  }

  /// `out of 5`
  String get ratingOutOfFive {
    return Intl.message(
      'out of 5',
      name: 'ratingOutOfFive',
      desc: '',
      args: [],
    );
  }

  /// `Amtalek - Real Estate`
  String get appTitle {
    return Intl.message(
      'Amtalek - Real Estate',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `Search for property, location, or developer...`
  String get search {
    return Intl.message(
      'Search for property, location, or developer...',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Featured Properties`
  String get featuredProperties {
    return Intl.message(
      'Featured Properties',
      name: 'featuredProperties',
      desc: '',
      args: [],
    );
  }

  /// `See All`
  String get seeAll {
    return Intl.message('See All', name: 'seeAll', desc: '', args: []);
  }

  /// `Luxury Projects`
  String get luxuryProjects {
    return Intl.message(
      'Luxury Projects',
      name: 'luxuryProjects',
      desc: '',
      args: [],
    );
  }

  /// `Latest Properties`
  String get latestProperties {
    return Intl.message(
      'Latest Properties',
      name: 'latestProperties',
      desc: '',
      args: [],
    );
  }

  /// `Properties by City`
  String get propertiesByCity {
    return Intl.message(
      'Properties by City',
      name: 'propertiesByCity',
      desc: '',
      args: [],
    );
  }

  /// `Rental Properties`
  String get rentProperties {
    return Intl.message(
      'Rental Properties',
      name: 'rentProperties',
      desc: '',
      args: [],
    );
  }

  /// `Residential Apartments`
  String get residentialApartments {
    return Intl.message(
      'Residential Apartments',
      name: 'residentialApartments',
      desc: '',
      args: [],
    );
  }

  /// `All Properties`
  String get allProperties {
    return Intl.message(
      'All Properties',
      name: 'allProperties',
      desc: '',
      args: [],
    );
  }

  /// `Commercial Shops`
  String get commercialShops {
    return Intl.message(
      'Commercial Shops',
      name: 'commercialShops',
      desc: '',
      args: [],
    );
  }

  /// `Special choices for you`
  String get specialChoices {
    return Intl.message(
      'Special choices for you',
      name: 'specialChoices',
      desc: '',
      args: [],
    );
  }

  /// `Latest luxury real estate projects`
  String get latestLuxuryProjects {
    return Intl.message(
      'Latest luxury real estate projects',
      name: 'latestLuxuryProjects',
      desc: '',
      args: [],
    );
  }

  /// `Latest real estate apartments`
  String get latestApartments {
    return Intl.message(
      'Latest real estate apartments',
      name: 'latestApartments',
      desc: '',
      args: [],
    );
  }

  /// `Discover properties in your city`
  String get discoverInYourCity {
    return Intl.message(
      'Discover properties in your city',
      name: 'discoverInYourCity',
      desc: '',
      args: [],
    );
  }

  /// `Best rental offers`
  String get bestRentalOffers {
    return Intl.message(
      'Best rental offers',
      name: 'bestRentalOffers',
      desc: '',
      args: [],
    );
  }

  /// `Modern design villas`
  String get modernDesignVillas {
    return Intl.message(
      'Modern design villas',
      name: 'modernDesignVillas',
      desc: '',
      args: [],
    );
  }

  /// `Browse all available properties`
  String get browseAllProperties {
    return Intl.message(
      'Browse all available properties',
      name: 'browseAllProperties',
      desc: '',
      args: [],
    );
  }

  /// `Exceptional investment opportunities`
  String get exceptionalInvestments {
    return Intl.message(
      'Exceptional investment opportunities',
      name: 'exceptionalInvestments',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Apartments`
  String get apartments {
    return Intl.message('Apartments', name: 'apartments', desc: '', args: []);
  }

  /// `Amtalek 2025`
  String get footer_amtalek2025 {
    return Intl.message(
      'Amtalek 2025',
      name: 'footer_amtalek2025',
      desc: '',
      args: [],
    );
  }

  /// `Developed by e-RAMO V 2.1.18`
  String get footer_developed_by_eramo {
    return Intl.message(
      'Developed by e-RAMO V 2.1.18',
      name: 'footer_developed_by_eramo',
      desc: '',
      args: [],
    );
  }

  /// `Villas`
  String get villas {
    return Intl.message('Villas', name: 'villas', desc: '', args: []);
  }

  /// `Lands`
  String get lands {
    return Intl.message('Lands', name: 'lands', desc: '', args: []);
  }

  /// `Shops`
  String get shops {
    return Intl.message('Shops', name: 'shops', desc: '', args: []);
  }

  /// `Offer`
  String get offer {
    return Intl.message('Offer', name: 'offer', desc: '', args: []);
  }

  /// `Add Your Property`
  String get drawer_add_property {
    return Intl.message(
      'Add Your Property',
      name: 'drawer_add_property',
      desc: '',
      args: [],
    );
  }

  /// `Packages`
  String get drawer_packages {
    return Intl.message(
      'Packages',
      name: 'drawer_packages',
      desc: '',
      args: [],
    );
  }

  /// `Jobs`
  String get drawer_jobs {
    return Intl.message('Jobs', name: 'drawer_jobs', desc: '', args: []);
  }

  /// `Projects`
  String get drawer_projects {
    return Intl.message(
      'Projects',
      name: 'drawer_projects',
      desc: '',
      args: [],
    );
  }

  /// `News`
  String get drawer_news {
    return Intl.message('News', name: 'drawer_news', desc: '', args: []);
  }

  /// `Profile`
  String get drawer_profile {
    return Intl.message('Profile', name: 'drawer_profile', desc: '', args: []);
  }

  /// `Favorites`
  String get drawer_favorites {
    return Intl.message(
      'Favorites',
      name: 'drawer_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get drawer_notifications {
    return Intl.message(
      'Notifications',
      name: 'drawer_notifications',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get drawer_faq {
    return Intl.message('FAQ', name: 'drawer_faq', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get drawer_privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'drawer_privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get drawer_terms_conditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'drawer_terms_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get drawer_login {
    return Intl.message('Login', name: 'drawer_login', desc: '', args: []);
  }

  /// `Property in your pocket`
  String get auth_subtitle_login {
    return Intl.message(
      'Property in your pocket',
      name: 'auth_subtitle_login',
      desc: '',
      args: [],
    );
  }

  /// `Start your real estate journey with us`
  String get auth_subtitle_register {
    return Intl.message(
      'Start your real estate journey with us',
      name: 'auth_subtitle_register',
      desc: '',
      args: [],
    );
  }

  /// `Recover your account`
  String get auth_subtitle_forgot_password {
    return Intl.message(
      'Recover your account',
      name: 'auth_subtitle_forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Identity verification`
  String get auth_subtitle_otp {
    return Intl.message(
      'Identity verification',
      name: 'auth_subtitle_otp',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get auth_subtitle_reset_password {
    return Intl.message(
      'New password',
      name: 'auth_subtitle_reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_title {
    return Intl.message('Login', name: 'login_title', desc: '', args: []);
  }

  /// `Welcome back to Amtalek`
  String get login_subtitle {
    return Intl.message(
      'Welcome back to Amtalek',
      name: 'login_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email_hint {
    return Intl.message('Email', name: 'email_hint', desc: '', args: []);
  }

  /// `Password`
  String get password_hint {
    return Intl.message('Password', name: 'password_hint', desc: '', args: []);
  }

  /// `Remember me`
  String get remember_me {
    return Intl.message('Remember me', name: 'remember_me', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgot_password {
    return Intl.message(
      'Forgot password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_button {
    return Intl.message('Login', name: 'login_button', desc: '', args: []);
  }

  /// `Or continue with`
  String get or_continue_with {
    return Intl.message(
      'Or continue with',
      name: 'or_continue_with',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get no_account {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'no_account',
      desc: '',
      args: [],
    );
  }

  /// `Register now`
  String get register_now {
    return Intl.message(
      'Register now',
      name: 'register_now',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get register_title {
    return Intl.message(
      'Create New Account',
      name: 'register_title',
      desc: '',
      args: [],
    );
  }

  /// `Create your account to access all features`
  String get register_subtitle {
    return Intl.message(
      'Create your account to access all features',
      name: 'register_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Account Type`
  String get account_type_step {
    return Intl.message(
      'Account Type',
      name: 'account_type_step',
      desc: '',
      args: [],
    );
  }

  /// `Information`
  String get personal_info_step {
    return Intl.message(
      'Information',
      name: 'personal_info_step',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get security_step {
    return Intl.message('Security', name: 'security_step', desc: '', args: []);
  }

  /// `Next`
  String get next_button {
    return Intl.message('Next', name: 'next_button', desc: '', args: []);
  }

  /// `Back`
  String get back_button {
    return Intl.message('Back', name: 'back_button', desc: '', args: []);
  }

  /// `Register`
  String get register_button {
    return Intl.message(
      'Register',
      name: 'register_button',
      desc: '',
      args: [],
    );
  }

  /// `Individual`
  String get account_type_individual {
    return Intl.message(
      'Individual',
      name: 'account_type_individual',
      desc: '',
      args: [],
    );
  }

  /// `Personal account for individuals`
  String get account_type_individual_desc {
    return Intl.message(
      'Personal account for individuals',
      name: 'account_type_individual_desc',
      desc: '',
      args: [],
    );
  }

  /// `Company`
  String get account_type_company {
    return Intl.message(
      'Company',
      name: 'account_type_company',
      desc: '',
      args: [],
    );
  }

  /// `Account for companies and developers`
  String get account_type_company_desc {
    return Intl.message(
      'Account for companies and developers',
      name: 'account_type_company_desc',
      desc: '',
      args: [],
    );
  }

  /// `Company Type`
  String get company_type_title {
    return Intl.message(
      'Company Type',
      name: 'company_type_title',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Developer`
  String get company_type_developer {
    return Intl.message(
      'Real Estate Developer',
      name: 'company_type_developer',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Broker`
  String get company_type_broker {
    return Intl.message(
      'Real Estate Broker',
      name: 'company_type_broker',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name_hint {
    return Intl.message(
      'Full Name',
      name: 'full_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email_hint_register {
    return Intl.message(
      'Email',
      name: 'email_hint_register',
      desc: '',
      args: [],
    );
  }

  /// `Select Country`
  String get country_hint {
    return Intl.message(
      'Select Country',
      name: 'country_hint',
      desc: '',
      args: [],
    );
  }

  /// `Egypt`
  String get country_egypt {
    return Intl.message('Egypt', name: 'country_egypt', desc: '', args: []);
  }

  /// `Saudi Arabia`
  String get country_saudi {
    return Intl.message(
      'Saudi Arabia',
      name: 'country_saudi',
      desc: '',
      args: [],
    );
  }

  /// `UAE`
  String get country_uae {
    return Intl.message('UAE', name: 'country_uae', desc: '', args: []);
  }

  /// `Kuwait`
  String get country_kuwait {
    return Intl.message('Kuwait', name: 'country_kuwait', desc: '', args: []);
  }

  /// `Oman`
  String get country_oman {
    return Intl.message('Oman', name: 'country_oman', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_hint {
    return Intl.message('Phone Number', name: 'phone_hint', desc: '', args: []);
  }

  /// `Gender`
  String get gender_label {
    return Intl.message('Gender', name: 'gender_label', desc: '', args: []);
  }

  /// `Male`
  String get gender_male {
    return Intl.message('Male', name: 'gender_male', desc: '', args: []);
  }

  /// `Female`
  String get gender_female {
    return Intl.message('Female', name: 'gender_female', desc: '', args: []);
  }

  /// `Birth Date`
  String get birth_date_hint {
    return Intl.message(
      'Birth Date',
      name: 'birth_date_hint',
      desc: '',
      args: [],
    );
  }

  /// `Company Name`
  String get company_name_hint {
    return Intl.message(
      'Company Name',
      name: 'company_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Company Logo`
  String get company_logo_title {
    return Intl.message(
      'Company Logo',
      name: 'company_logo_title',
      desc: '',
      args: [],
    );
  }

  /// `Tap to select logo`
  String get company_logo_hint {
    return Intl.message(
      'Tap to select logo',
      name: 'company_logo_hint',
      desc: '',
      args: [],
    );
  }

  /// `Logo selected`
  String get company_logo_selected {
    return Intl.message(
      'Logo selected',
      name: 'company_logo_selected',
      desc: '',
      args: [],
    );
  }

  /// `Image selection will be added soon`
  String get company_logo_placeholder {
    return Intl.message(
      'Image selection will be added soon',
      name: 'company_logo_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password_hint_register {
    return Intl.message(
      'Password',
      name: 'password_hint_register',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password_hint {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Password requirements:`
  String get password_requirements {
    return Intl.message(
      'Password requirements:',
      name: 'password_requirements',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters`
  String get password_req_length {
    return Intl.message(
      'At least 8 characters',
      name: 'password_req_length',
      desc: '',
      args: [],
    );
  }

  /// `At least one uppercase letter`
  String get password_req_uppercase {
    return Intl.message(
      'At least one uppercase letter',
      name: 'password_req_uppercase',
      desc: '',
      args: [],
    );
  }

  /// `At least one number`
  String get password_req_number {
    return Intl.message(
      'At least one number',
      name: 'password_req_number',
      desc: '',
      args: [],
    );
  }

  /// `At least one special character`
  String get password_req_special {
    return Intl.message(
      'At least one special character',
      name: 'password_req_special',
      desc: '',
      args: [],
    );
  }

  /// `I agree to `
  String get agree_to {
    return Intl.message('I agree to ', name: 'agree_to', desc: '', args: []);
  }

  /// `Terms & Conditions`
  String get terms_and_conditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// ` and `
  String get and {
    return Intl.message(' and ', name: 'and', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get already_have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_link {
    return Intl.message('Login', name: 'login_link', desc: '', args: []);
  }

  /// `Please fill all fields`
  String get error_fill_all_fields {
    return Intl.message(
      'Please fill all fields',
      name: 'error_fill_all_fields',
      desc: '',
      args: [],
    );
  }

  /// `Please select company type`
  String get error_select_company_type {
    return Intl.message(
      'Please select company type',
      name: 'error_select_company_type',
      desc: '',
      args: [],
    );
  }

  /// `Please select country`
  String get error_select_country {
    return Intl.message(
      'Please select country',
      name: 'error_select_country',
      desc: '',
      args: [],
    );
  }

  /// `Please select gender`
  String get error_select_gender {
    return Intl.message(
      'Please select gender',
      name: 'error_select_gender',
      desc: '',
      args: [],
    );
  }

  /// `Please select birth date`
  String get error_select_birth_date {
    return Intl.message(
      'Please select birth date',
      name: 'error_select_birth_date',
      desc: '',
      args: [],
    );
  }

  /// `Please enter company name`
  String get error_enter_company_name {
    return Intl.message(
      'Please enter company name',
      name: 'error_enter_company_name',
      desc: '',
      args: [],
    );
  }

  /// `You must agree to terms and conditions`
  String get error_agree_terms {
    return Intl.message(
      'You must agree to terms and conditions',
      name: 'error_agree_terms',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgot_password_title {
    return Intl.message(
      'Forgot Password',
      name: 'forgot_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email to reset password`
  String get forgot_password_subtitle {
    return Intl.message(
      'Enter your email to reset password',
      name: 'forgot_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get send_reset_link {
    return Intl.message(
      'Send Reset Link',
      name: 'send_reset_link',
      desc: '',
      args: [],
    );
  }

  /// `Reset link sent!`
  String get reset_link_sent {
    return Intl.message(
      'Reset link sent!',
      name: 'reset_link_sent',
      desc: '',
      args: [],
    );
  }

  /// `Check your email`
  String get reset_link_sent_desc {
    return Intl.message(
      'Check your email',
      name: 'reset_link_sent_desc',
      desc: '',
      args: [],
    );
  }

  /// `Back to Login`
  String get back_to_login {
    return Intl.message(
      'Back to Login',
      name: 'back_to_login',
      desc: '',
      args: [],
    );
  }

  /// `Code Verification`
  String get otp_title {
    return Intl.message(
      'Code Verification',
      name: 'otp_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code sent to`
  String get otp_subtitle {
    return Intl.message(
      'Enter the code sent to',
      name: 'otp_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter Code`
  String get enter_code {
    return Intl.message('Enter Code', name: 'enter_code', desc: '', args: []);
  }

  /// `Verify`
  String get verify_button {
    return Intl.message('Verify', name: 'verify_button', desc: '', args: []);
  }

  /// `Didn't receive code? `
  String get didnt_receive_code {
    return Intl.message(
      'Didn\'t receive code? ',
      name: 'didnt_receive_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend_code {
    return Intl.message('Resend', name: 'resend_code', desc: '', args: []);
  }

  /// `Resend in `
  String get resend_in {
    return Intl.message('Resend in ', name: 'resend_in', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `Verified successfully!`
  String get verification_success {
    return Intl.message(
      'Verified successfully!',
      name: 'verification_success',
      desc: '',
      args: [],
    );
  }

  /// `Redirecting...`
  String get redirecting {
    return Intl.message(
      'Redirecting...',
      name: 'redirecting',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_password_title {
    return Intl.message(
      'Reset Password',
      name: 'reset_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get reset_password_subtitle {
    return Intl.message(
      'Enter new password',
      name: 'reset_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password_hint {
    return Intl.message(
      'New Password',
      name: 'new_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirm_new_password_hint {
    return Intl.message(
      'Confirm New Password',
      name: 'confirm_new_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_password_button {
    return Intl.message(
      'Reset Password',
      name: 'reset_password_button',
      desc: '',
      args: [],
    );
  }

  /// `Password reset successfully!`
  String get password_reset_success {
    return Intl.message(
      'Password reset successfully!',
      name: 'password_reset_success',
      desc: '',
      args: [],
    );
  }

  /// `You can now login with your new password`
  String get password_reset_success_desc {
    return Intl.message(
      'You can now login with your new password',
      name: 'password_reset_success_desc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter name`
  String get validation_enter_name {
    return Intl.message(
      'Please enter name',
      name: 'validation_enter_name',
      desc: '',
      args: [],
    );
  }

  /// `Please enter email`
  String get validation_enter_email {
    return Intl.message(
      'Please enter email',
      name: 'validation_enter_email',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email`
  String get validation_invalid_email {
    return Intl.message(
      'Invalid email',
      name: 'validation_invalid_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter phone number`
  String get validation_enter_phone {
    return Intl.message(
      'Please enter phone number',
      name: 'validation_enter_phone',
      desc: '',
      args: [],
    );
  }

  /// `Please enter password`
  String get validation_enter_password {
    return Intl.message(
      'Please enter password',
      name: 'validation_enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get validation_password_length {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'validation_password_length',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm password`
  String get validation_confirm_password {
    return Intl.message(
      'Please confirm password',
      name: 'validation_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get validation_password_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'validation_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the 6-digit verification code`
  String get otp_error_invalid_code {
    return Intl.message(
      'Please enter the 6-digit verification code',
      name: 'otp_error_invalid_code',
      desc: '',
      args: [],
    );
  }

  /// `Verified Successfully!`
  String get otp_verification_success_title {
    return Intl.message(
      'Verified Successfully!',
      name: 'otp_verification_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Your account has been activated successfully`
  String get otp_verification_success_message {
    return Intl.message(
      'Your account has been activated successfully',
      name: 'otp_verification_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Go to Home`
  String get otp_go_to_home {
    return Intl.message(
      'Go to Home',
      name: 'otp_go_to_home',
      desc: '',
      args: [],
    );
  }

  /// `Go to Login`
  String get otp_go_to_login {
    return Intl.message(
      'Go to Login',
      name: 'otp_go_to_login',
      desc: '',
      args: [],
    );
  }

  /// `Verify your email`
  String get otp_verify_email {
    return Intl.message(
      'Verify your email',
      name: 'otp_verify_email',
      desc: '',
      args: [],
    );
  }

  /// `Email Verification`
  String get otp_email_verification {
    return Intl.message(
      'Email Verification',
      name: 'otp_email_verification',
      desc: '',
      args: [],
    );
  }

  /// `Verification code sent to`
  String get otp_code_sent_to {
    return Intl.message(
      'Verification code sent to',
      name: 'otp_code_sent_to',
      desc: '',
      args: [],
    );
  }

  /// `Resend after`
  String get otp_resend_after {
    return Intl.message(
      'Resend after',
      name: 'otp_resend_after',
      desc: '',
      args: [],
    );
  }

  /// `Resend Code`
  String get otp_resend_code {
    return Intl.message(
      'Resend Code',
      name: 'otp_resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Code resent`
  String get otp_code_resent {
    return Intl.message(
      'Code resent',
      name: 'otp_code_resent',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get otp_verify {
    return Intl.message('Verify', name: 'otp_verify', desc: '', args: []);
  }

  /// `second`
  String get otp_second {
    return Intl.message('second', name: 'otp_second', desc: '', args: []);
  }

  /// `Company Information`
  String get register_company_info {
    return Intl.message(
      'Company Information',
      name: 'register_company_info',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get register_city {
    return Intl.message('City', name: 'register_city', desc: '', args: []);
  }

  /// `Company name will be used from the next step`
  String get register_company_name_note {
    return Intl.message(
      'Company name will be used from the next step',
      name: 'register_company_name_note',
      desc: '',
      args: [],
    );
  }

  /// `Please enter company name in both languages`
  String get register_enter_company_name_both_langs {
    return Intl.message(
      'Please enter company name in both languages',
      name: 'register_enter_company_name_both_langs',
      desc: '',
      args: [],
    );
  }

  /// `Individual User`
  String get register_individual_user {
    return Intl.message(
      'Individual User',
      name: 'register_individual_user',
      desc: '',
      args: [],
    );
  }

  /// `For property seekers`
  String get register_individual_user_desc {
    return Intl.message(
      'For property seekers',
      name: 'register_individual_user_desc',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Developer`
  String get register_real_estate_developer {
    return Intl.message(
      'Real Estate Developer',
      name: 'register_real_estate_developer',
      desc: '',
      args: [],
    );
  }

  /// `For developers and project owners`
  String get register_developer_desc {
    return Intl.message(
      'For developers and project owners',
      name: 'register_developer_desc',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Broker`
  String get register_real_estate_broker {
    return Intl.message(
      'Real Estate Broker',
      name: 'register_real_estate_broker',
      desc: '',
      args: [],
    );
  }

  /// `For brokers and marketers`
  String get register_broker_desc {
    return Intl.message(
      'For brokers and marketers',
      name: 'register_broker_desc',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get register_first_name {
    return Intl.message(
      'First Name',
      name: 'register_first_name',
      desc: '',
      args: [],
    );
  }

  /// `Last Name`
  String get register_last_name {
    return Intl.message(
      'Last Name',
      name: 'register_last_name',
      desc: '',
      args: [],
    );
  }

  /// `Company Name (English)`
  String get register_company_name_english {
    return Intl.message(
      'Company Name (English)',
      name: 'register_company_name_english',
      desc: '',
      args: [],
    );
  }

  /// `Company Name (Arabic)`
  String get register_company_name_arabic {
    return Intl.message(
      'Company Name (Arabic)',
      name: 'register_company_name_arabic',
      desc: '',
      args: [],
    );
  }

  /// `Company Email`
  String get register_company_email {
    return Intl.message(
      'Company Email',
      name: 'register_company_email',
      desc: '',
      args: [],
    );
  }

  /// `Company Phone`
  String get register_company_phone {
    return Intl.message(
      'Company Phone',
      name: 'register_company_phone',
      desc: '',
      args: [],
    );
  }

  /// `Company Bio (English)`
  String get register_company_bio_english {
    return Intl.message(
      'Company Bio (English)',
      name: 'register_company_bio_english',
      desc: '',
      args: [],
    );
  }

  /// `Company Bio (Arabic)`
  String get register_company_bio_arabic {
    return Intl.message(
      'Company Bio (Arabic)',
      name: 'register_company_bio_arabic',
      desc: '',
      args: [],
    );
  }

  /// `Company Logo`
  String get register_company_logo {
    return Intl.message(
      'Company Logo',
      name: 'register_company_logo',
      desc: '',
      args: [],
    );
  }

  /// `Choose Company Logo`
  String get register_choose_company_logo {
    return Intl.message(
      'Choose Company Logo',
      name: 'register_choose_company_logo',
      desc: '',
      args: [],
    );
  }

  /// `Profile Image (Optional)`
  String get register_profile_image {
    return Intl.message(
      'Profile Image (Optional)',
      name: 'register_profile_image',
      desc: '',
      args: [],
    );
  }

  /// `Choose Profile Image`
  String get register_choose_profile_image {
    return Intl.message(
      'Choose Profile Image',
      name: 'register_choose_profile_image',
      desc: '',
      args: [],
    );
  }

  /// `Image Selected`
  String get register_image_selected {
    return Intl.message(
      'Image Selected',
      name: 'register_image_selected',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while selecting the image. Make sure permissions are enabled.`
  String get register_image_picker_error {
    return Intl.message(
      'An error occurred while selecting the image. Make sure permissions are enabled.',
      name: 'register_image_picker_error',
      desc: '',
      args: [],
    );
  }

  /// `Register Now`
  String get register_now_button {
    return Intl.message(
      'Register Now',
      name: 'register_now_button',
      desc: '',
      args: [],
    );
  }

  /// `You are not logged in`
  String get notLoggedIn {
    return Intl.message(
      'You are not logged in',
      name: 'notLoggedIn',
      desc: '',
      args: [],
    );
  }

  /// `Login to your account to access all features and benefits`
  String get loginToAccessAccount {
    return Intl.message(
      'Login to your account to access all features and benefits',
      name: 'loginToAccessAccount',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAccountQuestion {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAccountQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Create a new account`
  String get createNewAccount {
    return Intl.message(
      'Create a new account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get profile_edit_profile {
    return Intl.message(
      'Edit Profile',
      name: 'profile_edit_profile',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get profile_settings {
    return Intl.message(
      'Settings',
      name: 'profile_settings',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get profile_security {
    return Intl.message(
      'Security',
      name: 'profile_security',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get profile_logout {
    return Intl.message('Logout', name: 'profile_logout', desc: '', args: []);
  }

  /// `My Offers`
  String get profile_my_offers {
    return Intl.message(
      'My Offers',
      name: 'profile_my_offers',
      desc: '',
      args: [],
    );
  }

  /// `Received Offers`
  String get profile_received_offers {
    return Intl.message(
      'Received Offers',
      name: 'profile_received_offers',
      desc: '',
      args: [],
    );
  }

  /// `My Properties`
  String get profile_my_properties {
    return Intl.message(
      'My Properties',
      name: 'profile_my_properties',
      desc: '',
      args: [],
    );
  }

  /// `Favourite Properties`
  String get profile_favourite_properties {
    return Intl.message(
      'Favourite Properties',
      name: 'profile_favourite_properties',
      desc: '',
      args: [],
    );
  }

  /// `Favourite Projects`
  String get profile_favourite_projects {
    return Intl.message(
      'Favourite Projects',
      name: 'profile_favourite_projects',
      desc: '',
      args: [],
    );
  }

  /// `Favourite Vendors`
  String get profile_favourite_vendors {
    return Intl.message(
      'Favourite Vendors',
      name: 'profile_favourite_vendors',
      desc: '',
      args: [],
    );
  }

  /// `Current Package`
  String get profile_current_package {
    return Intl.message(
      'Current Package',
      name: 'profile_current_package',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get profile_personal_information {
    return Intl.message(
      'Personal Information',
      name: 'profile_personal_information',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get profile_phone {
    return Intl.message('Phone', name: 'profile_phone', desc: '', args: []);
  }

  /// `Email`
  String get profile_email {
    return Intl.message('Email', name: 'profile_email', desc: '', args: []);
  }

  /// `Birthday`
  String get profile_birthday {
    return Intl.message(
      'Birthday',
      name: 'profile_birthday',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get profile_gender {
    return Intl.message('Gender', name: 'profile_gender', desc: '', args: []);
  }

  /// `City`
  String get profile_city {
    return Intl.message('City', name: 'profile_city', desc: '', args: []);
  }

  /// `Country`
  String get profile_country {
    return Intl.message('Country', name: 'profile_country', desc: '', args: []);
  }

  /// `Bio`
  String get profile_bio {
    return Intl.message('Bio', name: 'profile_bio', desc: '', args: []);
  }

  /// `Unknown`
  String get profile_unknown {
    return Intl.message('Unknown', name: 'profile_unknown', desc: '', args: []);
  }

  /// `Not specified`
  String get profile_not_specified {
    return Intl.message(
      'Not specified',
      name: 'profile_not_specified',
      desc: '',
      args: [],
    );
  }

  /// `Total Offers`
  String get offers_total {
    return Intl.message(
      'Total Offers',
      name: 'offers_total',
      desc: '',
      args: [],
    );
  }

  /// `Properties Count`
  String get offers_properties_count {
    return Intl.message(
      'Properties Count',
      name: 'offers_properties_count',
      desc: '',
      args: [],
    );
  }

  /// `Total Received Offers`
  String get offers_received_total {
    return Intl.message(
      'Total Received Offers',
      name: 'offers_received_total',
      desc: '',
      args: [],
    );
  }

  /// `Your Properties`
  String get offers_your_properties {
    return Intl.message(
      'Your Properties',
      name: 'offers_your_properties',
      desc: '',
      args: [],
    );
  }

  /// `No Offers`
  String get offers_empty_title {
    return Intl.message(
      'No Offers',
      name: 'offers_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `You haven't sent any offers yet`
  String get offers_empty_message {
    return Intl.message(
      'You haven\'t sent any offers yet',
      name: 'offers_empty_message',
      desc: '',
      args: [],
    );
  }

  /// `No Received Offers`
  String get offers_received_empty_title {
    return Intl.message(
      'No Received Offers',
      name: 'offers_received_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `You haven't received any offers on your properties yet`
  String get offers_received_empty_message {
    return Intl.message(
      'You haven\'t received any offers on your properties yet',
      name: 'offers_received_empty_message',
      desc: '',
      args: [],
    );
  }

  /// `No Properties`
  String get properties_empty_title {
    return Intl.message(
      'No Properties',
      name: 'properties_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any properties yet`
  String get properties_empty_message {
    return Intl.message(
      'You haven\'t added any properties yet',
      name: 'properties_empty_message',
      desc: '',
      args: [],
    );
  }

  /// `Show Contact Details`
  String get unlock_contact_details {
    return Intl.message(
      'Show Contact Details',
      name: 'unlock_contact_details',
      desc: '',
      args: [],
    );
  }

  /// `Offer Value`
  String get offer_value {
    return Intl.message('Offer Value', name: 'offer_value', desc: '', args: []);
  }

  /// `My Favorite Properties`
  String get my_favourite_properties {
    return Intl.message(
      'My Favorite Properties',
      name: 'my_favourite_properties',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Logout`
  String get logoutConfirmationTitle {
    return Intl.message(
      'Logout',
      name: 'logoutConfirmationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to logout?`
  String get logoutConfirmationMessage {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'logoutConfirmationMessage',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancelButton {
    return Intl.message('Cancel', name: 'cancelButton', desc: '', args: []);
  }

  /// `Logout`
  String get logoutButton {
    return Intl.message('Logout', name: 'logoutButton', desc: '', args: []);
  }

  /// `Welcome back!`
  String get login_success_message {
    return Intl.message(
      'Welcome back!',
      name: 'login_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Logged out successfully`
  String get logout_success_message {
    return Intl.message(
      'Logged out successfully',
      name: 'logout_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Pick from Gallery`
  String get profile_pick_from_gallery {
    return Intl.message(
      'Pick from Gallery',
      name: 'profile_pick_from_gallery',
      desc: '',
      args: [],
    );
  }

  /// `Take Photo`
  String get profile_take_photo {
    return Intl.message(
      'Take Photo',
      name: 'profile_take_photo',
      desc: '',
      args: [],
    );
  }

  /// `Profile image updated successfully`
  String get profile_image_updated {
    return Intl.message(
      'Profile image updated successfully',
      name: 'profile_image_updated',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get edit_profile_title {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile_title',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully`
  String get edit_profile_success {
    return Intl.message(
      'Profile updated successfully',
      name: 'edit_profile_success',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get edit_profile_personal_info {
    return Intl.message(
      'Personal Information',
      name: 'edit_profile_personal_info',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get edit_profile_first_name {
    return Intl.message(
      'First Name',
      name: 'edit_profile_first_name',
      desc: '',
      args: [],
    );
  }

  /// `Last Name`
  String get edit_profile_last_name {
    return Intl.message(
      'Last Name',
      name: 'edit_profile_last_name',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get edit_profile_email {
    return Intl.message(
      'Email',
      name: 'edit_profile_email',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get edit_profile_phone {
    return Intl.message(
      'Phone',
      name: 'edit_profile_phone',
      desc: '',
      args: [],
    );
  }

  /// `Bio`
  String get edit_profile_bio {
    return Intl.message('Bio', name: 'edit_profile_bio', desc: '', args: []);
  }

  /// `Change Password (Optional)`
  String get edit_profile_change_password {
    return Intl.message(
      'Change Password (Optional)',
      name: 'edit_profile_change_password',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get edit_profile_old_password {
    return Intl.message(
      'Old Password',
      name: 'edit_profile_old_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get edit_profile_new_password {
    return Intl.message(
      'New Password',
      name: 'edit_profile_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get edit_profile_confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'edit_profile_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get edit_profile_save_button {
    return Intl.message(
      'Save Changes',
      name: 'edit_profile_save_button',
      desc: '',
      args: [],
    );
  }

  /// `Select Location`
  String get location_select_location {
    return Intl.message(
      'Select Location',
      name: 'location_select_location',
      desc: '',
      args: [],
    );
  }

  /// `Select Your Location`
  String get location_select_your_location {
    return Intl.message(
      'Select Your Location',
      name: 'location_select_your_location',
      desc: '',
      args: [],
    );
  }

  /// `Select country then city`
  String get location_select_country_then_city {
    return Intl.message(
      'Select country then city',
      name: 'location_select_country_then_city',
      desc: '',
      args: [],
    );
  }

  /// `Select Country`
  String get location_select_country {
    return Intl.message(
      'Select Country',
      name: 'location_select_country',
      desc: '',
      args: [],
    );
  }

  /// `Select City`
  String get location_select_city {
    return Intl.message(
      'Select City',
      name: 'location_select_city',
      desc: '',
      args: [],
    );
  }

  /// `Loading cities...`
  String get location_loading_cities {
    return Intl.message(
      'Loading cities...',
      name: 'location_loading_cities',
      desc: '',
      args: [],
    );
  }

  /// `No cities available`
  String get location_no_cities_available {
    return Intl.message(
      'No cities available',
      name: 'location_no_cities_available',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get location_confirm {
    return Intl.message(
      'Confirm',
      name: 'location_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Reviews for`
  String get reviewsFor {
    return Intl.message('Reviews for', name: 'reviewsFor', desc: '', args: []);
  }

  /// `Featured`
  String get property_featured {
    return Intl.message(
      'Featured',
      name: 'property_featured',
      desc: '',
      args: [],
    );
  }

  /// `Room`
  String get property_room {
    return Intl.message('Room', name: 'property_room', desc: '', args: []);
  }

  /// `Bathroom`
  String get property_bathroom {
    return Intl.message(
      'Bathroom',
      name: 'property_bathroom',
      desc: '',
      args: [],
    );
  }

  /// `sqm`
  String get property_sqm {
    return Intl.message('sqm', name: 'property_sqm', desc: '', args: []);
  }

  /// `EGP`
  String get property_egp {
    return Intl.message('EGP', name: 'property_egp', desc: '', args: []);
  }

  /// `EGP (Sale)`
  String get property_egp_sale {
    return Intl.message(
      'EGP (Sale)',
      name: 'property_egp_sale',
      desc: '',
      args: [],
    );
  }

  /// `EGP (Rent)`
  String get property_egp_rent {
    return Intl.message(
      'EGP (Rent)',
      name: 'property_egp_rent',
      desc: '',
      args: [],
    );
  }

  /// `EGP / Month`
  String get property_egp_monthly {
    return Intl.message(
      'EGP / Month',
      name: 'property_egp_monthly',
      desc: '',
      args: [],
    );
  }

  /// `Total Properties`
  String get property_total_properties {
    return Intl.message(
      'Total Properties',
      name: 'property_total_properties',
      desc: '',
      args: [],
    );
  }

  /// `Sale / Rent`
  String get property_for_both {
    return Intl.message(
      'Sale / Rent',
      name: 'property_for_both',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Broker`
  String get profile_broker {
    return Intl.message(
      'Real Estate Broker',
      name: 'profile_broker',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Developer`
  String get profile_developer {
    return Intl.message(
      'Real Estate Developer',
      name: 'profile_developer',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company`
  String get profile_company {
    return Intl.message(
      'Real Estate Company',
      name: 'profile_company',
      desc: '',
      args: [],
    );
  }

  /// `Property Owner`
  String get profile_user {
    return Intl.message(
      'Property Owner',
      name: 'profile_user',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get profile_total {
    return Intl.message('Total', name: 'profile_total', desc: '', args: []);
  }

  /// `Brokers`
  String get profile_brokers {
    return Intl.message('Brokers', name: 'profile_brokers', desc: '', args: []);
  }

  /// `Developers`
  String get profile_developers {
    return Intl.message(
      'Developers',
      name: 'profile_developers',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any vendors to favourites yet`
  String get profile_no_favourite_vendors {
    return Intl.message(
      'You haven\'t added any vendors to favourites yet',
      name: 'profile_no_favourite_vendors',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any properties to favourites yet`
  String get profile_no_favourite_properties {
    return Intl.message(
      'You haven\'t added any properties to favourites yet',
      name: 'profile_no_favourite_properties',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any projects to favourites yet`
  String get profile_no_favourite_projects {
    return Intl.message(
      'You haven\'t added any projects to favourites yet',
      name: 'profile_no_favourite_projects',
      desc: '',
      args: [],
    );
  }

  /// `Developer Price`
  String get profile_developer_price {
    return Intl.message(
      'Developer Price',
      name: 'profile_developer_price',
      desc: '',
      args: [],
    );
  }

  /// `Resale Price`
  String get profile_resale_price {
    return Intl.message(
      'Resale Price',
      name: 'profile_resale_price',
      desc: '',
      args: [],
    );
  }

  /// `Unit`
  String get profile_units {
    return Intl.message('Unit', name: 'profile_units', desc: '', args: []);
  }

  /// `Security`
  String get security_title {
    return Intl.message('Security', name: 'security_title', desc: '', args: []);
  }

  /// `Change Password`
  String get security_info_title {
    return Intl.message(
      'Change Password',
      name: 'security_info_title',
      desc: '',
      args: [],
    );
  }

  /// `Update your password to keep your account secure`
  String get security_info_subtitle {
    return Intl.message(
      'Update your password to keep your account secure',
      name: 'security_info_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get security_old_password {
    return Intl.message(
      'Current Password',
      name: 'security_old_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get security_new_password {
    return Intl.message(
      'New Password',
      name: 'security_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get security_confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'security_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get security_change_button {
    return Intl.message(
      'Change Password',
      name: 'security_change_button',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get security_success {
    return Intl.message(
      'Password changed successfully',
      name: 'security_success',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your current password`
  String get security_error_current_password {
    return Intl.message(
      'Please enter your current password',
      name: 'security_error_current_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a new password`
  String get security_error_new_password {
    return Intl.message(
      'Please enter a new password',
      name: 'security_error_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your new password`
  String get security_error_confirm_password {
    return Intl.message(
      'Please confirm your new password',
      name: 'security_error_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get security_error_password_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'security_error_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get security_error_password_length {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'security_error_password_length',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters`
  String get security_req_length {
    return Intl.message(
      'At least 8 characters',
      name: 'security_req_length',
      desc: '',
      args: [],
    );
  }

  /// `Mix of uppercase and lowercase letters`
  String get security_req_case {
    return Intl.message(
      'Mix of uppercase and lowercase letters',
      name: 'security_req_case',
      desc: '',
      args: [],
    );
  }

  /// `At least one number`
  String get security_req_number {
    return Intl.message(
      'At least one number',
      name: 'security_req_number',
      desc: '',
      args: [],
    );
  }

  /// `At least one special character`
  String get security_req_special {
    return Intl.message(
      'At least one special character',
      name: 'security_req_special',
      desc: '',
      args: [],
    );
  }

  /// `Password Requirements`
  String get security_req_title {
    return Intl.message(
      'Password Requirements',
      name: 'security_req_title',
      desc: '',
      args: [],
    );
  }

  /// `My Package`
  String get package_my_package {
    return Intl.message(
      'My Package',
      name: 'package_my_package',
      desc: '',
      args: [],
    );
  }

  /// `Featured`
  String get package_featured {
    return Intl.message(
      'Featured',
      name: 'package_featured',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get package_price {
    return Intl.message('Price', name: 'package_price', desc: '', args: []);
  }

  /// `EGP`
  String get currency_egp {
    return Intl.message('EGP', name: 'currency_egp', desc: '', args: []);
  }

  /// `Valid Until`
  String get package_valid_until {
    return Intl.message(
      'Valid Until',
      name: 'package_valid_until',
      desc: '',
      args: [],
    );
  }

  /// `Expired`
  String get package_status_expired {
    return Intl.message(
      'Expired',
      name: 'package_status_expired',
      desc: '',
      args: [],
    );
  }

  /// `Expiring Soon`
  String get package_status_expiring {
    return Intl.message(
      'Expiring Soon',
      name: 'package_status_expiring',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get package_status_active {
    return Intl.message(
      'Active',
      name: 'package_status_active',
      desc: '',
      args: [],
    );
  }

  /// `Remaining Days`
  String get package_remaining_days {
    return Intl.message(
      'Remaining Days',
      name: 'package_remaining_days',
      desc: '',
      args: [],
    );
  }

  /// `days`
  String get package_days {
    return Intl.message('days', name: 'package_days', desc: '', args: []);
  }

  /// `Usage Details`
  String get package_usage_title {
    return Intl.message(
      'Usage Details',
      name: 'package_usage_title',
      desc: '',
      args: [],
    );
  }

  /// `Track your package consumption`
  String get package_usage_subtitle {
    return Intl.message(
      'Track your package consumption',
      name: 'package_usage_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Used`
  String get package_used {
    return Intl.message('Used', name: 'package_used', desc: '', args: []);
  }

  /// `Remaining`
  String get package_remaining {
    return Intl.message(
      'Remaining',
      name: 'package_remaining',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get package_total {
    return Intl.message('Total', name: 'package_total', desc: '', args: []);
  }

  /// `Error Loading Package`
  String get package_error_title {
    return Intl.message(
      'Error Loading Package',
      name: 'package_error_title',
      desc: '',
      args: [],
    );
  }

  /// `No Active Package`
  String get package_no_package_title {
    return Intl.message(
      'No Active Package',
      name: 'package_no_package_title',
      desc: '',
      args: [],
    );
  }

  /// `You haven't subscribed to any package yet. Browse available packages and choose the best one for you.`
  String get package_no_package_subtitle {
    return Intl.message(
      'You haven\'t subscribed to any package yet. Browse available packages and choose the best one for you.',
      name: 'package_no_package_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Browse Packages`
  String get package_browse_packages {
    return Intl.message(
      'Browse Packages',
      name: 'package_browse_packages',
      desc: '',
      args: [],
    );
  }

  /// `Views`
  String get package_views {
    return Intl.message('Views', name: 'package_views', desc: '', args: []);
  }

  /// `Most Popular`
  String get package_most_popular {
    return Intl.message(
      'Most Popular',
      name: 'package_most_popular',
      desc: '',
      args: [],
    );
  }

  /// `Free`
  String get package_free {
    return Intl.message('Free', name: 'package_free', desc: '', args: []);
  }

  /// `Year`
  String get package_year {
    return Intl.message('Year', name: 'package_year', desc: '', args: []);
  }

  /// `Month`
  String get package_month {
    return Intl.message('Month', name: 'package_month', desc: '', args: []);
  }

  /// `Save`
  String get package_save {
    return Intl.message('Save', name: 'package_save', desc: '', args: []);
  }

  /// `Get Started`
  String get package_get_started {
    return Intl.message(
      'Get Started',
      name: 'package_get_started',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe Now`
  String get package_subscribe_now {
    return Intl.message(
      'Subscribe Now',
      name: 'package_subscribe_now',
      desc: '',
      args: [],
    );
  }

  /// `Complete Subscription`
  String get checkout_title {
    return Intl.message(
      'Complete Subscription',
      name: 'checkout_title',
      desc: '',
      args: [],
    );
  }

  /// `Package Details`
  String get checkout_package_details {
    return Intl.message(
      'Package Details',
      name: 'checkout_package_details',
      desc: '',
      args: [],
    );
  }

  /// `Billing Period`
  String get checkout_billing_period {
    return Intl.message(
      'Billing Period',
      name: 'checkout_billing_period',
      desc: '',
      args: [],
    );
  }

  /// `Monthly`
  String get checkout_monthly {
    return Intl.message(
      'Monthly',
      name: 'checkout_monthly',
      desc: '',
      args: [],
    );
  }

  /// `Yearly`
  String get checkout_yearly {
    return Intl.message('Yearly', name: 'checkout_yearly', desc: '', args: []);
  }

  /// `Payment Method`
  String get checkout_payment_method {
    return Intl.message(
      'Payment Method',
      name: 'checkout_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Credit Card`
  String get checkout_visa {
    return Intl.message(
      'Credit Card',
      name: 'checkout_visa',
      desc: '',
      args: [],
    );
  }

  /// `Cash Payment`
  String get checkout_cash {
    return Intl.message(
      'Cash Payment',
      name: 'checkout_cash',
      desc: '',
      args: [],
    );
  }

  /// `Promo Code`
  String get checkout_promo_code {
    return Intl.message(
      'Promo Code',
      name: 'checkout_promo_code',
      desc: '',
      args: [],
    );
  }

  /// `Enter promo code`
  String get checkout_promo_placeholder {
    return Intl.message(
      'Enter promo code',
      name: 'checkout_promo_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get checkout_apply {
    return Intl.message('Apply', name: 'checkout_apply', desc: '', args: []);
  }

  /// `Order Summary`
  String get checkout_order_summary {
    return Intl.message(
      'Order Summary',
      name: 'checkout_order_summary',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get checkout_subtotal {
    return Intl.message(
      'Subtotal',
      name: 'checkout_subtotal',
      desc: '',
      args: [],
    );
  }

  /// `Discount`
  String get checkout_discount {
    return Intl.message(
      'Discount',
      name: 'checkout_discount',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get checkout_total {
    return Intl.message('Total', name: 'checkout_total', desc: '', args: []);
  }

  /// `Confirm Subscription`
  String get checkout_confirm {
    return Intl.message(
      'Confirm Subscription',
      name: 'checkout_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Free Package`
  String get checkout_free_package {
    return Intl.message(
      'Free Package',
      name: 'checkout_free_package',
      desc: '',
      args: [],
    );
  }

  /// `Subscription Successful!`
  String get checkout_success_title {
    return Intl.message(
      'Subscription Successful!',
      name: 'checkout_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Start adding your properties now and begin your real estate journey.`
  String get checkout_success_message {
    return Intl.message(
      'Start adding your properties now and begin your real estate journey.',
      name: 'checkout_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Go to Home`
  String get checkout_go_home {
    return Intl.message(
      'Go to Home',
      name: 'checkout_go_home',
      desc: '',
      args: [],
    );
  }

  /// `View My Package`
  String get checkout_view_package {
    return Intl.message(
      'View My Package',
      name: 'checkout_view_package',
      desc: '',
      args: [],
    );
  }

  /// `Processing your order...`
  String get checkout_processing {
    return Intl.message(
      'Processing your order...',
      name: 'checkout_processing',
      desc: '',
      args: [],
    );
  }

  /// `Secure & Encrypted Payment`
  String get checkout_secure_payment {
    return Intl.message(
      'Secure & Encrypted Payment',
      name: 'checkout_secure_payment',
      desc: '',
      args: [],
    );
  }

  /// `Packages`
  String get packages_title {
    return Intl.message('Packages', name: 'packages_title', desc: '', args: []);
  }

  /// `Monthly`
  String get packages_monthly {
    return Intl.message(
      'Monthly',
      name: 'packages_monthly',
      desc: '',
      args: [],
    );
  }

  /// `Yearly`
  String get packages_yearly {
    return Intl.message('Yearly', name: 'packages_yearly', desc: '', args: []);
  }

  /// `Save 20%`
  String get packages_save_up_to {
    return Intl.message(
      'Save 20%',
      name: 'packages_save_up_to',
      desc: '',
      args: [],
    );
  }

  /// `Brokers`
  String get packages_brokers {
    return Intl.message(
      'Brokers',
      name: 'packages_brokers',
      desc: '',
      args: [],
    );
  }

  /// `Individuals`
  String get packages_individuals {
    return Intl.message(
      'Individuals',
      name: 'packages_individuals',
      desc: '',
      args: [],
    );
  }

  /// `No packages available`
  String get packages_no_packages {
    return Intl.message(
      'No packages available',
      name: 'packages_no_packages',
      desc: '',
      args: [],
    );
  }

  /// `Projects`
  String get projects {
    return Intl.message('Projects', name: 'projects', desc: '', args: []);
  }

  /// `Jobs`
  String get jobs {
    return Intl.message('Jobs', name: 'jobs', desc: '', args: []);
  }

  /// `Agencies`
  String get agencies {
    return Intl.message('Agencies', name: 'agencies', desc: '', args: []);
  }

  /// `Offers`
  String get offers {
    return Intl.message('Offers', name: 'offers', desc: '', args: []);
  }

  /// `Project`
  String get project {
    return Intl.message('Project', name: 'project', desc: '', args: []);
  }

  /// `Starts from`
  String get property_starts_from {
    return Intl.message(
      'Starts from',
      name: 'property_starts_from',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Featured Offers`
  String get property_offers_title {
    return Intl.message(
      'Featured Offers',
      name: 'property_offers_title',
      desc: '',
      args: [],
    );
  }

  /// `No offers available`
  String get property_no_offers {
    return Intl.message(
      'No offers available',
      name: 'property_no_offers',
      desc: '',
      args: [],
    );
  }

  /// `Try changing your filter or check back later`
  String get property_try_different_filter {
    return Intl.message(
      'Try changing your filter or check back later',
      name: 'property_try_different_filter',
      desc: '',
      args: [],
    );
  }

  /// `Search for projects ...`
  String get search_projects_hint {
    return Intl.message(
      'Search for projects ...',
      name: 'search_projects_hint',
      desc: '',
      args: [],
    );
  }

  /// `Performance Statistics`
  String get performance_statistics {
    return Intl.message(
      'Performance Statistics',
      name: 'performance_statistics',
      desc: '',
      args: [],
    );
  }

  /// `Property`
  String get property_label {
    return Intl.message('Property', name: 'property_label', desc: '', args: []);
  }

  /// `Property for Sale`
  String get property_for_sale {
    return Intl.message(
      'Property for Sale',
      name: 'property_for_sale',
      desc: '',
      args: [],
    );
  }

  /// `Property for Rent`
  String get property_for_rent {
    return Intl.message(
      'Property for Rent',
      name: 'property_for_rent',
      desc: '',
      args: [],
    );
  }

  /// `Project`
  String get project_label {
    return Intl.message('Project', name: 'project_label', desc: '', args: []);
  }

  /// `For Sale`
  String get for_sale_label {
    return Intl.message('For Sale', name: 'for_sale_label', desc: '', args: []);
  }

  /// `For Rent`
  String get for_rent_label {
    return Intl.message('For Rent', name: 'for_rent_label', desc: '', args: []);
  }

  /// `Job`
  String get job_label {
    return Intl.message('Job', name: 'job_label', desc: '', args: []);
  }

  /// `About Company`
  String get about_agent {
    return Intl.message(
      'About Company',
      name: 'about_agent',
      desc: '',
      args: [],
    );
  }

  /// `About Developer`
  String get about_developer {
    return Intl.message(
      'About Developer',
      name: 'about_developer',
      desc: '',
      args: [],
    );
  }

  /// `About Owner`
  String get about_owner {
    return Intl.message('About Owner', name: 'about_owner', desc: '', args: []);
  }

  /// `No information available about the agent`
  String get no_agent_info_available {
    return Intl.message(
      'No information available about the agent',
      name: 'no_agent_info_available',
      desc: '',
      args: [],
    );
  }

  /// `Verified`
  String get verified_label {
    return Intl.message('Verified', name: 'verified_label', desc: '', args: []);
  }

  /// `Developer Projects`
  String get developer_projects {
    return Intl.message(
      'Developer Projects',
      name: 'developer_projects',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `Prices`
  String get prices {
    return Intl.message('Prices', name: 'prices', desc: '', args: []);
  }

  /// `Initial price`
  String get initial_price {
    return Intl.message(
      'Initial price',
      name: 'initial_price',
      desc: '',
      args: [],
    );
  }

  /// `Resale Price`
  String get resale_price {
    return Intl.message(
      'Resale Price',
      name: 'resale_price',
      desc: '',
      args: [],
    );
  }

  /// `An Error Occurred`
  String get error_occurred {
    return Intl.message(
      'An Error Occurred',
      name: 'error_occurred',
      desc: '',
      args: [],
    );
  }

  /// `Could not load projects, please try again`
  String get failed_load_projects {
    return Intl.message(
      'Could not load projects, please try again',
      name: 'failed_load_projects',
      desc: '',
      args: [],
    );
  }

  /// `No Projects`
  String get no_projects {
    return Intl.message('No Projects', name: 'no_projects', desc: '', args: []);
  }

  /// `No projects currently available from this developer`
  String get no_projects_available {
    return Intl.message(
      'No projects currently available from this developer',
      name: 'no_projects_available',
      desc: '',
      args: [],
    );
  }

  /// `Choose Region`
  String get choose_region {
    return Intl.message(
      'Choose Region',
      name: 'choose_region',
      desc: '',
      args: [],
    );
  }

  /// `All Regions`
  String get all_regions {
    return Intl.message('All Regions', name: 'all_regions', desc: '', args: []);
  }

  /// `Property Type`
  String get property_type {
    return Intl.message(
      'Property Type',
      name: 'property_type',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all_label {
    return Intl.message('All', name: 'all_label', desc: '', args: []);
  }

  /// `Company Properties`
  String get agent_properties {
    return Intl.message(
      'Company Properties',
      name: 'agent_properties',
      desc: '',
      args: [],
    );
  }

  /// `Developer Properties`
  String get developer_properties {
    return Intl.message(
      'Developer Properties',
      name: 'developer_properties',
      desc: '',
      args: [],
    );
  }

  /// `Owner Properties`
  String get owner_properties {
    return Intl.message(
      'Owner Properties',
      name: 'owner_properties',
      desc: '',
      args: [],
    );
  }

  /// `Could not load properties, please try again`
  String get failed_load_properties {
    return Intl.message(
      'Could not load properties, please try again',
      name: 'failed_load_properties',
      desc: '',
      args: [],
    );
  }

  /// `No Properties`
  String get no_properties {
    return Intl.message(
      'No Properties',
      name: 'no_properties',
      desc: '',
      args: [],
    );
  }

  /// `No properties currently available from this agent`
  String get no_properties_available {
    return Intl.message(
      'No properties currently available from this agent',
      name: 'no_properties_available',
      desc: '',
      args: [],
    );
  }

  /// `Customer Reviews`
  String get customer_reviews {
    return Intl.message(
      'Customer Reviews',
      name: 'customer_reviews',
      desc: '',
      args: [],
    );
  }

  /// `Previous Customer Ratings`
  String get previous_customer_ratings {
    return Intl.message(
      'Previous Customer Ratings',
      name: 'previous_customer_ratings',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Rating`
  String get add_your_rating {
    return Intl.message(
      'Add Your Rating',
      name: 'add_your_rating',
      desc: '',
      args: [],
    );
  }

  /// `Share your experience...`
  String get share_your_experience {
    return Intl.message(
      'Share your experience...',
      name: 'share_your_experience',
      desc: '',
      args: [],
    );
  }

  /// `Send Rating`
  String get send_rating {
    return Intl.message('Send Rating', name: 'send_rating', desc: '', args: []);
  }

  /// `Rating sent successfully`
  String get rating_sent_successfully {
    return Intl.message(
      'Rating sent successfully',
      name: 'rating_sent_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Excellent! ⭐`
  String get excellent_five_stars {
    return Intl.message(
      'Excellent! ⭐',
      name: 'excellent_five_stars',
      desc: '',
      args: [],
    );
  }

  /// `Excellent 👍`
  String get excellent_thumbs_up {
    return Intl.message(
      'Excellent 👍',
      name: 'excellent_thumbs_up',
      desc: '',
      args: [],
    );
  }

  /// `Good 👌`
  String get good_ok_sign {
    return Intl.message('Good 👌', name: 'good_ok_sign', desc: '', args: []);
  }

  /// `Acceptable 😐`
  String get acceptable_neutral {
    return Intl.message(
      'Acceptable 😐',
      name: 'acceptable_neutral',
      desc: '',
      args: [],
    );
  }

  /// `Poor 👎`
  String get poor_thumbs_down {
    return Intl.message(
      'Poor 👎',
      name: 'poor_thumbs_down',
      desc: '',
      args: [],
    );
  }

  /// `Unit`
  String get unit_label {
    return Intl.message('Unit', name: 'unit_label', desc: '', args: []);
  }

  /// `Developer Price`
  String get developer_price {
    return Intl.message(
      'Developer Price',
      name: 'developer_price',
      desc: '',
      args: [],
    );
  }

  /// `Resale`
  String get resale_label {
    return Intl.message('Resale', name: 'resale_label', desc: '', args: []);
  }

  /// `Price not specified`
  String get price_not_specified {
    return Intl.message(
      'Price not specified',
      name: 'price_not_specified',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading_text {
    return Intl.message('Loading...', name: 'loading_text', desc: '', args: []);
  }

  /// `Error`
  String get error_text {
    return Intl.message('Error', name: 'error_text', desc: '', args: []);
  }

  /// `No data available`
  String get no_data_available {
    return Intl.message(
      'No data available',
      name: 'no_data_available',
      desc: '',
      args: [],
    );
  }

  /// `Contact Developer`
  String get contact_developer {
    return Intl.message(
      'Contact Developer',
      name: 'contact_developer',
      desc: '',
      args: [],
    );
  }

  /// `Contact Company`
  String get contact_company {
    return Intl.message(
      'Contact Company',
      name: 'contact_company',
      desc: '',
      args: [],
    );
  }

  /// `Featured`
  String get featured_label {
    return Intl.message('Featured', name: 'featured_label', desc: '', args: []);
  }

  /// `No Results`
  String get no_results {
    return Intl.message('No Results', name: 'no_results', desc: '', args: []);
  }

  /// `No Companies`
  String get no_companies {
    return Intl.message(
      'No Companies',
      name: 'no_companies',
      desc: '',
      args: [],
    );
  }

  /// `We couldn't find results for "{keyword}"\nTry searching with different words`
  String no_search_results(Object keyword) {
    return Intl.message(
      'We couldn\'t find results for "$keyword"\nTry searching with different words',
      name: 'no_search_results',
      desc: '',
      args: [keyword],
    );
  }

  /// `Buy Addons`
  String get buy_addons {
    return Intl.message('Buy Addons', name: 'buy_addons', desc: '', args: []);
  }

  /// `Buy Package`
  String get buy_package {
    return Intl.message('Buy Package', name: 'buy_package', desc: '', args: []);
  }

  /// `Please select a rating from 1 to 5 stars`
  String get please_select_rating {
    return Intl.message(
      'Please select a rating from 1 to 5 stars',
      name: 'please_select_rating',
      desc: '',
      args: [],
    );
  }

  /// `Please write a comment or review`
  String get please_write_comment {
    return Intl.message(
      'Please write a comment or review',
      name: 'please_write_comment',
      desc: '',
      args: [],
    );
  }

  /// `Login Required`
  String get login_required_title {
    return Intl.message(
      'Login Required',
      name: 'login_required_title',
      desc: '',
      args: [],
    );
  }

  /// `You must log in first to add a rating or review for the agent`
  String get login_required_for_rating {
    return Intl.message(
      'You must log in first to add a rating or review for the agent',
      name: 'login_required_for_rating',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while submitting the rating`
  String get rating_submission_error {
    return Intl.message(
      'An error occurred while submitting the rating',
      name: 'rating_submission_error',
      desc: '',
      args: [],
    );
  }

  /// `No reviews yet`
  String get no_reviews_yet {
    return Intl.message(
      'No reviews yet',
      name: 'no_reviews_yet',
      desc: '',
      args: [],
    );
  }

  /// `Be the first to review this agent`
  String get be_first_to_review {
    return Intl.message(
      'Be the first to review this agent',
      name: 'be_first_to_review',
      desc: '',
      args: [],
    );
  }

  /// `Error loading reviews`
  String get error_loading_reviews {
    return Intl.message(
      'Error loading reviews',
      name: 'error_loading_reviews',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry_button {
    return Intl.message('Retry', name: 'retry_button', desc: '', args: []);
  }

  /// `No companies available currently\nPlease try again later`
  String get no_companies_available {
    return Intl.message(
      'No companies available currently\nPlease try again later',
      name: 'no_companies_available',
      desc: '',
      args: [],
    );
  }

  /// `Clear Search`
  String get clear_search {
    return Intl.message(
      'Clear Search',
      name: 'clear_search',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Developer`
  String get real_estate_developer {
    return Intl.message(
      'Real Estate Developer',
      name: 'real_estate_developer',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Broker`
  String get real_estate_broker {
    return Intl.message(
      'Real Estate Broker',
      name: 'real_estate_broker',
      desc: '',
      args: [],
    );
  }

  /// `Loading more...`
  String get loading_more {
    return Intl.message(
      'Loading more...',
      name: 'loading_more',
      desc: '',
      args: [],
    );
  }

  /// `Search for agent or developer...`
  String get search_agent_developer {
    return Intl.message(
      'Search for agent or developer...',
      name: 'search_agent_developer',
      desc: '',
      args: [],
    );
  }

  /// `Agents & Developers`
  String get agents_developers {
    return Intl.message(
      'Agents & Developers',
      name: 'agents_developers',
      desc: '',
      args: [],
    );
  }

  /// `Agents`
  String get agents_label {
    return Intl.message('Agents', name: 'agents_label', desc: '', args: []);
  }

  /// `Developers`
  String get developers_label {
    return Intl.message(
      'Developers',
      name: 'developers_label',
      desc: '',
      args: [],
    );
  }

  /// `Featured Agents`
  String get featured_agents {
    return Intl.message(
      'Featured Agents',
      name: 'featured_agents',
      desc: '',
      args: [],
    );
  }

  /// `Featured Developers`
  String get featured_developers {
    return Intl.message(
      'Featured Developers',
      name: 'featured_developers',
      desc: '',
      args: [],
    );
  }

  /// `{name} added to favorites`
  String added_to_favorites(String name) {
    return Intl.message(
      '$name added to favorites',
      name: 'added_to_favorites',
      desc: '',
      args: [name],
    );
  }

  /// `{name} removed from favorites`
  String removed_from_favorites(String name) {
    return Intl.message(
      '$name removed from favorites',
      name: 'removed_from_favorites',
      desc: '',
      args: [name],
    );
  }

  /// `Company added to favorites`
  String get company_added_to_favorites {
    return Intl.message(
      'Company added to favorites',
      name: 'company_added_to_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Company removed from favorites`
  String get company_removed_from_favorites {
    return Intl.message(
      'Company removed from favorites',
      name: 'company_removed_from_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Agent added to favorites`
  String get agent_added_to_favorites {
    return Intl.message(
      'Agent added to favorites',
      name: 'agent_added_to_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Agent removed from favorites`
  String get agent_removed_from_favorites {
    return Intl.message(
      'Agent removed from favorites',
      name: 'agent_removed_from_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Developer added to favorites`
  String get developer_added_to_favorites {
    return Intl.message(
      'Developer added to favorites',
      name: 'developer_added_to_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Developer removed from favorites`
  String get developer_removed_from_favorites {
    return Intl.message(
      'Developer removed from favorites',
      name: 'developer_removed_from_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Error occurred while updating favorites`
  String get favorites_update_error {
    return Intl.message(
      'Error occurred while updating favorites',
      name: 'favorites_update_error',
      desc: '',
      args: [],
    );
  }

  /// `Contact via WhatsApp`
  String get contact_via_whatsapp {
    return Intl.message(
      'Contact via WhatsApp',
      name: 'contact_via_whatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Contact via Phone`
  String get contact_via_phone {
    return Intl.message(
      'Contact via Phone',
      name: 'contact_via_phone',
      desc: '',
      args: [],
    );
  }

  /// `Contact via Email`
  String get contact_via_email {
    return Intl.message(
      'Contact via Email',
      name: 'contact_via_email',
      desc: '',
      args: [],
    );
  }

  /// `Please fill the following information to contact the company`
  String get contact_form_subtitle {
    return Intl.message(
      'Please fill the following information to contact the company',
      name: 'contact_form_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Show data without login`
  String get contact_as_guest {
    return Intl.message(
      'Show data without login',
      name: 'contact_as_guest',
      desc: '',
      args: [],
    );
  }

  /// `Enter your details to contact the company`
  String get continue_as_guest_subtitle {
    return Intl.message(
      'Enter your details to contact the company',
      name: 'continue_as_guest_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_first_title {
    return Intl.message('Login', name: 'login_first_title', desc: '', args: []);
  }

  /// `Login to your account for a better experience`
  String get login_first_subtitle {
    return Intl.message(
      'Login to your account for a better experience',
      name: 'login_first_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get or_text {
    return Intl.message('OR', name: 'or_text', desc: '', args: []);
  }

  /// `Choose how you want to contact`
  String get choose_contact_method {
    return Intl.message(
      'Choose how you want to contact',
      name: 'choose_contact_method',
      desc: '',
      args: [],
    );
  }

  /// `Or login first`
  String get or_login_first {
    return Intl.message(
      'Or login first',
      name: 'or_login_first',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_to_continue {
    return Intl.message('Login', name: 'login_to_continue', desc: '', args: []);
  }

  /// `Confirm Your Data`
  String get confirm_your_data {
    return Intl.message(
      'Confirm Your Data',
      name: 'confirm_your_data',
      desc: '',
      args: [],
    );
  }

  /// `Please review your information before sending`
  String get confirm_data_subtitle {
    return Intl.message(
      'Please review your information before sending',
      name: 'confirm_data_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Your Name`
  String get your_name {
    return Intl.message('Your Name', name: 'your_name', desc: '', args: []);
  }

  /// `Your Phone`
  String get your_phone {
    return Intl.message('Your Phone', name: 'your_phone', desc: '', args: []);
  }

  /// `Edit`
  String get edit_data {
    return Intl.message('Edit', name: 'edit_data', desc: '', args: []);
  }

  /// `Confirm & Send`
  String get confirm_and_send {
    return Intl.message(
      'Confirm & Send',
      name: 'confirm_and_send',
      desc: '',
      args: [],
    );
  }

  /// `Request Sent Successfully!`
  String get request_sent_successfully {
    return Intl.message(
      'Request Sent Successfully!',
      name: 'request_sent_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Redirecting you now...`
  String get redirecting_now {
    return Intl.message(
      'Redirecting you now...',
      name: 'redirecting_now',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Country Code`
  String get country_code {
    return Intl.message(
      'Country Code',
      name: 'country_code',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobile_number {
    return Intl.message(
      'Mobile Number',
      name: 'mobile_number',
      desc: '',
      args: [],
    );
  }

  /// `Name is required`
  String get name_required {
    return Intl.message(
      'Name is required',
      name: 'name_required',
      desc: '',
      args: [],
    );
  }

  /// `Country code is required`
  String get country_code_required {
    return Intl.message(
      'Country code is required',
      name: 'country_code_required',
      desc: '',
      args: [],
    );
  }

  /// `Mobile number is required`
  String get mobile_required {
    return Intl.message(
      'Mobile number is required',
      name: 'mobile_required',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number for selected country`
  String get invalid_phone_number {
    return Intl.message(
      'Invalid phone number for selected country',
      name: 'invalid_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Send Contact Request`
  String get send_contact_request {
    return Intl.message(
      'Send Contact Request',
      name: 'send_contact_request',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Email Address`
  String get email_dialog_title {
    return Intl.message(
      'Email Address',
      name: 'email_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `You can contact us via the following email`
  String get email_dialog_subtitle {
    return Intl.message(
      'You can contact us via the following email',
      name: 'email_dialog_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email copied to clipboard`
  String get email_copied {
    return Intl.message(
      'Email copied to clipboard',
      name: 'email_copied',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get copy_email {
    return Intl.message('Copy', name: 'copy_email', desc: '', args: []);
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Contact request sent successfully`
  String get lead_sent_success {
    return Intl.message(
      'Contact request sent successfully',
      name: 'lead_sent_success',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while sending the contact request`
  String get lead_sent_error {
    return Intl.message(
      'An error occurred while sending the contact request',
      name: 'lead_sent_error',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while opening the app`
  String get contact_open_error {
    return Intl.message(
      'An error occurred while opening the app',
      name: 'contact_open_error',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number with Country Code`
  String get phone_number_with_country {
    return Intl.message(
      'Phone Number with Country Code',
      name: 'phone_number_with_country',
      desc: '',
      args: [],
    );
  }

  /// `Offer Type`
  String get offer_type {
    return Intl.message('Offer Type', name: 'offer_type', desc: '', args: []);
  }

  /// `Select Offer Type`
  String get select_offer_type {
    return Intl.message(
      'Select Offer Type',
      name: 'select_offer_type',
      desc: '',
      args: [],
    );
  }

  /// `Please select offer type`
  String get please_select_offer_type {
    return Intl.message(
      'Please select offer type',
      name: 'please_select_offer_type',
      desc: '',
      args: [],
    );
  }

  /// `Sending...`
  String get sending {
    return Intl.message('Sending...', name: 'sending', desc: '', args: []);
  }

  /// `Offer sent successfully`
  String get offer_sent_successfully {
    return Intl.message(
      'Offer sent successfully',
      name: 'offer_sent_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Please enter phone number`
  String get please_enter_phone_number {
    return Intl.message(
      'Please enter phone number',
      name: 'please_enter_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Property added to wishlist successfully`
  String get property_added_to_wishlist {
    return Intl.message(
      'Property added to wishlist successfully',
      name: 'property_added_to_wishlist',
      desc: '',
      args: [],
    );
  }

  /// `Property removed from wishlist`
  String get property_removed_from_wishlist {
    return Intl.message(
      'Property removed from wishlist',
      name: 'property_removed_from_wishlist',
      desc: '',
      args: [],
    );
  }

  /// `Project added to wishlist successfully`
  String get project_added_to_wishlist {
    return Intl.message(
      'Project added to wishlist successfully',
      name: 'project_added_to_wishlist',
      desc: '',
      args: [],
    );
  }

  /// `Project removed from wishlist`
  String get project_removed_from_wishlist {
    return Intl.message(
      'Project removed from wishlist',
      name: 'project_removed_from_wishlist',
      desc: '',
      args: [],
    );
  }

  /// `Your offer has been submitted successfully`
  String get offer_submit_success {
    return Intl.message(
      'Your offer has been submitted successfully',
      name: 'offer_submit_success',
      desc: '',
      args: [],
    );
  }

  /// `Your message has been sent successfully`
  String get message_submit_success {
    return Intl.message(
      'Your message has been sent successfully',
      name: 'message_submit_success',
      desc: '',
      args: [],
    );
  }

  /// `Your rating has been submitted successfully`
  String get rating_submit_success {
    return Intl.message(
      'Your rating has been submitted successfully',
      name: 'rating_submit_success',
      desc: '',
      args: [],
    );
  }

  /// `Developer Dashboard`
  String get dashboard_banner_title_developer {
    return Intl.message(
      'Developer Dashboard',
      name: 'dashboard_banner_title_developer',
      desc: '',
      args: [],
    );
  }

  /// `Broker Dashboard`
  String get dashboard_banner_title_broker {
    return Intl.message(
      'Broker Dashboard',
      name: 'dashboard_banner_title_broker',
      desc: '',
      args: [],
    );
  }

  /// `Manage your properties, projects, and track your performance from the control panel`
  String get dashboard_banner_subtitle {
    return Intl.message(
      'Manage your properties, projects, and track your performance from the control panel',
      name: 'dashboard_banner_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Go to Dashboard`
  String get dashboard_banner_button {
    return Intl.message(
      'Go to Dashboard',
      name: 'dashboard_banner_button',
      desc: '',
      args: [],
    );
  }

  /// `Favorites feature is not available for developer and broker accounts`
  String get favorites_not_available_for_vendors {
    return Intl.message(
      'Favorites feature is not available for developer and broker accounts',
      name: 'favorites_not_available_for_vendors',
      desc: '',
      args: [],
    );
  }

  /// `Payment Plans`
  String get payment_plans {
    return Intl.message(
      'Payment Plans',
      name: 'payment_plans',
      desc: '',
      args: [],
    );
  }

  /// `First Installment Plan`
  String get installment_plan_1 {
    return Intl.message(
      'First Installment Plan',
      name: 'installment_plan_1',
      desc: '',
      args: [],
    );
  }

  /// `Second Installment Plan`
  String get installment_plan_2 {
    return Intl.message(
      'Second Installment Plan',
      name: 'installment_plan_2',
      desc: '',
      args: [],
    );
  }

  /// `Third Installment Plan`
  String get installment_plan_3 {
    return Intl.message(
      'Third Installment Plan',
      name: 'installment_plan_3',
      desc: '',
      args: [],
    );
  }

  /// `Fourth Installment Plan`
  String get installment_plan_4 {
    return Intl.message(
      'Fourth Installment Plan',
      name: 'installment_plan_4',
      desc: '',
      args: [],
    );
  }

  /// `Fifth Installment Plan`
  String get installment_plan_5 {
    return Intl.message(
      'Fifth Installment Plan',
      name: 'installment_plan_5',
      desc: '',
      args: [],
    );
  }

  /// `Sixth Installment Plan`
  String get installment_plan_6 {
    return Intl.message(
      'Sixth Installment Plan',
      name: 'installment_plan_6',
      desc: '',
      args: [],
    );
  }

  /// `Seventh Installment Plan`
  String get installment_plan_7 {
    return Intl.message(
      'Seventh Installment Plan',
      name: 'installment_plan_7',
      desc: '',
      args: [],
    );
  }

  /// `Eighth Installment Plan`
  String get installment_plan_8 {
    return Intl.message(
      'Eighth Installment Plan',
      name: 'installment_plan_8',
      desc: '',
      args: [],
    );
  }

  /// `Ninth Installment Plan`
  String get installment_plan_9 {
    return Intl.message(
      'Ninth Installment Plan',
      name: 'installment_plan_9',
      desc: '',
      args: [],
    );
  }

  /// `Tenth Installment Plan`
  String get installment_plan_10 {
    return Intl.message(
      'Tenth Installment Plan',
      name: 'installment_plan_10',
      desc: '',
      args: [],
    );
  }

  /// `Down Payment`
  String get down_payment {
    return Intl.message(
      'Down Payment',
      name: 'down_payment',
      desc: '',
      args: [],
    );
  }

  /// `Installment Period`
  String get installment_period {
    return Intl.message(
      'Installment Period',
      name: 'installment_period',
      desc: '',
      args: [],
    );
  }

  /// `Years`
  String get years {
    return Intl.message('Years', name: 'years', desc: '', args: []);
  }

  /// `Premium`
  String get premium {
    return Intl.message('Premium', name: 'premium', desc: '', args: []);
  }

  /// `View Map`
  String get view_map {
    return Intl.message('View Map', name: 'view_map', desc: '', args: []);
  }

  /// `Master Plan`
  String get master_plan {
    return Intl.message('Master Plan', name: 'master_plan', desc: '', args: []);
  }

  /// `Map not available`
  String get map_not_available {
    return Intl.message(
      'Map not available',
      name: 'map_not_available',
      desc: '',
      args: [],
    );
  }

  /// `Cannot open map`
  String get cannot_open_map {
    return Intl.message(
      'Cannot open map',
      name: 'cannot_open_map',
      desc: '',
      args: [],
    );
  }

  /// `Master plan not available`
  String get master_plan_not_available {
    return Intl.message(
      'Master plan not available',
      name: 'master_plan_not_available',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load image`
  String get image_load_error {
    return Intl.message(
      'Failed to load image',
      name: 'image_load_error',
      desc: '',
      args: [],
    );
  }

  /// `Project Status`
  String get project_status {
    return Intl.message(
      'Project Status',
      name: 'project_status',
      desc: '',
      args: [],
    );
  }

  /// `Delivery Date`
  String get delivery_date {
    return Intl.message(
      'Delivery Date',
      name: 'delivery_date',
      desc: '',
      args: [],
    );
  }

  /// `Total Units`
  String get total_units {
    return Intl.message('Total Units', name: 'total_units', desc: '', args: []);
  }

  /// `Unit`
  String get unit {
    return Intl.message('Unit', name: 'unit', desc: '', args: []);
  }

  /// `Green Area`
  String get green_area {
    return Intl.message('Green Area', name: 'green_area', desc: '', args: []);
  }

  /// `Available Properties`
  String get available_properties {
    return Intl.message(
      'Available Properties',
      name: 'available_properties',
      desc: '',
      args: [],
    );
  }

  /// `Project Details`
  String get project_details {
    return Intl.message(
      'Project Details',
      name: 'project_details',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get status_completed {
    return Intl.message(
      'Completed',
      name: 'status_completed',
      desc: '',
      args: [],
    );
  }

  /// `Under Construction`
  String get status_under_construction {
    return Intl.message(
      'Under Construction',
      name: 'status_under_construction',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming`
  String get status_upcoming {
    return Intl.message(
      'Upcoming',
      name: 'status_upcoming',
      desc: '',
      args: [],
    );
  }

  /// `Amenities`
  String get amenities {
    return Intl.message('Amenities', name: 'amenities', desc: '', args: []);
  }

  /// `Read More`
  String get read_more {
    return Intl.message('Read More', name: 'read_more', desc: '', args: []);
  }

  /// `Read Less`
  String get read_less {
    return Intl.message('Read Less', name: 'read_less', desc: '', args: []);
  }

  /// `Step`
  String get step {
    return Intl.message('Step', name: 'step', desc: '', args: []);
  }

  /// `of`
  String get of_text {
    return Intl.message('of', name: 'of_text', desc: '', args: []);
  }

  /// `Select Purpose`
  String get select_purpose {
    return Intl.message(
      'Select Purpose',
      name: 'select_purpose',
      desc: '',
      args: [],
    );
  }

  /// `Choose the purpose of adding the property`
  String get select_purpose_desc {
    return Intl.message(
      'Choose the purpose of adding the property',
      name: 'select_purpose_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select Category`
  String get select_category {
    return Intl.message(
      'Select Category',
      name: 'select_category',
      desc: '',
      args: [],
    );
  }

  /// `Choose the appropriate property category`
  String get select_category_desc {
    return Intl.message(
      'Choose the appropriate property category',
      name: 'select_category_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select Property Type`
  String get select_property_type {
    return Intl.message(
      'Select Property Type',
      name: 'select_property_type',
      desc: '',
      args: [],
    );
  }

  /// `Choose the type of property you want to add`
  String get select_property_type_desc {
    return Intl.message(
      'Choose the type of property you want to add',
      name: 'select_property_type_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select Location`
  String get select_location {
    return Intl.message(
      'Select Location',
      name: 'select_location',
      desc: '',
      args: [],
    );
  }

  /// `Specify the property location accurately`
  String get select_location_desc {
    return Intl.message(
      'Specify the property location accurately',
      name: 'select_location_desc',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `Select Country`
  String get select_country {
    return Intl.message(
      'Select Country',
      name: 'select_country',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Select City`
  String get select_city {
    return Intl.message('Select City', name: 'select_city', desc: '', args: []);
  }

  /// `Region`
  String get region {
    return Intl.message('Region', name: 'region', desc: '', args: []);
  }

  /// `Select Region`
  String get select_region {
    return Intl.message(
      'Select Region',
      name: 'select_region',
      desc: '',
      args: [],
    );
  }

  /// `Sub Region`
  String get sub_region {
    return Intl.message('Sub Region', name: 'sub_region', desc: '', args: []);
  }

  /// `Select Sub Region`
  String get select_sub_region {
    return Intl.message(
      'Select Sub Region',
      name: 'select_sub_region',
      desc: '',
      args: [],
    );
  }

  /// `Optional`
  String get optional {
    return Intl.message('Optional', name: 'optional', desc: '', args: []);
  }

  /// `Property Details`
  String get property_details {
    return Intl.message(
      'Property Details',
      name: 'property_details',
      desc: '',
      args: [],
    );
  }

  /// `Enter property details in both languages`
  String get property_details_desc {
    return Intl.message(
      'Enter property details in both languages',
      name: 'property_details_desc',
      desc: '',
      args: [],
    );
  }

  /// `Title (English)`
  String get title_en {
    return Intl.message(
      'Title (English)',
      name: 'title_en',
      desc: '',
      args: [],
    );
  }

  /// `Enter title in English`
  String get enter_title_en {
    return Intl.message(
      'Enter title in English',
      name: 'enter_title_en',
      desc: '',
      args: [],
    );
  }

  /// `Title (Arabic)`
  String get title_ar {
    return Intl.message('Title (Arabic)', name: 'title_ar', desc: '', args: []);
  }

  /// `Enter title in Arabic`
  String get enter_title_ar {
    return Intl.message(
      'Enter title in Arabic',
      name: 'enter_title_ar',
      desc: '',
      args: [],
    );
  }

  /// `Address (English)`
  String get address_en {
    return Intl.message(
      'Address (English)',
      name: 'address_en',
      desc: '',
      args: [],
    );
  }

  /// `Enter address in English`
  String get enter_address_en {
    return Intl.message(
      'Enter address in English',
      name: 'enter_address_en',
      desc: '',
      args: [],
    );
  }

  /// `Address (Arabic)`
  String get address_ar {
    return Intl.message(
      'Address (Arabic)',
      name: 'address_ar',
      desc: '',
      args: [],
    );
  }

  /// `Enter address in Arabic`
  String get enter_address_ar {
    return Intl.message(
      'Enter address in Arabic',
      name: 'enter_address_ar',
      desc: '',
      args: [],
    );
  }

  /// `Description (English)`
  String get description_en {
    return Intl.message(
      'Description (English)',
      name: 'description_en',
      desc: '',
      args: [],
    );
  }

  /// `Enter property description in English`
  String get enter_description_en {
    return Intl.message(
      'Enter property description in English',
      name: 'enter_description_en',
      desc: '',
      args: [],
    );
  }

  /// `Description (Arabic)`
  String get description_ar {
    return Intl.message(
      'Description (Arabic)',
      name: 'description_ar',
      desc: '',
      args: [],
    );
  }

  /// `Enter property description in Arabic`
  String get enter_description_ar {
    return Intl.message(
      'Enter property description in Arabic',
      name: 'enter_description_ar',
      desc: '',
      args: [],
    );
  }

  /// `Video URL`
  String get video_url {
    return Intl.message('Video URL', name: 'video_url', desc: '', args: []);
  }

  /// `Enter YouTube video URL`
  String get enter_video_url {
    return Intl.message(
      'Enter YouTube video URL',
      name: 'enter_video_url',
      desc: '',
      args: [],
    );
  }

  /// `Location Code`
  String get location_iframe {
    return Intl.message(
      'Location Code',
      name: 'location_iframe',
      desc: '',
      args: [],
    );
  }

  /// `Enter location iframe code`
  String get enter_location_iframe {
    return Intl.message(
      'Enter location iframe code',
      name: 'enter_location_iframe',
      desc: '',
      args: [],
    );
  }

  /// `Property Specifications`
  String get property_specs {
    return Intl.message(
      'Property Specifications',
      name: 'property_specs',
      desc: '',
      args: [],
    );
  }

  /// `Enter detailed property specifications`
  String get property_specs_desc {
    return Intl.message(
      'Enter detailed property specifications',
      name: 'property_specs_desc',
      desc: '',
      args: [],
    );
  }

  /// `No specifications required for this type`
  String get no_inputs_required {
    return Intl.message(
      'No specifications required for this type',
      name: 'no_inputs_required',
      desc: '',
      args: [],
    );
  }

  /// `Finishing Type`
  String get finishing_type {
    return Intl.message(
      'Finishing Type',
      name: 'finishing_type',
      desc: '',
      args: [],
    );
  }

  /// `Reception Floor Type`
  String get reception_floor_type {
    return Intl.message(
      'Reception Floor Type',
      name: 'reception_floor_type',
      desc: '',
      args: [],
    );
  }

  /// `Select the amenities and services available in the property`
  String get amenities_desc {
    return Intl.message(
      'Select the amenities and services available in the property',
      name: 'amenities_desc',
      desc: '',
      args: [],
    );
  }

  /// `Property Images`
  String get property_images {
    return Intl.message(
      'Property Images',
      name: 'property_images',
      desc: '',
      args: [],
    );
  }

  /// `Add property images to attract buyers`
  String get property_images_desc {
    return Intl.message(
      'Add property images to attract buyers',
      name: 'property_images_desc',
      desc: '',
      args: [],
    );
  }

  /// `Primary Image`
  String get primary_image {
    return Intl.message(
      'Primary Image',
      name: 'primary_image',
      desc: '',
      args: [],
    );
  }

  /// `Additional Images`
  String get slider_images {
    return Intl.message(
      'Additional Images',
      name: 'slider_images',
      desc: '',
      args: [],
    );
  }

  /// `Select Image Source`
  String get select_image_source {
    return Intl.message(
      'Select Image Source',
      name: 'select_image_source',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message('Camera', name: 'camera', desc: '', args: []);
  }

  /// `Gallery`
  String get gallery {
    return Intl.message('Gallery', name: 'gallery', desc: '', args: []);
  }

  /// `Tap to add image`
  String get tap_to_add_image {
    return Intl.message(
      'Tap to add image',
      name: 'tap_to_add_image',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Pricing`
  String get pricing {
    return Intl.message('Pricing', name: 'pricing', desc: '', args: []);
  }

  /// `Set the property price and sale method`
  String get pricing_desc {
    return Intl.message(
      'Set the property price and sale method',
      name: 'pricing_desc',
      desc: '',
      args: [],
    );
  }

  /// `Offer Type`
  String get for_what {
    return Intl.message('Offer Type', name: 'for_what', desc: '', args: []);
  }

  /// `For Sale`
  String get for_sale {
    return Intl.message('For Sale', name: 'for_sale', desc: '', args: []);
  }

  /// `For Rent`
  String get for_rent {
    return Intl.message('For Rent', name: 'for_rent', desc: '', args: []);
  }

  /// `Sale & Rent`
  String get for_both {
    return Intl.message('Sale & Rent', name: 'for_both', desc: '', args: []);
  }

  /// `Select Currency`
  String get select_currency {
    return Intl.message(
      'Select Currency',
      name: 'select_currency',
      desc: '',
      args: [],
    );
  }

  /// `Sale Price`
  String get sale_price {
    return Intl.message('Sale Price', name: 'sale_price', desc: '', args: []);
  }

  /// `Rent Price`
  String get rent_price {
    return Intl.message('Rent Price', name: 'rent_price', desc: '', args: []);
  }

  /// `Rent Duration`
  String get rent_duration {
    return Intl.message(
      'Rent Duration',
      name: 'rent_duration',
      desc: '',
      args: [],
    );
  }

  /// `Priority`
  String get priority {
    return Intl.message('Priority', name: 'priority', desc: '', args: []);
  }

  /// `Normal`
  String get normal {
    return Intl.message('Normal', name: 'normal', desc: '', args: []);
  }

  /// `Review Property`
  String get review_property {
    return Intl.message(
      'Review Property',
      name: 'review_property',
      desc: '',
      args: [],
    );
  }

  /// `Review property data before submission`
  String get review_property_desc {
    return Intl.message(
      'Review property data before submission',
      name: 'review_property_desc',
      desc: '',
      args: [],
    );
  }

  /// `Property Info`
  String get property_info {
    return Intl.message(
      'Property Info',
      name: 'property_info',
      desc: '',
      args: [],
    );
  }

  /// `Purpose`
  String get purpose {
    return Intl.message('Purpose', name: 'purpose', desc: '', args: []);
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Finishing`
  String get finishing {
    return Intl.message('Finishing', name: 'finishing', desc: '', args: []);
  }

  /// `Selected Amenities`
  String get selected_amenities {
    return Intl.message(
      'Selected Amenities',
      name: 'selected_amenities',
      desc: '',
      args: [],
    );
  }

  /// `amenities selected`
  String get amenities_selected {
    return Intl.message(
      'amenities selected',
      name: 'amenities_selected',
      desc: '',
      args: [],
    );
  }

  /// `Images`
  String get images {
    return Intl.message('Images', name: 'images', desc: '', args: []);
  }

  /// `Uploaded`
  String get uploaded {
    return Intl.message('Uploaded', name: 'uploaded', desc: '', args: []);
  }

  /// `Not Uploaded`
  String get not_uploaded {
    return Intl.message(
      'Not Uploaded',
      name: 'not_uploaded',
      desc: '',
      args: [],
    );
  }

  /// `images uploaded`
  String get images_uploaded {
    return Intl.message(
      'images uploaded',
      name: 'images_uploaded',
      desc: '',
      args: [],
    );
  }

  /// `Property is ready to submit, press Submit to continue`
  String get ready_to_submit {
    return Intl.message(
      'Property is ready to submit, press Submit to continue',
      name: 'ready_to_submit',
      desc: '',
      args: [],
    );
  }

  /// `Add Property`
  String get add_property {
    return Intl.message(
      'Add Property',
      name: 'add_property',
      desc: '',
      args: [],
    );
  }

  /// `Login to Add Property`
  String get login_to_add_property {
    return Intl.message(
      'Login to Add Property',
      name: 'login_to_add_property',
      desc: '',
      args: [],
    );
  }

  /// `You need to login first to add your property and access all features`
  String get login_to_add_property_desc {
    return Intl.message(
      'You need to login first to add your property and access all features',
      name: 'login_to_add_property_desc',
      desc: '',
      args: [],
    );
  }

  /// `Add your properties easily`
  String get add_properties_easily {
    return Intl.message(
      'Add your properties easily',
      name: 'add_properties_easily',
      desc: '',
      args: [],
    );
  }

  /// `Show your properties to thousands`
  String get show_to_thousands {
    return Intl.message(
      'Show your properties to thousands',
      name: 'show_to_thousands',
      desc: '',
      args: [],
    );
  }

  /// `Track your property stats`
  String get track_property_stats {
    return Intl.message(
      'Track your property stats',
      name: 'track_property_stats',
      desc: '',
      args: [],
    );
  }

  /// `Normal`
  String get normal_properties {
    return Intl.message(
      'Normal',
      name: 'normal_properties',
      desc: '',
      args: [],
    );
  }

  /// `Featured`
  String get featured_properties {
    return Intl.message(
      'Featured',
      name: 'featured_properties',
      desc: '',
      args: [],
    );
  }

  /// `No active package`
  String get no_active_package {
    return Intl.message(
      'No active package',
      name: 'no_active_package',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Fill all details`
  String get fill_all_details {
    return Intl.message(
      'Fill all details',
      name: 'fill_all_details',
      desc: '',
      args: [],
    );
  }

  /// `Check title validity`
  String get check_title_validity {
    return Intl.message(
      'Check title validity',
      name: 'check_title_validity',
      desc: '',
      args: [],
    );
  }

  /// `Check address validity`
  String get check_address_validity {
    return Intl.message(
      'Check address validity',
      name: 'check_address_validity',
      desc: '',
      args: [],
    );
  }

  /// `Check description validity`
  String get check_description_validity {
    return Intl.message(
      'Check description validity',
      name: 'check_description_validity',
      desc: '',
      args: [],
    );
  }

  /// `Select location`
  String get select_location_error {
    return Intl.message(
      'Select location',
      name: 'select_location_error',
      desc: '',
      args: [],
    );
  }

  /// `Select purpose`
  String get select_purpose_error {
    return Intl.message(
      'Select purpose',
      name: 'select_purpose_error',
      desc: '',
      args: [],
    );
  }

  /// `Select category`
  String get select_category_error {
    return Intl.message(
      'Select category',
      name: 'select_category_error',
      desc: '',
      args: [],
    );
  }

  /// `Select property type`
  String get select_property_type_error {
    return Intl.message(
      'Select property type',
      name: 'select_property_type_error',
      desc: '',
      args: [],
    );
  }

  /// `Select finishing`
  String get select_finishing_error {
    return Intl.message(
      'Select finishing',
      name: 'select_finishing_error',
      desc: '',
      args: [],
    );
  }

  /// `Select primary image`
  String get select_primary_image_error {
    return Intl.message(
      'Select primary image',
      name: 'select_primary_image_error',
      desc: '',
      args: [],
    );
  }

  /// `Fill pricing`
  String get fill_pricing_error {
    return Intl.message(
      'Fill pricing',
      name: 'fill_pricing_error',
      desc: '',
      args: [],
    );
  }

  /// `Property Location`
  String get property_location {
    return Intl.message(
      'Property Location',
      name: 'property_location',
      desc: '',
      args: [],
    );
  }

  /// `Select Property Location`
  String get select_property_location {
    return Intl.message(
      'Select Property Location',
      name: 'select_property_location',
      desc: '',
      args: [],
    );
  }

  /// `Location Selected`
  String get location_selected {
    return Intl.message(
      'Location Selected',
      name: 'location_selected',
      desc: '',
      args: [],
    );
  }

  /// `Select property location from map`
  String get select_location_from_map {
    return Intl.message(
      'Select property location from map',
      name: 'select_location_from_map',
      desc: '',
      args: [],
    );
  }

  /// `Tap to change location`
  String get tap_to_change_location {
    return Intl.message(
      'Tap to change location',
      name: 'tap_to_change_location',
      desc: '',
      args: [],
    );
  }

  /// `Tap to open map`
  String get tap_to_open_map {
    return Intl.message(
      'Tap to open map',
      name: 'tap_to_open_map',
      desc: '',
      args: [],
    );
  }

  /// `Remove Location`
  String get remove_location {
    return Intl.message(
      'Remove Location',
      name: 'remove_location',
      desc: '',
      args: [],
    );
  }

  /// `Selected Coordinates`
  String get selected_coordinates {
    return Intl.message(
      'Selected Coordinates',
      name: 'selected_coordinates',
      desc: '',
      args: [],
    );
  }

  /// `Move the map to select location`
  String get move_map_to_select {
    return Intl.message(
      'Move the map to select location',
      name: 'move_map_to_select',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Location`
  String get confirm_location {
    return Intl.message(
      'Confirm Location',
      name: 'confirm_location',
      desc: '',
      args: [],
    );
  }

  /// `This field accepts Arabic only`
  String get arabic_only_error {
    return Intl.message(
      'This field accepts Arabic only',
      name: 'arabic_only_error',
      desc: '',
      args: [],
    );
  }

  /// `This field accepts English only`
  String get english_only_error {
    return Intl.message(
      'This field accepts English only',
      name: 'english_only_error',
      desc: '',
      args: [],
    );
  }

  /// `Title must be at least 5 characters`
  String get title_min_length_error {
    return Intl.message(
      'Title must be at least 5 characters',
      name: 'title_min_length_error',
      desc: '',
      args: [],
    );
  }

  /// `Title must not exceed 100 characters`
  String get title_max_length_error {
    return Intl.message(
      'Title must not exceed 100 characters',
      name: 'title_max_length_error',
      desc: '',
      args: [],
    );
  }

  /// `Address must be at least 5 characters`
  String get address_min_length_error {
    return Intl.message(
      'Address must be at least 5 characters',
      name: 'address_min_length_error',
      desc: '',
      args: [],
    );
  }

  /// `Address must not exceed 200 characters`
  String get address_max_length_error {
    return Intl.message(
      'Address must not exceed 200 characters',
      name: 'address_max_length_error',
      desc: '',
      args: [],
    );
  }

  /// `Description must be at least 20 characters`
  String get description_min_length_error {
    return Intl.message(
      'Description must be at least 20 characters',
      name: 'description_min_length_error',
      desc: '',
      args: [],
    );
  }

  /// `Description must not exceed 2000 characters`
  String get description_max_length_error {
    return Intl.message(
      'Description must not exceed 2000 characters',
      name: 'description_max_length_error',
      desc: '',
      args: [],
    );
  }

  /// `No sub-regions available`
  String get no_sub_regions_available {
    return Intl.message(
      'No sub-regions available',
      name: 'no_sub_regions_available',
      desc: '',
      args: [],
    );
  }

  /// `3 Months`
  String get rent_3_months {
    return Intl.message('3 Months', name: 'rent_3_months', desc: '', args: []);
  }

  /// `6 Months`
  String get rent_6_months {
    return Intl.message('6 Months', name: 'rent_6_months', desc: '', args: []);
  }

  /// `9 Months`
  String get rent_9_months {
    return Intl.message('9 Months', name: 'rent_9_months', desc: '', args: []);
  }

  /// `Left`
  String get remaining_count {
    return Intl.message('Left', name: 'remaining_count', desc: '', args: []);
  }

  /// `Unavailable`
  String get unavailable {
    return Intl.message('Unavailable', name: 'unavailable', desc: '', args: []);
  }

  /// `Success!`
  String get success_title {
    return Intl.message('Success!', name: 'success_title', desc: '', args: []);
  }

  /// `Property will be reviewed by admin before publishing`
  String get property_review_notice {
    return Intl.message(
      'Property will be reviewed by admin before publishing',
      name: 'property_review_notice',
      desc: '',
      args: [],
    );
  }

  /// `Add Another`
  String get add_another {
    return Intl.message('Add Another', name: 'add_another', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Property Quota Exhausted`
  String get quota_exhausted_title {
    return Intl.message(
      'Property Quota Exhausted',
      name: 'quota_exhausted_title',
      desc: '',
      args: [],
    );
  }

  /// `You have used all available properties in your current package. Upgrade your package to add more properties.`
  String get quota_exhausted_message {
    return Intl.message(
      'You have used all available properties in your current package. Upgrade your package to add more properties.',
      name: 'quota_exhausted_message',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade Package`
  String get upgrade_package {
    return Intl.message(
      'Upgrade Package',
      name: 'upgrade_package',
      desc: '',
      args: [],
    );
  }

  /// `No properties available to add`
  String get no_quota_available {
    return Intl.message(
      'No properties available to add',
      name: 'no_quota_available',
      desc: '',
      args: [],
    );
  }

  /// `Buy Addons`
  String get drawer_addons {
    return Intl.message(
      'Buy Addons',
      name: 'drawer_addons',
      desc: '',
      args: [],
    );
  }

  /// `Boost Your Package`
  String get addons_header_title {
    return Intl.message(
      'Boost Your Package',
      name: 'addons_header_title',
      desc: '',
      args: [],
    );
  }

  /// `Add more features to your current package`
  String get addons_header_subtitle {
    return Intl.message(
      'Add more features to your current package',
      name: 'addons_header_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `items`
  String get items {
    return Intl.message('items', name: 'items', desc: '', args: []);
  }

  /// `unit`
  String get per_unit {
    return Intl.message('unit', name: 'per_unit', desc: '', args: []);
  }

  /// `Checkout`
  String get checkout {
    return Intl.message('Checkout', name: 'checkout', desc: '', args: []);
  }

  /// `Order Summary`
  String get order_summary {
    return Intl.message(
      'Order Summary',
      name: 'order_summary',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Cash`
  String get cash {
    return Intl.message('Cash', name: 'cash', desc: '', args: []);
  }

  /// `Visa`
  String get visa {
    return Intl.message('Visa', name: 'visa', desc: '', args: []);
  }

  /// `Confirm Purchase`
  String get confirm_purchase {
    return Intl.message(
      'Confirm Purchase',
      name: 'confirm_purchase',
      desc: '',
      args: [],
    );
  }

  /// `Purchase Successful!`
  String get addons_purchase_success_title {
    return Intl.message(
      'Purchase Successful!',
      name: 'addons_purchase_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Your addons have been purchased successfully. Please wait for admin review to activate them.`
  String get addons_purchase_success_message {
    return Intl.message(
      'Your addons have been purchased successfully. Please wait for admin review to activate them.',
      name: 'addons_purchase_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Your request is under review. Addons will be activated after admin approval.`
  String get addons_review_notice {
    return Intl.message(
      'Your request is under review. Addons will be activated after admin approval.',
      name: 'addons_review_notice',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `Search properties...`
  String get search_properties_hint {
    return Intl.message(
      'Search properties...',
      name: 'search_properties_hint',
      desc: '',
      args: [],
    );
  }

  /// `No properties found`
  String get no_properties_found {
    return Intl.message(
      'No properties found',
      name: 'no_properties_found',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
