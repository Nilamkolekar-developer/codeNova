import 'package:codenova/app.dart';
import 'package:flutter/foundation.dart';

void appLogs(Object message) {
  if (App.instance.appLog) debugPrint('[CodeNova] $message');
}

void errorLogs(Object message) {
  if (App.instance.appLog) debugPrint('[CodeNova error] $message');
}
