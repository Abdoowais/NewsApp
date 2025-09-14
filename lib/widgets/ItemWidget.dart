import 'package:flutter/material.dart';
import 'package:news_app/widgets/constants.dart';

// ========== ويدجت Read More مخصصة ==========
class ForceReadMore extends StatefulWidget {
  final String text;
  const ForceReadMore({super.key, required this.text});

  @override
  State<ForceReadMore> createState() => _ForceReadMoreState();
}

class _ForceReadMoreState extends State<ForceReadMore> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: isExpanded ? null : 1, // 👈 مهما النص قصير بيتقص
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 16),
        ),
        InkWell(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? "Show less" : "Show more",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
        ),
      ],
    );
  }
}

// ========== ويدجت الاخبار ==========
class ItemWidget extends StatelessWidget {
  const ItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.network(
              testImage,
              fit: BoxFit.fill,
              height: 150,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 8),
          const ForceReadMore(
            text: "Lorem ipsum", // 👈 حتى لو كلمتين هيعمل Show more
          ),
        ],
      ),
    );
  }
}
