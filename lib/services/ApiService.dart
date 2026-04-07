import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:untitled10/widgets/MexicanFoodProducts.dart';

import '../utils/PrintColor.dart';

class ApiService {
  static final String userApiLink = 'https://the-mexican-food-db.p.rapidapi.com/';

  static Future<List<MexicanFood>> getMexicanFood() async {
    try {
      final response = await http.get(Uri.parse(userApiLink), headers: {
        'X-RapidAPI-Key': 'e6a80d14c2msh0f67a71628d5689p15b287jsn53921ba86019',
      }
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        printSuccess('Malumot keldi brat');
        printSuccess('Malumot ${response.body}');
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => MexicanFood.fromJson(json)).toList();
      } else {
        printError('xatolik keldi brat ${response.body}');
        throw HttpException(response.body);
      }
    } on SocketException catch (_) {
      throw SocketException('internet yoq');
    } catch (e, stack) {
      print('Malumot xato $e $stack');
      throw Exception('$e');
    }
  }
}