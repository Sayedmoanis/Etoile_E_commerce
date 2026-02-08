class ApiConstant {
  static const String baseUrl = 'http://192.168.1.12:5000/api';
  /*auth endpoints*/

  static const String topRated = '/products/top-rated?limit=100';
  static const String trending = '/products/trending?limit=100';
  static const String bestSellers = '/products/best-sellers?limit=100';

  static const String newArrival = '/products/new-arrival?limit=100';

  static const String mostRecent = '/products/most-recent?limit=100';

  static const String productDetails = '/products';

  static const String shirts = '/products/shirts?limit=100';

  static const String pants = '/products/pants?limit=100';

  static const String jackets = '/products/jackets?limit=100';

  static const String shoes = '/products/shoes?limit=100';

  static const String accessories = '/products/accessories?limit=100';

  static const String subCategories = '/products/subcategories/list';

  static const String itemDetails = '/products/';

  static const String favorites = '/auth/favorites';

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String requestOtp = '/auth/otp/request';
  static const String verifyOtp = '/auth/otp/verify';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  static const String cart = '/cart';
}

class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String unknownError = "unknownError";
  static const String timeoutError = "timeoutError";
  static const String defaultError = "defaultError";
  static const String cacheError = "cacheError";
  static const String noInternetError = "noInternetError";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}
