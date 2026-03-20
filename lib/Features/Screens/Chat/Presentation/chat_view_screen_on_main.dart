import 'package:fadiplait/Core/Theme/app_theme.dart';
import 'package:fadiplait/Shared/Widgets/online_badge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatViewScreenOnMain extends StatelessWidget {
  const ChatViewScreenOnMain({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, left: 8, right: 8),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(24),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Stack(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/avatar.png'),
                    backgroundColor: Colors.blueGrey,
                  ),
                  const OnlineBadge(),
                ],
              ),
              title: Text(
                "IDRIS",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "do you have the program folder of the project that i ask for yesterday",
                style: TextStyle(color: Colors.grey),
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("12", style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 8),
                  Text("12:30", style: TextStyle(color: Colors.grey)),
                ],
              ),
              onTap: () {
                Get.to(
                  transition: Transition.cupertino,
                  () => ChatPageView(),
                  arguments: {"name": "IDRIS", 'time': "12:30"},
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ChatPageView extends StatelessWidget {
  const ChatPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? Color(0XFF141414) : AppTheme.lightBg,
        centerTitle: true,
        title: Text(
          'IDRIS',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: Icon(Icons.video_call)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 12,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ChatItem(),
                );
                // return ListTile(
                //   title: Row(
                //     children: [
                //       Text("IDRIS"),
                //       Spacer(),
                //       Text("${DateTime.now().hour}:${DateTime.now().minute}"),
                //     ],
                //   ),
                //   subtitle: Text(
                //     "do you have the program folder of the project that i ask for yesterday!",
                //   ),
                //   onTap: () {},
                //   onLongPress: () {},
                //   contentPadding: EdgeInsets.symmetric(
                //     horizontal: 8,
                //     vertical: 8,
                //   ),
                //   leading: CircleAvatar(
                //     radius: 20,
                //     // backgroundImage: AssetImage('assets/avatar.png'),
                //     backgroundColor: Colors.blueGrey,
                //   ),
                // );
              },
            ),
          ),
          // Divider(color: Colors.grey),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.83,
                  height: 60,
                  child: TextField(
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.send, color: Colors.blue),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      hintText: "Type your message",
                    ),
                    onSubmitted: (value) {},
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add_circle_outline_sharp),
                ),
              ],
            ),
          ),
          // SizedBox(height: 20),
        ],
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  const ChatItem({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      onLongPress: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // 🔑 TOP ALIGN
          children: [
            // Avatar
            const CircleAvatar(radius: 20, backgroundColor: Colors.blueGrey),

            const SizedBox(width: 12),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title row
                  Row(
                    children: [
                      const Text(
                        "IDRIS",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Text(
                        _formatTime(DateTime.now()),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Subtitle
                  const Text(
                    "do you have the program folder of the project that i ask for yesterday!",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatTime(DateTime time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }
}
