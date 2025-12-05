import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://127.0.0.1:8000/api';

class ApiService {
  static Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      if (res.statusCode == 201) {
        return {'success': true, 'data': json.decode(res.body)};
      } else {
        return {'success': false, 'message': 'Register failed: ${res.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'email': email,
          'password': password,
        },
      );

      if (res.statusCode == 200) {
        return {'success': true, 'data': json.decode(res.body)};
      } else {
        return {'success': false, 'message': 'Login failed: ${res.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  static Future<Map<String, dynamic>> fetchBerita() async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/berita'));
      if (res.statusCode == 200) {
        return {'success': true, 'data': json.decode(res.body)};
      } else {
        return {'success': false, 'message': 'Failed to fetch berita'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  static Future<Map<String, dynamic>> fetchBeritaDetail(int id) async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/berita/$id'));
      if (res.statusCode == 200) {
        return {'success': true, 'data': json.decode(res.body)};
      } else {
        return {'success': false, 'message': 'Berita not found'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  static Future<Map<String, dynamic>> postKomentar(int beritaId, String konten, String token) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/berita/$beritaId/komentar'),
        headers: {'Authorization': 'Bearer $token'},
        body: {'konten': konten},
      );

      if (res.statusCode == 201) {
        return {'success': true, 'data': json.decode(res.body)};
      } else {
        return {'success': false, 'message': 'Failed to post comment: ${res.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  static Future<Map<String, dynamic>> createBerita(String judul, String konten, String penulis, String fotoUrl, String token) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/berita'),
        headers: {'Authorization': 'Bearer $token'},
        body: {
          'judul': judul,
          'konten': konten,
          'penulis': penulis,
          'foto_url': fotoUrl,
        },
      );

      if (res.statusCode == 201) {
        return {'success': true, 'data': json.decode(res.body), 'message': 'Berita berhasil ditambahkan'};
      } else {
        return {'success': false, 'message': 'Failed to create berita: ${res.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }
}
