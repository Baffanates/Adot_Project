import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:http/http.dart' as http;

Future<bool> appVersionSupported() async {
  try {
    final response = await http.get(
      Uri.parse(
        "$checkAppVersion/$mobileAppVersion",
      ),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      final responseJson = json.decode(response.body)['data'];
      bool isActive = responseJson["version"]["isActive"];
      return isActive;
    } else {
      return true;
    }
  } catch (e) {
    return true;
  }
}
