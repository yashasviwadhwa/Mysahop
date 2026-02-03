import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/app_color.dart';
import '../../../utils/app_string.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/text_design.dart';

class SignUpController extends GetxController {

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void onInit() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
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
