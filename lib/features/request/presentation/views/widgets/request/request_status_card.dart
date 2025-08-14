import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/download_document.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_container_tile.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_status_badge.dart';

class RequestStatusCard extends StatelessWidget {
  const RequestStatusCard({
    super.key,
    required this.studentRequestModel,
  });

  final StudentRequestModel studentRequestModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (studentRequestModel.fileId.isNotEmpty)
          DownloadDocument(
            fileId: studentRequestModel.fileId,
          ),
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: DynamicColors.background(context),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            spacing: 16.r,
            children: [
              RequestContainerTile(
                title: 'حالة الطلب :',
                leading: RequestStatusBadge(
                  status: _badgeStatus(studentRequestModel.status),
                ),
              ),
              if (studentRequestModel.statusReason.isNotEmpty)
                RequestContainerTile(
                  title: 'سبب الرفض :',
                  value: studentRequestModel.statusReason,
                ),
              RequestContainerTile(
                title: 'تاريخ التقديم :',
                value: studentRequestModel.profferDate,
              ),
              RequestContainerTile(
                title: 'تاريخ الطلب :',
                value: studentRequestModel.date,
              ),
              RequestContainerTile(
                title: 'مستلم الطلب :',
                value: studentRequestModel.recipient,
              ),
              RequestContainerTile(
                title: 'تحرير فى :',
                value: studentRequestModel.editedAt,
              ),
            ],
          ),
        ),
      ],
    );
  }

  RequestStatus _badgeStatus(String status) {
    switch (status) {
      case 'تمت الموافقة':
        return RequestStatus.approved;
      case 'قيد الإنتظار':
        return RequestStatus.pending;
      default:
        return RequestStatus.refused;
    }
  }
}
