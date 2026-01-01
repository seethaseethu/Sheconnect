import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  final String baseUrl;
  ApiClient({required this.baseUrl});

  Future<void> saveToken(String token) async{
    final sp = await SharedPreferences.getInstance();
    await sp.setString('sheconnect_token', token);
  }

  Future<String?> getToken() async{
    final sp = await SharedPreferences.getInstance();
    return sp.getString('sheconnect_token');
  }

  Future<bool> login(String username, String password) async{
    final res = await http.post(Uri.parse('$baseUrl/auth/token'), body: {'username': username, 'password': password});
    if(res.statusCode==200){
      final js = json.decode(res.body);
      await saveToken(js['access_token']);
      return true;
    }
    return false;
  }

  Future<List> getServices() async{
    final r = await http.get(Uri.parse('$baseUrl/users/services'));
    if(r.statusCode==200) return json.decode(r.body);
    return [];
  }

  Future<Map?> bookSession(int expertId, int serviceId, String start) async{
    final token = await getToken();
    final headers = {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'};
    final body = json.encode({'expert_id': expertId, 'service_id': serviceId, 'start_time': start});
    final res = await http.post(Uri.parse('$baseUrl/sessions/'), headers: headers, body: body);
    if(res.statusCode<400) return json.decode(res.body);
    return null;
  }
}
