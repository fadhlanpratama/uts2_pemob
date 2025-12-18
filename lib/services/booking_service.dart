import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';

class BookingService {
  /// ================= CLIENT =================

  // Client membuat booking
  static Future<bool> createBooking({
    required int userId,
    required String tanggal,     // yyyy-MM-dd
    required String jamMulai,     // HH:mm
    required int durasi,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/bookings'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': userId,
          'tanggal': tanggal,
          'jam_mulai': jamMulai,
          'durasi': durasi,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Create booking error: $e');
      return false;
    }
  }

  // Client lihat booking miliknya
  static Future<List<dynamic>> getUserBookings(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/bookings/user/$userId'),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print('Get user booking error: $e');
    }
    return [];
  }

  /// ================= ADMIN =================

  // Admin lihat semua booking
  static Future<List<dynamic>> getAllBookings() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/bookings'),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print('Get admin booking error: $e');
    }
    return [];
  }

  // Admin update status booking
  static Future<bool> updateStatus({
    required int bookingId,
    required String status, // approved / rejected
  }) async {
    try {
      final endpoint = status == 'approved'
          ? '${ApiConfig.baseUrl}/bookings/$bookingId/approve'
          : '${ApiConfig.baseUrl}/bookings/$bookingId/reject';

      final response = await http.put(
        Uri.parse(endpoint),
        headers: {'Content-Type': 'application/json'},
      );

      print('STATUS CODE: ${response.statusCode}');
      print('BODY: ${response.body}');

      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      print('Update status error: $e');
      return false;
    }
  }



}
