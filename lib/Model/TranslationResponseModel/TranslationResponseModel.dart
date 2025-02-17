class TranslationResponseModel {
  bool? success;
  TranslatedTextData? data;
  String? error;

  TranslationResponseModel({this.success, this.data, this.error});

  TranslationResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new TranslatedTextData.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = this.error;
    return data;
  }
}

class TranslatedTextData {
  String? cnic;
  String? name;
  String? email;
  String? phoneNumber;
  String? district;
  String? tahsil;
  String? area;
  String? password;
  String? newPassword;
  String? age;
  String? gender;
  String? height;
  String? bloodGroup;
  String? martialStatus;
  String? diseaseDetail;
  String? yes;
  String? no;
  String? disease;
  String? detail;
  String? to;
  String? from;
  String? uploadReport;
  String? medicationName;
  String? date;
  String? day;
  String? stillUsingIt;
  String? medicationTime;
  String? morning;
  String? noon;
  String? evening;
  String? night;
  String? addAudio;
  String? importantNote;
  String? edit;
  String? language;
  String? logout;
  String? knowledge;
  String? videos;
  String? searchFacilityCenter;
  String? submit;
  String? areYouSureLogout;
  String? comments;
  String? doctorNote;
  String? joinNow;
  String? patient;
  String? dailyActivity;
  String? medication;
  String? availableDoctor;
  String? takeYourMedication;
  String? viewAll;
  String? ongoing;
  String? rating;
  String? selectDate;
  String? selectTime;
  String? makeAppointment;
  String? thankYou;
  String? bookedAppointment;
  String? done;
  String? tipOfDay;
  String? addReview;
  String? weight;
  String? reEnterPassword;

  TranslatedTextData(
      {this.cnic,
      this.name,
      this.email,
      this.phoneNumber,
      this.district,
      this.tahsil,
      this.area,
      this.password,
      this.newPassword,
      this.age,
      this.gender,
      this.height,
      this.bloodGroup,
      this.martialStatus,
      this.diseaseDetail,
      this.yes,
      this.no,
      this.disease,
      this.detail,
      this.to,
      this.from,
      this.uploadReport,
      this.medicationName,
      this.date,
      this.day,
      this.stillUsingIt,
      this.medicationTime,
      this.morning,
      this.noon,
      this.evening,
      this.night,
      this.addAudio,
      this.importantNote,
      this.edit,
      this.language,
      this.logout,
      this.knowledge,
      this.videos,
      this.searchFacilityCenter,
      this.submit,
      this.areYouSureLogout,
      this.comments,
      this.doctorNote,
      this.joinNow,
      this.patient,
      this.dailyActivity,
      this.medication,
      this.availableDoctor,
      this.takeYourMedication,
      this.viewAll,
      this.ongoing,
      this.rating,
      this.selectDate,
      this.selectTime,
      this.makeAppointment,
      this.thankYou,
      this.bookedAppointment,
      this.done,
      this.tipOfDay,
      this.addReview,
      this.weight,
      this.reEnterPassword});

  TranslatedTextData.fromJson(Map<String, dynamic> json) {
    cnic = json['cnic'];
    name = json['name'];
    email = json['email'];
    phoneNumber = json['phone-number'];
    district = json['district'];
    tahsil = json['tahsil'];
    area = json['area'];
    password = json['password'];
    newPassword = json['new-password'];
    age = json['age'];
    gender = json['gender'];
    height = json['height'];
    bloodGroup = json['blood-group'];
    martialStatus = json['martial-status'];
    diseaseDetail = json['disease-detail'];
    yes = json['yes'];
    no = json['no'];
    disease = json['disease'];
    detail = json['detail'];
    to = json['to'];
    from = json['from'];
    uploadReport = json['upload-report'];
    medicationName = json['medication-name'];
    date = json['date'];
    day = json['day'];
    stillUsingIt = json['still-using-it'];
    medicationTime = json['medication-time'];
    morning = json['morning'];
    noon = json['noon'];
    evening = json['evening'];
    night = json['night'];
    addAudio = json['add-audio'];
    importantNote = json['important-note'];
    edit = json['edit'];
    language = json['language'];
    logout = json['logout'];
    knowledge = json['knowledge'];
    videos = json['videos'];
    searchFacilityCenter = json['search-facility-center'];
    submit = json['submit'];
    areYouSureLogout = json['are-you-sure-logout'];
    comments = json['comments'];
    doctorNote = json['doctor-note'];
    joinNow = json['join-now'];
    patient = json['patient'];
    dailyActivity = json['daily-activity'];
    medication = json['medication'];
    availableDoctor = json['available-doctor'];
    takeYourMedication = json['take-your-medication'];
    viewAll = json['view-all'];
    ongoing = json['ongoing'];
    rating = json['rating'];
    selectDate = json['select-date'];
    selectTime = json['select-time'];
    makeAppointment = json['make-appointment'];
    thankYou = json['thank-you'];
    bookedAppointment = json['booked-appointment'];
    done = json['done'];
    tipOfDay = json['tip-of-day'];
    addReview = json['add-review'];
    weight = json['weight'];
    reEnterPassword = json['re-enter-password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cnic'] = this.cnic;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone-number'] = this.phoneNumber;
    data['district'] = this.district;
    data['tahsil'] = this.tahsil;
    data['area'] = this.area;
    data['password'] = this.password;
    data['new-password'] = this.newPassword;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['height'] = this.height;
    data['blood-group'] = this.bloodGroup;
    data['martial-status'] = this.martialStatus;
    data['disease-detail'] = this.diseaseDetail;
    data['yes'] = this.yes;
    data['no'] = this.no;
    data['disease'] = this.disease;
    data['detail'] = this.detail;
    data['to'] = this.to;
    data['from'] = this.from;
    data['upload-report'] = this.uploadReport;
    data['medication-name'] = this.medicationName;
    data['date'] = this.date;
    data['day'] = this.day;
    data['still-using-it'] = this.stillUsingIt;
    data['medication-time'] = this.medicationTime;
    data['morning'] = this.morning;
    data['noon'] = this.noon;
    data['evening'] = this.evening;
    data['night'] = this.night;
    data['add-audio'] = this.addAudio;
    data['important-note'] = this.importantNote;
    data['edit'] = this.edit;
    data['language'] = this.language;
    data['logout'] = this.logout;
    data['knowledge'] = this.knowledge;
    data['videos'] = this.videos;
    data['search-facility-center'] = this.searchFacilityCenter;
    data['submit'] = this.submit;
    data['are-you-sure-logout'] = this.areYouSureLogout;
    data['comments'] = this.comments;
    data['doctor-note'] = this.doctorNote;
    data['join-now'] = this.joinNow;
    data['patient'] = this.patient;
    data['daily-activity'] = this.dailyActivity;
    data['medication'] = this.medication;
    data['available-doctor'] = this.availableDoctor;
    data['take-your-medication'] = this.takeYourMedication;
    data['view-all'] = this.viewAll;
    data['ongoing'] = this.ongoing;
    data['rating'] = this.rating;
    data['select-date'] = this.selectDate;
    data['select-time'] = this.selectTime;
    data['make-appointment'] = this.makeAppointment;
    data['thank-you'] = this.thankYou;
    data['booked-appointment'] = this.bookedAppointment;
    data['done'] = this.done;
    data['tip-of-day'] = this.tipOfDay;
    data['add-review'] = this.addReview;
    data['weight'] = this.weight;
    data['re-enter-password'] = this.reEnterPassword;
    return data;
  }
}
