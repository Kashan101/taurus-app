class RegisterPatientResponseModel {
  bool? success;

  // Data? data;
  dynamic error;

  RegisterPatientResponseModel({this.success, this.error});

  RegisterPatientResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    // data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    // if (this.data != null) {
    //   data['data'] = this.data!.toJson();
    // }
    data['error'] = this.error;
    return data;
  }
}

// class Error {
//   List<String>? cnic;
//   List<String>? email;
//   List<String>? phoneNo;
//
//   Error({this.cnic, this.email, this.phoneNo});
//
//   Error.fromJson(Map<String, dynamic> json) {
//     cnic = json['cnic'].cast<String>();
//     email = json['email'].cast<String>();
//     phoneNo = json['phone_no'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['cnic'] = this.cnic;
//     data['email'] = this.email;
//     data['phone_no'] = this.phoneNo;
//     return data;
//   }
// }

// class Data {
//   String? fName;
//   String? lName;
//   String? email;
//   String? relation;
//   String? phoneNo;
//   String? cnic;
//   int? age;
//   String? bloodGroup;
//   int? height;
//   int? weight;
//   String? maritalStatus;
//   String? gender;
//   String? createdBy;
//   int? districtId;
//   int? tehsilId;
//   int? areaId;
//   List<Interests>? interests;
//   String? houseNo;
//   int? uid;
//   String? as;
//   String? updatedAt;
//   String? createdAt;
//   int? id;
//   String? encryptedId;
//   String? fullName;
//   String? joiningDate;
//   String? nameWithArea;
//   File? file;
//   String? rating;
//
//   Data(
//       {this.fName,
//         this.lName,
//         this.email,
//         this.relation,
//         this.phoneNo,
//         this.cnic,
//         this.age,
//         this.bloodGroup,
//         this.height,
//         this.weight,
//         this.maritalStatus,
//         this.gender,
//         this.createdBy,
//         this.districtId,
//         this.tehsilId,
//         this.areaId,
//         this.interests,
//         this.houseNo,
//         this.uid,
//         this.as,
//         this.updatedAt,
//         this.createdAt,
//         this.id,
//         this.encryptedId,
//         this.fullName,
//         this.joiningDate,
//         this.nameWithArea,
//         this.file,
//         this.rating});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     fName = json['f_name'];
//     lName = json['l_name'];
//     email = json['email'];
//     relation = json['relation'];
//     phoneNo = json['phone_no'];
//     cnic = json['cnic'];
//     age = json['age'];
//     bloodGroup = json['blood_group'];
//     height = json['height'];
//     weight = json['weight'];
//     maritalStatus = json['marital_status'];
//     gender = json['gender'];
//     createdBy = json['created_by'];
//     districtId = json['district_id'];
//     tehsilId = json['tehsil_id'];
//     areaId = json['area_id'];
//     if (json['interests'] != null) {
//       interests = <Interests>[];
//       json['interests'].forEach((v) {
//         interests!.add(new Interests.fromJson(v));
//       });
//     }
//     houseNo = json['house_no'];
//     uid = json['uid'];
//     as = json['as'];
//     updatedAt = json['updated_at'];
//     createdAt = json['created_at'];
//     id = json['id'];
//     encryptedId = json['encrypted_id'];
//     fullName = json['full_name'];
//     joiningDate = json['joining_date'];
//     nameWithArea = json['name_with_area'];
//     file = json['file'] != null ? new File.fromJson(json['file']) : null;
//     rating = json['rating'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['f_name'] = this.fName;
//     data['l_name'] = this.lName;
//     data['email'] = this.email;
//     data['relation'] = this.relation;
//     data['phone_no'] = this.phoneNo;
//     data['cnic'] = this.cnic;
//     data['age'] = this.age;
//     data['blood_group'] = this.bloodGroup;
//     data['height'] = this.height;
//     data['weight'] = this.weight;
//     data['marital_status'] = this.maritalStatus;
//     data['gender'] = this.gender;
//     data['created_by'] = this.createdBy;
//     data['district_id'] = this.districtId;
//     data['tehsil_id'] = this.tehsilId;
//     data['area_id'] = this.areaId;
//     if (this.interests != null) {
//       data['interests'] = this.interests!.map((v) => v.toJson()).toList();
//     }
//     data['house_no'] = this.houseNo;
//     data['uid'] = this.uid;
//     data['as'] = this.as;
//     data['updated_at'] = this.updatedAt;
//     data['created_at'] = this.createdAt;
//     data['id'] = this.id;
//     data['encrypted_id'] = this.encryptedId;
//     data['full_name'] = this.fullName;
//     data['joining_date'] = this.joiningDate;
//     data['name_with_area'] = this.nameWithArea;
//     if (this.file != null) {
//       data['file'] = this.file!.toJson();
//     }
//     data['rating'] = this.rating;
//     return data;
//   }
// }
//
// class Interests {
//   int? id;
//   String? title;
//   String? encryptedId;
//
//   Interests({this.id, this.title, this.encryptedId});
//
//   Interests.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     title = json['title'];
//     encryptedId = json['encrypted_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['title'] = this.title;
//     data['encrypted_id'] = this.encryptedId;
//     return data;
//   }
// }
//
// class File {
//   String? path;
//   String? type;
//
//   File({this.path, this.type});
//
//   File.fromJson(Map<String, dynamic> json) {
//     path = json['path'];
//     type = json['type'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['path'] = this.path;
//     data['type'] = this.type;
//     return data;
//   }
// }
