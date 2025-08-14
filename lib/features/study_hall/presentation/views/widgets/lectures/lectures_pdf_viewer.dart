import 'package:flutter/material.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class LecturePdfViewer extends StatelessWidget {
  const LecturePdfViewer({
    super.key,
    required this.pdfUrl,
  });

  final String? pdfUrl;

  @override
  Widget build(BuildContext context) {
    if (pdfUrl == null || pdfUrl!.isEmpty) {
      return Center(
        child: Text(
          'الملف غير متاح',
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      );
    }

    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: SfPdfViewer.network(
        'https://elearningapi.trscorg.com/AppMedia/$pdfUrl',
        enableDoubleTapZooming: false,
        enableTextSelection: false,
        canShowScrollHead: false,
        canShowScrollStatus: false,
        currentSearchTextHighlightColor: Colors.black12,
        otherSearchTextHighlightColor: Colors.black12,
        onDocumentLoadFailed: (details) {
          ToastHelper.showErrorToast(
            'حدث خطأ في تحميل الملف',
          );
        },
      ),
    );
  }
}
