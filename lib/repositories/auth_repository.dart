class AuthRepository {
  
  Future<bool> register({required String email, required String password}) async {
    
    await Future.delayed(const Duration(seconds: 1));

   
    if (email.isNotEmpty && password.isNotEmpty) {
      return true; 
    } else {
      return false; 
    }
  }
}