abstract final class Validators {
  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  static final RegExp _domainPattern = RegExp(
    r'^[A-Za-z0-9](?:[A-Za-z0-9\-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z]{2,})+$',
  );

  static bool isValidEmail(String input) {
    return _emailPattern.hasMatch(input.trim());
  }

  static bool isValidDomain(String input) {
    return _domainPattern.hasMatch(input.trim().toLowerCase());
  }

  static String? validateTarget(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter an email address or domain to check';
    }
    if (!isValidEmail(trimmed) && !isValidDomain(trimmed)) {
      return 'Enter a valid email (e.g. you@example.com) or domain';
    }
    return null;
  }
}
