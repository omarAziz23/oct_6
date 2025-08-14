import 'package:flutter/material.dart';
import 'package:october_6/core/models/arguments_models/success_model.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/success_body.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({
    super.key,
    required this.successModel,
  });

  final SuccessModel successModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: successModel.appBarTitle),
      body: SuccessBody(message: successModel.message),
    );
  }
}
