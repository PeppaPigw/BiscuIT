import 'dart:convert';
import 'dart:ffi';

import 'package:biscuit/user_information.dart';
import 'package:http/http.dart' as http; // 引入 http 包

class ItemListCandidateModel {
  Long id;
  String title;
  String sellerName;
  String sellerImg;
  double price;
  String itemImg;
  String itemDesc;
  int level;
  String levelImg;

  ItemListCandidateModel({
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

  factory ItemListCandidateModel.fromJson(Map<String, dynamic> json) {
    return ItemListCandidateModel(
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

  Future<List<ItemListCandidateModel>> fetchCandidates() async {
    final response = await http.get(
      Uri.parse(
          'https://47.94.239.171:8080/business/product/search&pageNum=$pageNum&pageSize=$pageSize&content'),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse
          .map((data) => ItemListCandidateModel.fromJson(data))
          .toList();
    } else {
      throw Exception('Failed to load candidates');
    }
  }
}
