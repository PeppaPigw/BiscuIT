import 'dart:convert';

import 'package:biscuit/pages/Itemlist/list_candidate.dart';
import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masonry_view/flutter_masonry_view.dart';
import 'package:http/http.dart' as http;

import '../home/search_field.dart';

class ItemListPage extends StatefulWidget {
  String searchTitle;

  ItemListPage({Key? key, required this.searchTitle}) : super(key: key);

  @override
  State<ItemListPage> createState() => _ItemListPage();
}

class _ItemListPage extends State<ItemListPage> {
  List<ItemListCandidateModel> cards = [];

  @override
  void initState() {
    super.initState();
    _fetchCandidates(null, null, '', '');
  }

  Future<void> _fetchCandidates(int? productSearchSort, String? location,
      String minPrice, String maxPrice) async {
    UserInformation userinfo = UserInformation();
    final Uri url =
        Uri.parse('https://47.94.239.171:8080/business/product/search')
            .replace(queryParameters: {
      'content': widget.searchTitle,
      'productSearchSort': 0,
      'location': location,
      'minPrice': minPrice.isNotEmpty ? minPrice : null,
      'maxPrice': maxPrice.isNotEmpty ? maxPrice : null,
    });

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        setState(() {
          cards = jsonResponse
              .map((data) => ItemListCandidateModel.fromJson(data))
              .toList();
        });
      } else {
        throw Exception('Failed to load candidates');
      }
    } catch (e) {
      throw Exception('Failed to load candidates: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: MediaQuery.of(context).padding.top,
                color: Colors.orange,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                color: Colors.orange, // 背景颜色
                child: Column(
                  children: [
                    MySearchField(),
                    ClassifyRow(fetchCandidates: _fetchCandidates)
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: MasonryView(
                    listOfItem: cards,
                    numberOfColumn: 2,
                    itemBuilder: (card) => card,
                    itemRadius: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ClassifyRow extends StatefulWidget {
  final Function(int?, String?, String, String) fetchCandidates;

  ClassifyRow({required this.fetchCandidates});

  @override
  _ClassifyRowState createState() => _ClassifyRowState();
}

class _ClassifyRowState extends State<ClassifyRow> {
  int priceStatus = 0; // 价格状态：0-未激活, 1-上箭头, 2-下箭头
  int qualityStatus = 0; // 成色状态：0-未激活, 1-上箭头, 2-下箭头
  bool filterActive = false; // 筛选状态：false-未激活, true-激活

  void togglePrice() {
    setState(() {
      if (priceStatus == 0 && qualityStatus == 0) {
        priceStatus = 1; // 激活价格状态
        qualityStatus = 0; // 重置成色状态
      } else if (priceStatus == 1) {
        priceStatus = 2; // 从上箭头切换到下箭头
      } else if (priceStatus == 2) {
        priceStatus = 0; // 从下箭头切换到未激活
      } else if (priceStatus > 0) {
        priceStatus = 0; // 如果价格状态被激活，则需要重置
      }
      widget.fetchCandidates(priceStatus, null, '', '');
    });
  }

  void toggleQuality() {
    setState(() {
      if (qualityStatus == 0 && priceStatus == 0) {
        qualityStatus = 1; // 激活成色状态
        priceStatus = 0; // 重置价格状态
      } else if (qualityStatus == 1) {
        qualityStatus = 2; // 从上箭头切换到下箭头
      } else if (qualityStatus == 2) {
        qualityStatus = 0; // 从下箭头切换到未激活
      } else if (qualityStatus > 0) {
        qualityStatus = 0; // 如果成色状态被激活，则需要重置
      }
      widget.fetchCandidates(
          qualityStatus == 0 ? qualityStatus : qualityStatus + 2, null, '', '');
    });
  }

  void toggleFilter() {
    setState(() {
      filterActive = !filterActive;
      if (filterActive) {
        _showFilterDialog();
      }
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String? selectedValue; // 下拉单选的值
        String textField1 = ''; // 第一个填空
        String textField2 = ''; // 第二个填空

        return AlertDialog(
          title: Text('筛选选项'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    "发货地点：",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  DropdownButton<String>(
                    hint: Text('请选择发货地'),
                    value: selectedValue,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedValue = newValue;
                      });
                    },
                    items: <String>[
                      "丹枫园",
                      "劲松园",
                      "甘棠园",
                      "勤园",
                      "静园",
                      "综教楼",
                      "文萃楼",
                      "徐特立图书馆",
                      "疏桐园",
                      "理教楼",
                      "南操场",
                      "博雅园",
                      "至善园",
                      "工训楼"
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ],
              ),
              TextField(
                decoration: InputDecoration(labelText: '最低价格'),
                onChanged: (value) {
                  textField1 = value;
                },
              ),
              TextField(
                decoration: InputDecoration(labelText: '最高价格'),
                onChanged: (value) {
                  textField2 = value;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // 关闭对话框
                widget.fetchCandidates(
                    0, selectedValue, textField1, textField2);
              },
              child: Text(
                '确定',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: togglePrice,
          child: ClassifyBar(
            title: "价格",
            status: priceStatus,
          ),
        ),
        GestureDetector(
          onTap: toggleQuality,
          child: ClassifyBar(
            title: "成色",
            status: qualityStatus,
          ),
        ),
        GestureDetector(
          onTap: toggleFilter,
          child: ClassifyBar(
            title: "筛选",
            status: filterActive ? 1 : 0, // 使用0（未激活）或1（激活）
            isFilter: true, // 传递筛选状态
          ),
        ),
      ],
    );
  }
}

class ClassifyBar extends StatelessWidget {
  final String title;
  final int status; // 0: 未激活, 1: 激活状态或上箭头, 2: 下箭头
  final bool isFilter;

  ClassifyBar({
    required this.title,
    required this.status,
    this.isFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color? iconColor;

    if (isFilter) {
      icon = Icons.manage_search; // 0为未激活，1为激活状态
      iconColor = status == 0 ? Colors.grey[700] : Colors.black; // 激活时为蓝色
    } else {
      switch (status) {
        case 0:
          icon = Icons.unfold_more; // 未激活
          iconColor = Colors.grey[700];
          break;
        case 1:
          icon = Icons.arrow_drop_up; // 上箭头
          iconColor = Colors.black;
          break;
        case 2:
          icon = Icons.arrow_drop_down; // 下箭头
          iconColor = Colors.black;
          break;
        default:
          icon = Icons.unfold_more;
          iconColor = Colors.grey[700];
      }
    }

    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: iconColor,
            fontWeight: iconColor != Colors.grey[700]
                ? FontWeight.bold
                : FontWeight.normal,
            fontSize: iconColor != Colors.grey[700] ? 15 : 13,
          ),
        ),
        SizedBox(width: 4),
        Icon(
          icon,
          color: iconColor,
        ),
      ],
    );
  }
}
