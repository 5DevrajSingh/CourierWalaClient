import 'package:courierwala/user_signup_screen.dart';
import 'package:courierwala/utility/helper.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  final _formKey = GlobalKey<FormState>();

  List<TextEditingController> controllers =
  List.generate(
    6,
        (index) => TextEditingController(),
  );

  List<FocusNode> focusNodes =
  List.generate(
    6,
        (index) => FocusNode(),
  );

  int seconds = 15;

  bool isOtpValid = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFEAF4FF),
        statusBarIconBrightness:
        Brightness.dark,
      ),
    );

    startTimer();

    /// ✅ LISTENER
    for (var controller in controllers) {
      controller.addListener(validateOtp);
    }
  }

  /// ✅ OTP VALIDATION
  void validateOtp() {

    String otp = controllers
        .map((e) => e.text)
        .join();

    setState(() {
      isOtpValid = otp.length == 6;
    });
  }

  /// ✅ TIMER
  void startTimer() {

    Future.doWhile(() async {

      await Future.delayed(
        const Duration(seconds: 1),
      );

      if (seconds > 0) {

        setState(() => seconds--);

        return true;
      }

      return false;
    });
  }

  /// ✅ RESEND OTP
  void resendOtp() {

    setState(() {
      seconds = 15;
    });

    startTimer();

    Helper.successToast(
      "OTP Resent Successfully",
    );
  }

  /// ✅ OTP BOX
  Widget otpBox(int index) {

    return Container(

      width: 48,
      height: 58,

      margin: EdgeInsets.all(5),

      child: TextFormField(

        controller: controllers[index],

        focusNode: focusNodes[index],

        textAlign: TextAlign.center,

        keyboardType: TextInputType.number,

        maxLength: 1,

        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),

        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],

        decoration: InputDecoration(

          counterText: "",

          filled: true,

          fillColor: Colors.grey.shade100,

          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),

            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),

            borderSide: const BorderSide(
              color: Colors.blue,
              width: 2,
            ),
          ),
        ),

        onChanged: (value) {

          /// ➡ NEXT
          if (value.isNotEmpty &&
              index < 5) {

            FocusScope.of(context)
                .requestFocus(
              focusNodes[index + 1],
            );
          }

          /// ⬅ BACK
          if (value.isEmpty &&
              index > 0) {

            FocusScope.of(context)
                .requestFocus(
              focusNodes[index - 1],
            );
          }

          validateOtp();
        },

        validator: (value) {

          if (value == null ||
              value.isEmpty) {

            return "";
          }

          return null;
        },
      ),
    );
  }

  @override
  void dispose() {

    for (var controller in controllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(

        child: SingleChildScrollView(

          child: SizedBox(

            height:
            MediaQuery.of(context)
                .size
                .height,

            child: Column(

              children: [

                /// 🔵 TOP IMAGE
                Container(

                  width: double.infinity,
                  height: 120,

                  decoration:
                  const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/img_2.png",
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                /// ⚪ CONTENT
                Expanded(

                  child: Container(

                    padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 20),

                    child: Form(

                      key: _formKey,

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          const SizedBox(
                            height: 10,
                          ),

                          /// 📝 TITLE
                          const Text(
                            "OTP Verification",

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height: 10,
                          ),

                          /// 📱 PHONE ROW
                          Row(
                            children: [

                              const Text(
                                "OTP sent to ",

                                style: TextStyle(
                                  color:
                                  Colors.grey,
                                ),
                              ),

                              const Text("🇮🇳"),

                              const SizedBox(
                                width: 5,
                              ),

                              Text(
                                widget.phone,

                                style:
                                const TextStyle(
                                  color:
                                  Colors.black,

                                  fontSize: 13,

                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),

                              const SizedBox(
                                width: 10,
                              ),

                              GestureDetector(

                                onTap: () {

                                  Navigator
                                      .pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },

                                child: const Text(
                                  "CHANGE",

                                  style: TextStyle(
                                    color: Color(
                                      0xFF1E5BD8,
                                    ),

                                    fontWeight:
                                    FontWeight
                                        .w500,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 30,
                          ),

                          /// 🔢 OTP BOXES
                          Row(

                            mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                            children: List.generate(
                              6,
                                  (index) =>
                                  otpBox(index),
                            ),
                          ),

                          const SizedBox(
                            height: 18,
                          ),

                          /// ⚡ AUTO READ
                          const Row(
                            children: [

                              Icon(
                                Icons.bolt,
                                size: 16,
                                color: Colors.blue,
                              ),

                              SizedBox(width: 5),

                              Text(
                                "Waiting to auto read OTP",

                                style: TextStyle(
                                  color:
                                  Colors.grey,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 25,
                          ),

                          /// 🔁 RESEND
                          GestureDetector(

                            onTap:
                            seconds == 0
                                ? resendOtp
                                : null,

                            child: Text(

                              seconds > 0
                                  ? "RESEND OTP IN ${seconds.toString().padLeft(2, '0')} SECONDS"
                                  : "RESEND OTP",

                              style: TextStyle(

                                color:
                                seconds > 0
                                    ? Colors
                                    .grey
                                    : Colors
                                    .blue,

                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 30,
                          ),

                          /// 🔵 CONTINUE BUTTON
                          SizedBox(

                            width:
                            double.infinity,

                            height: 52,

                            child: ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(

                                backgroundColor:
                                isOtpValid
                                    ? const Color(
                                  0xFF2962FF,
                                )
                                    : Colors
                                    .grey
                                    .shade400,

                                shape:
                                RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(
                                    12,
                                  ),
                                ),
                              ),

                              onPressed:
                              isOtpValid
                                  ? () {

                                if (!_formKey
                                    .currentState!
                                    .validate()) {
                                  return;
                                }

                                String otp =
                                controllers
                                    .map(
                                      (e) =>
                                  e.text,
                                )
                                    .join();

                                debugPrint(
                                  "Entered OTP: $otp",
                                );

                                /// 🔥 DEMO OTP
                                if (otp !=
                                    "123456") {

                                  Helper.errorToast(
                                    "Invalid OTP",
                                  );

                                  return;
                                }

                                Helper.successToast(
                                  "Phone number verified successfully",
                                );

                                Navigator
                                    .pushReplacement(

                                  context,

                                  MaterialPageRoute(
                                    builder:
                                        (
                                        context,
                                        ) =>
                                        UserSignupScreen(
                                          phone:
                                          widget.phone,
                                        ),
                                  ),
                                );
                              }
                                  : null,

                              child: const Text(

                                "Continue",

                                style: TextStyle(
                                  color:
                                  Colors.white,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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