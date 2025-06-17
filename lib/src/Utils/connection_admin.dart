import 'dart:async';
import 'dart:io';

//import 'package:connectivity_plus/connectivity_plus.dart';
//import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';


class ConnectionAdmin {

 /* String? _lookUpAddress;
  static final ConnectionAdmin _singleton = ConnectionAdmin._internal();
  ConnectionAdmin._internal();
  static ConnectionAdmin getInstance() => _singleton;
  bool hasConnection = true;
  StreamController<bool> connectionChangeController = StreamController.broadcast();
  Stream<bool> get connectionListen => connectionChangeController.stream;


  //final Connectivity _connectivity = Connectivity();

  void initialize(String lookUpAddress) {
    this._lookUpAddress = lookUpAddress;
    //_connectivity.onConnectivityChanged.listen(_connectionChange);
    checkConnection();
  }

  Stream get connectionChange => connectionChangeController.stream;

  void dispose() {
    connectionChangeController.close();
  }

   _connectionChange() async {
    Future.delayed(const Duration(milliseconds: 1000),(){ checkConnection();});
  }

  Future<bool> checkConnection() async {

    bool result = await InternetConnectionChecker().hasConnection;

    /*var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile) {
      return true;
    } else if (connectivityResult == ConnectivityResult.wifi) {
      return true;
    }*/
    return result;


    /*assert(_lookUpAddress != null || _lookUpAddress != '');
    //bool previousConnection = hasConnection;
    try {
      final result = await InternetAddress.lookup(_lookUpAddress!);
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        hasConnection = true;
      } else {
        hasConnection = false;
      }
    } on SocketException catch (_) {
      hasConnection = false;
    }
    connectionChangeController.sink.add(hasConnection);
    return hasConnection;*/
  }*/
  //__________________________________________________________________________

  final StreamController<bool> _connectionChangeController = StreamController<bool>.broadcast();
  late StreamSubscription<InternetConnectionStatus> _listener;

  networkService() {
    // Escucha los cambios de estado de la conexión a Internet
    _listener = InternetConnectionChecker().onStatusChange.listen((status) {
      bool hasConnection = status == InternetConnectionStatus.connected;
      _connectionChangeController.add(hasConnection);
    });
  }

  // Stream para que otros widgets o clases escuchen cambios
  Stream<bool> get connectionChange => _connectionChangeController.stream;

  // Método para verificar conexión en cualquier momento
  Future<bool> checkConnection() async {
    return await InternetConnectionChecker().hasConnection;
  }

  void dispose() {
    _listener.cancel();
    _connectionChangeController.close();
  }

}