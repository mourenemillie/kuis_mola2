import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  static const String _url = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(_url));
      if (response.statusCode == 200) {
        developer.log('Berhasil mengambil data pengguna', name: 'UserService');
        final List<dynamic> body = jsonDecode(response.body);
        return body.map((item) => UserModel.fromJson(item)).toList();
      } else {
        developer.log(
          'Gagal mengambil data pengguna: status ${response.statusCode}',
          name: 'UserService',
        );
        throw Exception('Gagal memuat data (${response.statusCode})');
      }
    } catch (e) {
      developer.log('Error saat mengambil data pengguna: $e', name: 'UserService');
      rethrow;
    }
  }
}