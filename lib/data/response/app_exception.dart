/// Base class for custom exceptions used in the app.
/// It implements the Exception class and provides a custom message and prefix.
///
class AppExpection implements Exception {
  final String? message;
  final String? prefix;

  AppExpection([this.message, this.prefix]);

  @override
  String toString() {
    if (prefix != null && message != null) {
      return '$prefix: $message';
    } else if (message != null) {
      return message!;
    } else {
      return 'Unexpected error';
    }
  }
}

class FectchDataExpection extends AppExpection {
  FectchDataExpection(super.message);
}

class BadRequestExpection extends AppExpection {
  BadRequestExpection([String? message]) : super(message, 'Invalid Request');
}

class UnauthorizedExpection extends AppExpection {
  UnauthorizedExpection([String? message])
    : super(message, 'Unauthorized Request');
}

class InvalidExpection extends AppExpection {
  InvalidExpection([String? message]) : super(message, 'Unauthorized Request');
}
