class ErrorMessage {
  static String formatErrorMessage(String error) {
    final message = error.replaceFirst('Exception: ', '');
    if (message.contains('No internet connection')) {
      return 'No internet connection. Please check your network.';
    } else if (message.contains('Rate limit')) {
      return 'Too many requests. Please try again later.';
    } else if (message.contains('Server error')) {
      return 'Server is temporarily unavailable. Please try again.';
    } else if (message.contains('API key')) {
      return 'Configuration error. Please contact support.';
    }
    return 'Something went wrong. Please try again.';
  }
}
