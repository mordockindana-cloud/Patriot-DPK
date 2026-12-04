import 'package:core_utils/core_utils.dart';

String normalizeLabel(String value) => slugify(value);

String versionLabel(String raw) {
  final info = VersionInfo.parse(raw);
  return info.isStable ? 'stable ${info.major}.x' : 'pre-1.0';
}
