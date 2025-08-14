import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/request/data/models/request_category.dart';

class CreateRequestListItem extends StatelessWidget {
  const CreateRequestListItem({
    super.key,
    required this.category,
  });

  final StudentRequestCategory category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _onTap(context),
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 152.w,
        padding: EdgeInsets.symmetric(
          horizontal: 8.w,
          vertical: 12.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: DynamicColors.borderMediumGrey(context),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SvgPicture.network(
                category.icon,
              ),
            ),
            8.verticalSpace,
            Expanded(
              child: Center(
                child: Text(
                  category.name,
                  style: TextStyles.styleSubtitleMedium12(context),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTap(BuildContext context) {
    late final RequestType type;

    switch (category.id) {
      case 7:
        type = RequestType.transferRequest;
        break;
      case 18:
        type = RequestType.cardRequest;
        break;
      case 19:
        type = RequestType.switchPaymentSystemRequest;
        break;
      case 20:
        type = RequestType.complaintsRequest;
        break;
      default:
        type = RequestType.normalRequest;
    }

    context.pushNamed(
      Routes.request,
      arguments: RequestArgsModel(
        category: category,
        requestType: type,
      ),
    );
  }
}
