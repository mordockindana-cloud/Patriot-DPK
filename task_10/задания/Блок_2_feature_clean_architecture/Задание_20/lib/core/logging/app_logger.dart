enum LogLevel { debug, info, warning, error }

class AppLogger {
  void log(LogLevel level, String message) {
    switch (level) {
      case LogLevel.debug:
      case LogLevel.info:
      case LogLevel.warning:
      case LogLevel.error:
        // Запись сообщения соответствующего уровня.
        break;
    }
  }
}
