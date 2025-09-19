import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = 'https://68cc025f716562cf507600f2.mockapi.io/api';

  Future<bool> login(String email, String password) async {
    final res = await http.get(Uri.parse('$baseUrl/users'));
    if (res.statusCode == 200) {
      final List<dynamic> listUsers = json.decode(res.body) as List<dynamic>;
      return listUsers.any((user) =>
          user['email'] == email && user['password'] == password);
    }else {
      throw Exception('Fail to load users: ${res.statusCode}');
    }
  }

  Future<List<Map<String, dynamic>>> fetchContacts() async {
    final res = await http.get(Uri.parse('$baseUrl/contact'));
    if(res.statusCode == 200) {
      final List listContacts = jsonDecode(res.body);
      return listContacts.map((contact) => Map<String, dynamic>.from(contact)).toList();
    } else {
      throw Exception('Fail to load contact: ${res.statusCode}');
    }
  }
}