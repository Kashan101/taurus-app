class GetCountriesResponseModel {
  bool? success;
  List<CountryData>? data;
  String? error;

  GetCountriesResponseModel({this.success, this.data, this.error});

  GetCountriesResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <CountryData>[];
      json['data'].forEach((v) {
        data!.add(new CountryData.fromJson(v));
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

class CountryData {
  String? country;
  String? iso3;

  CountryData({this.country, this.iso3});

  CountryData.fromJson(Map<String, dynamic> json) {
    country = json['country'];
    iso3 = json['iso3'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['country'] = this.country;
    data['iso3'] = this.iso3;
    return data;
  }
}
