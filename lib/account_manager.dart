class AccountManager {
  static String? storedEmail;
  static String? storedPassword;

  static void storeCredentials(String email, String password) {
    storedEmail = email;
    storedPassword = password;
  }

  static bool validateCredentials(String email, String password) {
    return email == storedEmail && password == storedPassword;
  }
}