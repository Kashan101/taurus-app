class GetDoctorSlotResponseModel {
  bool? success;
  List<SlotData>? data;
  String? error;

  GetDoctorSlotResponseModel({this.success, this.data, this.error});

  GetDoctorSlotResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <SlotData>[];
      json['data'].forEach((v) {
        data!.add(new SlotData.fromJson(v));
      });
    }
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['error'] = this.error;
    return data;
  }
}

class SlotData {
  String? date;
  List<Appointments>? appointments;

  SlotData({this.date, this.appointments});

  SlotData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    if (json['appointments'] != null) {
      appointments = <Appointments>[];
      json['appointments'].forEach((v) {
        appointments!.add(new Appointments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    if (this.appointments != null) {
      data['appointments'] = this.appointments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Appointments {
  int? id;
  int? dutyRoasterId;
  int? doctorId;
  int? patientId;
  String? date;
  String? sTime;
  String? eTime;
  String? reason;
  String? cancelledBy;
  String? status;
  int? createdBy;
  int? isDeleted;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? encryptedId;

  Appointments(
      {this.id,
      this.dutyRoasterId,
      this.doctorId,
      this.patientId,
      this.date,
      this.sTime,
      this.eTime,
      this.reason,
      this.cancelledBy,
      this.status,
      this.createdBy,
      this.isDeleted,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.encryptedId});

  Appointments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dutyRoasterId = json['duty_roaster_id'];
    doctorId = json['doctor_id'];
    patientId = json['patient_id'];
    date = json['date'];
    sTime = json['s_time'];
    eTime = json['e_time'];
    reason = json['reason'];
    cancelledBy = json['cancelled_by'];
    status = json['status'];
    createdBy = json['createdBy'];
    isDeleted = json['is_deleted'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    encryptedId = json['encrypted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['duty_roaster_id'] = this.dutyRoasterId;
    data['doctor_id'] = this.doctorId;
    data['patient_id'] = this.patientId;
    data['date'] = this.date;
    data['s_time'] = this.sTime;
    data['e_time'] = this.eTime;
    data['reason'] = this.reason;
    data['cancelled_by'] = this.cancelledBy;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['is_deleted'] = this.isDeleted;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['encrypted_id'] = this.encryptedId;
    return data;
  }
}
