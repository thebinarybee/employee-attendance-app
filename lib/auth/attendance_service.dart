import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/attendance_model.dart';
class AttendanceService {
  final _client = Supabase.instance.client;

  // CHECK IN
  Future<void> checkIn(String userId, String email) async {
    await _client.from('attendance').insert({
      'user_id': userId,
      'email': email,
      'check_in': DateTime.now().toIso8601String(),
      'date': DateTime.now().toIso8601String().split('T')[0],
    });
  }

  // CHECK OUT
  Future<void> checkOut(String userId) async {
    await _client
        .from('attendance')
        .update({
      'check_out': DateTime.now().toIso8601String(),
    })
        .eq('user_id', userId)
        .eq(
      'date',
      DateTime.now().toIso8601String().split('T')[0],
    );

  }
  Future<List<AttendanceModel>> fetchAllAttendance() async {
    final data = await _client
        .from('attendance')
        .select()
        .order('check_in', ascending: false);

    return (data as List)
        .map((e) => AttendanceModel.fromJson(e))
        .toList();
  }

}
