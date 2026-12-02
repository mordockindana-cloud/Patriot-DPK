import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> loadEnvironment() async {
  await dotenv.load(fileName: '.env');
}
