import 'package:flutter/material.dart';
import 'auth_state.dart';

class MainHeader extends StatelessWidget {
  final bool mobile;
  final VoidCallback onOpenDrawer;
  final VoidCallback onHowItWorksPressed;

  const MainHeader({
    super.key,
    required this.mobile,
    required this.onOpenDrawer,
    required this.onHowItWorksPressed,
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
          const Expanded(child: Text(
            'Platforma autora',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),

          ),
          if (!mobile && MediaQuery.of(context).size.width >= 1000) ...[
            TextButton(onPressed: () {}, child: const Text('Autori')),
            TextButton(onPressed: () {}, child: const Text('Kategorije')),
            TextButton(
              onPressed: onHowItWorksPressed,
              child: const Text('Kako funkcionira'),
            ),
          ],
          if (AuthState.isLoggedIn) ...[
            const SizedBox(width: 12),
            CircleAvatar(
              backgroundColor: const Color(0xFF7C3AED),
              child: Text(
                AuthState.username!.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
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