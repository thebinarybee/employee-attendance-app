import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _client = Supabase.instance.client;

  // Hardcoded admin emails
  final List<String> adminEmails = [
    'kabitatarai2004@gmail.com',
    'admin2@company.com',
  ];

  // SIGN UP
  Future<void> signUp(String email, String password) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) {
      throw Exception(
          'Signup failed. Please check your email and try again.');
    }

    final role = adminEmails.contains(email) ? 'admin' : 'employee';

    await _client.from('users').insert({
      'id': user.id,
      'email': email,
      'role': role,
    });
  }

  // LOGIN
  Future<void> login(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) {
      throw Exception(
          'Login failed. Please check email/password or confirm email.');
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  // GET ROLE
  Future<String> getUserRole(String userId) async {
    final data = await _client
        .from('users')
        .select('role')
        .eq('id', userId)
        .single();

    return data['role'];
  }
}
