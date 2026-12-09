import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

void logDebugEvent(String event) {
  if (kDebugMode) {
    developer.log(event, name: 'campus_notify');
  }
}
