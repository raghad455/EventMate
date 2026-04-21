
class RegistrationRepository {
  static final RegistrationRepository _instance = RegistrationRepository._internal();
  factory RegistrationRepository() => _instance;
  RegistrationRepository._internal();

  // كل عنصر: {eventName, userData}
 static List<Map<String, dynamic>> registeredEvents = [];
}

