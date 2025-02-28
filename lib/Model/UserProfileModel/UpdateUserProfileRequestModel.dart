class UpdateUserProfileRequestModel {
  int? parentId;
  String? fName;
  String? lName;
  String? email;
  String? phoneNo;
  String? state;
  String? country;
  String? password;
  String? confirmPassword;
  String? dob;
  String? cnic;
  int? age;
  int? cityId;
  String? shortBio;
  String? bloodGroup;
  dynamic height;
  dynamic weight;
  String? maritalStatus;
  String? gender;
  bool? credentials;
  int? districtId;
  int? tehsilId;
  int? areaId;
  String? file;
  List<int>? interests;
  String? qualification;
  String? qualificationId;
  String? createdBy;
  String? relation;

  UpdateUserProfileRequestModel(
      {this.parentId,
      this.fName,
      this.lName,
      this.email,
      this.country,
      this.state,
      this.cityId,
      this.phoneNo,
      this.password,
      this.confirmPassword,
      this.dob,
      this.cnic,
      this.age,
      this.shortBio,
      this.bloodGroup,
      this.height,
      this.weight,
      this.maritalStatus,
      this.gender,
      this.credentials,
      this.districtId,
      this.tehsilId,
      this.areaId,
      this.file,
      this.interests,
      this.qualification,
      this.qualificationId,
      this.createdBy,
      this.relation});

  UpdateUserProfileRequestModel.fromJson(Map<String, dynamic> json) {
    parentId = json['parent_id'];
    fName = json['f_name'];
    lName = json['l_name'];
    cityId = json['city_id'];
    state = json['state'];
    country = json['country'];
    email = json['email'];
    phoneNo = json['phone_no'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
    dob = json['dob'];
    cnic = json['cnic'];
    age = json['age'];
    shortBio = json['short_bio'];
    bloodGroup = json['blood_group'];
    height = json['height'];
    weight = json['weight'];
    maritalStatus = json['marital_status'];
    gender = json['gender'];
    credentials = json['credentials'];
    districtId = json['district_id'];
    tehsilId = json['tehsil_id'];
    areaId = json['area_id'];
    file = json['file'];
    interests = json['interests'].cast<int>();
    qualification = json['qualification'];
    qualificationId = json['qualification_id'];
    createdBy = json['created_by'];
    relation = json['relation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['parent_id'] = this.parentId;
    data['f_name'] = this.fName;
    data['l_name'] = this.lName;
    data['city_id'] = this.cityId;
    data['state'] = this.state;
    data['country'] = this.country;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['password'] = this.password;
    data['confirmPassword'] = this.confirmPassword;
    data['dob'] = this.dob;
    data['cnic'] = this.cnic;
    data['age'] = this.age;
    data['short_bio'] = this.shortBio;
    data['blood_group'] = this.bloodGroup;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['marital_status'] = this.maritalStatus;
    data['gender'] = this.gender;
    data['credentials'] = this.credentials;
    data['district_id'] = this.districtId;
    data['tehsil_id'] = this.tehsilId;
    data['area_id'] = this.areaId;
    data['file'] = this.file;
    data['interests'] = this.interests;
    data['qualification'] = this.qualification;
    data['qualification_id'] = this.qualificationId;
    data['created_by'] = this.createdBy;
    data['relation'] = this.relation;
    return data;
  }
}
