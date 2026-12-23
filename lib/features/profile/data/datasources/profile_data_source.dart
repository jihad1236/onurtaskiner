typedef Json = Map<String, Object?>;

abstract interface class ProfileDataSource {
  Future<Json> fetchProfile();

  Future<void> updateProfile(Json profile);

  Future<Json> fetchPaymentSummary();
}
