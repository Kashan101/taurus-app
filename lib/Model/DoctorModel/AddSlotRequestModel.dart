class AddDutyRoasterSlotRequestModel {
  String? doctorId;
  String? sTime;
  String? eTime;
  String? session;
  List<DutyRoasters>? dutyRoasters;
  String? createdBy;
  dynamic totalFee;

  AddDutyRoasterSlotRequestModel(
      {this.doctorId,
      this.sTime,
      this.eTime,
      this.session,
      this.dutyRoasters,
      this.totalFee,
      this.createdBy});

  AddDutyRoasterSlotRequestModel.fromJson(Map<String, dynamic> json) {
    doctorId = json['doctor_id'];
    sTime = json['s_time'];
    eTime = json['e_time'];
    totalFee = json['total_fee'];
    session = json['session'];
    if (json['dutyRoasters'] != null) {
      dutyRoasters = <DutyRoasters>[];
      json['dutyRoasters'].forEach((v) {
        dutyRoasters!.add(new DutyRoasters.fromJson(v));
      });
    }
    createdBy = json['createdBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['doctor_id'] = this.doctorId;
    data['s_time'] = this.sTime;
    data['e_time'] = this.eTime;
    data['session'] = this.session;
    data['total_fee'] = this.totalFee;
    if (this.dutyRoasters != null) {
      data['dutyRoasters'] = this.dutyRoasters!.map((v) => v.toJson()).toList();
    }
    data['createdBy'] = this.createdBy;
    return data;
  }
}

class DutyRoasters {
  String? date;
  List<AppointmentsTime>? appointments;

  DutyRoasters({this.date, this.appointments});

  DutyRoasters.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    if (json['appointments'] != null) {
      appointments = <AppointmentsTime>[];
      json['appointments'].forEach((v) {
        appointments!.add(new AppointmentsTime.fromJson(v));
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

class AppointmentsTime {
  String? sTime;
  String? eTime;

  AppointmentsTime({this.sTime, this.eTime});

  AppointmentsTime.fromJson(Map<String, dynamic> json) {
    sTime = json['s_time'];
    eTime = json['e_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['s_time'] = this.sTime;
    data['e_time'] = this.eTime;
    return data;
  }
}
