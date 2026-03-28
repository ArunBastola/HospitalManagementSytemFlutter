import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:5000/api/Patient";
  static Future<void> addPatient(String name, int age) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "age": age}),
    );

    if (response.statusCode == 200) {
      print("Patient saved");
    } else {
      print("Error: ${response.body}");
    }
  }
}
