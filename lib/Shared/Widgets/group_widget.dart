import 'package:fadiplait/Core/Theme/app_theme.dart';
import 'package:fadiplait/Shared/Widgets/offline_group_widget.dart';
import 'package:flutter/material.dart';

class GroupWidget extends StatelessWidget {
  const GroupWidget({super.key, required this.group});
  final String group;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 🔴 SMALL CARD (collapsed / side cards)
        if (constraints.maxWidth < 150) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppTheme.primaryBlue,
            ),
            child: Center(
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  group,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          );
        }

        // 🟢 FULL CARD (center card)
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppTheme.primaryBlue,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Stack(
              children: [
                Row(
                  children: [
                    Text(
                      group,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const OfflineGroupWidget(),
                  ],
                ),

                // Avatars
                Stack(
                  children: const [
                    Positioned(
                      top: 90,
                      left: 30,
                      child: _Avatar(color: Colors.white),
                    ),
                    Positioned(
                      top: 90,
                      left: 60,
                      child: _Avatar(color: Colors.green),
                    ),
                    Positioned(
                      top: 90,
                      left: 90,
                      child: _Avatar(color: Colors.red),
                    ),
                    Positioned(
                      top: 90,
                      left: 120,
                      child: _Avatar(color: Colors.blue),
                    ),
                    Positioned(
                      top: 90,
                      left: 150,
                      child: _Avatar(color: Colors.amber),
                    ),
                    Positioned(
                      top: 90,
                      left: 180,
                      child: _Avatar(color: Colors.blueGrey),
                    ),
                    Positioned(
                      top: 90,
                      left: 210,
                      child: _Avatar(
                        color: Colors.lightGreenAccent,
                        child: Icon(
                          Icons.add_circle_outline,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                // Footer
                Positioned(
                  top: 190,
                  left: 80,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.lightBg.withOpacity(.2),
                      border: Border.all(color: AppTheme.lightBg),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.group, color: Colors.white),
                        SizedBox(width: 5),
                        Text(
                          "Team Members",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Avatar extends StatelessWidget {
  final Color color;
  final Widget? child;
  const _Avatar({required this.color, this.child});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(radius: 30, backgroundColor: color, child: child);
  }
}
