import 'dart:convert'; // 添加 json 解析

import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http; // 添加 http 包

class MyFollowingsPage extends StatefulWidget {
  const MyFollowingsPage({super.key});

  @override
  State<MyFollowingsPage> createState() => _MyFollowingsPageState();
}

class _MyFollowingsPageState extends State<MyFollowingsPage> {
  UserInformation userinfo = UserInformation();
  List<CustomItem> items = [];

  @override
  void initState() {
    super.initState();
    _fetchFollowings();
  }

  Future<void> _fetchFollowings() async {
    final response = await http.get(
      Uri.parse('https://47.94.239.171:8080/business/follow/followees').replace(
          queryParameters: {
            "fromId": userinfo.id,
            "pageNum": 1,
            "pageSize": 50
          }),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      setState(() {
        items = data
            .map((item) => CustomItem(
                  name: item['name'],
                  description: item['description'],
                  ImgPath: item['ImgPath'],
                  LevelImg: item['LevelImg'],
                  Sign: item['Sign'],
                  Level: item['Level'],
                ))
            .toList(); // 更新 items 列表
      });
    } else {
      throw Exception('Failed to load followings');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('我的关注',
            style: GoogleFonts.longCang().copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Colors.white)),
        backgroundColor: Colors.orange,
      ),
      body: Scrollbar(
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return _customItemBuilder(context, item);
          },
        ),
      ),
    );
  }

  Widget _customItemBuilder(BuildContext context, CustomItem item) {
    return Container(
        color: Colors.white,
        child: Column(
          children: [
            ListTile(
              leading: Image.asset(item.ImgPath),
              title: Text(
                item.name,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(item.description),
              trailing: Image.asset(item.LevelImg),
              onTap: () {},
            ),
            Divider(color: Colors.grey[100])
          ],
        ));
  }
}

class CustomItem {
  String ImgPath;
  String description;
  String LevelImg;
  int Level;
  String name;
  String Sign;

  CustomItem({
    required this.ImgPath,
    required this.description,
    required this.LevelImg,
    required this.Level,
    required this.name,
    required this.Sign,
  });
}
