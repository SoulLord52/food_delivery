import 'dart:convert';
import 'dart:io';
import "package:http/http.dart" as http;
class ApiService {
static Future<List<dynamic>> getUsers() async {
  try{
    print("Waiting");
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
    if(response.statusCode >= 200 && response.statusCode <300) {
      return json.decode(response.body);
    } else {
      throw HttpException(response.body);
    }
  }catch (e){
    print("Error has occured $e");
    throw Exception();
  }
}
}