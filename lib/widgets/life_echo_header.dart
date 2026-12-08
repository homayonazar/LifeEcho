import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';

/// Shared top bar displaying the LifeEcho logo, Echo Score pill, and profile icon.
class LifeEchoHeader extends StatelessWidget {
  const LifeEchoHeader({
    super.key,
    required this.echoScore,
    required this.goalRoutineName,
  });

  final int echoScore;
  final String goalRoutineName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: LifeEchoColors.softMint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.eco,
                color: LifeEchoColors.primaryGreen,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'LifeEcho',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: LifeEchoColors.textDark,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: LifeEchoColors.softMint,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: LifeEchoColors.softMintBorder),
              ),
              child: Text(
                'Echo $echoScore/100',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.primaryGreen,
                ),
              ),
            ),
            const SizedBox(width: 8),
            CupertinoContextMenu(
              actions: [
                CupertinoContextMenuAction(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('User: Amir'),
                ),
                CupertinoContextMenuAction(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Goal Routine: $goalRoutineName'),
                ),
              ],
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: LifeEchoColors.softMint,
                  shape: BoxShape.circle,
                  border: Border.all(color: LifeEchoColors.softMintBorder),
                ),
                child: const Icon(
                  CupertinoIcons.person,
                  size: 18,
                  color: LifeEchoColors.primaryGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
