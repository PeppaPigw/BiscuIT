import 'dart:convert';
import 'dart:ffi';

import 'package:biscuit/pages/ItemDetail/item_detail_page.dart';
import 'package:biscuit/pages/home/search_field.dart';
import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:http/http.dart' as http;

import 'home_page_candidate.dart';
import 'home_page_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  UserInformation userinfo = UserInformation();
  final CardSwiperController controller = CardSwiperController();
  List<HomePageCandidateModel> candidates = [];
  int pageNum = 1;
  int pageSize = 50;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _fetchCandidates();
  }

  Future<void> _fetchCandidates() async {
    final response = await http.get(
      Uri.parse(
              'https://47.94.239.171:8080/business/recommend?userId=${userinfo.id}&pageNum=$pageNum&pageSize=$pageSize')
          .replace(queryParameters: {"pageNum": 1, "pageSize": 50}),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      setState(() {
        candidates = jsonResponse
            .map((data) => HomePageCandidateModel.fromJson(data))
            .toList();
      });
    } else {
      throw Exception('Failed to load candidates');
    }
  }

  void _navigateToPage(HomePageCandidateModel candidate) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _getPage(candidate)),
    );
  }

  Widget _getPage(HomePageCandidateModel candidate) {
    return ItemDetailPage(id: candidate.id); // 将候选商品数据传递给详情页
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange, Colors.yellow], // 设置渐变色
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              MySearchField(),
              Flexible(
                child: GestureDetector(
                  child: CardSwiper(
                    controller: controller,
                    cardsCount: candidates.length,
                    // 动态绑定候选商品数量
                    onSwipe: _onSwipe,
                    onUndo: _onUndo,
                    numberOfCardsDisplayed: 3,
                    backCardOffset: const Offset(40, 40),
                    padding: const EdgeInsets.all(24.0),
                    // Wrap the card inside GestureDetector
                    cardBuilder: (
                      context,
                      index,
                      horizontalThresholdPercentage,
                      verticalThresholdPercentage,
                    ) {
                      return GestureDetector(
                        onTap: () {
                          // 点击卡片时，导航到详情页面并传递数据
                          _navigateToPage(candidates[index]);
                        },
                        child: HomePageCard(
                            candidate: candidates[index]), // 动态渲染每个商品卡片
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    int newIndex = currentIndex ?? previousIndex;

    if (direction == CardSwiperDirection.bottom) {
      newIndex = (previousIndex - 1 + candidates.length) % candidates.length;
    } else if (direction == CardSwiperDirection.top) {
      newIndex = (previousIndex + 1) % candidates.length;
    } else if (direction == CardSwiperDirection.left) {
      newIndex = (previousIndex + 1) % candidates.length;
      _modifyPreference(userinfo.id, 1, candidates[previousIndex].id);
    } else {
      newIndex = (previousIndex + 1) % candidates.length;
      _modifyPreference(userinfo.id, -1, candidates[previousIndex].id);
    }

    controller.moveTo(newIndex);
    return false;
  }

  Future<void> _modifyPreference(
      String userId, int modifyNumber, Long categoryId) async {
    final Uri url = Uri.parse('/business/preference/modify');

    // 构造请求体，假设你的请求是 JSON 格式
    Map<String, dynamic> body = {
      'userId': userId,
      'modifyNumber': modifyNumber,
      'categoryId': categoryId
    };

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        // 请求成功可以在这里处理返回结果
        print('Preference modified successfully');
      } else {
        // 请求失败，可以在这里处理错误
        print('Failed to modify preference: ${response.statusCode}');
      }
    } catch (e) {
      // 处理网络请求中的异常
      print('Error modifying preference: $e');
    }
  }

  bool _onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    return true;
  }
}
