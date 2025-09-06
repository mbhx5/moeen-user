import 'package:flutter_dotenv/flutter_dotenv.dart';

class Constants {
  static String get kGoogleApiKey => dotenv.env['GOOGLE_API_KEY'] ?? '';
  static String get kDistanceMatrixApiKey => dotenv.env['DISTANCE_MATRIX_API_KEY'] ?? '';
  static String get xApiKey => dotenv.env['X_API_KEY'] ?? '';

  static const String chatsCollection = "chats";
  static const String bookingsCollection = "bookings";

}
