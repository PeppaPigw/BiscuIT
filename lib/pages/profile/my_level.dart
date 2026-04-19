import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyLevelPage extends StatelessWidget {
  final double exp;
  final int Level;
  final String imgPath;

  const MyLevelPage(
      {required this.exp, required this.Level, required this.imgPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("我的等级"),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            ClipOval(
                child: Image.asset(
              imgPath,
              height: 100,
              width: 100,
            )),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "当前等级:  ",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  "Level $Level",
                  style: GoogleFonts.allura().copyWith(
                      fontSize: 30,
                      color: Colors.red,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.only(top: 10, left: 10, right: 10),
              child: CustomLinearProgressIndicator(
                  maxValue: 1,
                  value: exp / 100,
                  minHeight: 16,
                  borderWidth: 2,
                  borderColor: Colors.yellow.shade900,
                  borderStyle: BorderStyle.solid,
                  colorLinearProgress: Colors.yellow,
                  animationDuration: 2000,
                  borderRadius: 8,
                  linearProgressBarBorderRadius: 10,
                  backgroundColor: Colors.green.shade50,
                  progressAnimationCurve: Curves.ease,
                  alignment: Alignment.center,
                  showPercent: true,
                  percentTextStyle:
                      const TextStyle(fontWeight: FontWeight.w400),
                  gradientColors: const [
                    Colors.red,
                    Colors.redAccent,
                    Colors.orange
                  ]),
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "升级方式",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                SizedBox(height: 10),
                Text(
                  "   基础说明",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  "       最高账号等级为 18级，每一级都需要 100EXP 才可进阶",
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 10),
                Text(
                  "   获取经验方式",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  "       1.每日登录+1",
                  style: TextStyle(fontSize: 13),
                ),
                Text(
                  "       2.成功发布商品并被被查看+1",
                  style: TextStyle(fontSize: 13),
                ),
                Text(
                  "       3.完成交易+5",
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 10),
                Text(
                  "   等级特权",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  "       1.发布的商品会被系统赋予更高热度",
                  style: TextStyle(fontSize: 13),
                ),
                Text(
                  "       2.解锁新的饼干🍪徽章",
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 10),
                Text(
                  "   注明",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  "       每日最高获得 10 经验",
                  style: TextStyle(
                      fontSize: 13,
                      color: Colors.red,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 100,
                )
              ],
            )
          ],
        ));
  }
}
