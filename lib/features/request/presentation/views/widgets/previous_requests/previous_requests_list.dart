import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/views/widgets/previous_requests/previous_requests_list_item.dart';

class PreviousRequestsList extends StatefulWidget {
  const PreviousRequestsList({
    super.key,
    required this.studentRequests,
    required this.loadMore,
    required this.isLoadingMore,
    required this.hasMore,
  });

  final List<StudentRequestModel> studentRequests;
  final VoidCallback loadMore;
  final bool isLoadingMore;
  final bool hasMore;

  @override
  State<PreviousRequestsList> createState() => _PreviousRequestsListState();
}

class _PreviousRequestsListState extends State<PreviousRequestsList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients || widget.isLoadingMore || !widget.hasMore) {
      return;
    }
    const thresholdPixels = 200;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (maxScroll - currentScroll <= thresholdPixels) {
      widget.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: _scrollController,
      padding: EdgeInsets.all(16.r),
      itemBuilder: (context, index) {
        if (index < widget.studentRequests.length) {
          final request = widget.studentRequests[index];
          return PreviousRequestListItem(
            key: ValueKey(request.id),
            studentRequest: request,
          );
        } else {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: const CircularProgressIndicator(
                color: AppColors.greenBrand,
              ),
            ),
          );
        }
      },
      separatorBuilder: (_, __) => 16.verticalSpace,
      itemCount: widget.isLoadingMore ? widget.studentRequests.length + 1 : widget.studentRequests.length,
    );
  }
}
