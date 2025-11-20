import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:fluttertoast/fluttertoast.dart';

main() {
  runApp(SpacezCoApp());
}

class SpacezCoApp extends StatelessWidget {
  const SpacezCoApp({super.key});



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.bgColor,
        appBar: AppBar(
          shadowColor: Colors.grey[100],
          surfaceTintColor: AppColors.bgColor,
          backgroundColor: AppColors.bgColor,
          leadingWidth: 12,
          leading: SizedBox(),
          title: Image.asset("assets/logo.png", height: 24),
          actions: [
            IconButton(
              onPressed: () {
                Fluttertoast.showToast(msg: "Menu Pressed!");
              },
              icon: Icon(Icons.menu, color: AppColors.primaryColor),
            ),
            SizedBox(width: 10),
          ],
          toolbarHeight: 80,
          bottom: AppBar(
            surfaceTintColor: AppColors.bgColor,
            backgroundColor: AppColors.bgColor,
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    Fluttertoast.showToast(msg: "Back Pressed!");
                  },
                  icon: ImageIcon(AssetImage("assets/back.png")),
                ),
              ],
            ),
            leadingWidth: 60,
            titleSpacing: 0,
            title: Text(
              "Coupons",
              style: TextStyle(color: AppColors.textSecondaryColor, fontWeight: FontWeight.bold),
            ),
          ),
          elevation: 4.0,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Applied coupons:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textSecondaryColor,
                ),
              ),
              SizedBox(height: 12),
              CouponCard(),
              Text(
                "More coupons:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textSecondaryColor,
                ),
              ),

              SizedBox(height: 12),
              CouponCard(),
              SizedBox(height: 12),
              CouponCard(),
              SizedBox(height: 12),
              Text(
                "Payment offers:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textSecondaryColor,
                ),
              ),
              SizedBox(height: 12),
              CouponCard(),
              SizedBox(height: 12),
              CouponCard(),
              SizedBox(height: 12),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          height: 108,
          padding: EdgeInsets.zero,
          color: AppColors.cardBgColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                decoration: BoxDecoration(color: AppColors.bannerBgColor),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageIcon(
                      AssetImage("assets/offer_filled.png"),
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Book now & Unlock exclusive rewards!",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                text: "₹19,500 ",
                                style: TextStyle(
                                  color: AppColors.oldPriceColor,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                                children: [
                                  TextSpan(
                                    text: " ₹16,000 ",
                                    style: TextStyle(
                                      color: AppColors.textSecondaryColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "for 2 nights",
                                    style: TextStyle(
                                      color: AppColors.textTertiaryColor,
                                      fontSize: 18,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ],
                              ),
                              maxLines: 1,
                            ),
                            Row(
                              children: [
                                Text(
                                  "24 Apr - 26 Apr | 8 guests",
                                  style: TextStyle(
                                    color: AppColors.textSecondaryColor,
                                    fontSize: 14,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () {
                                    Fluttertoast.showToast(msg: "Edit Pressed!");
                                  },
                                  child: ImageIcon(
                                    AssetImage("assets/edit.png"),
                                    size: 16,
                                    color: AppColors.textTertiaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          Fluttertoast.showToast(msg: "Reserve Pressed!");
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: AppColors.bgColor,
                          backgroundColor: AppColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        child: Text(
                          "Reserve",
                          style: TextStyle(
                            color: Colors.white,
                            backgroundColor: AppColors.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1)),
      child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        RotatedBox(quarterTurns: -1,
        child:
        Container(
          color: AppColors.primaryColor,
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          child: Text("₹6,900", style: TextStyle(
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
        ),),
          DottedLine(
            lineLength: 178,
            lineThickness: 2,
            dashLength: 10,
            dashGapLength: 4,
            dashColor: AppColors.primaryColor,
            dashGapColor: AppColors.cardBgColor,
            direction: Axis.vertical,
          ),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text("LONGSTAY", style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textSecondaryColor,
                    ),),
                    ElevatedButton.icon(onPressed: () {
                      Fluttertoast.showToast(msg: "Apply Coupon Pressed!");
                    }, icon: ImageIcon(AssetImage("assets/coupon.png"), color: AppColors.primaryColor,), label: Text("Apply", style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(4),
                      elevation: 0,
                      backgroundColor: AppColors.cardBgColor
                    ),
                    ),
                  ],
                ),
                SizedBox(height: 4,),
                Text("15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textTertiaryColor,
                  ),
                ),
                SizedBox(height: 4,),
                Divider(),
                SizedBox(height: 4,),
            GestureDetector(
              onTap: () {
                Fluttertoast.showToast(msg: "Read More Pressed!");
              },
              child: Text("Read More",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                  ),
            ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

class AppColors {
  static Color primaryColor = Color(0xFF9A5632);
  static Color textSecondaryColor = Color(0xFF4B4E4B);
  static Color bgColor = Color(0xFFFFFFFF);
  static Color cardBgColor = Color(0xFFFDF9F7);
  static Color textPrimaryColor = Color(0xFFC16B3E);
  static Color textTertiaryColor = Color(0xFF7D817D);
  static Color borderColor = Color(0xFFE5E6E5);
  static Color bannerBgColor = Color(0xFF316836);
  static Color oldPriceColor = Color(0xFFB82B14);
}
