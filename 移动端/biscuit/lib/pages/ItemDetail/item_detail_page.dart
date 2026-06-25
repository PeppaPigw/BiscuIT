import 'dart:convert';
import 'dart:ffi';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class ItemDetailPage extends StatefulWidget {
  final Long id;

  ItemDetailPage({
    Key? key,
    required this.id,
  }) : super(key: key);

  @override
  _ItemDetailPageState createState() => _ItemDetailPageState();
}

class _ItemDetailPageState extends State<ItemDetailPage> {
  UserInformation userinfo = UserInformation();
  int numImg = 4;
  bool _isStarFilled = false;
  bool _isFollow = false;
  ScrollController _scrollController = ScrollController();
  Map<String, dynamic>? productDetails;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _fetchProductDetails();
  }

  Future<void> _fetchProductDetails() async {
    final response = await http.get(
      Uri.parse(
          'https://47.94.239.171:8080/business/product/detail/${widget.id}'),
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
    );
    if (response.statusCode == 200) {
      setState(() {
        productDetails = json.decode(response.body); // 解析 JSON 数据
        numImg = productDetails?['images'].length ?? 0; // 假设 images 是返回数据中的一个字段
      });
    } else {
      throw Exception('Failed to load product details');
    }
  }

  void _toggleStar() async {
    setState(() {
      _isStarFilled = !_isStarFilled;
    });
    final productId = widget.id;
    final endpoint = _isStarFilled
        ? '/business/star/star/$productId'
        : '/business/star/cancel-star/$productId';
    final response = await http.post(Uri.parse(endpoint));
    if (response.statusCode != 200) {}
  }

  void _toggleFollow() async {
    setState(() {
      _isFollow = !_isFollow;
    });
    final toId = '$productDetails["sellerId"]';
    final endpoint = _isFollow
        ? '/business/follow/follow/$toId'
        : '/business/follow/cancel-follow/$toId';
    final response = await http.post(Uri.parse(endpoint));
    if (response.statusCode != 200) {}
  }

  @override
  Widget build(BuildContext context) {
    if (productDetails == null) {
      return Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: AutoSizeText(
          productDetails!['title'] ?? "产品标题",
          style: GoogleFonts.longCang().copyWith(
              fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),
          maxLines: 1,
          minFontSize: 10,
          textAlign: TextAlign.end,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.orange[400],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(width: 25),
                ClipOval(
                  child: Image.network(productDetails!['profileImage'] ?? "",
                      height: 60), // 假设返回数据中有 profileImage 字段
                ),
                SizedBox(width: 40),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text("Level ${productDetails!['level'] ?? 0}",
                            // 假设返回数据中有 level 字段
                            style: GoogleFonts.sixtyfour().copyWith(
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            )),
                        Image.network(
                          productDetails!['levelImage'] ?? "",
                          // 假设返回数据中有 levelImage 字段
                          height: 30,
                        ),
                      ],
                    ),
                    Text(productDetails!['username'] ?? "用户名",
                        // 假设返回数据中有 username 字段
                        style: GoogleFonts.caveat().copyWith(
                            fontSize: 20, fontWeight: FontWeight.w800)),
                  ],
                ),
                Spacer(),
                Container(
                  width: 70,
                  height: 25,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: GestureDetector(
                      onTap: _toggleFollow,
                      child: Text(
                        !_isFollow ? "+ 关注" : "已关注",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 10),
                AutoSizeText(
                  "¥${productDetails!['price'] ?? 0}", // 假设返回数据中有 price 字段
                  style: GoogleFonts.rubikMarkerHatch()
                      .copyWith(fontSize: 30.0, color: Colors.red),
                  maxLines: 1,
                  minFontSize: 10,
                  textAlign: TextAlign.end,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Text(
                productDetails!['description'] ??
                    "产品描述", // 假设返回数据中有 description 字段
              ),
            ),
            SizedBox(height: 10),
            Card(
              color: Color.fromRGBO(253, 247, 245, 1),
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      child: Column(
                        children: [
                          Text(
                            '品牌',
                            style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5.0),
                          Text(
                            productDetails!['brand'] ?? "品牌",
                            // 假设返回数据中有 brand 字段
                            style: TextStyle(fontSize: 15.0),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Text(
                            '型号',
                            style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5.0),
                          Text(
                            productDetails!['model'] ?? "型号",
                            // 假设返回数据中有 model 字段
                            style: TextStyle(fontSize: 15.0),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Text(
                            '成色',
                            style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5.0),
                          Text(
                            productDetails!['condition'] ?? "成色",
                            // 假设返回数据中有 condition 字段
                            style: TextStyle(fontSize: 15.0),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            StaggeredGrid.count(
              crossAxisCount: 4,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: List.generate(numImg, (index) {
                return StaggeredGridTile.count(
                  crossAxisCellCount: 2,
                  mainAxisCellCount: 1,
                  child: Image.network(productDetails!['images'][index] ??
                      ""), // 假设返回数据中有 images 字段
                );
              }),
            ),
            SizedBox(height: 10),
            Divider(color: Colors.grey[300]),
            Row(
              children: [
                SizedBox(width: 40),
                GestureDetector(
                  onTap: _toggleStar,
                  child: Icon(
                    _isStarFilled ? Icons.star : Icons.star_border,
                    size: 35,
                    color: _isStarFilled
                        ? Colors.orange[200]
                        : Colors.black, // 根据状态设置颜色
                  ),
                ),
                Spacer(),
                Container(
                  width: 100,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.orange[400],
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.forum_outlined,
                          size: 30,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "我想要",
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 25),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
