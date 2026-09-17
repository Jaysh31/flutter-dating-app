class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://randomuser.me/api/';
  static const int defaultResultCount = 20;

  static String usersUrl({int results = defaultResultCount, String? seed}) {
    final buffer = StringBuffer('$baseUrl?results=$results');
    if (seed != null) buffer.write('&seed=$seed');
    return buffer.toString();
  }
}
