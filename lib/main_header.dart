import 'package:flutter/material.dart';

class MainHeader extends StatelessWidget {
  final bool mobile;
  final VoidCallback onOpenDrawer;

  const MainHeader({
    super.key,
    required this.mobile,
    required this.onOpenDrawer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 60,
        vertical: 24,
      ),
      child: Row(
        children: [
          const Text(
            'Designer Platform',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          if (!mobile) ...[
            TextButton(onPressed: () {}, child: const Text('Autori')),
            TextButton(onPressed: () {}, child: const Text('Kategorije')),
            TextButton(onPressed: () {}, child: const Text('Kako funkcionira')),
          ],
          IconButton(
            onPressed: onOpenDrawer,
            icon: const Icon(Icons.menu_rounded),
          ),
        ],
      ),
    );
  }
}