/// Paths of every screen. Navigate with `context.go(AppRoutes.x)`.
abstract final class AppRoutes {
  static const splash = '/';

  static const login = '/login';
  static const signUp = '/login/sign-up';
  static const signUpOtp = '/login/sign-up/otp';
  static const forgotPassword = '/login/forgot';
  static const resetOtp = '/login/forgot/otp';
  static const newPassword = '/login/forgot/new-password';

  static const getStarted = '/get-started';
  static const roleSelection = '/get-started/role';
  static const profileSetup = '/get-started/role/profile';

  static const home = '/home';
  static const search = '/home/search';
  static const filter = '/home/filter';
  static const venues = '/home/venues';
  static const compare = '/home/compare';
  static const notifications = '/home/notifications';

  static const venuePattern = '/home/venue/:id';
  static String venue(String id) => '/home/venue/$id';
  static String bookVenue(String id) => '${venue(id)}/book';

  static String booking(String id) => '/home/bookings/$id';
  static String reviewBooking(String id) => '${booking(id)}/review';
  static String payBooking(String id) => '${booking(id)}/pay';
  static String bookingDone(String id) => '${booking(id)}/done';
  static String invitation(String id) => '${booking(id)}/invitation';
  static String editInvitation(String id) => '${invitation(id)}/edit';
  static String guests(String id) => '${booking(id)}/guests';

  static const services = '/home/services';
  static String providers(String categoryId) => '$services/$categoryId';
  static String provider(String id) => '/home/provider/$id';
  static String hireProvider(String id) => '${provider(id)}/hire';
  static String providerBooking(String id) => '/home/provider-booking/$id';
  static const providerPayment = '/home/provider-payment';

  static const newChecklist = '/home/checklist/new';

  static String chat(String threadId) => '/home/chat/$threadId';
  static String chatMembers(String threadId) => '${chat(threadId)}/members';

  static const editProfile = '/home/profile/edit';
  static const paymentHistory = '/home/profile/payments';
  static const colour = '/home/profile/colour';

  // Venue owner
  static const ownerSetup = '/home/owner/setup';
  static const ownerProfile = '/home/owner/profile';
  static const ownerAddCard = '/home/owner/payment-details';
  static const ownerNewVenue = '/home/owner/venues/new';
  static String ownerVenue(String id) => '/home/owner/venues/$id';
  static String ownerEditVenue(String id) => '${ownerVenue(id)}/edit';
  static String ownerBooking(String id) => '/home/owner/bookings/$id';
  static String team(String venueId) => '/home/owner/team/$venueId';
  static String newShift(String venueId) => '${team(venueId)}/shifts/new';
  static String shift(String venueId, String id) =>
      '${team(venueId)}/shifts/$id';
  static String newMember(String venueId) => '${team(venueId)}/members/new';
  static String member(String venueId, String id) =>
      '${team(venueId)}/members/$id';
  static const verify = '/home/owner/verify';
  static const verifyForm = '$verify/form';
  static const verifyThanks = '$verify/thanks';
  static const verifyPayment = '$verify/payment';
  static const verified = '$verify/done';
}
