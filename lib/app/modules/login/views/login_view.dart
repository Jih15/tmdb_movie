import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:tmdb_movie/app/routes/app_pages.dart';
import 'package:tmdb_movie/app/widget/custom_button.dart';
import 'package:tmdb_movie/app/widget/custom_textfield.dart';
import 'package:tmdb_movie/app/widget/custom_toast.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Obx(() {
            if (!controller.showToast.value) {
              return const SizedBox.shrink();
            }

            return Positioned(
              top: 56,
              left: 120,
              right: 120,
              child: SizedBox(
                // width: 100,
                height: 32,
                child: CustomToast(
                  backgroundColor: const Color.fromRGBO(254, 242, 242, 1),
                  borderColor: const Color.fromRGBO(220, 38, 38, 0.1),
                  text: 'Isi form yang dibutuhkan',
                  textColor: const Color.fromRGBO(185, 28, 28, 1),
                  prefixIcon: Icons.cancel,
                ),
              ),
            );
          }),
          Image.asset('assets/images/header_container.png'),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight:
                      MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.top -
                      MediaQuery.of(context).padding.bottom -
                      56,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Gap(144),
                    // Title
                    SizedBox(
                      width: 144,
                      child: Image.asset('assets/images/logo.png'),
                    ),
                    const Text(
                      'TMDB',
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Gap(16),
                    const Text(
                      'Siap-siaplah untuk terjun ke dalam kisah-kisah terhebat di TV dan Film',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    // SizedBox(
                    //   width: 200,
                    //   height: 32,
                    //   child: CustomToast(
                    //     backgroundColor: Color.fromRGBO(254, 242, 242, 1),
                    //     borderColor: Color.fromRGBO(220, 38, 38, 0.1),
                    //     text: 'Isi form yang dibutuhkan',
                    //     textColor: Color.fromRGBO(185, 28, 28, 1),
                    //     prefixIcon: Icons.cancel,
                    //   ),
                    // ),
                    const Gap(36),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: CustomTextfield(
                        labelText: 'Alamat Email',
                        controller: controller.test,
                        hintText: '',
                      ),
                    ),
                    const Gap(12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: CustomTextfield(
                        labelText: 'Password',
                        controller: controller.test,
                        hintText: '',
                      ),
                    ),
                    const Gap(36),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: CustomButton(
                        label: 'Login',
                        borderColor: Colors.transparent,
                        textColor: Colors.white,
                        onPressed: () {
                          controller.login();
                        },
                      ),
                    ),
                    const Gap(36),
                    Row(
                      children: [
                        const Expanded(child: Divider(thickness: 0.5)),
                        const Gap(12),
                        Text(
                          'atau',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color.fromRGBO(113, 116, 125, 1),
                          ),
                        ),
                        const Gap(12),
                        const Expanded(child: Divider(thickness: 0.5)),
                      ],
                    ),
                    const Gap(36),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: CustomButton(
                        label: 'Masuk Sebagai Tamu',
                        backgroundColor: Colors.white,
                        borderColor: Color.fromRGBO(113, 116, 125, 1),
                        textColor: Color.fromRGBO(63, 85, 198, 1),
                        onPressed: () {
                          Get.offNamed(Routes.HOME);
                        },
                      ),
                    ),
                    const Gap(54),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                        children: [
                          const TextSpan(
                            text:
                                'Dengan membuat akun atau masuk, Anda setuju dengan ',
                          ),
                          TextSpan(
                            text: 'Ketentuan Layanan',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 13,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                print('Terms');
                              },
                          ),
                          const TextSpan(text: ' dan '),
                          TextSpan(
                            text: 'Kebijakan Privasi',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 13,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                print('Privacy');
                              },
                          ),
                          const TextSpan(text: ' kami'),
                        ],
                      ),
                    ),
                    const Gap(24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
