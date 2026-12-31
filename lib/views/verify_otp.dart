import 'dart:async';

import 'package:flutter/material.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class VerifyOtp extends StatefulWidget {
  late String phone;
  VerifyOtp({super.key, required this.phone});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();
  int count=30;
  startcounter(){
    Timer.periodic(Duration(seconds: 1), (t){
      setState(() {
        count-=1;
      });
    });
  }
  void reset(){
    count=0;
    setState(() {});
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startcounter();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 24.0),
          child: Container(
            padding: EdgeInsets.all(24),
            width: MediaQuery.widthOf(context),
            height: 440,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .3),
                  blurRadius: 17.5,
                  spreadRadius: 2,
                  offset: Offset(0, 5),
                ),
              ],
              borderRadius: .circular(34),
              gradient: LinearGradient(
                colors: [Color(0xffd7ffba), Color(0xffffffff)],
                begin: .topCenter,
                end: .bottomCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 8),
                Container(
                  child: Icon(Icons.login),
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .3),
                        blurRadius: 17.5,
                        spreadRadius: 2,
                        offset: Offset(0, 5),
                      ),
                    ],
                    borderRadius: .circular(24),
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Enter OTP",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .bold,
                    color: Color(0xff1a1c1c),
                  ),
                ),
                Text(
                  "Please Enter the 4- digit code sent to\n +91******${widget.phone.substring(6, 10)}",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: .w600,
                    color: Color(0xff404a37),
                  ),
                ),
                SizedBox(height: 16),
                Align(
                  alignment: .centerLeft,
                  child: Text(
                    "OTP",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: .w600,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  height: 48,
                  child: OtpPinField(
                    maxLength: 4,
                    key: _otpPinFieldController,
                    otpPinFieldStyle: OtpPinFieldStyle(showHintText: true),
                    autoFillEnable: false,
                    textInputAction: TextInputAction.done,
                    otpPinFieldDecoration:
                        OtpPinFieldDecoration.defaultPinBoxDecoration,
                    onSubmit: (text) {
                      print('Entered pin is $text');
                    },
                    onChange: (String text) {},
                  ),
                ),
                SizedBox(
                  height: 24,),
                TextButton(
                  onPressed: () {
                    if (count==0){
                      reset();
                    }
                  },
                  child: Text(
                    "${count>0?"Resend code in 00:${count}":"Resend Code"}",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: .bold,
                      color: Color(0xff1a1c1c),
                    ),
                  ),
                ),
                Spacer(),
                ElevatedButton.icon(
                  icon: Icon(Icons.arrow_forward),
                  iconAlignment: .end,
                  onPressed: () {},
                  label: Text("Get OTP"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: Size(.maxFinite, 56),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
