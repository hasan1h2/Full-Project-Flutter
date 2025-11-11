import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';
import '../../../../data/utils/static_colors/static_colors.dart';
import '../../../../data/utils/static_string/static_string.dart';
import '../../../../data/utils/static_style/staticstyle.dart';
import '../../../../routes/app_pages.dart';
import '../../../global_widget/CoustomButton/coustombtn.dart';
import '../../../global_widget/errotext/errotext.dart';
import '../../../global_widget/snackbar/snackbar.dart';
class OtpPageView extends StatefulWidget {
  const OtpPageView({Key? key}) : super(key: key);
  @override
  State<OtpPageView> createState() => _PinputExampleState();
}
class _PinputExampleState extends State<OtpPageView> {
  late final SmsRetrieverImpl smsRetriever;
  late final TextEditingController pinController;
  late final FocusNode focusNode;
  late final GlobalKey<FormState> formKey;
  var otpError="";
  late bool isvalid;

  @override
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    pinController = TextEditingController();
    focusNode = FocusNode();
    smsRetriever = SmsRetrieverImpl(SmartAuth());
  }

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
    const fillColor = Color.fromRGBO(243, 246, 249, 0);
    const borderColor = Color.fromRGBO(23, 171, 144, 0.4);

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 22, color: Colors.black87),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
    );

    return Scaffold(
      body: Center(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(StaticString.verifyPageTitle2, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500,color:Color(StaticColors.primaryTextColor) )),
                const SizedBox(height: 5),
                Text(StaticString.verifyPageSubTitle2, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Color(StaticColors.secondaryTextColor))),
                const SizedBox(height: 20),
                Pinput(
                  length: 6,
                  smsRetriever: smsRetriever,
                  controller: pinController,
                  focusNode: focusNode,
                  defaultPinTheme: defaultPinTheme,
                  validator: (value) {
                    value == '2222' ? null : 'Incorrect PIN';
                    if (value == null || value.isEmpty) {
                      setState(() {
                        otpError = "Otp cannot be empty";
                        isvalid=false;

                      });
                      return "";
                    }else {
                      isvalid = true;
                    }
                    return value;
                  },
                  onCompleted: (pin) => debugPrint('Completed: $pin'),
                  onChanged: (value) => debugPrint('Changed: $value'),
                  errorText: otpError,
                ),



                const SizedBox(height: 50),
                CoustomBtn(btnTitle:StaticString.confirmTitle , onTap:() {
                  formKey.currentState!.validate();
                  isvalid?Get.toNamed(Routes.SECOND_VERIFY_PAGE):null;
                  print(isvalid);

                }, arro: false,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SmsRetrieverImpl implements SmsRetriever {
  const SmsRetrieverImpl(this.smartAuth);
  final SmartAuth smartAuth;

  @override
  Future<void> dispose() async => await smartAuth.removeSmsListener();

  @override
  Future<String?> getSmsCode() async {
    final signature = await smartAuth.getAppSignature();
    debugPrint('App Signature: $signature');
    final result = await smartAuth.getSmsCode(useUserConsentApi: true);
    if (result.succeed && result.codeFound) return result.code;
    return null;
  }

  @override
  bool get listenForMultipleSms => false;
}

// OtpPageView