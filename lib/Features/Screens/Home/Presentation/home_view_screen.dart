import 'package:fadiplait/Shared/Dialog/notice_dialog_widget.dart';
import 'package:fadiplait/Shared/Widgets/group_widget.dart';
import 'package:flutter/material.dart';

class HomeViewScreen extends StatelessWidget {
  const HomeViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: NoticeDialogWidget(),
        ),
        SizedBox(
          height: 300,
          child: CarouselView.weighted(
            flexWeights: [5, 1],
            children: [
              GroupWidget(group: "Group A"),
              GroupWidget(group: "Group B"),
              GroupWidget(group: "Group C"),
            ],
          ),
        ),
      ],
    );
  }
}
