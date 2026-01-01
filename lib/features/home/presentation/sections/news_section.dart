import 'package:flutter/material.dart';
import '../../data/models/news_model.dart';
import '../widgets/section_header.dart';
import '../widgets/news_card_horizontal.dart';

class NewsSection extends StatelessWidget {
  final List<NewsModel> news;

  const NewsSection({
    super.key,
    required this.news,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (news.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        // Section Header
        SectionHeader(
          title: 'آخر الأخبار',
          subtitle: 'تابع أحدث أخبار العقارات',
          onSeeAllTap: () {},
        ),
        
        // News List
        SizedBox(
          height: 310,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: news.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 12),
                child: NewsCardHorizontal(news: news[index]),
              );
            },
          ),
        ),
        
       
      ],
    );
  }
}
