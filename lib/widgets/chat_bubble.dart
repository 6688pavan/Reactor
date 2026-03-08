import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final Map<String, dynamic> msg;
  const ChatBubble({Key? key, required this.msg}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMe    = msg['type'] == 'me';
    final isAI    = msg['type'] == 'ai';
    final isSOS   = msg['isSOS'] == true || msg['isSOS'] == '1';
    final isPinned = msg['isPinned'] == true;

    // ── SOS alert bubble ─────────────────────────────────────────────────────
    if (isSOS) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF1744), Color(0xFFD50000)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withValues(alpha: 0.35),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.sos, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              Text(
                msg['sender'] ?? 'Citizen',
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13),
              ),
              const Spacer(),
              Text(
                _formatTime(msg['time'] as String?),
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ]),
            const SizedBox(height: 6),
            Text(
              msg['content'] ?? '',
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ],
        ),
      );
    }

    // ── Own "me" bubble (right-aligned) ──────────────────────────────────────
    if (isMe) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
          constraints:
              BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
          decoration: BoxDecoration(
            color: const Color(0xFF1565C0),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                msg['content'] ?? '',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              const SizedBox(height: 3),
              Text(
                _formatTime(msg['time'] as String?),
                style:
                    const TextStyle(color: Colors.white60, fontSize: 10),
              ),
            ],
          ),
        ),
      );
    }

    // ── Standard / AI bubble (left-aligned) ─────────────────────────────────
    final avatarColor = isAI ? Colors.purple.shade100 : Colors.grey.shade200;
    final bubbleBg    = isAI ? Colors.purple.shade50  : Colors.white;
    final nameColor   = isAI ? Colors.purple.shade900 : Colors.black87;

    return Container(
      margin: EdgeInsets.symmetric(vertical: isPinned ? 6 : 2, horizontal: 2),
      decoration: isPinned
          ? BoxDecoration(
              color: Colors.yellow.shade50,
              borderRadius: BorderRadius.circular(10))
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPinned)
            Row(children: [
              const Icon(Icons.push_pin, size: 13, color: Colors.orange),
              const SizedBox(width: 4),
              const Text('Pinned Message',
                  style:
                      TextStyle(fontSize: 12, color: Colors.orange)),
            ]),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Container(
                margin: const EdgeInsets.only(right: 8, top: 2),
                width: 35, height: 35,
                decoration: BoxDecoration(
                    color: avatarColor,
                    borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: isAI
                    ? Icon(Icons.smart_toy, color: Colors.purple, size: 20)
                    : Text(
                        (msg['avatar'] as String? ?? '?'),
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey.shade700),
                      ),
              ),
              // Bubble body
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      color: bubbleBg,
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(
                          msg['sender'] as String? ?? '',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: nameColor),
                        ),
                        if (isAI) ...[
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                                color: Colors.purple.shade100,
                                borderRadius: BorderRadius.circular(9)),
                            child: const Text('AI',
                                style: TextStyle(
                                    fontSize: 10, color: Colors.purple)),
                          ),
                        ],
                        const Spacer(),
                        Text(
                          _formatTime(msg['time'] as String?),
                          style: const TextStyle(
                              fontSize: 11, color: Colors.black54),
                        ),
                      ]),
                      const SizedBox(height: 2),
                      Text(
                        msg['content'] as String? ?? '',
                        style: TextStyle(fontSize: 13, color: nameColor),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(String? raw) {
    if (raw == null || raw.isEmpty) return 'Now';
    try {
      // ISO format: 2026-03-01T12:34:56
      if (raw.contains('T') && raw.length >= 16) return raw.substring(11, 16);
      // Already HH:mm
      if (raw.length == 5) return raw;
    } catch (_) {}
    return raw.length > 5 ? raw.substring(0, 5) : raw;
  }
}
