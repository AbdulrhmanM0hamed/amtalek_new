import 'package:flutter/material.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_image_view.dart';
import '../../../agents/data/models/agents.dart';

class AgentHeroHeader extends StatelessWidget {
  final Agent agent;

  const AgentHeroHeader({
    super.key,
    required this.agent,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Cover Image
        CustomImageView(
          imagePath: agent.logo,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        
        // Gradient Overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.3),
                Colors.black.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        
        // Content
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Agent Photo
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: CustomImageView(
                      imagePath: agent.logo,
                      fit: BoxFit.cover,
                      width: 80,
                      height: 80,
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Name & Verified
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        agent.companyName,
                        style: getBoldStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  //   if (agent.isVerified)
                  //     Container(
                  //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  //       decoration: BoxDecoration(
                  //         gradient: const LinearGradient(
                  //           colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                  //         ),
                  //         borderRadius: BorderRadius.circular(20),
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           const Icon(Icons.verified, color: Colors.white, size: 16),
                  //           const SizedBox(width: 4),
                  //           Text(
                  //             'موثق',
                  //             style: getBoldStyle(
                  //               fontFamily: FontConstant.cairo,
                  //               fontSize: FontSize.size12,
                  //               color: Colors.white,
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                 ],
                ),
                
                const SizedBox(height: 8),
                
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Text(
                     " agent.location",
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "agent.rating.toString()",
                        style: getBoldStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      // Text(
                      //   '(${agent.reviewsCount} تقييم)',
                      //   style: getRegularStyle(
                      //     fontFamily: FontConstant.cairo,
                      //     fontSize: FontSize.size12,
                      //     color: Colors.white70,
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
