import 'package:flutter/services.dart';

Future<String> loadMockJson() async {
  try {
    return await rootBundle.loadString('assets/mock.json');
  } on FlutterError {
    rethrow;
  }
}
