import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:jelajah_nusantara/screens/auth/login_screen.dart';
import 'package:jelajah_nusantara/service/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/bottom_navbar.dart';
import '../models/user_model.dart';

class AuthControlles {
  static Future<String> register(
    BuildContext context,
    String name,
    String username,
    String password,
  ) async {
    final result = await AuthService.register(name, username, password);
    final ResponseData = jsonDecode(result.body);

    if (result.statusCode == 200) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
      return ResponseData['message'] ?? "Register Berhasil";
    } else {
      if (result.statusCode == 400) {
        final firstError = ResponseData['errors'][0];
        return (firstError['message'] ?? "terjadi kesalahan");
      } else {
        return (ResponseData['message'] ?? "terjadi kesalahan");
      }
    }
  }

  static Future<String> login(
    BuildContext context,
    String username,
    String password,
  ) async {
    final result = await AuthService.login(username, password);
    final ResponseData = jsonDecode(result.body);

    if (result.statusCode == 200) {
      final token = ResponseData['token'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavbar()),
      );
      return ResponseData['message'] ?? "login Berhasil";
    } else {
      if (result.statusCode == 400) {
        final firstError = ResponseData['errors'][0];
        return (firstError['message'] ?? "terjadi kesalahan");
      }
      return (ResponseData['message'] ?? 'login Gagal');
    }
  }

  static Future<User> getProfile() async {
    final result = await AuthService.getProfile();
    final responseData = jsonDecode(result.body);

    if (result.statusCode == 200) {
      final data = responseData['data'];
      return User.fromJson(data);
    } else {
      throw (responseData['message'] ?? 'Gagal memuat data user');
    }
  }
  static Future<String> logout(BuildContext context) async {
    final result = await AuthService.Logout();
    final responseData = jsonDecode(result.body);

    if (result.statusCode == 200) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
      return responseData['message'] ?? "Logout Berhasil";
    } else {
      return (responseData['message'] ?? "Terjadi Kesalahan");
    }
  }
}
