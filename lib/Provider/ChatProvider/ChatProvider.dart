import 'package:flutter/material.dart';
import 'package:pusher_client_socket/pusher_client_socket.dart';
import 'package:taurus/Model/ChatModel/ChatMessageResponseModel.dart';
import 'package:taurus/Model/ChatModel/ChatResponseModel.dart';
import 'package:taurus/Service/SharePreferencesService/SharePreferenceService.dart';
import 'package:taurus/Utils/Constants/ApiUrl.dart';
import 'package:taurus/Utils/Constants/KeysConstants.dart';
import 'package:taurus/Utils/globalvariables.dart';

class ChatProvider with ChangeNotifier {
  late PusherClient _pusher;
  late Channel _channel;
  List<ChatResponseModel> _messages = [];
  int receiverId = 0;

  List<ChatResponseModel> get messages => _messages;

  ChatProvider() {
    connectToPusher();
  }

  Future<void> connectToPusher() async {
    String? token = await SharedPreferencesService().getString(KeysConstant.accessToken);
    debugPrint("Token: $token");
    _pusher = PusherClient(
      // Your Pusher app key

      options: PusherOptions(
        cluster: "ap2",
        // Your Pusher cluster
        encrypted: true,
        enableLogging: true,
        host: "ws-ap2.pusher.com",
        key: 'cf6e81adaaa3608060bf',
        authOptions: PusherAuthOptions('${ApiUrl.apiBaseUrl}user/broadcasting/auth',
            headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'}),
        autoConnect: true,
      ),
    );

    _pusher.onConnectionEstablished((data) {
      print("Connection established - socket-id: ${_pusher}");
      print("Connection established - socket-id: ${_pusher.socketId}");
      print("Connection established - socket-id: ${_pusher.connected}");
    });
    _pusher.onConnectionStateChange((state){

    });
    _pusher.onConnectionError((error) {
      print("Connection error - $error");
    });
    _pusher.onError((error) {
      print("Error - $error");
    });
    _pusher.onDisconnected((data) {
      print("Disconnected - $data");
    });
    _pusher.connect();

    // _channel = _pusher.subscribe("private-chat.$receiverId");
    _channel = _pusher.subscribe("private-chat.$userProfileId");

    _channel.bind("chat-message", (event) {
      if (event != null) {
        ChatResponseModel responseModel = ChatResponseModel.fromJson(event);
        print("Chat Message - ${responseModel.toJson()}");
        // _messages.add(event!.data);
        _messages.add(responseModel);
        notifyListeners();
      }
    });
  }

  setReceiverId(int value) {
    receiverId = value;
    print("receiverid: $receiverId");
    notifyListeners();
  }

  setChatMessageResponse(String message, int senderId, int? receiverId) {
    ChatResponseModel responseModel = ChatResponseModel(
      message: message,
      senderId: senderId,
      receiverId: receiverId,
      user: User(),
    );
    _messages.add(responseModel);

    notifyListeners();
  }

  @override
  void dispose() {
    _pusher.disconnect();
    super.dispose();
  }
}
