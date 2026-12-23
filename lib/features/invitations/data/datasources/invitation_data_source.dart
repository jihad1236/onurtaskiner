typedef Json = Map<String, Object?>;

abstract interface class InvitationDataSource {
  Future<Json> fetchInvitation(String eventId);

  Future<void> saveInvitation(Json invitation);

  Future<List<Json>> fetchGuests(String eventId);
}
