import 'package:aifer_machinetask/app/view/dashboard/dashboard_view.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImageCardWidget extends StatelessWidget {
  final int id;
  final int dimension;
  final int ratio;
  final String authorName;
  final VoidCallback onTap;
  final String imageUrl;

  const ImageCardWidget({
    super.key,
    required this.id,
    required this.dimension,
    required this.ratio,
    required this.authorName,
    required this.onTap,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        border: Border.all(color: borderClr),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Container(
              height: 180,
              width: 130,
              decoration: BoxDecoration(
                border: Border.all(color: borderClr),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;

                    return const Center(
                      child: CupertinoActivityIndicator(color: blueclr),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(child: Icon(Icons.image_not_supported));
                  },
                ),
              ),
            ),

            const SizedBox(width: 10),

            Column(
              spacing: 3.5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2),
                commonRichText(text1: "Image ID: ", text2: id.toString()),

                commonRichText(
                  text1: "Original Dimension: ",
                  text2: dimension.toString(),
                ),

                commonRichText(
                  text1: "Aspect Ratio: ",
                  text2: ratio.toString(),
                ),

                commonRichText(text1: "Author: ", text2: authorName),

                const SizedBox(height: 17),

                InkWell(
                  onTap: onTap,
                  child: Container(
                    height: 30,
                    width: 180,
                    decoration: BoxDecoration(
                      color: blueclr,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 10),
                        Icon(Icons.file_download_outlined, color: whiteClr),
                        SizedBox(width: 5),
                        Text(
                          "Download full Resource",
                          style: TextStyle(fontSize: 12, color: whiteClr),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
