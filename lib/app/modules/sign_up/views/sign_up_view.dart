import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../routes/app_pages.dart';
import '../../../utils/app_color.dart';
import '../../../utils/app_string.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/gap.dart';
import '../../../widgets/text_design.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({Key? key}) : super(key: key);

  Widget _ui() {
    return Stack(
      children: [
        _firstContainerForBackground(),
        _secondContainerForLoginDetail(),
      ],
    );
  }

  Widget _firstContainerForBackground() {
    return Container(
      width: double.infinity,
      height: 500.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.color0E101B.withOpacity(0.7),
            AppColor.color0E101B.withOpacity(0.6),
            AppColor.color262c44.withOpacity(0.9),
          ],
          begin: Alignment.topCenter,
          end: Alignment.center,
        ),
      ),
    );
  }

  Widget _secondContainerForLoginDetail() {
    return Container(
      margin: EdgeInsets.only(
        top: 150.h,
        left: 30.w,
        right: 30.w,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 30.w,
      ),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.colorWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: ListView(
        children: [
          VerticalGap(
            gap: 30.h,
          ),
          Center(
            child: TextDesign(
              text: AppString.signUp,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          VerticalGap(
            gap: 50.h,
          ),

          ///Name Text Field
          TextField(
            style: GoogleFonts.lato(
              color: AppColor.colorText,
            ),
            controller: controller.nameController,
            cursorColor: AppColor.color262c44,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              hintText: AppString.name,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
              ),
            ),
          ),
          VerticalGap(
            gap: 20.h,
          ),

          ///Email Text Field
          TextField(
            style: GoogleFonts.lato(
              color: AppColor.colorText,
            ),
            controller: controller.emailController,
            cursorColor: AppColor.color262c44,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              hintText: AppString.email,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
              ),
            ),
          ),
          VerticalGap(
            gap: 20.h,
          ),

          ///Password Text Field
          TextField(
            style: GoogleFonts.lato(
              color: AppColor.colorText,
            ),
            controller: controller.passwordController,
            cursorColor: AppColor.color262c44,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              hintText: AppString.password,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
                borderSide: const BorderSide(
                  color: AppColor.color262c44,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.r),
              ),
            ),
          ),
          VerticalGap(
            gap: 30.h,
          ),

          ///Sign In Button
          SizedBox(
            width: double.infinity,
            height: 55.h,
            child: CustomElevatedButton(
              onTab: () {},//controller.onTapSignIn(),
              borderRadius: 10,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              text: AppString.signUp,
              textColor: AppColor.colorWhite,
            ),
          ),

          VerticalGap(gap: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextDesign(
                text: AppString.alreadyRegistered,
              ),
              GestureDetector(
                onTap: () => Get.offAndToNamed(
                  Routes.LOGIN,
                ),
                child: TextDesign(
                  text: AppString.signIn,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        controller.onBackPressed();
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColor.colorLoginBackground,
        body: _ui(),
      ),
    );
  }

}
