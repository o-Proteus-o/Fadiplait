import 'package:fadiplait/Core/Theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoticeDialogWidget extends StatelessWidget {
  const NoticeDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            color: Color(0xffFFF3E1),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: AppTheme.accentRed.withOpacity(.2),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppTheme.accentRed, width: 1),
        ),
        child: Column(
          children: [
            Text(
              'There\'s A Notice Here!',
              style: TextStyle(
                color: AppTheme.accentRed,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "You have a new notification! about a new holiday in our company, start from the 21 dec and ends in the 3 jen of the new year",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
