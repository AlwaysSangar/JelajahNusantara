import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import '../models/artikel_model.dart';
import '../service/artikel_service.dart';
import '../Widgets/bottom_navbar.dart';

class ArtikelController {
  static Future<List<Artikel>> getArtikel(int page, int limit) async {
    final result = await ArtikelService.getArtikel(page, limit);

    if (result.statusCode == 200) {
      final data = jsonDecode(result.body)['data'] as List<dynamic>?;
      return data?.map((item) => Artikel.fromJson(item)).toList() ?? [];
    } else {
      throw Exception('Gagal memuat data artikel');
    }
  }

  static Future<List<Artikel>> getMyArtikel() async {
    final result = await ArtikelService.getMyArtikel();

    if (result.statusCode == 200) {
      final data = jsonDecode(result.body)['data'] as List<dynamic>?;
      return data?.map((item) => Artikel.fromJson(item)).toList() ?? [];
    } else if (result.statusCode == 200) {
      throw ('kamu belum mempunyai artikel');
    } else {
      throw ('Gagal memuat data artikel');
    }
  }

  static Future<String> createArtikel(
    File image,
    String title,
    String description,
    BuildContext context,
  ) async {
    final result = await ArtikelService.createArtikel(
      image,
      title,
      description,
    );

    print(result.statusCode);

    final response = await http.Response.fromStream(result);
    final objectResponse = jsonDecode(response.body);

    if (response.statusCode == 201) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavbar()),
      );
      return objectResponse['message'] ?? "Data Berhasil Ditambahkan";
    } else if (response.statusCode == 400) {
      final firstError = objectResponse['errors'][0];
      return (firstError['message'] ?? "Terjadi Kesalahan");
    } else {
      return (objectResponse['message'] ?? "Terjadi Kesalahan");
    }
  }

  static Future<String> updateArtikel({
    required String id,
    File? image,
    String? title,
    String? description,
    required BuildContext context,
  }) async {
    final result = await ArtikelService.updateArtikel(
      id: id,
      image: image,
      title: title,
      description: description,
    );

    final response = await http.Response.fromStream(result);
    final objectResponse = jsonDecode(response.body);

    if (response.statusCode == 200) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavbar()),
      );
      return objectResponse['message'] ?? "Update data berhasil";
    } else if (response.statusCode == 400) {
      final firstError = objectResponse['errors']?[0];
      return firstError?['message'] ?? "Terjadi Kesalahan";
    } else {
      return objectResponse['message'] ?? "terjadi Kesalahan";
    }
  }

  static Future<String> deleteArtikel(String id, BuildContext context) async {
    final result = await ArtikelService.deleteArtikel(id);

    final responseData = jsonDecode(result.body);

    if (result.statusCode == 200) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavbar()),
      );
      return responseData['message'] ?? "Delete data berhasil";
    } else {
      return (responseData['massage'] ?? "Terjadi Kesalahan");
    }
  }
}