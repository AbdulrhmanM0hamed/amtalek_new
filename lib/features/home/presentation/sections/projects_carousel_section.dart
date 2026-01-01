import 'package:flutter/material.dart';
import '../../data/models/project_model.dart';
import '../widgets/section_header.dart';
import '../widgets/project_card_carousel.dart';

class ProjectsCarouselSection extends StatelessWidget {
  final List<ProjectModel> projects;

  const ProjectsCarouselSection({
    super.key,
    required this.projects,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (projects.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        SectionHeader(
          title: "مشاريع فاخرة",
          subtitle: 'أحدث المشاريع العقارية المميزة',
          onSeeAllTap: () {},
        ),
        
        // Projects Carousel
        SizedBox(
          height: 320,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.88),
            physics: const BouncingScrollPhysics(),
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return ProjectCardCarousel(project: projects[index]);
            },
          ),
        ),
      
      ],
    );
  }
}
