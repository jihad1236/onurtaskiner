import 'invitation_data_source.dart';

/// Keeps invitations in memory until the invitation API exists.
class SampleInvitationDataSource implements InvitationDataSource {
  final _saved = <String, Json>{};

  @override
  Future<Json> fetchInvitation(String eventId) async =>
      _saved[eventId] ??
      {
        'eventId': eventId,
        'subject': 'Jhon & Jeni Wedding',
        'message':
            'We are getting married on September 15, 2027!!\n'
            'Please reserve this day for us so we can celebrate with you.\n'
            'We are looking forward to seeing you!\n'
            'More details will follow with the invitation.\n'
            'Jhon & Jeni',
      };

  @override
  Future<void> saveInvitation(Json invitation) async {
    _saved[invitation['eventId']! as String] = invitation;
  }

  @override
  Future<List<Json>> fetchGuests(String eventId) async => [
    for (final (index, status) in [
      'accepted',
      'accepted',
      'denied',
      'accepted',
      'accepted',
      'pending',
      'accepted',
      'pending',
    ].indexed)
      {
        'id': 'guest-$index',
        'name': 'Alex Cary',
        'address': 'Amtoli, Dhaka',
        'status': status,
      },
  ];
}
