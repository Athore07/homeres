class ApiConstants {
  // Base URL
  static const String baseUrl = '';
  //auth endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String userProfileEndpoint = '/user/profile';
  static const String itemsEndpoint = '/items';
  static const String logoutEndpoint = '/auth/logout';
  static const String refreshTokenEndpoint = '/auth/refresh';
  // Booking endpoints
  static const String createBookingEndpoint = '/booking/create';
  static const String getBookingsEndpoint = '/booking/list';
  //chat endpoints
  static const String sendMessageEndpoint = '/chat/send';
  static const String getMessagesEndpoint = '/chat/messages';
  //timeout duration
  static Duration timeoutDuration = Duration(seconds: 30);
}
