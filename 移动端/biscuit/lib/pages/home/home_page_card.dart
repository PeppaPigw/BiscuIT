import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home_page_candidate.dart';

class HomePageCard extends StatelessWidget {
  final HomePageCandidateModel candidate;

  HomePageCard({
    Key? key,
    required this.candidate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10, bottom: 18),
      child: Container(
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
            children: [
              Container(
                height: 380,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(candidate.itemImg),
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Divider(color: Colors.grey[300]),
              Expanded(
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 16,
                      top: 6,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 商品标题
                        Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  candidate.title,
                                  style: GoogleFonts.maShanZheng().copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  candidate.title, // 使用 ItemDesc
                                  style: GoogleFonts.longCang().copyWith(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                )
                              ],
                            )),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ClipOval(
                                  child: Image.asset(
                                    candidate.sellerImg,
                                    height: 100.0,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text("Level ${candidate.level}",
                                            style: GoogleFonts.sixtyfour()
                                                .copyWith(
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            )),
                                        Image.asset(
                                          "${candidate.levelImg}",
                                          height: 30,
                                        )
                                      ],
                                    ),
                                    Text(candidate.sellerName,
                                        style: GoogleFonts.caveat().copyWith(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w800))
                                  ],
                                )
                              ],
                            ),
                            Flexible(
                              child: AutoSizeText(
                                "¥${candidate.price}",
                                style: GoogleFonts.rubikMarkerHatch().copyWith(
                                    fontSize: 35.0, color: Colors.red),
                                maxLines: 1,
                                minFontSize: 10,
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          )),
    );
  }
}
