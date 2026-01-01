import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/common/custom_text_field.dart';
import '../../../../core/utils/common/custom_button.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../data/models/property_details_model.dart';
import '../cubit/property_details_cubit.dart';
import '../cubit/property_details_state.dart';

/// Formatter for price input - adds thousand separators while typing
class PriceInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Remove all non-digit characters
    String newText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    if (newText.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Format with thousand separators
    String formatted = _formatWithCommas(newText);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _formatWithCommas(String value) {
    String result = '';
    int count = 0;

    for (int i = value.length - 1; i >= 0; i--) {
      if (count == 3) {
        result = ',$result';
        count = 0;
      }
      result = value[i] + result;
      count++;
    }

    return result;
  }
}

class PropertyContactTabs extends StatefulWidget {
  final int propertyId;
  final int? ownerId;
  final PropertyDetailsModel? property;

  const PropertyContactTabs({
    super.key,
    required this.propertyId,
    this.ownerId,
    this.property,
  });

  @override
  State<PropertyContactTabs> createState() => _PropertyContactTabsState();
}

class _PropertyContactTabsState extends State<PropertyContactTabs>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _offerFormKey = GlobalKey<FormState>();
  final _messageFormKey = GlobalKey<FormState>();
  final _ratingFormKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _offerController = TextEditingController();
  final _messageController = TextEditingController();
  final _commentController = TextEditingController();

  final _phoneController = TextEditingController();
  final _messagePhoneController = TextEditingController();
  String _selectedCountryCode = '+20'; // Default to Egypt
  String _phoneNumber = '';
  String _messagePhoneNumber = '';
  String _messageCountryCode = '+20';
  String? _selectedOfferType;
  double _rating = 0;
  bool _isSubmittingOffer = false;
  bool _isSubmittingMessage = false;
  Key _phoneFieldKey = UniqueKey();
  Key _messagePhoneFieldKey = UniqueKey();
  
  late bool _isLoggedIn;

  @override
  void initState() {
    super.initState();
    _isLoggedIn = getIt<AppStateService>().isLoggedIn();
    // If logged in: 3 tabs (offer, message, rating)
    // If not logged in: 1 tab (offer only)
    _tabController = TabController(length: _isLoggedIn ? 3 : 1, vsync: this);
    _determineOfferType();
  }

  void _determineOfferType() {
    if (widget.property != null) {
      final forWhat = widget.property!.forWhat;
      //debug//print('[PropertyContactTabs] 🏠 Property forWhat: $forWhat');

      if (forWhat == 'for_sale') {
        _selectedOfferType = 'for_sale';
        //debug//print('[PropertyContactTabs] 💰 Auto-selected offer type: for_sale');
      } else if (forWhat == 'for_rent') {
        _selectedOfferType = 'for_rent';
        //debug//print('[PropertyContactTabs] 🏠 Auto-selected offer type: for_rent');
      } else if (forWhat == 'for_both') {
        _selectedOfferType = null; // Show dropdown
        //debug//print('[PropertyContactTabs] 🔄 Property is for both - showing dropdown');
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _offerController.dispose();
    _messageController.dispose();
    _commentController.dispose();
    _phoneController.dispose();
    _messagePhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Check if the owner is the current logged-in user
    final appStateService = getIt<AppStateService>();
    if (widget.ownerId != null && appStateService.isCurrentUser(widget.ownerId!)) {
      // Don't show contact tabs if the user is viewing their own property
      return const SizedBox.shrink();
    }

    return BlocListener<PropertyDetailsCubit, PropertyDetailsState>(
      listenWhen: (previous, current) {
        // Listen to offer-related and message-related states
        return current is PropertyOfferSubmitting ||
            current is PropertyOfferSuccess ||
            current is PropertyOfferError ||
            current is PropertyMessageSubmitting ||
            current is PropertyMessageSuccess ||
            current is PropertyMessageError;
      },
      listener: (context, state) {
        // Offer states
        if (state is PropertyOfferSubmitting) {
          if (mounted) {
            setState(() {
              _isSubmittingOffer = true;
            });
          }
        } else if (state is PropertyOfferSuccess) {
          if (mounted) {
            setState(() {
              _isSubmittingOffer = false;
            });
          }
          CustomSnackbar.showSuccess(
            context: context,
            message: l10n.offer_submit_success,
          );
          _clearOfferForm();
        } else if (state is PropertyOfferError) {
          if (mounted) {
            setState(() {
              _isSubmittingOffer = false;
            });
          }
          CustomSnackbar.showError(context: context, message: state.message);
        }
        // Message states
        else if (state is PropertyMessageSubmitting) {
          if (mounted) {
            setState(() {
              _isSubmittingMessage = true;
            });
          }
        } else if (state is PropertyMessageSuccess) {
          if (mounted) {
            setState(() {
              _isSubmittingMessage = false;
            });
          }
          CustomSnackbar.showSuccess(
            context: context,
            message: l10n.message_submit_success,
          );
          _clearMessageForm();
        } else if (state is PropertyMessageError) {
          if (mounted) {
            setState(() {
              _isSubmittingMessage = false;
            });
          }
          CustomSnackbar.showError(context: context, message: state.message);
        }
      },
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                // Tab Bar
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorPadding: const EdgeInsets.all(8),
                    labelColor: Colors.white,
                    unselectedLabelColor: AppColors.textPrimary,
                    labelStyle: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size12,
                    ),
                    unselectedLabelStyle: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size12,
                    ),
                    tabs: [
                      Tab(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.handHoldingDollar,
                              size: 14,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                l10n.submitOffer,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Only show message and rating tabs if logged in
                      if (_isLoggedIn) ...[
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(FontAwesomeIcons.envelope, size: 14),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  l10n.sendMessageTab,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(FontAwesomeIcons.star, size: 14),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  l10n.rating,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // Tab Views
                SizedBox(
                  height: 450,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildOfferTab(l10n),
                      // Only show message and rating tabs if logged in
                      if (_isLoggedIn) ...[
                        _buildMessageTab(l10n),
                        _buildRatingTab(l10n),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Loading Overlay
          if (_isSubmittingOffer || _isSubmittingMessage)
            Positioned.fill(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(child: CustomProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOfferTab(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _offerFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.submitOfferNow,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size16,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Name Field
            CustomTextField(
              controller: _nameController,
              label: l10n.fullName,
              hint: l10n.nameExample,
              prefix: Icon(Icons.person, color: AppColors.primary),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseEnterName;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            // Phone Field with Country Code
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!, width: 1),
              ),
              child: IntlPhoneField(
                key: _phoneFieldKey,
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: l10n.phoneNumber,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                initialCountryCode: 'EG',
                onChanged: (phone) {
                  _phoneNumber = phone.number;
                  _selectedCountryCode = phone.countryCode;
                },
                validator: (phone) {
                  if (phone == null || phone.number.isEmpty) {
                    return l10n.pleaseEnterPhone;
                  }
                  return null;
                },
                showCountryFlag: true,
                showDropdownIcon: true,
                flagsButtonPadding: const EdgeInsets.symmetric(horizontal: 8),
                dropdownIconPosition: IconPosition.trailing,
              ),
            ),
            const SizedBox(height: 12),

            // Email Field
            CustomTextField(
              controller: _emailController,
              label: l10n.email,
              hint: l10n.emailExample,
              prefix: Icon(Icons.email, color: AppColors.primary),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseEnterEmail;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            // Offer Type Dropdown (if property is for_both)
            if (widget.property?.forWhat == 'for_both') ...[
              Text(
                l10n.offer_type,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!, width: 1),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedOfferType,
                    hint: Text(l10n.select_offer_type),
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(
                        value: 'for_sale',
                        child: Text(l10n.forSale),
                      ),
                      DropdownMenuItem(
                        value: 'for_rent',
                        child: Text(l10n.forRent),
                      ),
                    ],
                    onChanged: (value) {
                      if (mounted) {
                        setState(() {
                          _selectedOfferType = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Offer Amount Field
            CustomTextField(
              controller: _offerController,
              label: l10n.offerAmount,
              hint: l10n.offerAmountExample,
              prefix: Icon(Icons.attach_money, color: AppColors.primary),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                PriceInputFormatter(),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseEnterOffer;
                }
                // Validate offer type selection for for_both properties
                if (widget.property?.forWhat == 'for_both' &&
                    _selectedOfferType == null) {
                  return l10n.please_select_offer_type;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Submit Button
            CustomButton(
              text: _isSubmittingOffer ? l10n.sending : l10n.sendOffer,
              onPressed: _isSubmittingOffer ? null : _submitOffer,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageTab(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _messageFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.sendMessageTab,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size16,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _nameController,
              label: l10n.fullName,
              hint: l10n.nameExample,
              prefix: Icon(Icons.person, color: AppColors.primary),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseEnterName;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            // Phone Field with Country Code
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!, width: 1),
              ),
              child: IntlPhoneField(
                key: _messagePhoneFieldKey,
                controller: _messagePhoneController,
                decoration: InputDecoration(
                  labelText: l10n.phoneNumber,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                initialCountryCode: 'EG',
                onChanged: (phone) {
                  _messagePhoneNumber = phone.number;
                  _messageCountryCode = phone.countryCode;
                },
                validator: (phone) {
                  if (phone == null || phone.number.isEmpty) {
                    return l10n.pleaseEnterPhone;
                  }
                  return null;
                },
                showCountryFlag: true,
                showDropdownIcon: true,
                flagsButtonPadding: const EdgeInsets.symmetric(horizontal: 8),
                dropdownIconPosition: IconPosition.trailing,
              ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _emailController,
              label: l10n.email,
              hint: l10n.emailExample,
              prefix: Icon(Icons.email, color: AppColors.primary),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseEnterEmail;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _messageController,
              label: l10n.message,
              hint: l10n.messageExample,
              prefix: Icon(Icons.message, color: AppColors.primary),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseWriteMessage;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: _isSubmittingMessage ? l10n.sending : l10n.sendMessage,
              onPressed: _isSubmittingMessage ? null : _submitMessage,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingTab(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _ratingFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.rateThisProperty,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size16,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _rating = index + 1.0;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            index < _rating ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                            size: 40,
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _rating > 0
                        ? '${_rating.toInt()} ${l10n.ratingOutOfFive}'
                        : l10n.chooseRating,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size18,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _commentController,
              label: l10n.yourComment,
              hint: l10n.commentExample,
              prefix: Icon(Icons.comment, color: AppColors.primary),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.pleaseWriteComment;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: l10n.sendRating,
              onPressed: () {
                if (_rating > 0 && _ratingFormKey.currentState!.validate()) {
                  // Submit rating
                  CustomSnackbar.showSuccess(
                    context: context,
                    message: l10n.rating_submit_success,
                  );
                } else if (_rating == 0) {
                  CustomSnackbar.showError(
                    context: context,
                    message: l10n.pleaseChooseRating,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _submitOffer() {
    if (!_offerFormKey.currentState!.validate()) return;

    // Validate phone number
    if (_phoneNumber.isEmpty) {
      final l10n = AppLocalizations.of(context);
      //debug//print('[PropertyContactTabs] ❌ Phone number is empty');
      CustomSnackbar.showError(
        context: context,
        message: l10n?.please_enter_phone_number ?? 'يرجى إدخال رقم الهاتف',
      );
      return;
    }

    // Determine offer type if not selected
    String offerType =
        _selectedOfferType ?? widget.property?.forWhat ?? 'for_sale';

    //debug//print('[PropertyContactTabs] 🚀 Submitting offer:');
    //debug//print('[PropertyContactTabs] - Property ID: ${widget.propertyId}');
    //debug//print('[PropertyContactTabs] - Name: ${_nameController.text.trim()}');
    //debug//print('[PropertyContactTabs] - Phone: $_selectedCountryCode$_phoneNumber');
    //debug//print('[PropertyContactTabs] - Email: ${_emailController.text.trim()}');
    //debug//print('[PropertyContactTabs] - Offer Type: $offerType');
    //debug//print('[PropertyContactTabs] - Offer Amount: ${_offerController.text.trim()}');

    // Remove commas from offer amount before sending to API
    final offerAmount = _offerController.text.trim().replaceAll(',', '');

    //debug//print('[PropertyContactTabs] 🚀 Submitting offer:');
    //debug//print('[PropertyContactTabs] - Property ID: ${widget.propertyId}');
    //debug//print('[PropertyContactTabs] - Name: ${_nameController.text.trim()}');
    //debug//print('[PropertyContactTabs] - Phone: $_selectedCountryCode$_phoneNumber');
    //debug//print('[PropertyContactTabs] - Email: ${_emailController.text.trim()}');
    //debug//print('[PropertyContactTabs] - Offer Type: $offerType');
    //debug//print('[PropertyContactTabs] - Offer Amount: $offerAmount');

    // Use Cubit to submit offer
    context.read<PropertyDetailsCubit>().submitPropertyOffer(
      propertyId: widget.propertyId,
      name: _nameController.text.trim(),
      phone: '$_selectedCountryCode$_phoneNumber',
      zipCode: _selectedCountryCode,
      email: _emailController.text.trim(),
      offerType: offerType,
      offer: offerAmount,
    );
  }

  void _clearOfferForm() {
    //debug//print('[PropertyContactTabs] 🧹 Clearing offer form');
    _nameController.clear();
    _emailController.clear();
    _offerController.clear();
    _phoneController.clear();
    _phoneNumber = '';
    _selectedCountryCode = '+20';
    if (mounted) {
      setState(() {
        _selectedOfferType = null;
        _phoneFieldKey = UniqueKey(); // Reset phone field
      });
      _determineOfferType();
    }
  }

  void _submitMessage() {
    if (!_messageFormKey.currentState!.validate()) return;

    // Validate phone number
    if (_messagePhoneNumber.isEmpty) {
      final l10n = AppLocalizations.of(context);
      CustomSnackbar.showError(
        context: context,
        message: l10n?.please_enter_phone_number ?? 'يرجى إدخال رقم الهاتف',
      );
      return;
    }

    // debug//print('[PropertyContactTabs] 📨 Submitting message:');
    //debug//print('[PropertyContactTabs] - Property ID: ${widget.propertyId}');
    //debug//print('[PropertyContactTabs] - Name: ${_nameController.text.trim()}');
    // debug//print('[PropertyContactTabs] - Phone: $_messageCountryCode$_messagePhoneNumber');
    //  debug//print('[PropertyContactTabs] - Email: ${_emailController.text.trim()}');
    //  debug//print('[PropertyContactTabs] - Message: ${_messageController.text.trim()}');

    // Use Cubit to submit message
    context.read<PropertyDetailsCubit>().submitPropertyMessage(
      propertyId: widget.propertyId,
      name: _nameController.text.trim(),
      zipCode: _messageCountryCode,
      mobile: _messagePhoneNumber,
      email: _emailController.text.trim(),
      message: _messageController.text.trim(),
    );
  }

  void _clearMessageForm() {
    // debug//print('[PropertyContactTabs] 🧹 Clearing message form');
    _nameController.clear();
    _emailController.clear();
    _messageController.clear();
    _messagePhoneController.clear();
    _messagePhoneNumber = '';
    _messageCountryCode = '+20';
    if (mounted) {
      setState(() {
        _messagePhoneFieldKey = UniqueKey(); // Reset phone field
      });
    }
  }
}
