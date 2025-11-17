import 'dart:convert';
import 'package:azkar_app/models/azkar_model.dart';
import 'package:flutter/services.dart';

class AzkarService {
  Future<List<Azkar>> loadAzkar() async {
    final String response = await rootBundle.loadString('assets/azkar.json');
    final data = await json.decode(response) as List;
    return data.map((json) => Azkar.fromJson(json)).toList();
  }
}
