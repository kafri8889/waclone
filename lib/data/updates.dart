class StatusUpdate {
  final String name;
  final int seed;
  final int timeInMillis;

  StatusUpdate({
    required this.name,
    required this.seed,
    required this.timeInMillis,
  });
}

class Channel {
  final String name;
  final int seed;
  final bool verified;
  final String? lastMessage;
  final String? time;
  final int unreadCount;

  Channel({
    required this.name,
    required this.seed,
    this.verified = false,
    this.lastMessage,
    this.time,
    this.unreadCount = 0,
  });
}

final StatusUpdate myStatus = StatusUpdate(
  name: "My Status",
  seed: 9999,
  timeInMillis: DateTime.now().millisecondsSinceEpoch,
);

final List<StatusUpdate> recentUpdates = [
  StatusUpdate(name: "Andi", seed: 101, timeInMillis: 1775123456000),
  StatusUpdate(name: "Budi", seed: 202, timeInMillis: 1775234567000),
  StatusUpdate(name: "Rina", seed: 303, timeInMillis: 1775298765000),
  StatusUpdate(name: "Kevin", seed: 404, timeInMillis: 1775281234000),
  StatusUpdate(name: "Lina", seed: 505, timeInMillis: 1775338888000),
];

final List<Channel> channels = [
  Channel(
    name: "Flutter Dev",
    seed: 111,
    verified: true,
    lastMessage: "New Flutter 4.0 release notes are out!",
    time: "10:30",
    unreadCount: 5,
  ),
  Channel(
    name: "Tech News",
    seed: 222,
    verified: true,
    lastMessage: "AI is reshaping the mobile landscape...",
    time: "09:15",
    unreadCount: 2,
  ),
  Channel(
    name: "Coding Tips",
    seed: 333,
    verified: false,
    lastMessage: "Top 10 Dart tips you probably don't know",
    time: "Yesterday",
    unreadCount: 0,
  ),
  Channel(
    name: "Startup Insider",
    seed: 444,
    verified: false,
    lastMessage: "Series A funding closed at \$10M",
    time: "Yesterday",
    unreadCount: 0,
  ),
];
