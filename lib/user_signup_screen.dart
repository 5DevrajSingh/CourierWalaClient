import 'package:courierwala/database/UserDao.dart';
import 'package:courierwala/utility/AppColors.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'utility/helper.dart';

class UserSignupScreen extends StatefulWidget {
  final String phone;

  const UserSignupScreen({super.key, required this.phone});

  @override
  State<UserSignupScreen> createState() => _UserSignupScreenState();
}

class _UserSignupScreenState extends State<UserSignupScreen> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController =
  TextEditingController();

  TextEditingController emailController =
  TextEditingController();

  bool isFormValid = false;
  bool isChecked = false;

  String selectedUsage = "";

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFEAF4FF),
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    nameController.addListener(validateForm);
    emailController.addListener(validateForm);
  }

  /// ✅ VALIDATION
  void validateForm() {
    bool isNameValid =
        nameController.text
            .trim()
            .length >= 3;

    bool isEmailValid = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(emailController.text.trim());

    bool isUsageSelected =
        selectedUsage.isNotEmpty;

    setState(() {
      isFormValid =
          isNameValid &&
              isEmailValid &&
              isUsageSelected;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.screenBackground,

      body: SafeArea(

        child: SingleChildScrollView(

          child: SizedBox(

            height: MediaQuery
                .of(context)
                .size
                .height,

            child: Column(

              children: [

                /// 🔵 TOP IMAGE
                Container(
                  width: double.infinity,
                  height: 140,

                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/img_2.png",
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                /// 🔥 MAIN CARD
                Expanded(

                  child: Container(

                    width: double.infinity,

                    padding: const EdgeInsets.all(20),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(25),
                      ),
                    ),

                    child: Form(

                      key: _formKey,

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const SizedBox(height: 10),

                          /// 📝 TITLE
                          const Text(
                            AppStrings.welcomeText,

                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          /// 📱 PHONE ROW
                          Row(
                            children: [

                              const Text("🇮🇳"),

                              const SizedBox(width: 5),

                              Text(
                                widget.phone,

                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 13,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(width: 10),

                              GestureDetector(

                                onTap: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },

                                child: const Text(
                                  AppStrings.change,

                                  style: TextStyle(
                                    color: Color(0xFF1E5BD8),
                                    fontWeight:
                                    FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          /// 👤 NAME FIELD
                          TextFormField(

                            controller: nameController,

                            keyboardType:
                            TextInputType.name,

                            textCapitalization:
                            TextCapitalization.words,

                            decoration: InputDecoration(

                              hintText:
                              AppStrings.fullName,

                              filled: true,

                              fillColor:
                              const Color(0xFFF1F3F6),

                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                  12,
                                ),
                                borderSide:
                                BorderSide.none,
                              ),
                            ),

                            validator: (value) {
                              if (value == null ||
                                  value
                                      .trim()
                                      .isEmpty) {
                                return
                                  "Please enter your full name";
                              }

                              if (value
                                  .trim()
                                  .length < 3) {
                                return
                                  "Name must be at least 3 characters";
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 15),

                          /// 📧 EMAIL FIELD
                          TextFormField(

                            controller: emailController,

                            keyboardType:
                            TextInputType.emailAddress,

                            decoration: InputDecoration(

                              hintText:
                              AppStrings.emailId,

                              filled: true,

                              fillColor:
                              const Color(0xFFF1F3F6),

                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                  12,
                                ),
                                borderSide:
                                BorderSide.none,
                              ),
                            ),

                            validator: (value) {
                              if (value == null ||
                                  value
                                      .trim()
                                      .isEmpty) {
                                return
                                  "Please enter email";
                              }

                              bool isValid = RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(
                                value.trim(),
                              );

                              if (!isValid) {
                                return
                                  "Enter valid email";
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          Text(
                            AppStrings.welcomeText2,

                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),

                          const SizedBox(height: 10),

                          /// 🔘 USAGE OPTIONS
                          buildUsageOptions(
                            options: [
                              AppStrings.business,
                              AppStrings.personalUse,
                              AppStrings.houseShifting,
                            ],

                            selectedValue:
                            selectedUsage,

                            onChanged: (val) {
                              setState(() {
                                selectedUsage = val;
                              });

                              validateForm();
                            },
                          ),

                          const Spacer(),

                          /// 🔵 BUTTON SECTION
                          Container(

                            width: double.infinity,

                            decoration:
                            const BoxDecoration(
                              color: Colors.white,
                            ),

                            child: Column(

                              children: [

                                const SizedBox(
                                  height: 15,
                                ),

                                /// 🚀 CONTINUE BUTTON
                                SizedBox(

                                  width: double.infinity,
                                  height: 50,

                                  child: ElevatedButton(

                                    style:
                                    ElevatedButton.styleFrom(

                                      backgroundColor:
                                      isFormValid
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
                                    isFormValid
                                        ? () async {
                                      if (!_formKey
                                          .currentState!
                                          .validate()) {
                                        return;
                                      }

                                      try {

                                        /// ✅ SAVE PREF
                                        await PrefService.setString(
                                          AppStrings.userName,
                                          nameController.text.trim(),
                                        );

                                        await PrefService.setString(
                                          AppStrings.userEmail,
                                          emailController.text.trim(),
                                        );

                                        await PrefService.setString(
                                          AppStrings.userPhone,
                                          widget.phone,
                                        );

                                        await PrefService.setString(
                                          AppStrings.gender,
                                          AppStrings.male,
                                        );

                                        await PrefService.setString(
                                          "usage_type",
                                          selectedUsage,
                                        );

                                        /// ✅ SQLITE SAVE
                                        await UserDao()
                                            .insertUser({

                                          "name":
                                          nameController
                                              .text
                                              .trim(),

                                          "email":
                                          emailController
                                              .text
                                              .trim(),

                                          "phone":
                                          widget.phone,

                                          // "usage":
                                          // selectedUsage,
                                        });

                                        /// ✅ SUCCESS
                                        Helper.successToast(
                                          AppStrings
                                              .registerSuccess,
                                        );

                                        /// ✅ NAVIGATE
                                        Navigator
                                            .pushReplacementNamed(
                                          context,
                                          '/dashboard',
                                        );
                                      } catch (e) {
                                        debugPrint(
                                          "Signup Error: $e",
                                        );

                                        Helper.errorToast(
                                          "Something went wrong",
                                        );
                                      }
                                    }
                                        : null,

                                    child: const Text(

                                      AppStrings.btnContinue,

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                /// ☑ WHATSAPP CHECKBOX
                                CheckboxListTile(

                                  contentPadding:
                                  EdgeInsets.zero,

                                  value: isChecked,

                                  onChanged: (value) {
                                    setState(() {
                                      isChecked =
                                          value ?? false;
                                    });
                                  },

                                  title: RichText(

                                    text: TextSpan(
                                      children: [

                                        TextSpan(
                                          text: AppStrings
                                              .allowCourierWala,

                                          style: const TextStyle(
                                            color:
                                            Colors.black54,
                                            fontSize: 13,
                                            fontWeight:
                                            FontWeight.w500,
                                          ),
                                        ),

                                        TextSpan(
                                          text:
                                          AppStrings
                                              .whatsApp,

                                          style:
                                          const TextStyle(
                                            color:
                                            Colors.blueAccent,
                                            fontSize: 13,
                                            fontWeight:
                                            FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  controlAffinity:
                                  ListTileControlAffinity
                                      .leading,
                                ),

                                const SizedBox(height: 15),
                              ],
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

  Widget buildUsageOptions({
    required List<String> options,
    required String selectedValue,
    required Function(String) onChanged,
  }) {

    return Wrap(

      spacing: 10,
      runSpacing: 10,

      children: options.map((value) {

        bool isSelected =
            value == selectedValue;

        return GestureDetector(

          onTap: () => onChanged(value),

          child: AnimatedContainer(

            duration: const Duration(
              milliseconds: 200,
            ),

            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),

            decoration: BoxDecoration(

              color: isSelected
                  ? Colors.blue.shade50
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(30),

              border: Border.all(

                color: isSelected
                    ? Colors.blue
                    : Colors.grey.shade300,

                width: 1.5,
              ),

              boxShadow: [

                if (isSelected)
                  BoxShadow(
                    color: Colors.blue
                        .withOpacity(0.15),

                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
              ],
            ),

            child: Row(

              mainAxisSize: MainAxisSize.min,

              children: [

                /// 🔘 RADIO
                AnimatedContainer(

                  duration: const Duration(
                    milliseconds: 200,
                  ),

                  width: 18,
                  height: 18,

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    border: Border.all(
                      color: isSelected
                          ? Colors.blue
                          : Colors.grey,

                      width: 2,
                    ),
                  ),

                  child: isSelected
                      ? Center(
                    child: Container(
                      width: 8,
                      height: 8,

                      decoration:
                      const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                      : null,
                ),

                const SizedBox(width: 10),

                /// 📝 TEXT
                Text(

                  value,

                  style: TextStyle(

                    fontWeight: FontWeight.w500,

                    color: isSelected
                        ? Colors.blue
                        : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
