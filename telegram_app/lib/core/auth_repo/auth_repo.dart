
class AuthRepo {
  static Future<bool> login({
    required String phoneNumber,
  }) async {
      await Future.delayed(Duration(seconds: 2));

      if (phoneNumber == "966123456789") {
        return true;
      }

      return false;
    
  }
}
