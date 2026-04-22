class AuthService {
  // Simple check for simulation
  bool login(String pin) {
    if (pin == "1234") {
      return true;
    }
    return false;
  }
}
