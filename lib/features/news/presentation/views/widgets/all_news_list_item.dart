import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gyms/core/utils/gaps.dart';
import 'package:gyms/core/widgets/custom_image.dart';
import 'package:gyms/features/news/domain/entities/news.dart';

class AllNewsListItem extends StatelessWidget {
  const AllNewsListItem({
    super.key,
    required this.newsList,
    required this.itemIndex,
  });
  final NewsEntity newsList;
  final int itemIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 2)),
      child: Column(
        children: [
          CachedNetworkImage(
            imageUrl: newsList.mainImage ?? "",
            height: 200,
            fit: BoxFit.fill,
            placeholder: (context, url) => const BlankImageWidget(),
            errorWidget: (context, url, error) => const BlankImageWidget(),
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: imageProvider, fit: BoxFit.fill),
              ),
            ),
          ),
          Gaps.vGap10,
          Text(
            newsList.newsTitleAr ?? "",
            //  overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          Gaps.vGap20,
        ],
      ),
    );
  }
}
