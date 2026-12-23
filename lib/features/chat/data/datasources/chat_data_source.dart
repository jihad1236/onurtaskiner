typedef Json = Map<String, Object?>;

abstract interface class ChatDataSource {
  Future<List<Json>> fetchThreads();

  /// `{"thread": {...}, "messages": [...]}`
  Future<Json> fetchConversation(String threadId);

  Future<Json> sendMessage(String threadId, String text);

  Future<List<Json>> fetchMembers(String threadId);

  Future<void> removeMember(String threadId, String memberId);
}
