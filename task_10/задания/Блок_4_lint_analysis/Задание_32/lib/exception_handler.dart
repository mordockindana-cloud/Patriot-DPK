import 'package:flutter/foundation.dart';

void handleOperation() {
  try {
    throw Exception('Ошибка операции');
  } catch (error, stackTrace) {
    debugPrint('Ошибка: $error');
    debugPrintStack(stackTrace: stackTrace);
  }
}
