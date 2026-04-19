import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyFavouriteCard extends StatelessWidget {
  final dynamic listcandidate;

  const MyFavouriteCard(
    this.listcandidate, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 3,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 商品图片
          Container(
            height: 120, // 图片的固定高度
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(listcandidate.itemImg),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          Divider(color: Colors.grey[300]),
          // 商品详情部分
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 商品标题
                Text(
                  listcandidate.title,
                  style: GoogleFonts.maShanZheng().copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        "${listcandidate.category} l ${listcandidate.brand} l ${listcandidate.fineness}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        // 卖家头像
                        ClipOval(
                          child: Image.asset(
                            listcandidate.sellerImg,
                            height: 40.0,
                            width: 40.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 卖家等级
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "L${listcandidate.Level}",
                                  style: GoogleFonts.sixtyfour().copyWith(
                                    fontSize: 8.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                Image.asset(
                                  listcandidate.LevelImg,
                                  height: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        )
                      ],
                    ),
                    Flexible(
                      child: AutoSizeText(
                        "¥${listcandidate.price}",
                        style: GoogleFonts.rubikMarkerHatch().copyWith(
                          fontSize: 22.0,
                          color: Colors.red,
                        ),
                        maxLines: 1,
                        minFontSize: 14,
                        textAlign: TextAlign.end,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
