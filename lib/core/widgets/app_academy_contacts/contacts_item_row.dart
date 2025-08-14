import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/models/app_models/academy_contacts.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/widgets/app_academy_contacts/social_item.dart';

class ContactsItemsRow extends StatelessWidget {
  const ContactsItemsRow({
    super.key,
    required this.contact,
  });

  final AcademyContact contact;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6.w,
      children: [
        SocialItem(
          svg: AppSvgs.tiktok,
          onTap: () async {
            await launchAppUrl(contact.tiktok);
          },
        ),
        SocialItem(
          svg: AppSvgs.linkedin,
          onTap: () async {
            await launchAppUrl(contact.linkedin);
          },
        ),
        SocialItem(
          svg: AppSvgs.instagram,
          onTap: () async {
            await launchAppUrl(contact.instagram);
          },
        ),
        SocialItem(
          svg: AppSvgs.twitter,
          onTap: () async {
            await launchAppUrl(contact.twitter);
          },
        ),
        SocialItem(
          svg: AppSvgs.facebook,
          onTap: () async {
            await launchAppUrl(contact.facebook);
          },
        ),
        SocialItem(
          svg: AppSvgs.youtube,
          onTap: () async {
            await launchAppUrl(contact.youtube);
          },
        ),
      ],
    );
  }
}
