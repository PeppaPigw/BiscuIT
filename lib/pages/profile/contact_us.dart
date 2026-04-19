import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          "联系我们",
          style: GoogleFonts.longCang().copyWith(
              fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
      ),
      body: Container(
        // 使用 SingleChildScrollView 使页面可滑动
        child: Column(
          children: <Widget>[
            SizedBox(height: 20),
            Center(
              child: Image.asset(
                'assets/icon/cookie.png',
                height: 200,
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "如需帮助，欢迎随时与我们联系！",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.zcoolKuaiLe().copyWith(
                    fontSize: 18,
                    color: Colors.redAccent[800],
                  ),
                ),
                Icon(
                  Icons.sentiment_very_satisfied_outlined,
                  color: Colors.orange,
                  size: 25,
                )
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 90,
                    width: 170,
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 20,
                      )
                    ]),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.alternate_email,
                          color: Colors.orange,
                          size: 50,
                        ),
                        Text("发邮件至"),
                        Text("peppapigwqy@163.com",
                            style: TextStyle(
                              color: Colors.grey,
                            )),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 90,
                    width: 170,
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 20,
                      )
                    ]),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.help_outlined,
                          color: Colors.orange,
                          size: 50,
                        ),
                        Text("常见问题"),
                        Text("希望这些可以帮到你",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey,
                            ))
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 90,
                    width: 170,
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 20,
                      )
                    ]),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.phone,
                          color: Colors.orange,
                          size: 50,
                        ),
                        Text("电话联系至"),
                        Text("+18513384278",
                            style: TextStyle(
                              color: Colors.grey,
                            )),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 90,
                    width: 170,
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 20,
                      )
                    ]),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.location_on,
                          color: Colors.orange,
                          size: 50,
                        ),
                        Text("办公地点"),
                        Text(
                          "北京理工大学(良乡校区)静园D",
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                // 点击后跳转到 DeveloperList 页面
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DeveloperList()),
                );
              },
              child: Text(
                "开发者名单",
                style: TextStyle(color: Colors.orange, fontSize: 20),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "版本号：3.8.0",
              style: TextStyle(color: Colors.grey),
            ),
            Text(
              "最后更新时间:2024.12.27",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}

class Developers extends StatelessWidget {
  final String tel;
  final String name;
  final String email;
  final String major;
  final String imgPath;
  final List colors;

  const Developers({
    required this.tel,
    required this.name,
    required this.email,
    required this.major,
    required this.imgPath,
    this.colors = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(13),
        child: Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors[0], colors[1]],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          "assets/profile/${imgPath}",
                          height: 90,
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text("姓名：",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("${name}")
                            ],
                          ),
                          Row(
                            children: [
                              Text("电话：",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("${tel}")
                            ],
                          ),
                          Row(
                            children: [
                              Text("邮箱：",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("${email}")
                            ],
                          ),
                          Row(
                            children: [
                              Text("专业：",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("${major}")
                            ],
                          ),
                        ],
                      )
                    ]))));
  }
}

class DeveloperList extends StatelessWidget {
  DeveloperList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "开发者名单",
            style: GoogleFonts.longCang().copyWith(
                fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),
          ),
          backgroundColor: Colors.orange,
        ),
        body: Column(
          children: [
            SizedBox(height: 10),
            Developers(
                name: "王麒宇",
                tel: "18513384278",
                email: "peppapigwqy@163.com",
                major: "北京理工大学计算机科学与技术",
                imgPath: "quixotica11y.jpg",
                colors: [Color(0xFFFF3868), Color(0xFFFFB49A)]),
            Developers(
                name: "杨宸楷",
                tel: "17380672612",
                email: "17380672612@163.com",
                major: "北京理工大学计算机科学与技术",
                imgPath: "yang.JPG",
                colors: [Color(0xFF736EFE), Color(0xFF62E4EC)]),
            Developers(
                name: "蔡昊展",
                tel: "18513384278",
                email: "peppapigwqy@163.com",
                major: "北京理工大学计算机科学与技术",
                imgPath: "cai.JPG",
                colors: [Color(0xFF2F80ED), Color(0xFF56CCF2)]),
            Developers(
                name: "江浩正",
                tel: "15258591066",
                email: "jhz0602@163.com",
                major: "北京理工大学计算机科学与技术",
                imgPath: "jiang.JPG",
                colors: [Color(0xFF0BA4E0), Color(0xFFA9E4BD)])
          ],
        ));
  }
}
