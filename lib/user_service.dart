// User service to manage user data and authentication
class UserService {
  // Shared user database
  static final Map<String, String> _userDatabase = {
    'admin': 'password123',
    'user1': 'pass123',
    'testuser': 'testpass',
  };

  // Check if user exists
  static bool userExists(String username) {
    return _userDatabase.containsKey(username);
  }

  // Validate user credentials
  static bool validateCredentials(String username, String password) {
    return _userDatabase.containsKey(username) && 
           _userDatabase[username] == password;
  }

  // Register new user
  static bool registerUser(String username, String password) {
    if (_userDatabase.containsKey(username)) {
      return false; // User already exists
    }
    _userDatabase[username] = password;
    return true;
  }

  // Get all users (for debugging/display purposes)
  static Map<String, String> getAllUsers() {
    return Map.from(_userDatabase);
  }
}
