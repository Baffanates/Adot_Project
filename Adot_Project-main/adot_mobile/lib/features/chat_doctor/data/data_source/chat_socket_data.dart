import 'package:adot_mobile/core/shared_preference.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketClient {
  io.Socket? socket;
  static SocketClient? _soc;
  SocketClient._internal() {
    socket = io.io('https://adot-testing.onrender.com', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });
    socket!.connect();
    socket!.on('connect', (_) {
      print('connected');
      String? userId = UserSimplePrefernce.getUserId();
      socket!.emit('fetch_user', {"userId": userId});
    });
    print('mmmmmmmmmmmmmmmmmmmmmmmm');
  }
  static SocketClient get instance {
    _soc ??= SocketClient._internal();
    return _soc!;
  }
}
