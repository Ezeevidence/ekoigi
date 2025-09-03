import 'package:flutter/material.dart';

import '../../../view_model/tree_view_model/tree_view_model.dart';

// class TreeInfoSection extends StatelessWidget {
//   final TreeViewModel viewModel;
//
//   const TreeInfoSection({Key? key, required this.viewModel}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final tree = viewModel.tree;
//
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: ListView(
//         children: [
//           _InfoRow(title: "English Name", value: tree.englishTreeName),
//           _InfoRow(title: "Yoruba Name", value: tree.yorubaTreeName),
//           const SizedBox(height: 8),
//           _InfoRow(title: "English Fruit Name", value: tree.englishFruitName),
//           _InfoRow(title: "Yoruba Fruit Name", value: tree.yorubaFruitName),
//           const Divider(height: 30),
//           _InfoRow(title: "Habitat", value: tree.habitat),
//           const SizedBox(height: 8),
//           _InfoRow(title: "Usage", value: tree.usage),
//         ],
//       ),
//     );
//   }
// }
//
// class _InfoRow extends StatelessWidget {
//   final String title;
//   final String value;
//
//   const _InfoRow({Key? key, required this.title, required this.value}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: RichText(
//         text: TextSpan(
//           text: "$title: ",
//           style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//           children: [
//             TextSpan(
//               text: value,
//               style: const TextStyle(fontWeight: FontWeight.normal),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
