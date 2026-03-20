import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class GoogleSignWidget extends StatelessWidget {
  const GoogleSignWidget({super.key, required this.onGoogleTap});

  final void Function()? onGoogleTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onGoogleTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: const Color(0xFFFEFEFE),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CachedNetworkImage(
              imageUrl:
                  "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png",
              width: 24,
              height: 24,
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.error, color: Colors.red),
            ),
            const SizedBox(width: 12),
            const Text(
              "Google",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
