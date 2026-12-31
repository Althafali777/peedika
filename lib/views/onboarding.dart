import 'package:flutter/material.dart';
import 'package:peedika/models/onboarding_model.dart';
import 'package:peedika/views/send_otp.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  List<OnboardingModel> list = [
    OnboardingModel(
      "assets/icons/img.png",
      "Everything you need,\nfrom nearby stores.",
      "Groceries, meat, medicine, bakery, electricals & more  all in one app.",
    ),

    OnboardingModel(
      "assets/icons/img.png",
      "Your local stores,\none smart app.",
      "Find what you need, order from nearby stores, and get it delivered to your doorstep.",
    ),
  ];
  final pagecontroller = PageController();
  int current_page = 0;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: null,
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 145),
            Container(
              width: .maxFinite,
              height: 400,
              // color: Colors.green.shade100,
              child: PageView.builder(
                controller: pagecontroller,
                itemCount: list.length,
                onPageChanged: (index) {
                  setState(() {
                    current_page = index;
                  });
                },
                itemBuilder: (context, index) => Column(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Image.asset(
                      "${list[index].image}",
                      height: 257,
                      width: 246,
                      fit: .cover,
                    ),
                    SizedBox(
                      width: 230,
                      child: Text(
                        "${list[index].title}",
                        maxLines: 2,
                        textAlign: .center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: .bold,
                          color: Color(0xff1a1c1c),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 230,
                      child: Text(
                        "${list[index].description}",
                        maxLines: 2,
                        textAlign: .center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: .w600,
                          color: Color(0xffADADAD),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 32,
              child: SmoothPageIndicator(
                controller: pagecontroller,  // PageController
                count:  list.length,
                axisDirection: Axis.horizontal,
                effect:  WormEffect(
                  activeDotColor: Color(0xff63c31e)
                ),
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: .center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            SendOtp(),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                          return FadeTransition(opacity: animation, child: child);
                        },
                      ),
                    );
                  },
                  child: Text("Skip"),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(147, 53),
                    shape: RoundedRectangleBorder(borderRadius: .circular(23)),
                    backgroundColor: Color(0xfff3f3f3),
                    foregroundColor: Color(0xff404A37),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton.icon(
                  icon: Icon(Icons.arrow_forward_outlined),
                  iconAlignment: .end,
                  onPressed: () {
                    if (current_page == list.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, secondaryAnimation) =>
                              SendOtp(),
                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                            return FadeTransition(opacity: animation, child: child);
                          },
                        ),
                      );
                      //navigate to next page
                    } else {
                      pagecontroller.nextPage(
                        duration: Duration(seconds: 2),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  label: Text(
                    "${current_page == (list.length - 1) ? "Explore Stores" : "Next"}",
                  ),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(147, 53),
                    shape: RoundedRectangleBorder(borderRadius: .circular(23)),
                    backgroundColor: Color(0xff63C31E),
                    foregroundColor: Color(0xffFFFFFF),
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
