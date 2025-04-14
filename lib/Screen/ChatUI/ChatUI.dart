import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Model/AppointmentModel/AppointmentResponseModel.dart';
import 'package:taurus/Provider/ChatProvider/ChatProvider.dart';
import 'package:taurus/Screen/PatientHome/Appointments/VideoCallEndView.dart';
import 'package:taurus/Screen/VideoCalling/VideoCallScreenUI.dart';
import 'package:taurus/Service/ChatService/ChatService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/globalvariables.dart';

class ChatScreen extends StatefulWidget {
  AppointmentData? appointmentData;
  bool isPatient;

  ChatScreen({required this.appointmentData, required this.isPatient});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<ChatProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isPatient ? "Chat with Doctor" : "Chat with Patient"),
        actions: [
          IconButton(
              onPressed: () {
                if (widget.isPatient) {
                  if (userType != 'doctor') {
                    selectedAppointmentDoctorId = widget.appointmentData!.doctor?.id;
                    selectedAppointmentId = widget.appointmentData!.id;
                  } else {
                    selectedAppointmentPatientId = widget.appointmentData!.patient?.id;
                  }
                  try {
                    var roomName = 'a${widget.appointmentData!.id}d${widget.appointmentData!.doctor?.id}'
                        'p${userType == 'user' ? userProfileId : widget.appointmentData!.patient?.id}';
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) {
                        return VideoCallScreenUI(
                          webUrl:
                              '${ApiUrl.videoCallBaseUrl}$roomName${userType == 'doctor' ? "?creator_id=$userProfileId" : ''}',
                        );
                      }),
                    ).then((value) {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) {
                          return VideoCallEndView();
                        }),
                      );
                    });
                    // VideoCallServices().join(context, roomName);
                  } catch (e) {
                    print('Exception while joining:: $e');
                  }
                } else {
                  selectedAppointmentPatientId =
                      widget.appointmentData!.patient?.id ?? widget.appointmentData!.patientId;
                  selectedAppointmentId = widget.appointmentData!.id;

                  var roomName = 'a${widget.appointmentData!.id}d${widget.appointmentData!.doctorId}'
                      'p${userType == 'user' ? userProfileId : widget.appointmentData!.patientId}';
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) {
                      return VideoCallScreenUI(
                        webUrl: '${ApiUrl.videoCallBaseUrl}$roomName?creator_id=$userProfileId',
                      );
                    }),
                  ).then((value) {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) {
                        return VideoCallEndView();
                      }),
                    );
                  });
                }
              },
              icon: Icon(Icons.phone))
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, chatProvider, child) {
                return ListView.builder(
                  itemCount: chatProvider.messages.length,
                  itemBuilder: (context, index) {
                    print(userProfileId);
                    var message = chatProvider.messages[index];

                    bool isMe = message.senderId == userProfileId;
                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.blueAccent : Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(message.message!),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12) + EdgeInsets.only(left: 8, bottom: 5),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.blue),
                  onPressed: () {
                    if (messageController.text.trim().isNotEmpty) {
                      ChatService().callChatService(context,
                          receiverId: widget.isPatient
                              ? widget.appointmentData!.doctor!.id
                              : widget.appointmentData!.patient!.id,
                          message: messageController.text);
                      Provider.of<ChatProvider>(context, listen: false).setChatMessageResponse(
                        messageController.text,
                        userProfileId!,
                        widget.isPatient
                            ? widget.appointmentData!.doctor!.id
                            : widget.appointmentData!.patient!.id,
                      );

                      messageController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
