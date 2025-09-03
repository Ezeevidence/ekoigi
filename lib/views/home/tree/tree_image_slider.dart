// import 'package:eko_igi/data_models/tree_model.dart';
// import 'package:flutter/material.dart';
//
// import '../../../view_model/tree_view_model/tree_view_model.dart';
//
// class TreeImageSlider extends StatelessWidget {
//   final TreeData tree;
//
//   const TreeImageSlider({Key? key, required this.viewModel}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final images = viewModel.imageUrls;
//
//     return Stack(
//       children: [
//         PageView.builder(
//           itemCount: images.length,
//           onPageChanged: viewModel.setPage,
//           itemBuilder: (context, index) {
//             return Image.asset(
//               images[index] ?? '',
//               fit: BoxFit.cover,
//               width: double.infinity,
//             );
//           },
//         ),
//         Positioned(
//           top: 16,
//           right: 16,
//           child: IconButton(
//             icon: const Icon(Icons.volume_up, size: 30),
//             onPressed: viewModel.playAudio,
//           ),
//         ),
//       ],
//     );
//   }
// }
