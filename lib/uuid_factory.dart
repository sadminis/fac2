import 'dart:math';

import 'env.dart';

String generateUserId() {
  final timestamp = DateTime.now().microsecondsSinceEpoch;
  final random = Random().nextInt(99999); // 5-digit random number
  return '$timestamp$random';
}

class UuidFactory {
  static String generateUuid() {
    // use the current microseconds to generate unique user id
    final String userID = generateUserId();
    final String thirdSection = userID.substring(0, 4); // 4 chars
    final String fourthSection = userID.substring(4, 8); // 4 chars
    final String fifthSection = userID.substring(8, 20); // 12 chars

    String uuid = '$appIdentification-$appVersion-$thirdSection-$fourthSection-$fifthSection';
    return uuid;
  }
}