class MessageList {
  int id;
  String name;
  String image;
  String desc;
  String date;
  String message;
  String noOfMsgs;
  bool isClosed;
  bool isDelivered;
  bool isRead;

  MessageList(this.id, this.name, this.image, this.desc, this.date, this.message, this.noOfMsgs,
      this.isClosed, this.isDelivered, this.isRead);
}
