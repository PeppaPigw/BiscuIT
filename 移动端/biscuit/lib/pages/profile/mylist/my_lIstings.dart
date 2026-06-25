import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masonry_view/flutter_masonry_view.dart';
import 'package:google_fonts/google_fonts.dart';

import 'my_list_candidates.dart';

class MyListingsPage extends StatefulWidget {
  const MyListingsPage({Key? key}) : super(key: key);

  @override
  _MyListingsPageState createState() => _MyListingsPageState();
}

class _MyListingsPageState extends State<MyListingsPage> {
  UserInformation userinfo = UserInformation();

  final ScrollController _scrollController = ScrollController();
  bool _isAppBarVisible = false;
  double _appBarOpacity = 0.0;
  CandidateService service = CandidateService();

  late List<MyListModel> cards;

  Offset _floatingImageOffset = Offset(50.0, 140.0);
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    this.cards = service.fetchCandidates() as List<MyListModel>;
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;

        // 更新 AppBar 状态
        if (_scrollOffset < 260) {
          _isAppBarVisible = false;
          _appBarOpacity = 0.0;
        } else {
          _isAppBarVisible = true;
          _appBarOpacity = 1.0;
        }
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              if (_isAppBarVisible)
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Color.fromRGBO(255, 210, 44, _appBarOpacity),
                  title: Opacity(
                    opacity: _appBarOpacity,
                    child: Row(
                      children: [
                        ClipOval(
                          child: Image.asset(
                            'assets/profile/quixotica11y.jpg',
                            width: 40.0,
                            height: 40.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 8.0),
                        Text(
                          'Quixotica11y',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black.withOpacity(_appBarOpacity),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Stack(alignment: Alignment.center, children: [
                            Container(
                              height: 200,
                              width: double.infinity,
                              child: Image.asset("assets/profile/cheese.png",
                                  fit: BoxFit.cover),
                            )
                          ]),
                          SizedBox(width: 30),
                          Row(children: [
                            SizedBox(width: 200),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text("Level 18",
                                          style:
                                              GoogleFonts.sixtyfour().copyWith(
                                            fontSize: 10.0,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          )),
                                      Image.asset(
                                        "assets/Memoji/smallHead-1.png",
                                        height: 30,
                                      )
                                    ],
                                  ),
                                  Text("Quixotica11y",
                                      style: GoogleFonts.caveat().copyWith(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800))
                                ])
                          ]),
                          SizedBox(height: 30),
                          MasonryView(
                            listOfItem: cards,
                            numberOfColumn: 2,
                            itemBuilder: (card) => card,
                            itemRadius: 20,
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: 50,
                ),
              ),
            ],
          ),
          Positioned(
            left: _floatingImageOffset.dx,
            top: _floatingImageOffset.dy - _scrollOffset,
            child: ClipOval(
              child: Image.asset(
                'assets/profile/quixotica11y.jpg',
                width: 120.0,
                height: 120.0,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
