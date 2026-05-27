import 'package:flutter/material.dart';

// Replace BASE_URL with your ISP's actual API endpoint
const String BASE_URL = 'https://api.yourisp.com/v1';

class ISPService extends ChangeNotifier {
  // ─────────────────────────────────────────────
  // To connect to a REAL ISP backend, replace the
  // simulated methods below with actual HTTP calls.
  //
  // Example real call:
  //   final res = await http.get(
  //     Uri.parse('$BASE_URL/account/usage'),
  //     headers: {'Authorization': 'Bearer $token'},
  //   );
  //   return jsonDecode(res.body);
  // ─────────────────────────────────────────────

  Future<Map<String, dynamic>> getAccountInfo(String token) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return {
      'accountNo': 'NL-48291',
      'name': 'Rajesh Kumar',
      'plan': 'Fiber Pro 100',
      'status': 'active',
      'dueDate': '2026-06-15',
    };
  }

  Future<Map<String, dynamic>> getUsage(String token) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'used': 312,
      'total': 500,
      'unit': 'GB',
      'resetDate': '2026-06-01',
    };
  }

  Future<Map<String, dynamic>> getBillingInfo(String token) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'dueAmount': 1724,
      'currency': 'NPR',
      'dueDate': '2026-06-15',
    };
  }

  Future<bool> submitTicket({
    required String token,
    required String issueType,
    required String priority,
    required String description,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // success
  }

  Future<bool> payBill({
    required String token,
    required String method,
    required double amount,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}
