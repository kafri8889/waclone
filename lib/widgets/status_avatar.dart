import 'package:flutter/material.dart';
import 'package:waclone/data/updates.dart';
import 'package:waclone/utils/color.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.status, this.isMe = false});

  final StatusUpdate status;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 8),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isMe ? Colors.grey : AppColors.green,
                    width: 2.5,
                  ),
                ),
              ),
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  'https://api.dicebear.com/7.x/personas/png?seed=${status.seed}',
                ),
              ),
              if (isMe)
                Positioned(
                  bottom: 0,
                  right: 14,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: AppColors.green,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add,
                        color: Colors.white, size: 16),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            isMe ? "My Status" : status.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
