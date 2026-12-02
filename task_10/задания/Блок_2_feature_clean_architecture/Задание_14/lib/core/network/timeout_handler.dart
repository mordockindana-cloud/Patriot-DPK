class TimeoutHandler {
  const TimeoutHandler({this.connectTimeout = const Duration(seconds: 30)});
  final Duration connectTimeout;
}
