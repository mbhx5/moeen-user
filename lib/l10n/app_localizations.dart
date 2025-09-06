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
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @vendors.
  ///
  /// In en, this message translates to:
  /// **'Vendors'**
  String get vendors;

  /// No description provided for @nearByVendor.
  ///
  /// In en, this message translates to:
  /// **'nearByVendor'**
  String get nearByVendor;

  /// No description provided for @voucher.
  ///
  /// In en, this message translates to:
  /// **'Voucher'**
  String get voucher;

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'(Booking)'**
  String get booking;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again'**
  String get somethingWentWrong;

  /// No description provided for @unableToProcess.
  ///
  /// In en, this message translates to:
  /// **'Unable to process your request at this time. Please try again'**
  String get unableToProcess;

  /// No description provided for @wrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Either your Email or Password is incorrect'**
  String get wrongCredentials;

  /// No description provided for @wrongOtp.
  ///
  /// In en, this message translates to:
  /// **'The verification code entered is incorrect'**
  String get wrongOtp;

  /// No description provided for @takenMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'This mobile number is already registered with different account'**
  String get takenMobileNumber;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @gladToSeeYouAgain.
  ///
  /// In en, this message translates to:
  /// **'Glad to see you again!'**
  String get gladToSeeYouAgain;

  /// No description provided for @enterEmailAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address & password'**
  String get enterEmailAndPassword;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get enterEmail;

  /// No description provided for @incorrectEmail.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Email'**
  String get incorrectEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your Password'**
  String get enterYourPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get enterNewPassword;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Don’t worry it happens, Enter your email to  reset your password.'**
  String get forgotPasswordDescription;

  /// No description provided for @loginText.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginText;

  /// No description provided for @signUpText.
  ///
  /// In en, this message translates to:
  /// **'Signup'**
  String get signUpText;

  /// No description provided for @orLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or Login With'**
  String get orLoginWith;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an Account? '**
  String get dontHaveAnAccount;

  /// No description provided for @didntReceiveTheCode.
  ///
  /// In en, this message translates to:
  /// **'Didn’t receive the code? '**
  String get didntReceiveTheCode;

  /// No description provided for @letUsKnowText.
  ///
  /// In en, this message translates to:
  /// **'Let us know how to properly address you.'**
  String get letUsKnowText;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an Account? '**
  String get alreadyHaveAnAccount;

  /// No description provided for @orSignupWith.
  ///
  /// In en, this message translates to:
  /// **'Or Signup with'**
  String get orSignupWith;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @enterSixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter 6-digit code that we sent to you at'**
  String get enterSixDigitCode;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @congratulation.
  ///
  /// In en, this message translates to:
  /// **'Congratulation'**
  String get congratulation;

  /// No description provided for @yourPasswordHasBeenChangedSuccessfullyUseYourNewPasswordToLogin.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed successfully. Use your new password to Login.'**
  String get yourPasswordHasBeenChangedSuccessfullyUseYourNewPasswordToLogin;

  /// No description provided for @yourAccountHasBeenCreatedSuccessfullyPleaseContinueToLogin.
  ///
  /// In en, this message translates to:
  /// **'Your account has been created successfully. Please continue'**
  String get yourAccountHasBeenCreatedSuccessfullyPleaseContinueToLogin;

  /// No description provided for @pickupContactDetails.
  ///
  /// In en, this message translates to:
  /// **'Pickup Contact Details'**
  String get pickupContactDetails;

  /// No description provided for @mySelf.
  ///
  /// In en, this message translates to:
  /// **'My Self'**
  String get mySelf;

  /// No description provided for @dropContactDetails.
  ///
  /// In en, this message translates to:
  /// **'Drop Contact Details'**
  String get dropContactDetails;

  /// No description provided for @otherDetails.
  ///
  /// In en, this message translates to:
  /// **'Other Details'**
  String get otherDetails;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @pickupDetails.
  ///
  /// In en, this message translates to:
  /// **'Pickup Details'**
  String get pickupDetails;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @dropDetails.
  ///
  /// In en, this message translates to:
  /// **'Drop Details'**
  String get dropDetails;

  /// No description provided for @commodity.
  ///
  /// In en, this message translates to:
  /// **'Commodity'**
  String get commodity;

  /// No description provided for @materialWeight.
  ///
  /// In en, this message translates to:
  /// **'Material Weight'**
  String get materialWeight;

  /// No description provided for @bookingDate.
  ///
  /// In en, this message translates to:
  /// **'Booking Date'**
  String get bookingDate;

  /// No description provided for @promoCode.
  ///
  /// In en, this message translates to:
  /// **'Promo Code'**
  String get promoCode;

  /// No description provided for @paymentSummary.
  ///
  /// In en, this message translates to:
  /// **'Payment summary'**
  String get paymentSummary;

  /// No description provided for @totalFreight.
  ///
  /// In en, this message translates to:
  /// **'Total Freight'**
  String get totalFreight;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service Fee'**
  String get serviceFee;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @freightTotal.
  ///
  /// In en, this message translates to:
  /// **'Freight total '**
  String get freightTotal;

  /// No description provided for @selectAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Address'**
  String get selectAddress;

  /// No description provided for @continues.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continues;

  /// No description provided for @selectedDate.
  ///
  /// In en, this message translates to:
  /// **'Selected Date'**
  String get selectedDate;

  /// No description provided for @nearYou.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get nearYou;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dropOff;

  /// No description provided for @vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicle;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @vehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get vehicles;

  /// No description provided for @termsCondition.
  ///
  /// In en, this message translates to:
  /// **'Terms & Condition'**
  String get termsCondition;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @rateDriver.
  ///
  /// In en, this message translates to:
  /// **'Rate Driver'**
  String get rateDriver;

  /// No description provided for @howWasYourTrip.
  ///
  /// In en, this message translates to:
  /// **'How was your trip?'**
  String get howWasYourTrip;

  /// No description provided for @shareYourStoriesAndAdventuresWithUsWeEagerToHearAboutYourExperiences.
  ///
  /// In en, this message translates to:
  /// **'Share your stories and adventures with us. We\'re eager to hear about your experiences!'**
  String get shareYourStoriesAndAdventuresWithUsWeEagerToHearAboutYourExperiences;

  /// No description provided for @alllVendors.
  ///
  /// In en, this message translates to:
  /// **'All Vendors'**
  String get alllVendors;

  /// No description provided for @ourVehicles.
  ///
  /// In en, this message translates to:
  /// **'Our Vehicles'**
  String get ourVehicles;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @nearbyVehicles.
  ///
  /// In en, this message translates to:
  /// **'NearBy Vehicles'**
  String get nearbyVehicles;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @ourNearbyVehicles.
  ///
  /// In en, this message translates to:
  /// **'Our Nearby Vehicles'**
  String get ourNearbyVehicles;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get noDataFound;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @weSorryWhatYouWereLookingForPleaseTryAnotherWay.
  ///
  /// In en, this message translates to:
  /// **'We\'re sorry what you were looking for, Please try another way.'**
  String get weSorryWhatYouWereLookingForPleaseTryAnotherWay;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @thankYouForReachingOutToUsWegetBackToyouSoon.
  ///
  /// In en, this message translates to:
  /// **'Thank you for reaching out to us, We\'ll get back to you soon.'**
  String get thankYouForReachingOutToUsWegetBackToyouSoon;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request Sent'**
  String get requestSent;

  /// No description provided for @fAQ.
  ///
  /// In en, this message translates to:
  /// **'FAQ’s'**
  String get fAQ;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @loyaltyProgram.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Program'**
  String get loyaltyProgram;

  /// No description provided for @stayTunedForUpdatesAndImportantMessagesWhenTheyArrive.
  ///
  /// In en, this message translates to:
  /// **'Stay tuned for updates and important messages when they arrive.'**
  String get stayTunedForUpdatesAndImportantMessagesWhenTheyArrive;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get cancelBooking;

  /// No description provided for @vehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Details'**
  String get vehicleDetails;

  /// No description provided for @driverVehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Driver & Vehicle Details'**
  String get driverVehicleDetails;

  /// No description provided for @viewLocationOnMap.
  ///
  /// In en, this message translates to:
  /// **'View location on map'**
  String get viewLocationOnMap;

  /// No description provided for @quotations.
  ///
  /// In en, this message translates to:
  /// **'Quotations'**
  String get quotations;

  /// No description provided for @uploadDocuments.
  ///
  /// In en, this message translates to:
  /// **'Upload Documents'**
  String get uploadDocuments;

  /// No description provided for @uploadYourCommodityImage.
  ///
  /// In en, this message translates to:
  /// **'Upload your commodity image '**
  String get uploadYourCommodityImage;

  /// No description provided for @selectLocationonMap.
  ///
  /// In en, this message translates to:
  /// **'Select location on map'**
  String get selectLocationonMap;

  /// No description provided for @dropAPinToSelectYourDestination.
  ///
  /// In en, this message translates to:
  /// **'Drop a pin to select your destination'**
  String get dropAPinToSelectYourDestination;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// No description provided for @theseAreSomeFrequentlyUsedAddresses.
  ///
  /// In en, this message translates to:
  /// **'These are some frequently used addresses'**
  String get theseAreSomeFrequentlyUsedAddresses;

  /// No description provided for @enterCustomAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter custom amount'**
  String get enterCustomAmount;

  /// No description provided for @vendorRating.
  ///
  /// In en, this message translates to:
  /// **'Vendor Rating'**
  String get vendorRating;

  /// No description provided for @selectVehicle.
  ///
  /// In en, this message translates to:
  /// **'Select Vehicle'**
  String get selectVehicle;

  /// No description provided for @vehicleCapacity.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Capacity'**
  String get vehicleCapacity;

  /// No description provided for @ourVendors.
  ///
  /// In en, this message translates to:
  /// **'Our Vendors'**
  String get ourVendors;

  /// No description provided for @allBookings.
  ///
  /// In en, this message translates to:
  /// **'All Bookings'**
  String get allBookings;

  /// No description provided for @allQuotations.
  ///
  /// In en, this message translates to:
  /// **'All Quotations'**
  String get allQuotations;

  /// No description provided for @addNewCard.
  ///
  /// In en, this message translates to:
  /// **'Add new card'**
  String get addNewCard;

  /// No description provided for @byUsingYourNameTheDriverCanQuicklyConfirmWhoTheyPickingUp.
  ///
  /// In en, this message translates to:
  /// **'By using your name, the driver can quickly confirm who they’re picking up.'**
  String get byUsingYourNameTheDriverCanQuicklyConfirmWhoTheyPickingUp;

  /// No description provided for @addFunds.
  ///
  /// In en, this message translates to:
  /// **'Add Funds'**
  String get addFunds;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get availableBalance;

  /// No description provided for @walletHistory.
  ///
  /// In en, this message translates to:
  /// **'Wallet History'**
  String get walletHistory;

  /// No description provided for @myCards.
  ///
  /// In en, this message translates to:
  /// **'My Cards'**
  String get myCards;

  /// No description provided for @addNew.
  ///
  /// In en, this message translates to:
  /// **'Add New'**
  String get addNew;

  /// No description provided for @bookALoad.
  ///
  /// In en, this message translates to:
  /// **'Book a Load'**
  String get bookALoad;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @payWith.
  ///
  /// In en, this message translates to:
  /// **'Pay With'**
  String get payWith;

  /// No description provided for @yourRequestHasBeenSubmittedOnceItAcceptedWeWillLetYouKnow.
  ///
  /// In en, this message translates to:
  /// **'Your request has been Submitted, Once it’s accepted we’ll let you know.'**
  String get yourRequestHasBeenSubmittedOnceItAcceptedWeWillLetYouKnow;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @myBookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get myBookings;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @cardWallet.
  ///
  /// In en, this message translates to:
  /// **'Card & Wallet'**
  String get cardWallet;

  /// No description provided for @languageOther.
  ///
  /// In en, this message translates to:
  /// **'Language Other'**
  String get languageOther;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @inviteYourFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite your friends'**
  String get inviteYourFriends;

  /// No description provided for @hereYouCanManageYourCardsWallet.
  ///
  /// In en, this message translates to:
  /// **'Here you can manage your cards & wallet'**
  String get hereYouCanManageYourCardsWallet;

  /// No description provided for @youCanCheckHereYourPromoCodes.
  ///
  /// In en, this message translates to:
  /// **'You can check here your promo codes'**
  String get youCanCheckHereYourPromoCodes;

  /// No description provided for @youCanUpdateHereYourPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'You can update here your personal Information'**
  String get youCanUpdateHereYourPersonalInformation;

  /// No description provided for @youCanViewYourScheduleAndRideHistory.
  ///
  /// In en, this message translates to:
  /// **'You can view your schedule and ride history'**
  String get youCanViewYourScheduleAndRideHistory;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @allQuotationsRequest.
  ///
  /// In en, this message translates to:
  /// **'All Quotations Request'**
  String get allQuotationsRequest;

  /// No description provided for @viewQuotations.
  ///
  /// In en, this message translates to:
  /// **'View Quotations'**
  String get viewQuotations;

  /// No description provided for @quotationList.
  ///
  /// In en, this message translates to:
  /// **'Quotation List'**
  String get quotationList;

  /// No description provided for @viewDetail.
  ///
  /// In en, this message translates to:
  /// **'View Detail'**
  String get viewDetail;

  /// No description provided for @noQuotationFound.
  ///
  /// In en, this message translates to:
  /// **'No Quotation Found'**
  String get noQuotationFound;

  /// No description provided for @totalBookings.
  ///
  /// In en, this message translates to:
  /// **'Total Bookings'**
  String get totalBookings;

  /// No description provided for @totalSpending.
  ///
  /// In en, this message translates to:
  /// **'Total Spending'**
  String get totalSpending;

  /// No description provided for @fromYears.
  ///
  /// In en, this message translates to:
  /// **'From Years'**
  String get fromYears;

  /// No description provided for @areYouSureYouWantToLogOutFromTheApp.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out from the app?'**
  String get areYouSureYouWantToLogOutFromTheApp;

  /// No description provided for @lOGOUT.
  ///
  /// In en, this message translates to:
  /// **'LOGOUT'**
  String get lOGOUT;

  /// No description provided for @cANCEL.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cANCEL;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @selectPickup.
  ///
  /// In en, this message translates to:
  /// **'Select Pickup'**
  String get selectPickup;

  /// No description provided for @selectDropOff.
  ///
  /// In en, this message translates to:
  /// **'Select Drop Off'**
  String get selectDropOff;

  /// No description provided for @selectVehicleType.
  ///
  /// In en, this message translates to:
  /// **'Select Vehicle Type'**
  String get selectVehicleType;

  /// No description provided for @enterMaterialWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter Material Weight'**
  String get enterMaterialWeight;

  /// No description provided for @instantQuote.
  ///
  /// In en, this message translates to:
  /// **'Instant Quote'**
  String get instantQuote;

  /// No description provided for @cantFindASuitableVehicle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find a suitable vehicle?'**
  String get cantFindASuitableVehicle;

  /// No description provided for @locationAddress.
  ///
  /// In en, this message translates to:
  /// **'Location Address'**
  String get locationAddress;

  /// No description provided for @l_Form_Details_text_5.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get l_Form_Details_text_5;

  /// No description provided for @l_Form_Details_text_6.
  ///
  /// In en, this message translates to:
  /// **'Upload Image'**
  String get l_Form_Details_text_6;

  /// No description provided for @materialType.
  ///
  /// In en, this message translates to:
  /// **'Material Type'**
  String get materialType;

  /// No description provided for @selectMaterialType.
  ///
  /// In en, this message translates to:
  /// **'Select Material Type'**
  String get selectMaterialType;

  /// No description provided for @pickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Pickup Location?'**
  String get pickupLocation;

  /// No description provided for @dropOffLocation.
  ///
  /// In en, this message translates to:
  /// **'Drop Off Location?'**
  String get dropOffLocation;

  /// No description provided for @bookingDetail.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetail;

  /// No description provided for @kindlyAcceptTermsConditions.
  ///
  /// In en, this message translates to:
  /// **'Kindly accept terms & conditions'**
  String get kindlyAcceptTermsConditions;

  /// No description provided for @pleaseEnterTheVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get pleaseEnterTheVerificationCode;

  /// No description provided for @kindlyEnterCorrectVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Kindly enter correct verification code'**
  String get kindlyEnterCorrectVerificationCode;

  /// No description provided for @verificationCodeHasBeenResent.
  ///
  /// In en, this message translates to:
  /// **'Verification code has been resent'**
  String get verificationCodeHasBeenResent;

  /// No description provided for @yourProfileHasBeenUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your profile has been updated successfully'**
  String get yourProfileHasBeenUpdatedSuccessfully;

  /// No description provided for @invalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code'**
  String get invalidVerificationCode;

  /// No description provided for @selectPickupAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Pickup Address'**
  String get selectPickupAddress;

  /// No description provided for @selectDropoffAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Dropoff Address'**
  String get selectDropoffAddress;

  /// No description provided for @kindlySelectMaterialType.
  ///
  /// In en, this message translates to:
  /// **'Kindly select material type'**
  String get kindlySelectMaterialType;

  /// No description provided for @kindlySelectVehicleType.
  ///
  /// In en, this message translates to:
  /// **'Kindly select vehicle type'**
  String get kindlySelectVehicleType;

  /// No description provided for @kindlyUploadYourCommodityImages.
  ///
  /// In en, this message translates to:
  /// **'Kindly Upload your commodity images'**
  String get kindlyUploadYourCommodityImages;

  /// No description provided for @pleaseTurnOnYourDeviceLocation.
  ///
  /// In en, this message translates to:
  /// **'Please turn on your device location'**
  String get pleaseTurnOnYourDeviceLocation;

  /// No description provided for @pleaseTurnOnYourDeviceLation.
  ///
  /// In en, this message translates to:
  /// **'Please turn on your device location'**
  String get pleaseTurnOnYourDeviceLation;

  /// No description provided for @promoHasBeenApplied.
  ///
  /// In en, this message translates to:
  /// **'Promo has been applied'**
  String get promoHasBeenApplied;

  /// No description provided for @youHaveSuccessfullyAddedYourCardPleaseCheckYourWallet.
  ///
  /// In en, this message translates to:
  /// **'You have successfully added your card,Please check your wallet.'**
  String get youHaveSuccessfullyAddedYourCardPleaseCheckYourWallet;

  /// No description provided for @successfully.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get successfully;

  /// No description provided for @yourQuotationRequestHBeenSubmittedYouReceiveQuotesShortly.
  ///
  /// In en, this message translates to:
  /// **'Your quotation request has been submitted. You\'ll receive quotes shortly'**
  String get yourQuotationRequestHBeenSubmittedYouReceiveQuotesShortly;

  /// No description provided for @yourRequestHasBeenSubmittedOnceItAcceptedWeLetYouKnow.
  ///
  /// In en, this message translates to:
  /// **'Your request has been  Submitted, Once it’s accepted we’ll  let you know.'**
  String get yourRequestHasBeenSubmittedOnceItAcceptedWeLetYouKnow;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @yourFundTransferRequestHasBeenSentPleaseCheckYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Your fund transfer request has been sent, Please check your wallet.'**
  String get yourFundTransferRequestHasBeenSentPleaseCheckYourWallet;

  /// No description provided for @backToWallet.
  ///
  /// In en, this message translates to:
  /// **'Back to Wallet'**
  String get backToWallet;

  /// No description provided for @addToWallet.
  ///
  /// In en, this message translates to:
  /// **'Add to wallet'**
  String get addToWallet;

  /// No description provided for @pleaseFillOrSelectAtLeastOneField.
  ///
  /// In en, this message translates to:
  /// **'Please fill or select at least one field'**
  String get pleaseFillOrSelectAtLeastOneField;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @enterAPromoCode.
  ///
  /// In en, this message translates to:
  /// **'Enter a promo code'**
  String get enterAPromoCode;

  /// No description provided for @yourImageHasBeenDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Your image has been downloaded!'**
  String get yourImageHasBeenDownloaded;

  /// No description provided for @copiedToYourClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to your clipboard !'**
  String get copiedToYourClipboard;

  /// No description provided for @youcantSelectVehicleForInstantQuotation.
  ///
  /// In en, this message translates to:
  /// **'You can\'t select Vehicle for instant quotation'**
  String get youcantSelectVehicleForInstantQuotation;

  /// No description provided for @quotationDetail.
  ///
  /// In en, this message translates to:
  /// **'Quotation Detail'**
  String get quotationDetail;

  /// No description provided for @rejectQuotation.
  ///
  /// In en, this message translates to:
  /// **'Reject quotation'**
  String get rejectQuotation;

  /// No description provided for @areYouSureYouWantToRejectTheQuotation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reject the quotation?'**
  String get areYouSureYouWantToRejectTheQuotation;

  /// No description provided for @rEJECT.
  ///
  /// In en, this message translates to:
  /// **'REJECT'**
  String get rEJECT;

  /// No description provided for @loadPickImage.
  ///
  /// In en, this message translates to:
  /// **'Load Pick Image'**
  String get loadPickImage;

  /// No description provided for @loadDropImage.
  ///
  /// In en, this message translates to:
  /// **'Load Drop Image'**
  String get loadDropImage;

  /// No description provided for @payBy.
  ///
  /// In en, this message translates to:
  /// **'Pay By'**
  String get payBy;

  /// No description provided for @bookingId.
  ///
  /// In en, this message translates to:
  /// **'Booking Id'**
  String get bookingId;

  /// No description provided for @vAT.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get vAT;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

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

  /// No description provided for @emailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email Verified'**
  String get emailVerified;

  /// No description provided for @yourEmailIsVerified.
  ///
  /// In en, this message translates to:
  /// **'your email is verified '**
  String get yourEmailIsVerified;

  /// No description provided for @welcomeHereYouCanEasilySearchForVendorsAndVehiclesToFindExactlyWhatYouNeed.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Here you can easily search for vendors and vehicles to find exactly what you need. Start your search now and discover the best options available!'**
  String get welcomeHereYouCanEasilySearchForVendorsAndVehiclesToFindExactlyWhatYouNeed;

  /// No description provided for @incTax.
  ///
  /// In en, this message translates to:
  /// **'incl. tax'**
  String get incTax;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @dec.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get dec;

  /// No description provided for @noSuitableVehicle.
  ///
  /// In en, this message translates to:
  /// **'Looks like you can\'t find a suitable vehicle. Send a request to nearby vendors to get an instant quotation and get started.'**
  String get noSuitableVehicle;

  /// No description provided for @invalid_data.
  ///
  /// In en, this message translates to:
  /// **'The given data was invalid'**
  String get invalid_data;

  /// No description provided for @feedback_submitted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Feedback submitted successfully'**
  String get feedback_submitted_successfully;

  /// No description provided for @kindly_enter_data.
  ///
  /// In en, this message translates to:
  /// **'Kindly enter data'**
  String get kindly_enter_data;

  /// No description provided for @of_star.
  ///
  /// In en, this message translates to:
  /// **'Kindly enter at least one star'**
  String get of_star;

  /// No description provided for @enterFeedbackText.
  ///
  /// In en, this message translates to:
  /// **'Enter your feedback here'**
  String get enterFeedbackText;

  /// No description provided for @login_to_continue.
  ///
  /// In en, this message translates to:
  /// **'Login to Continue'**
  String get login_to_continue;

  /// No description provided for @what_you_want_to_do.
  ///
  /// In en, this message translates to:
  /// **'What you want to do?'**
  String get what_you_want_to_do;

  /// No description provided for @please_continue_with_anyone_of_them_to_proceed_further.
  ///
  /// In en, this message translates to:
  /// **'Please continue with anyone of them to proceed further.'**
  String get please_continue_with_anyone_of_them_to_proceed_further;

  /// No description provided for @my_rides.
  ///
  /// In en, this message translates to:
  /// **'My Rides'**
  String get my_rides;

  /// No description provided for @my_rides_desc.
  ///
  /// In en, this message translates to:
  /// **'You can view details of your past bookings'**
  String get my_rides_desc;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi! '**
  String get hi;

  /// No description provided for @industrial.
  ///
  /// In en, this message translates to:
  /// **'Industrial'**
  String get industrial;

  /// No description provided for @cargo.
  ///
  /// In en, this message translates to:
  /// **'(Cargo)'**
  String get cargo;

  /// No description provided for @package.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get package;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'(Delivery)'**
  String get delivery;

  /// No description provided for @taxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi '**
  String get taxi;

  /// No description provided for @dummy_text.
  ///
  /// In en, this message translates to:
  /// **'Lorem Ipsum is simply dummy text of the printing and typesetting industry.'**
  String get dummy_text;

  /// No description provided for @my_bookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get my_bookings;

  /// No description provided for @current_password.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get current_password;

  /// No description provided for @enter_old_Password.
  ///
  /// In en, this message translates to:
  /// **'Enter Old Password'**
  String get enter_old_Password;

  /// No description provided for @password_must_be_of_characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be of 8 Characters'**
  String get password_must_be_of_characters;

  /// No description provided for @new_password.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get new_password;

  /// No description provided for @enter_new_password.
  ///
  /// In en, this message translates to:
  /// **'Enter New Password'**
  String get enter_new_password;

  /// No description provided for @confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirm_password;

  /// No description provided for @enter_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Enter Confirm Password'**
  String get enter_confirm_password;

  /// No description provided for @passwords_does_not_match.
  ///
  /// In en, this message translates to:
  /// **'Passwords does not match'**
  String get passwords_does_not_match;

  /// No description provided for @where_to.
  ///
  /// In en, this message translates to:
  /// **'Where to?'**
  String get where_to;

  /// No description provided for @where_you_want_to_go.
  ///
  /// In en, this message translates to:
  /// **'Where you want to go'**
  String get where_you_want_to_go;

  /// No description provided for @drop_off_is_required.
  ///
  /// In en, this message translates to:
  /// **'Drop off is required'**
  String get drop_off_is_required;

  /// No description provided for @confirm_drop_off.
  ///
  /// In en, this message translates to:
  /// **'Confirm Drop-off'**
  String get confirm_drop_off;

  /// No description provided for @confirm_pickup.
  ///
  /// In en, this message translates to:
  /// **'Confirm Pickup'**
  String get confirm_pickup;

  /// No description provided for @book_a_ride.
  ///
  /// In en, this message translates to:
  /// **'Book a Ride'**
  String get book_a_ride;

  /// No description provided for @promo_code.
  ///
  /// In en, this message translates to:
  /// **'Promo Code'**
  String get promo_code;

  /// No description provided for @no_voucher.
  ///
  /// In en, this message translates to:
  /// **'No Voucher'**
  String get no_voucher;

  /// No description provided for @gender_preference.
  ///
  /// In en, this message translates to:
  /// **'Gender Preference'**
  String get gender_preference;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @choose_a_ride.
  ///
  /// In en, this message translates to:
  /// **'Choose a Ride'**
  String get choose_a_ride;

  /// No description provided for @select_gender_preference.
  ///
  /// In en, this message translates to:
  /// **'Select Gender Preference'**
  String get select_gender_preference;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @please_select_both_pickup_and_drop_off_locations.
  ///
  /// In en, this message translates to:
  /// **'Please select both pickup and drop-off locations.'**
  String get please_select_both_pickup_and_drop_off_locations;

  /// No description provided for @please_select_a_vehicle.
  ///
  /// In en, this message translates to:
  /// **'Please select a vehicle.'**
  String get please_select_a_vehicle;

  /// No description provided for @finding_your_driver.
  ///
  /// In en, this message translates to:
  /// **'Finding your Driver'**
  String get finding_your_driver;

  /// No description provided for @pickup_location.
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get pickup_location;

  /// No description provided for @drop_off_location.
  ///
  /// In en, this message translates to:
  /// **'Drop-off location'**
  String get drop_off_location;

  /// No description provided for @get_ready_driver_is_on_the_way.
  ///
  /// In en, this message translates to:
  /// **'Get ready, driver is on the way!'**
  String get get_ready_driver_is_on_the_way;

  /// No description provided for @driver_is_waiting_for_you.
  ///
  /// In en, this message translates to:
  /// **'Driver is waiting for you!'**
  String get driver_is_waiting_for_you;

  /// No description provided for @you_are_on_your_way.
  ///
  /// In en, this message translates to:
  /// **'You are on your way!'**
  String get you_are_on_your_way;

  /// No description provided for @how_was_your_trip.
  ///
  /// In en, this message translates to:
  /// **'How was your trip?'**
  String get how_was_your_trip;

  /// No description provided for @rate_driver.
  ///
  /// In en, this message translates to:
  /// **'Rate Driver'**
  String get rate_driver;

  /// No description provided for @ride_completed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Ride completed successfully!'**
  String get ride_completed_successfully;

  /// No description provided for @driver_details.
  ///
  /// In en, this message translates to:
  /// **'Driver Details'**
  String get driver_details;

  /// No description provided for @vehicle_name.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Name'**
  String get vehicle_name;

  /// No description provided for @vehicle_license_plate.
  ///
  /// In en, this message translates to:
  /// **'Vehicle license plate'**
  String get vehicle_license_plate;

  /// No description provided for @vehicle_id.
  ///
  /// In en, this message translates to:
  /// **'Vehicle ID'**
  String get vehicle_id;

  /// No description provided for @base_fare.
  ///
  /// In en, this message translates to:
  /// **'Base Fare'**
  String get base_fare;

  /// No description provided for @std_fare.
  ///
  /// In en, this message translates to:
  /// **'Std Fare'**
  String get std_fare;

  /// No description provided for @total_Amount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get total_Amount;

  /// No description provided for @paid_by.
  ///
  /// In en, this message translates to:
  /// **'Paid By'**
  String get paid_by;

  /// No description provided for @search_location.
  ///
  /// In en, this message translates to:
  /// **'Search location'**
  String get search_location;

  /// No description provided for @choose_a_vehicle.
  ///
  /// In en, this message translates to:
  /// **'Choose a Vehicle'**
  String get choose_a_vehicle;

  /// No description provided for @enter_material_weight_in_kg.
  ///
  /// In en, this message translates to:
  /// **'Enter Material Weight in Kg'**
  String get enter_material_weight_in_kg;

  /// No description provided for @we_are_unable_to_find_your_driver.
  ///
  /// In en, this message translates to:
  /// **'We are unable to find your driver. Please try again'**
  String get we_are_unable_to_find_your_driver;

  /// No description provided for @type_here.
  ///
  /// In en, this message translates to:
  /// **'Type here...'**
  String get type_here;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @are_you_sure_you_want_to_cancel.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel?'**
  String get are_you_sure_you_want_to_cancel;

  /// No description provided for @yes_cancel.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get yes_cancel;

  /// No description provided for @no_keep_the_ride.
  ///
  /// In en, this message translates to:
  /// **'No, keep the ride'**
  String get no_keep_the_ride;

  /// No description provided for @your_booking_is_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Your booking is cancelled'**
  String get your_booking_is_cancelled;

  /// No description provided for @otp_resent_successfully.
  ///
  /// In en, this message translates to:
  /// **'OTP resent successfully!'**
  String get otp_resent_successfully;

  /// No description provided for @didnt_receive_the_code.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t Receive The Code'**
  String get didnt_receive_the_code;

  /// No description provided for @invalid_otp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP. Please check the code and try again.'**
  String get invalid_otp;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
