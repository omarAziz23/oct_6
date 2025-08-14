import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/academy_images/presentation/manager/academy_images_cubit/academy_images_cubit.dart';
import 'package:october_6/features/academy_images/presentation/views/widgets/academy_image_list_item.dart';

class AcademyImagesList extends StatefulWidget {
  const AcademyImagesList({super.key, required this.images});

  final List<String> images;

  @override
  State<AcademyImagesList> createState() => _AcademyImagesListState();
}

class _AcademyImagesListState extends State<AcademyImagesList> {
  late final ScrollController _scrollController;
  late final AcademyImagesCubit cubit;

  @override
  void initState() {
    cubit = context.read<AcademyImagesCubit>();
    _scrollController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToItem(int index) {
    final double itemWidth = 60.w + 3.w;
    final double targetOffset = index * itemWidth;

    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AcademyImagesCubit, AcademyImagesState>(
      listener: (context, state) {
        if (state is SelectedImageChanged) {
          _scrollToItem(state.index);
        }
      },
      builder: (context, state) {
        final int selectedIndex = cubit.selectedIndex;

        return SizedBox(
          height: 60.h,
          child: ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: widget.images.length,
            separatorBuilder: (context, index) => SizedBox(width: 3.w),
            itemBuilder: (context, index) {
              final bool isSelected = index == selectedIndex;
              return InkWell(
                onTap: () {
                  cubit.animateCarouselImage(index);
                },
                child: AcademyImageListItem(
                  isSelected: isSelected,
                  image: widget.images[index],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
