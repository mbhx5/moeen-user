import 'package:flutter/material.dart';

class AppLocalizations {
  static AppLocalizations? of(BuildContext context) {
    return AppLocalizations();
  }

  // Propriété statique delegate
  static const AppLocalizationsDelegate delegate = AppLocalizationsDelegate();

  // Ajout de toutes les clés de localisation utilisées dans le code
  String get loginText => 'Login';
  String get continues => 'Continue';
  String get pickup_location => 'Pickup Location';
  String get drop_off_location => 'Drop Off Location';
  String get where_to => 'Where to?';
  String get where_you_want_to_go => 'Where do you want to go?';
  String get type_here => 'Type here...';
  String get pickupDetails => 'Pickup Details';
  String get notifications => 'Notifications';
  String get update => 'Update';
  String get editProfile => 'Edit Profile';
  String get totalBookings => 'Total Bookings';
  String get totalSpending => 'Total Spending';
  String get fromYears => 'From Years';
  String get accountSettings => 'Account Settings';
  String get name => 'Name';
  String get email => 'Email';
  String get mobileNumber => 'Mobile Number';
  String get gender => 'Gender';
  String get changePassword => 'Change Password';
  String get current_password => 'Current Password';
  String get new_password => 'New Password';
  String get confirm_password => 'Confirm Password';
  String get enter_old_Password => 'Please enter your old password';
  String get enter_new_password => 'Please enter your new password';
  String get enter_confirm_password => 'Please confirm your password';
  String get password_must_be_of_characters => 'Password must be at least 8 characters';
  String get passwords_does_not_match => 'Passwords do not match';
  String get total_Amount => 'Total Amount';
  String get error => 'Error';
  String get success => 'Success';
  String get pleaseEnterTheVerificationCode => 'Please enter the verification code';
  String get invalid_otp => 'Invalid OTP';
  String get otp_resent_successfully => 'OTP resent successfully';
  String get we_are_unable_to_find_your_driver => 'We are unable to find your driver';
  
  // Nouvelles clés manquantes
  String get enterEmail => 'Please enter your email';
  String get incorrectEmail => 'Incorrect email format';
  String get verificationCodeHasBeenResent => 'Verification code has been resent';
  String get yourPasswordHasBeenChangedSuccessfullyUseYourNewPasswordToLogin => 'Your password has been changed successfully. Use your new password to login.';
  String get congratulation => 'Congratulations!';
  String get yourProfileHasBeenUpdatedSuccessfully => 'Your profile has been updated successfully';
  String get your_booking_is_cancelled => 'Your booking has been cancelled';
  String get ride_completed_successfully => 'Ride completed successfully';
  String get camera => 'Camera';
  String get gallery => 'Gallery';
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations();
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
