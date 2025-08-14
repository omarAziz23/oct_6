import 'package:flutter/material.dart';
import 'package:october_6/core/resources/styles.dart';

class RequestContainerTile extends StatelessWidget {
  const RequestContainerTile({
    super.key,
    required this.title,
    this.value,
    this.leading,
  });

  final String title;
  final String? value;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyles.styleParagraphBold16(context),
        ),
        if (leading != null) const Spacer(),
        leading ??
            Expanded(
              child: Text(
                value ?? '',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.end,
              ),
            ),
      ],
    );
  }
}
