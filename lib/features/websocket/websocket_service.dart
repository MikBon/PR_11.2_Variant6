import 'dart:io';

class WebSocketService {

  WebSocket? socket;

  Function(String)? onMessage;

  Future<void> connect() async {

    socket = await WebSocket.connect(
        'wss://ws.postman-echo.com/raw'
    );

    socket!.listen((data) {

      if (onMessage != null) {
        onMessage!(data.toString());
      }

    });

  }

  void sendMessage(String message) {
    socket?.add(message);
  }

}