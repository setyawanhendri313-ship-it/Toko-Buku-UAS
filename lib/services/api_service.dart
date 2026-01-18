import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/buku.dart';

class ApiService {
  static const baseUrl = "http://10.176.162.95:8000/api";

  // ---------------- REGISTER ----------------
  static Future<Map<String, dynamic>> register(
      String nama, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      body: {
        "nama": nama,
        "email": email,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }

  // ---------------- LOGIN ----------------
  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      body: {
        "email": email,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }

  // ---------------- LIST BUKU ----------------
  static Future<List<Buku>> getBuku() async {
    final response = await http.get(Uri.parse('$baseUrl/buku'));
    List data = jsonDecode(response.body)['data'];
    return data.map((e) => Buku.fromJson(e)).toList();
  }

  // ---------------- TAMBAH BUKU ----------------
  static Future<Map<String, dynamic>> tambahBuku(
      String id, String judul, String pengarang, String penerbit) async {
    final response = await http.post(
      Uri.parse('$baseUrl/buku'),
      body: {
        "idbuku": id,
        "judul": judul,
        "pengarang": pengarang,
        "penerbit": penerbit
      },
    );

    return jsonDecode(response.body);
  }
  // ---------------- UPDATE BUKU ----------------
  static Future<Map<String, dynamic>> updateBuku(
      String id, String judul, String pengarang, String penerbit) async {
    final response = await http.put(
      Uri.parse('$baseUrl/buku/$id'),
      body: {
        "judul": judul,
        "pengarang": pengarang,
        "penerbit": penerbit,
      },
    );
    return jsonDecode(response.body);
  }

  // ---------------- HAPUS BUKU ----------------
  static Future<Map<String, dynamic>> hapusBuku(String idbuku) async {
    final response = await http.delete(Uri.parse('$baseUrl/buku/$idbuku'));
    return jsonDecode(response.body);
  }
}
