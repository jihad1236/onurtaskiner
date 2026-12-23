class ChatThread {
  const ChatThread({
    required this.id,
    required this.name,
    required this.preview,
    required this.lastActive,
    this.image,
    this.isOnline = false,
    this.isGroup = false,
  });

  final String id;
  final String name;
  final String preview;
  final DateTime lastActive;
  final String? image;
  final bool isOnline;
  final bool isGroup;
}
