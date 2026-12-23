import '../../../../core/constants/app_assets.dart';
import 'chat_data_source.dart';

/// In-memory chats until the API exists. Changes last while the app runs.
class SampleChatDataSource implements ChatDataSource {
  static const _people = [
    ('floyd', 'Floyd Miles', AppAssets.person1, 'Lorem ipsum dolor sit'),
    (
      'samantha',
      'Samantha Green',
      AppAssets.person2,
      'Consectetur adipiscing elit',
    ),
    ('oliver', 'Oliver Smith', AppAssets.person3, 'Sed do eiusmod tempor'),
    ('isabella', 'Isabella Johnson', AppAssets.person4, 'Ut enim ad minim'),
    ('liam', 'Liam Brown', AppAssets.person5, 'Quis nostrud exercitation'),
    ('mia', 'Mia Wilson', AppAssets.person6, 'Duis aute irure dolor'),
    ('noah', 'Noah Garcia', AppAssets.person7, 'In reprehenderit in voluptate'),
    ('emma', 'Emma Martinez', AppAssets.person8, 'Excepteur sint occaecat'),
    ('ava', 'Ava Taylor', AppAssets.person9, 'Laboris nisi ut aliquip'),
  ];

  static const _groupId = 'birthday-group';

  final List<Json> _threads = [
    for (final (index, (id, name, image, preview)) in _people.indexed)
      {
        'id': id,
        'name': name,
        'image': image,
        'preview': preview,
        'lastActive': DateTime(2025, 3, 15, 7 + index, 56).toIso8601String(),
        'isOnline': id == 'samantha',
      },
    {
      'id': _groupId,
      'name': 'Birthday Group',
      'image': AppAssets.groupBirthday,
      'preview': 'Say hello',
      'lastActive': DateTime(2025, 3, 15, 6, 30).toIso8601String(),
      'isOnline': true,
      'isGroup': true,
    },
  ];

  final Map<String, List<Json>> _messages = {
    'samantha': [
      _sample(
        '1',
        false,
        text:
            "Hi, I'm Alex! Today, I'm here to assist you in finding the "
            'perfect venue! 🙋',
      ),
      {..._sample('2', true), 'type': 'photo'},
      _sample('3', false, text: 'Hello!'),
      {..._sample('4', false), 'type': 'voice', 'seconds': 5},
      _sample('5', true, text: "Hello! It's great to meet you!"),
    ],
  };

  final List<Json> _members = [
    for (var i = 0; i < 44; i++)
      {
        'id': 'member-$i',
        'name': _people[i % _people.length].$2,
        'image': _people[i % _people.length].$3,
      },
  ];

  static Json _sample(String id, bool isMine, {String? text}) => {
    'id': id,
    'type': 'text',
    'text': text,
    'isMine': isMine,
    'sentAt': DateTime(2025, 3, 15, 14, 40).toIso8601String(),
  };

  @override
  Future<List<Json>> fetchThreads() async => [..._threads];

  @override
  Future<Json> fetchConversation(String threadId) async => {
    'thread': _thread(threadId),
    'messages': [...?_messages[threadId]],
  };

  @override
  Future<Json> sendMessage(String threadId, String text) async {
    final thread = _thread(threadId);
    final messages = _messages.putIfAbsent(threadId, () => []);
    final now = DateTime.now().toIso8601String();
    final message = <String, Object?>{
      'id': 'sent-${messages.length}-$now',
      'type': 'text',
      'text': text,
      'isMine': true,
      'sentAt': now,
    };
    messages.add(message);
    thread
      ..['preview'] = text
      ..['lastActive'] = now;
    return message;
  }

  @override
  Future<List<Json>> fetchMembers(String threadId) async =>
      threadId == _groupId ? [..._members] : [];

  @override
  Future<void> removeMember(String threadId, String memberId) async =>
      _members.removeWhere((member) => member['id'] == memberId);

  Json _thread(String id) => _threads.firstWhere((t) => t['id'] == id);
}
