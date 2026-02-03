import 'package:e_shop/app/routes/app_pages.dart';
import 'package:e_shop/app/utils/app_string.dart';
import 'package:e_shop/app/widgets/custom_elevated_button.dart';
import 'package:e_shop/app/widgets/text_design.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/app_color.dart';

class LoginController extends GetxController {
  final GoogleSignIn googleSignIn = GoogleSignIn();
  late SharedPreferences _preferences;

  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void onTapSignIn() async {
    Get.offAndToNamed(Routes.HOME);
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount!.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      final User? user = userCredential.user;

      _preferences = await SharedPreferences.getInstance();
      _preferences.setString("uID", user?.uid ?? '');
      onTapSignIn();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void onBackPressed() {
    Get.defaultDialog(
      title: AppString.exit,
      barrierDismissible: false,
      titleStyle: GoogleFonts.poppins(
        color: AppColor.color262c44,
        fontWeight: FontWeight.w600,
        fontSize: 24.sp,
      ),
      onCancel: () => Get.back(),
      cancel: CustomElevatedButton(
        onTab: () => Get.back(),
        text: AppString.no,
        textColor: AppColor.colorWhite,
      ),
      confirm: CustomElevatedButton(
        onTab: () {
          SystemChannels.platform.invokeMethod('SystemNavigator.pop');
        },
        text: AppString.yes,
        textColor: AppColor.colorWhite,
      ),
      content: Column(
        children: [
          TextDesign(
            text: AppString.areYouSureToExit,
              color: AppColor.color262c44,
              fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

}
