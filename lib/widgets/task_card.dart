import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/product_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/models/product.dart';

final ProductController controller = Get.find<ProductController>();

class Listthing extends StatelessWidget {
  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final List<Widget>? trailing;
  final VoidCallback? onTap;
  final TripiTropi? item;

  const Listthing({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: leading,
        title: title,
        subtitle: subtitle,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                item?.isDone == true ? Icons.bookmark : Icons.bookmark_border,
                color: item?.isDone == true ? Colors.blue : Colors.grey,
              ),
              onPressed: () {
                if (item != null) {
                  // toggle the done state (flip current value)
                  controller.toggleDone(item!, !(item!.isDone));
                }
              },
            ),
            if (trailing != null) ...trailing!,
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
