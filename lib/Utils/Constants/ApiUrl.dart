class ApiUrl {
  static const String apiBaseUrl = "https://tele-health-be.classicprogrammers.com/api/";
  static const String videoCallBaseUrl = 'https://tele-health-doctor.vercel.app/meet/';

  static const String userQualifications = "user/qualifications";
  static const String userFamilyMember = "user/family-members";
  static const String userAppointment = "user/appointments";
  static const String userDoctor = "user/doctors";
  static const String userRating = "user/doctors/rating";
  static const String userPrescriptions = "user/prescriptions";
  static const String userDutyRoasters = "user/duty-roasters";
  static const String userDoctorsPatient = "user/doctors/patients";

  static const String nearFacilityCenter = "user/facility-centers";
  static const String feedback = "user/feedbacks";
  static const String translation = "user/translations";
  static const String userDailyActivity = "user/patients/daily-activity";
  static const String userMedicalHistories = "user/medical-histories";
  static const String userSpecializations = "user/specializations";
  static const String userHealthLiteracyContent = "user/health-literacy-content";

  /// Auth
  static const String login = "user/login";
  static const String logout = "user/logout";
  static const String updatePassword = "user/user-profiles";
  static const String userRegister = "user/register";
  static const String sendOtp = "user/send-otp";
  static const String verifyOtp = "user/verify-otp";
  static const String resetPassword = "user/reset-password";
  static const String getUserProfile = "user/me";
  static const String updateUserProfile = "user/user-profiles";

  /// Location
  static const String getDistricts = "user/districts";
  static const String getCities = "cities";
  static const String getCountries = "countries";
  static const String getTehsils = "user/tehsils";
  static const String getAreas = "user/areas";

  /// Doctor
  static const String requestADoctor = "user/appointment-requests";
  static const String onGoingAppointments = "user/doctors/ongoing-appointments";
  static const String recentAppointments = "user/doctors/recent-appointments";
  static const String userPayment = "user/payment";

  /// Patients
  static const String getPatients = "user/patients";
  static const String getPatientDetailedProfile = "user/patients";
  static const String registerPatient = "user/patients";
  static const String updatePatientProfile = "user/patients";
  static const String getUserMessages = "user/messages";

  /// Household
  static const String getHouseHold = "user/house-holds?paginate=false";

  /// Interests
  static const String getInterest = "user/interests?paginate=false";

  /// Knowledge
  static const String getKnowledgeCategories = "user/categories";

  /// Tasks
  static const String getTasks = "user/tasks";
  static const String getSurveyForm = "user/survey-forms";
  static const String submitSurvey = "user/survey-forms/submission";
  static const String submittedSurvey = "user/survey-forms/submitted";

  /// Visits
  static const String getVisits = "user/task-visits";
  static const String addVisit = "user/task-visits";

  /// Request Logs
  static const String getRequestLogs = "user/appointment-requests";

  /// Support & extras
  static const String submitSupport = "user/supports";
  static const String termsAndConditions = "user/pages?key=";
  static const String faq = "user/faqs";

  /// Notifications
  static const String getNotificationsList = "user/notifications/mobile/user";
  static const String readNotifications = "user/notifications/send";

  static const String chatMessage = "user/chat-message";
}
