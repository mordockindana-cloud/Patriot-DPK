class VersionInfo {
  const VersionInfo(this.major, this.minor, this.patch);

  factory VersionInfo.parse(String raw) {
    final core = raw.split('+').first.split('-').first;
    final parts = core.split('.');
    if (parts.length != 3) {
      throw FormatException('Ожидается MAJOR.MINOR.PATCH', raw);
    }
    return VersionInfo(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  final int major;
  final int minor;
  final int patch;

  bool get isStable => major > 0;

  bool isCompatibleWith(VersionInfo other) => major == other.major;

  @override
  String toString() => '$major.$minor.$patch';
}
