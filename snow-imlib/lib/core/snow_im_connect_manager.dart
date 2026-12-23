import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:imlib/core/snow_im_context.dart';
import 'package:imlib/imlib.dart';

class SnowIMConnectManager with WidgetsBindingObserver {
  late String token;
  late SnowIMContext context;

  SnowIMConnectManager._();

  ConnectStatus curStatus = ConnectStatus.IDLE;

  // ignore: close_sinks
  StreamController<ConnectStatus> _connectStreamController = StreamController();
  StreamSubscription<List<ConnectivityResult>>? subscription;
  static SnowIMConnectManager? _instance;

  static SnowIMConnectManager getInstance() {
    return _instance ??= SnowIMConnectManager._();
  }

  void init(SnowIMContext context, String token) {
    this.token = token;
    this.context = context;
    initNetListener();
    WidgetsBinding.instance.addObserver(this);
  }

  Future<void> connect() async {
    _onStatusChanged(ConnectStatus.IDLE);
    _onStatusChanged(ConnectStatus.CONNECTING);
    await context.connect(token);
    _onStatusChanged(ConnectStatus.CONNECTED);
  }

  Future<void> disConnect() async {
    await context.disConnect();
    _onStatusChanged(ConnectStatus.IDLE);
  }

  void _onStatusChanged(ConnectStatus connectStatus) {
    SLog.i("SnowIMConnectManager _onStatusChanged() connectStatus :$connectStatus");
    curStatus = connectStatus;
    _connectStreamController.sink.add(connectStatus);
    if (connectStatus == ConnectStatus.DISCONNECTED) {
      Future.delayed(Duration(seconds: 3)).then((value) => {_tryReconnect("Status Disconnect Delay 3 second")});
    }
  }

  StreamController<ConnectStatus> getConnectStatusController() {
    return _connectStreamController;
  }

  void onSocketError(Exception exception) {
    SLog.i("SnowIMConnectManager onSocketError() exception:$exception");
    _onStatusChanged(ConnectStatus.DISCONNECTED);
  }

  void onSocketDone() {
    SLog.i("SnowIMConnectManager onSocketDone()");
    _onStatusChanged(ConnectStatus.DISCONNECTED);
  }

  void initNetListener() {
    subscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      SLog.i("native connect changed ConnectivityResult: $result");
      if (result.contains(ConnectivityResult.mobile) || result.contains(ConnectivityResult.wifi)) {
        _tryReconnect("onConnectivityChanged");
      }
    });
  }

  Future<void> _tryReconnect(String log) async {
    if (curStatus == ConnectStatus.DISCONNECTED) {
      List<ConnectivityResult> result = await (Connectivity().checkConnectivity());
      if (result.contains(ConnectivityResult.mobile) || result.contains(ConnectivityResult.wifi)) {
        SLog.i("_tryReconnect reason: $log");
        connect();
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    SLog.i("SnowIMConnectManager didChangeAppLifecycleState state $state");
    if (state == AppLifecycleState.resumed) {
      _tryReconnect("didChangeAppLifecycleState state: $state");
    }
  }
}
