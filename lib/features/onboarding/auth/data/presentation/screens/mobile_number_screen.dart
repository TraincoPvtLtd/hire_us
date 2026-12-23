import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/features/onboarding/auth/data/presentation/screens/otp_verification_screen.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class MobileNumberScreen extends StatefulWidget {
  const MobileNumberScreen({super.key});

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  final _phoneController = TextEditingController();

  String _selectedFlag = '🇱🇰';
  String _selectedPhoneCode = '94';
  String _selectedCountryCode = 'LK';
  String? _errorText;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _chooseCountry() async {
    FocusScope.of(context).unfocus();

    final Country? picked = await showModalBottomSheet<Country>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _CountryPickerSheet(
        selectedCountryCode: _selectedCountryCode,
      ),
    );

    if (picked == null || !mounted) return;

    setState(() {
      _selectedFlag = picked.flagEmoji;
      _selectedPhoneCode = picked.phoneCode;
      _selectedCountryCode = picked.countryCode;
      _errorText = null;
    });
  }

  void _continueToOtp() {
    FocusScope.of(context).unfocus();
    var digits = _phoneController.text.trim();

    if (digits.isEmpty) {
      setState(() => _errorText = 'Please enter your mobile number');
      return;
    }

    if (_selectedPhoneCode == '94' && digits.startsWith('0')) {
      digits = digits.substring(1);
    }

    final bool isValid = _selectedPhoneCode == '94'
        ? RegExp(r'^[1-9][0-9]{8}$').hasMatch(digits)
        : RegExp(r'^[0-9]{6,15}$').hasMatch(digits);

    if (!isValid) {
      setState(() {
        _errorText = _selectedPhoneCode == '94'
            ? 'Enter a valid Sri Lankan mobile number'
            : 'Please enter a valid mobile number';
      });
      return;
    }

    setState(() => _errorText = null);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationScreen(
          phoneNumber: '+$_selectedPhoneCode$digits',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final borderColor =
    _errorText != null ? AppColors.error : AppColors.border;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: OnboardingPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const HireUsLogo(width: 108),
            const Spacer(flex: 2),
            Center(
              child: Lottie.asset(
                'assets/animations/enter mobile.json',
                height: 215,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 150,
                    child: Icon(
                      Icons.phone_android_rounded,
                      size: 72,
                      color: AppColors.primary,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                'Enter your mobile number',
                textAlign: TextAlign.center,
                style: GoogleFonts.josefinSans(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                "We'll send you an OTP verification code",
                textAlign: TextAlign.center,
                style: GoogleFonts.josefinSans(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Mobile Number',
              style: GoogleFonts.josefinSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: _chooseCountry,
                    child: Container(
                      width: 96,
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _selectedFlag,
                            style: const TextStyle(fontSize: 17),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                '+$_selectedPhoneCode',
                                maxLines: 1,
                                style: GoogleFonts.josefinSans(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [
                        AutofillHints.telephoneNumberNational,
                      ],
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(15),
                      ],
                      onChanged: (_) {
                        if (_errorText != null) {
                          setState(() => _errorText = null);
                        }
                      },
                      onSubmitted: (_) => _continueToOtp(),
                      style: GoogleFonts.josefinSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: _selectedPhoneCode == '94'
                            ? '77 123 4567'
                            : 'Enter your number',
                        hintStyle: GoogleFonts.josefinSans(
                          fontSize: 13.5,
                          color: AppColors.textSecondary,
                        ),
                        filled: true,
                        fillColor: AppColors.surface,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: _errorText != null
                                ? AppColors.error
                                : AppColors.primary,
                            width: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 2),
                child: Text(
                  _errorText!,
                  style: GoogleFonts.josefinSans(
                    color: AppColors.error,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            const Spacer(flex: 3),
            HireUsButton(
              text: 'Continue',
              icon: Icons.arrow_forward,
              onPressed: _continueToOtp,
            ),
            const SizedBox(height: 16),
            const PoweredByText(),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _CountryPickerSheet extends StatefulWidget {
  final String selectedCountryCode;

  const _CountryPickerSheet({required this.selectedCountryCode});

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  final _searchController = TextEditingController();
  late final List<Country> _allCountries = CountryService().getAll();
  late List<Country> _filteredCountries = List<Country>.from(_allCountries);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filter(String query) {
    final q = query.trim().toLowerCase();
    final codeQuery = q.startsWith('+') ? q.substring(1) : q;

    setState(() {
      if (q.isEmpty) {
        _filteredCountries = List<Country>.from(_allCountries);
        return;
      }
      _filteredCountries = _allCountries.where((country) {
        return country.name.toLowerCase().contains(q) ||
            country.countryCode.toLowerCase().contains(q) ||
            (codeQuery.isNotEmpty && country.phoneCode.contains(codeQuery));
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final maxSheetHeight = (screenHeight - keyboardInset) * 0.85;
    final sheetHeight = (screenHeight * 0.72).clamp(
      220.0,
      maxSheetHeight > 220.0 ? maxSheetHeight : 220.0,
    );

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: SizedBox(
        height: sheetHeight,
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filter,
                  style: GoogleFonts.josefinSans(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search country or code',
                    hintStyle: GoogleFonts.josefinSans(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textSecondary,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        _filter('');
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                    )
                        : null,
                    filled: true,
                    fillColor: AppColors.background,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _filteredCountries.isEmpty
                    ? Center(
                  child: Text(
                    'No countries found',
                    style: GoogleFonts.josefinSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
                    : ListView.builder(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  itemCount: _filteredCountries.length,
                  itemBuilder: (context, index) {
                    final country = _filteredCountries[index];
                    final isSelected =
                        country.countryCode == widget.selectedCountryCode;

                    return Material(
                      color: isSelected
                          ? AppColors.primaryLight
                          : AppColors.surface,
                      child: InkWell(
                        onTap: () => Navigator.pop(context, country),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Text(
                                country.flagEmoji,
                                style: const TextStyle(fontSize: 22),
                              ),
                              const SizedBox(width: 14),
                              SizedBox(
                                width: 68,
                                child: Text(
                                  '+${country.phoneCode}',
                                  maxLines: 1,
                                  softWrap: false,
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  country.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 14.5,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_rounded,
                                  color: AppColors.primary,
                                  size: 18,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}