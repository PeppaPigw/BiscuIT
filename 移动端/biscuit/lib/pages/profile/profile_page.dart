import 'dart:io';

import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'contact_us.dart';
import 'my_followings.dart';
import 'my_level.dart';
import 'myfavourite/my_favourite.dart';
import 'mylist/my_lIstings.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<ProfilePage> {
  UserInformation userinfo = UserInformation();
  late int counter;

  late String nickname;
  late String bio;
  late File? _image;
  late double exp;
  late int Level;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _editBio() async {
    final String? editedBio = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        String value = userinfo.userSignature;
        return AlertDialog(
          title: const Text('个性签名'),
          content: TextField(
            onChanged: (text) {
              value = text;
            },
            controller: TextEditingController(text: userinfo.userSignature),
            decoration: const InputDecoration(hintText: "编辑个性签名"),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context, value);
                userinfo.userSignature = value;
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (editedBio != null) {
      setState(() {
        bio = editedBio;
      });
    }
  }

  void _navigateToPage(String page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _getPage(page)),
    );
  }

  Widget _getPage(String page) {
    switch (page) {
      case 'myListings':
        return const MyListingsPage();
      case 'myFollowing':
        return const MyFollowingsPage();
      case 'myFavorites':
        return const MyFavouritePage();
      case 'contactUs':
        return ContactUsPage();
      case "myLevel":
        return MyLevelPage(
          exp: userinfo.userExperience.toDouble() > 100
              ? userinfo.userExperience.toDouble() - userinfo.userLevel * 100
              : userinfo.userExperience.toDouble(),
          Level: userinfo.userLevel,
          imgPath: userinfo.userAvatar,
        );

      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.deepOrange, Colors.amber],
                    ),
                  ),
                  child: Column(children: [
                    SizedBox(height: 110.0),
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 65.0,
                        backgroundImage: _image != null
                            ? FileImage(_image!)
                            : AssetImage(userinfo.userAvatar) as ImageProvider,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(userinfo.userName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                        )),
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          bio,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.0,
                          ),
                        ),
                        SizedBox(width: 5),
                        GestureDetector(
                          onTap: _editBio,
                          child: Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.grey[100],
                          ),
                        ),
                      ],
                    )
                  ]),
                ),
              ),
              Expanded(
                flex: 5,
                child: Container(
                  color: Colors.grey[200],
                  child: Center(
                      child: Card(
                          margin: EdgeInsets.fromLTRB(0.0, 45.0, 0.0, 0.0),
                          child: Container(
                              width: 310.0,
                              height: 290.0,
                              child: Padding(
                                padding: EdgeInsets.all(10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "关于我的",
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Divider(color: Colors.grey[300]),
                                    GestureDetector(
                                      onTap: () =>
                                          _navigateToPage('myListings'),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Icon(Icons.home,
                                              color: Colors.blueAccent[400],
                                              size: 35),
                                          SizedBox(width: 30.0),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("我的商品",
                                                  style: TextStyle(
                                                      fontSize: 15.0)),
                                              Text("My Listings",
                                                  style: TextStyle(
                                                      fontSize: 12.0,
                                                      color: Colors.grey[400])),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 20.0),
                                    GestureDetector(
                                      onTap: () =>
                                          _navigateToPage('myFollowing'),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Icon(Icons.auto_awesome,
                                              color: Colors.yellowAccent[700],
                                              size: 35),
                                          SizedBox(width: 30.0),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("我的关注",
                                                  style: TextStyle(
                                                      fontSize: 15.0)),
                                              Text("My Following",
                                                  style: TextStyle(
                                                      fontSize: 12.0,
                                                      color: Colors.grey[400])),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 20.0),
                                    GestureDetector(
                                      onTap: () =>
                                          _navigateToPage('myFavorites'),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Icon(Icons.favorite,
                                              color: Colors.pinkAccent[400],
                                              size: 35),
                                          SizedBox(width: 30.0),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("我的收藏",
                                                  style: TextStyle(
                                                      fontSize: 15.0)),
                                              Text("My Favorites",
                                                  style: TextStyle(
                                                      fontSize: 12.0,
                                                      color: Colors.grey[400])),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 20.0),
                                    GestureDetector(
                                      onTap: () => _navigateToPage('contactUs'),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Icon(Icons.people,
                                              color: Colors.lightGreen[400],
                                              size: 35),
                                          SizedBox(width: 30.0),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("联系开发者",
                                                  style: TextStyle(
                                                      fontSize: 15.0)),
                                              Text("Contact Us",
                                                  style: TextStyle(
                                                      fontSize: 12.0,
                                                      color: Colors.grey[400])),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )))),
                ),
              ),
            ],
          ),
          Positioned(
              top: MediaQuery.of(context).size.height * 0.4,
              left: 20.0,
              right: 20.0,
              child: Card(
                  child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                        child: Column(
                      children: [
                        Text(
                          '卖出商品',
                          style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5.0),
                        Text(
                          "$counter",
                          style: TextStyle(fontSize: 15.0),
                        )
                      ],
                    )),
                    Container(
                      child: Column(children: [
                        Text(
                          '粉丝数量',
                          style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5.0),
                        Text(
                          '123',
                          style: TextStyle(fontSize: 15.0),
                        )
                      ]),
                    ),
                    GestureDetector(
                      onTap: () => _navigateToPage('myLevel'),
                      child: Container(
                          child: Column(
                        children: [
                          Text(
                            '等级',
                            style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5.0),
                          Text(
                            'Level ${userinfo.userLevel}',
                            style: TextStyle(fontSize: 15.0),
                          )
                        ],
                      )),
                    )
                  ],
                ),
              ))),
        ],
      ),
    );
  }
}
