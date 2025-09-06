import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrls {

  /* Production URLs */
  // static String get base_url => dotenv.env['BASE_URL'] ?? '';
  // static String get image_base_url => dotenv.env['IMAGE_BASE_URL'] ?? '';

  /* Development URLs */
  static String get base_url => dotenv.env['DEV_BASE_URL'] ?? '';
  static String get image_base_url => dotenv.env['DEV_IMAGE_BASE_URL'] ?? '';

  static String get madar_otp_base_url => dotenv.env['MADAR_OTP_BASE_URL'] ?? '';
  static String get libyana_otp_base_url => dotenv.env['LIBYANA_OTP_BASE_URL'] ?? '';

  static String generate_otp = "/api/generate-otp";
  static String verify_otp = "/api/verify-otp";

  static String login_api = "$base_url/api/user-login";
  static String sign_up = "$base_url/api/user-registration";
  static String forgot_pass = "$base_url/api/forgot-passcode";
  static String verify_forgot_otp = "$base_url/api/verify-forgot-passcode";
  static String resert_password = "$base_url/api/reset-password";

  static String verify_email = "$base_url/api/user-verify-email";
  static String edit_Profile = "$base_url/api/edit-user-profile";
  static String change_Pass = "$base_url/api/change-password";
  static String get_all_vehicle_types = "$base_url/api/vehicle-types";
  static String get_material_types = "$base_url/api/material-types";
  static String notification = "$base_url/api/update-device-token";
  static String getNotifications = "$base_url/api/notifications";

  //Sprint-4
  static String book_now_industrial = "$base_url/api/book-now";
  static String bookNow = "$base_url/api/book-now";
  static String getMyCurrentBooking = "$base_url/api/mybooking-accept";
  static String rideHistory = "$base_url/api/getMyBookings";
  static String ongoing_Api = "$base_url/api/current-booking";
  static String get_my_vouchers = "$base_url/api/my-vouchers";
  static String apply_voucher = "$base_url/api/apply-voucher";
  static String give_driver_rating = "$base_url/api/add-driver-rating";
  static String cancel_booking = "$base_url/api/cancel-ride-request";
  static String check_email = "$base_url/api/check-email";
  static String check_number = "$base_url/api/check-phonenumber";
  static String updateProfileImage = "$base_url/api/driver-profile-image-update";
  static String bookScheduled = "$base_url/api/book-now";
  static String getWalletBalance = "$base_url/api/get-mywallet";
  static String moamalatLink = "$base_url/admin/start-payment";
  static String generatePaymentToken = "$base_url/api/generate-payment-token";
  static String getMyTransactions = "$base_url/api/get-transaction";
  static String payWithWallet = "$base_url/api/send-wallet-payment";

  //Sprint-5
  static String getPromotions = "$base_url/api/promotions";
  static String getNearbyServices = "$base_url/api/get-garages";
  static String getMyTrips = "$base_url/api/get-my-trips";
  static String getTripById = "$base_url/api/get-trips-details";
  static String getMyContacts = "$base_url/api/my-contacts";
  static String getMyAddresses = "$base_url/api/my-address";
  static String addNewUser = "$base_url/api/create-contacts";
  static String getMyCurrentTrip = "$base_url/api/current-booking";
  static String getBodyTypes = "$base_url/api/get-vehicle-body-types";
  static String getMaterialTypes = "$base_url/api/material-types";
  static String getScheduledBookings = "$base_url/api/get-schedule-bookings";

}
