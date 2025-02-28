class RegisterPatientRequestModel {
  String? fName;
  String? lName;
  String? email;
  String? relation;
  String? phoneNo;
  String? password;
  String? confirmPassword;
  String? cnic;
  String? state;
  String? country;
  int? age;
  int? cityId;
  String? bloodGroup;
  dynamic height;
  dynamic weight;
  String? maritalStatus;
  String? gender;
  bool? credentials;
  String? createdBy;
  int? districtId;
  int? tehsilId;
  int? areaId;
  List<int>? interests;
  String? houseNo;
  String? file;

  RegisterPatientRequestModel(
      {this.fName,
      this.lName,
      this.email,
      this.cityId,
      this.country,
      this.state,
      this.relation,
      this.phoneNo,
      this.password,
      this.confirmPassword,
      this.cnic,
      this.age,
      this.bloodGroup,
      this.height,
      this.weight,
      this.maritalStatus,
      this.gender,
      this.credentials,
      this.createdBy,
      this.districtId,
      this.tehsilId,
      this.areaId,
      this.interests,
      this.houseNo,
      this.file});

  RegisterPatientRequestModel.fromJson(Map<String, dynamic> json) {
    fName = json['f_name'];
    lName = json['l_name'];
    email = json['email'];
    relation = json['relation'];
    phoneNo = json['phone_no'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
    cnic = json['cnic'];
    age = json['age'];
    bloodGroup = json['blood_group'];
    height = json['height'];
    weight = json['weight'];
    maritalStatus = json['marital_status'];
    gender = json['gender'];
    credentials = json['credentials'];
    createdBy = json['created_by'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    interests = json['interests'].cast<int>();
    houseNo = json['house_no'];
    file = json['file'];
    cityId = json['city_id'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['f_name'] = this.fName;
    data['l_name'] = this.lName;
    data['email'] = this.email;
    data['city_id'] = this.cityId;
    data['state'] = this.state;
    data['country'] = this.country;
    data['relation'] = this.relation;
    data['phone_no'] = this.phoneNo;
    data['password'] = this.password;
    data['confirmPassword'] = this.confirmPassword;
    data['cnic'] = this.cnic;
    data['age'] = this.age;
    data['blood_group'] = this.bloodGroup;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['marital_status'] = this.maritalStatus;
    data['gender'] = this.gender;
    data['credentials'] = this.credentials;
    data['created_by'] = this.createdBy;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    data['interests'] = this.interests;
    data['house_no'] = this.houseNo;
    data['file'] = this.file;
    return data;
  }
}
