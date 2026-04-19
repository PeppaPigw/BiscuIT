import 'dart:convert';

import 'package:biscuit/pages/profile/myfavourite/my_favourite_candidates.dart';
import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masonry_view/flutter_masonry_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class MyFavouritePage extends StatefulWidget {
  const MyFavouritePage({Key? key}) : super(key: key);

  @override
  _MyFavouritePageState createState() => _MyFavouritePageState();
}

class _MyFavouritePageState extends State<MyFavouritePage> {
  List<MyFavouriteCandidateModel> cards = [];

  @override
  void initState() {
    super.initState();
    _fetchCandidates();
  }

  UserInformation userinfo = UserInformation();

  Future<void> _fetchCandidates() async {
    final response = await http.get(
      Uri.parse('https://47.94.239.171:8080/business/star/stars')
          .replace(queryParameters: {"pageNum": 1, "pageSize": 50}),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      setState(() {
        cards = jsonResponse
            .map((data) => MyFavouriteCandidateModel.fromJson(data))
            .toList();
      });
    } else {
      throw Exception('Failed to load candidates');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "我的收藏",
          style: GoogleFonts.longCang().copyWith(
              fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),
        ),
        backgroundColor: Color.fromRGBO(251, 198, 52, 1),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/profile/cheese.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: MasonryView(
            listOfItem: cards,
            numberOfColumn: 2,
            itemBuilder: (card) => card,
            itemRadius: 20,
          ),
        ),
      ),
    );
  }
}
