import 'package:flutter/material.dart';

class SettingsListTile extends StatelessWidget {
  final VoidCallback  onTap;
  final Widget? trailing;
  final String title, subtitle;
  const SettingsListTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 0, top: 12, bottom: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w500),),
                SizedBox(height: 4,),
                subtitle.isNotEmpty?Text(subtitle, style: Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w400, fontSize: 12,),softWrap: true,): SizedBox()
              ],
            ),
            trailing ?? const Icon(Icons.arrow_forward_ios, size: 16,),
          ],
        ),
      ),
    );
  }
}
