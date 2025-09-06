
import 'package:intl/intl.dart';

class Functions {

  static String returnDate(date){
    try{
      return DateFormat("dd MMM yyyy").format(DateFormat("yyyy-MM-dd").parse(date));
    }
    catch(e){
      return DateFormat("dd MMM yyyy").format(DateFormat("yyyy-MM-ddThh:mm:ssZ").parse(date));
    }
  }

  static String returnFormatDate(format, output, date){
    return DateFormat(output).format(DateFormat(format).parse(date));
  }

  static String returnServerDate(date){
    return DateFormat("yyyy-MM-dd hh:mm:ss").format(DateFormat("dd MMM yyyy 'at' hh:mm a").parse(date));
  }

  static String convertMinutesToHours(int minutes) {
    // int minutes = int.parse(minutesString);  // Convert the string to an integer
    int hours = minutes ~/ 60;  // Integer division to get the number of hours
    int remainingMinutes = minutes % 60;  // Remainder to get the remaining minutes

    //return "$hours hours and $remainingMinutes minutes";
    return "$hours hours";
  }

  static String convertDateFormat(String date) {

    DateTime rawDate = DateFormat("dd MMM yyyy 'at' hh:mm a").parse(date);
    String convertedDate = DateFormat("dd MMM yyyy 'at' hh:mm a").format(rawDate);

    return convertedDate;
  }

}

extension StringCasingExtension on String {
  String capitalizeFirst() {
    if (this.isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String capitalizeEachWord() {
    return this
        .split(' ')
        .map((word) => word.isNotEmpty
        ? word[0].toUpperCase() + word.substring(1)
        : word)
        .join(' ');
  }
}
