import 'package:flutter/material.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/login/presentation/views/widgets/gradient_container.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Stack(
          children: [
            Image.asset(
              width: double.infinity,
              AppImages.illustration,
              fit: BoxFit.contain,
              height: MediaQuery.sizeOf(context).height * .6,
            ),
            const Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: GradientContainer(),
            ),
          ],
        ),
      ),
    );
  }
}
