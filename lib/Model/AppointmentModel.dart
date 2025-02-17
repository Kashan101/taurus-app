class Appointments {
  String name;
  String date;
  String startTime;
  String emdTime;
  bool isJoin;
  String image;
  String knowlengeType;
  String knowledgeDiscription;

  Appointments(this.name, this.date, this.startTime, this.emdTime, this.isJoin, this.image,
      this.knowlengeType, this.knowledgeDiscription);

  bool isEqual(Appointments model) {
    print("umair i " + this.name);
    print("umair s " + model.name);
    return this.name == model.name;
  }
}
