import 'dart:convert';
import 'dart:ffi';

import 'package:biscuit/user_information.dart';
import 'package:http/http.dart' as http;

class HomePageCandidateModel {
  Long id;
  String title;
  String sellerName;
  String sellerImg;
  double price;
  String itemImg;
  String itemDesc;
  int level;
  String levelImg;

  HomePageCandidateModel({
    required this.id,
    required this.price,
    required this.title,
    required this.sellerName,
    required this.sellerImg,
    required this.itemImg,
    required this.itemDesc,
    required this.level,
    required this.levelImg,
  });

  factory HomePageCandidateModel.fromJson(Map<String, dynamic> json) {
    return HomePageCandidateModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      sellerName: json['sellerName'] ?? '',
      sellerImg: json['sellerImg'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      itemImg: json['itemImg'] ?? '',
      itemDesc: json['itemDesc'] ?? '',
      level: json['level'] ?? 1,
      levelImg: json['levelImg'] ?? '',
    );
  }
}

class CandidateService {
  final int userId;
  final int pageNum;
  final int pageSize;
  UserInformation userinfo = UserInformation();

  CandidateService(
      {required this.userId, this.pageNum = 1, this.pageSize = 20});

  Future<List<HomePageCandidateModel>> fetchCandidates() async {
    final response = await http.get(
      Uri.parse(
          'https://47.94.239.171:8080/business/recommend?userId=$userId&pageNum=$pageNum&pageSize=$pageSize'),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse
          .map((data) => HomePageCandidateModel.fromJson(data))
          .toList();
    } else {
      throw Exception('Failed to load candidates');
    }
  }
}
