// This is a generated file - do not edit.
//
// Generated from message.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'message.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'message.pbenum.dart';

enum SnowMessage_Data {
  login,
  loginAck,
  serverInfo,
  upDownMessage,
  heartBeat,
  messageAck,
  hisMessagesReq,
  hisMessagesAck,
  notifyMessage,
  conversationReq,
  conversationAck,
  notSet
}

class SnowMessage extends $pb.GeneratedMessage {
  factory SnowMessage({
    SnowMessage_Type? type,
    Login? login,
    LoginAck? loginAck,
    ServerInfo? serverInfo,
    UpDownMessage? upDownMessage,
    HeartBeat? heartBeat,
    MessageAck? messageAck,
    HisMessagesReq? hisMessagesReq,
    HisMessagesAck? hisMessagesAck,
    NotifyMessage? notifyMessage,
    ConversationReq? conversationReq,
    ConversationAck? conversationAck,
  }) {
    final result = SnowMessage._();
    if (type != null) result.type = type;
    if (login != null) result.login = login;
    if (loginAck != null) result.loginAck = loginAck;
    if (serverInfo != null) result.serverInfo = serverInfo;
    if (upDownMessage != null) result.upDownMessage = upDownMessage;
    if (heartBeat != null) result.heartBeat = heartBeat;
    if (messageAck != null) result.messageAck = messageAck;
    if (hisMessagesReq != null) result.hisMessagesReq = hisMessagesReq;
    if (hisMessagesAck != null) result.hisMessagesAck = hisMessagesAck;
    if (notifyMessage != null) result.notifyMessage = notifyMessage;
    if (conversationReq != null) result.conversationReq = conversationReq;
    if (conversationAck != null) result.conversationAck = conversationAck;
    return result;
  }

  SnowMessage._();

  factory SnowMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnowMessage()..mergeFromBuffer(data, registry);
  factory SnowMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnowMessage()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SnowMessage_Data> _SnowMessage_DataByTag = {
    2: SnowMessage_Data.login,
    3: SnowMessage_Data.loginAck,
    4: SnowMessage_Data.serverInfo,
    5: SnowMessage_Data.upDownMessage,
    6: SnowMessage_Data.heartBeat,
    7: SnowMessage_Data.messageAck,
    8: SnowMessage_Data.hisMessagesReq,
    9: SnowMessage_Data.hisMessagesAck,
    10: SnowMessage_Data.notifyMessage,
    11: SnowMessage_Data.conversationReq,
    12: SnowMessage_Data.conversationAck,
    0: SnowMessage_Data.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnowMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: SnowMessage.$_createMessage)
    ..oo(0, [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12])
    ..aE<SnowMessage_Type>(1, _omitFieldNames ? '' : 'type',
        enumValues: SnowMessage_Type.values)
    ..aOM<Login>(2, _omitFieldNames ? '' : 'login',
        subBuilder: Login.$_createMessage)
    ..aOM<LoginAck>(3, _omitFieldNames ? '' : 'loginAck',
        protoName: 'loginAck', subBuilder: LoginAck.$_createMessage)
    ..aOM<ServerInfo>(4, _omitFieldNames ? '' : 'serverInfo',
        protoName: 'serverInfo', subBuilder: ServerInfo.$_createMessage)
    ..aOM<UpDownMessage>(5, _omitFieldNames ? '' : 'upDownMessage',
        protoName: 'upDownMessage', subBuilder: UpDownMessage.$_createMessage)
    ..aOM<HeartBeat>(6, _omitFieldNames ? '' : 'heartBeat',
        protoName: 'heartBeat', subBuilder: HeartBeat.$_createMessage)
    ..aOM<MessageAck>(7, _omitFieldNames ? '' : 'messageAck',
        protoName: 'messageAck', subBuilder: MessageAck.$_createMessage)
    ..aOM<HisMessagesReq>(8, _omitFieldNames ? '' : 'hisMessagesReq',
        protoName: 'hisMessagesReq', subBuilder: HisMessagesReq.$_createMessage)
    ..aOM<HisMessagesAck>(9, _omitFieldNames ? '' : 'hisMessagesAck',
        protoName: 'hisMessagesAck', subBuilder: HisMessagesAck.$_createMessage)
    ..aOM<NotifyMessage>(10, _omitFieldNames ? '' : 'notifyMessage',
        protoName: 'notifyMessage', subBuilder: NotifyMessage.$_createMessage)
    ..aOM<ConversationReq>(11, _omitFieldNames ? '' : 'conversationReq',
        protoName: 'conversationReq',
        subBuilder: ConversationReq.$_createMessage)
    ..aOM<ConversationAck>(12, _omitFieldNames ? '' : 'conversationAck',
        protoName: 'conversationAck',
        subBuilder: ConversationAck.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnowMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnowMessage copyWith(void Function(SnowMessage) updates) =>
      super.copyWith((message) => updates(message as SnowMessage))
          as SnowMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnowMessage() / SnowMessage.new instead')
  static SnowMessage create() => SnowMessage._();
  static $pb.GeneratedMessage $_createMessage() => SnowMessage._();
  @$core.override
  SnowMessage createEmptyInstance() => SnowMessage._();
  @$core.pragma('dart2js:noInline')
  static SnowMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnowMessage>(
          SnowMessage.$_createMessage);
  static SnowMessage? _defaultInstance;

  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  SnowMessage_Data whichData() => _SnowMessage_DataByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  void clearData() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  SnowMessage_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(SnowMessage_Type value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  Login get login => $_getN(1);
  @$pb.TagNumber(2)
  set login(Login value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLogin() => $_has(1);
  @$pb.TagNumber(2)
  void clearLogin() => $_clearField(2);
  @$pb.TagNumber(2)
  Login ensureLogin() => $_ensure(1);

  @$pb.TagNumber(3)
  LoginAck get loginAck => $_getN(2);
  @$pb.TagNumber(3)
  set loginAck(LoginAck value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLoginAck() => $_has(2);
  @$pb.TagNumber(3)
  void clearLoginAck() => $_clearField(3);
  @$pb.TagNumber(3)
  LoginAck ensureLoginAck() => $_ensure(2);

  @$pb.TagNumber(4)
  ServerInfo get serverInfo => $_getN(3);
  @$pb.TagNumber(4)
  set serverInfo(ServerInfo value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasServerInfo() => $_has(3);
  @$pb.TagNumber(4)
  void clearServerInfo() => $_clearField(4);
  @$pb.TagNumber(4)
  ServerInfo ensureServerInfo() => $_ensure(3);

  @$pb.TagNumber(5)
  UpDownMessage get upDownMessage => $_getN(4);
  @$pb.TagNumber(5)
  set upDownMessage(UpDownMessage value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUpDownMessage() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpDownMessage() => $_clearField(5);
  @$pb.TagNumber(5)
  UpDownMessage ensureUpDownMessage() => $_ensure(4);

  @$pb.TagNumber(6)
  HeartBeat get heartBeat => $_getN(5);
  @$pb.TagNumber(6)
  set heartBeat(HeartBeat value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasHeartBeat() => $_has(5);
  @$pb.TagNumber(6)
  void clearHeartBeat() => $_clearField(6);
  @$pb.TagNumber(6)
  HeartBeat ensureHeartBeat() => $_ensure(5);

  @$pb.TagNumber(7)
  MessageAck get messageAck => $_getN(6);
  @$pb.TagNumber(7)
  set messageAck(MessageAck value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasMessageAck() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessageAck() => $_clearField(7);
  @$pb.TagNumber(7)
  MessageAck ensureMessageAck() => $_ensure(6);

  @$pb.TagNumber(8)
  HisMessagesReq get hisMessagesReq => $_getN(7);
  @$pb.TagNumber(8)
  set hisMessagesReq(HisMessagesReq value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHisMessagesReq() => $_has(7);
  @$pb.TagNumber(8)
  void clearHisMessagesReq() => $_clearField(8);
  @$pb.TagNumber(8)
  HisMessagesReq ensureHisMessagesReq() => $_ensure(7);

  @$pb.TagNumber(9)
  HisMessagesAck get hisMessagesAck => $_getN(8);
  @$pb.TagNumber(9)
  set hisMessagesAck(HisMessagesAck value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasHisMessagesAck() => $_has(8);
  @$pb.TagNumber(9)
  void clearHisMessagesAck() => $_clearField(9);
  @$pb.TagNumber(9)
  HisMessagesAck ensureHisMessagesAck() => $_ensure(8);

  @$pb.TagNumber(10)
  NotifyMessage get notifyMessage => $_getN(9);
  @$pb.TagNumber(10)
  set notifyMessage(NotifyMessage value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasNotifyMessage() => $_has(9);
  @$pb.TagNumber(10)
  void clearNotifyMessage() => $_clearField(10);
  @$pb.TagNumber(10)
  NotifyMessage ensureNotifyMessage() => $_ensure(9);

  @$pb.TagNumber(11)
  ConversationReq get conversationReq => $_getN(10);
  @$pb.TagNumber(11)
  set conversationReq(ConversationReq value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasConversationReq() => $_has(10);
  @$pb.TagNumber(11)
  void clearConversationReq() => $_clearField(11);
  @$pb.TagNumber(11)
  ConversationReq ensureConversationReq() => $_ensure(10);

  @$pb.TagNumber(12)
  ConversationAck get conversationAck => $_getN(11);
  @$pb.TagNumber(12)
  set conversationAck(ConversationAck value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasConversationAck() => $_has(11);
  @$pb.TagNumber(12)
  void clearConversationAck() => $_clearField(12);
  @$pb.TagNumber(12)
  ConversationAck ensureConversationAck() => $_ensure(11);
}

class Login extends $pb.GeneratedMessage {
  factory Login({
    $fixnum.Int64? id,
    $core.String? uid,
    $core.String? token,
  }) {
    final result = Login._();
    if (id != null) result.id = id;
    if (uid != null) result.uid = uid;
    if (token != null) result.token = token;
    return result;
  }

  Login._();

  factory Login.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login()..mergeFromBuffer(data, registry);
  factory Login.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Login',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: Login.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'uid')
    ..aOS(3, _omitFieldNames ? '' : 'token')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login copyWith(void Function(Login) updates) =>
      super.copyWith((message) => updates(message as Login)) as Login;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Login() / Login.new instead')
  static Login create() => Login._();
  static $pb.GeneratedMessage $_createMessage() => Login._();
  @$core.override
  Login createEmptyInstance() => Login._();
  @$core.pragma('dart2js:noInline')
  static Login getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Login>(Login.$_createMessage);
  static Login? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uid => $_getSZ(1);
  @$pb.TagNumber(2)
  set uid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get token => $_getSZ(2);
  @$pb.TagNumber(3)
  set token($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearToken() => $_clearField(3);
}

class LoginAck extends $pb.GeneratedMessage {
  factory LoginAck({
    $fixnum.Int64? id,
    Code? code,
    $core.String? msg,
    $fixnum.Int64? time,
  }) {
    final result = LoginAck._();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (msg != null) result.msg = msg;
    if (time != null) result.time = time;
    return result;
  }

  LoginAck._();

  factory LoginAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginAck()..mergeFromBuffer(data, registry);
  factory LoginAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: LoginAck.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<Code>(2, _omitFieldNames ? '' : 'code', enumValues: Code.values)
    ..aOS(3, _omitFieldNames ? '' : 'msg')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginAck copyWith(void Function(LoginAck) updates) =>
      super.copyWith((message) => updates(message as LoginAck)) as LoginAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginAck() / LoginAck.new instead')
  static LoginAck create() => LoginAck._();
  static $pb.GeneratedMessage $_createMessage() => LoginAck._();
  @$core.override
  LoginAck createEmptyInstance() => LoginAck._();
  @$core.pragma('dart2js:noInline')
  static LoginAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LoginAck>(LoginAck.$_createMessage);
  static LoginAck? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Code get code => $_getN(1);
  @$pb.TagNumber(2)
  set code(Code value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get msg => $_getSZ(2);
  @$pb.TagNumber(3)
  set msg($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMsg() => $_has(2);
  @$pb.TagNumber(3)
  void clearMsg() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get time => $_getI64(3);
  @$pb.TagNumber(4)
  set time($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearTime() => $_clearField(4);
}

class ServerInfo extends $pb.GeneratedMessage {
  factory ServerInfo({
    $fixnum.Int64? id,
    $core.String? ip,
    $core.int? port,
  }) {
    final result = ServerInfo._();
    if (id != null) result.id = id;
    if (ip != null) result.ip = ip;
    if (port != null) result.port = port;
    return result;
  }

  ServerInfo._();

  factory ServerInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerInfo()..mergeFromBuffer(data, registry);
  factory ServerInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServerInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: ServerInfo.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'ip')
    ..aI(3, _omitFieldNames ? '' : 'port', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerInfo copyWith(void Function(ServerInfo) updates) =>
      super.copyWith((message) => updates(message as ServerInfo)) as ServerInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServerInfo() / ServerInfo.new instead')
  static ServerInfo create() => ServerInfo._();
  static $pb.GeneratedMessage $_createMessage() => ServerInfo._();
  @$core.override
  ServerInfo createEmptyInstance() => ServerInfo._();
  @$core.pragma('dart2js:noInline')
  static ServerInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ServerInfo>(ServerInfo.$_createMessage);
  static ServerInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ip => $_getSZ(1);
  @$pb.TagNumber(2)
  set ip($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIp() => $_has(1);
  @$pb.TagNumber(2)
  void clearIp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get port => $_getIZ(2);
  @$pb.TagNumber(3)
  set port($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearPort() => $_clearField(3);
}

/// 上下行消息
class UpDownMessage extends $pb.GeneratedMessage {
  factory UpDownMessage({
    $fixnum.Int64? id,
    $fixnum.Int64? cid,
    $core.String? fromUid,
    $core.String? targetUid,
    $core.String? groupId,
    $core.String? conversationId,
    ConversationType? conversationType,
    MessageContent? content,
  }) {
    final result = UpDownMessage._();
    if (id != null) result.id = id;
    if (cid != null) result.cid = cid;
    if (fromUid != null) result.fromUid = fromUid;
    if (targetUid != null) result.targetUid = targetUid;
    if (groupId != null) result.groupId = groupId;
    if (conversationId != null) result.conversationId = conversationId;
    if (conversationType != null) result.conversationType = conversationType;
    if (content != null) result.content = content;
    return result;
  }

  UpDownMessage._();

  factory UpDownMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpDownMessage()..mergeFromBuffer(data, registry);
  factory UpDownMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpDownMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpDownMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: UpDownMessage.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'cid', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'fromUid', protoName: 'fromUid')
    ..aOS(4, _omitFieldNames ? '' : 'targetUid', protoName: 'targetUid')
    ..aOS(5, _omitFieldNames ? '' : 'groupId', protoName: 'groupId')
    ..aOS(6, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..aE<ConversationType>(7, _omitFieldNames ? '' : 'conversationType',
        protoName: 'conversationType', enumValues: ConversationType.values)
    ..aOM<MessageContent>(8, _omitFieldNames ? '' : 'content',
        subBuilder: MessageContent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpDownMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpDownMessage copyWith(void Function(UpDownMessage) updates) =>
      super.copyWith((message) => updates(message as UpDownMessage))
          as UpDownMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpDownMessage() / UpDownMessage.new instead')
  static UpDownMessage create() => UpDownMessage._();
  static $pb.GeneratedMessage $_createMessage() => UpDownMessage._();
  @$core.override
  UpDownMessage createEmptyInstance() => UpDownMessage._();
  @$core.pragma('dart2js:noInline')
  static UpDownMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpDownMessage>(
          UpDownMessage.$_createMessage);
  static UpDownMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get cid => $_getI64(1);
  @$pb.TagNumber(2)
  set cid($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCid() => $_has(1);
  @$pb.TagNumber(2)
  void clearCid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fromUid => $_getSZ(2);
  @$pb.TagNumber(3)
  set fromUid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromUid() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromUid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get targetUid => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetUid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetUid() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetUid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get groupId => $_getSZ(4);
  @$pb.TagNumber(5)
  set groupId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGroupId() => $_has(4);
  @$pb.TagNumber(5)
  void clearGroupId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get conversationId => $_getSZ(5);
  @$pb.TagNumber(6)
  set conversationId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasConversationId() => $_has(5);
  @$pb.TagNumber(6)
  void clearConversationId() => $_clearField(6);

  @$pb.TagNumber(7)
  ConversationType get conversationType => $_getN(6);
  @$pb.TagNumber(7)
  set conversationType(ConversationType value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasConversationType() => $_has(6);
  @$pb.TagNumber(7)
  void clearConversationType() => $_clearField(7);

  @$pb.TagNumber(8)
  MessageContent get content => $_getN(7);
  @$pb.TagNumber(8)
  set content(MessageContent value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasContent() => $_has(7);
  @$pb.TagNumber(8)
  void clearContent() => $_clearField(8);
  @$pb.TagNumber(8)
  MessageContent ensureContent() => $_ensure(7);
}

/// 心跳
class HeartBeat extends $pb.GeneratedMessage {
  factory HeartBeat({
    $fixnum.Int64? id,
    HeartBeatType? heartBeatType,
  }) {
    final result = HeartBeat._();
    if (id != null) result.id = id;
    if (heartBeatType != null) result.heartBeatType = heartBeatType;
    return result;
  }

  HeartBeat._();

  factory HeartBeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartBeat()..mergeFromBuffer(data, registry);
  factory HeartBeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartBeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeartBeat',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: HeartBeat.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<HeartBeatType>(2, _omitFieldNames ? '' : 'heartBeatType',
        protoName: 'heartBeatType', enumValues: HeartBeatType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartBeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartBeat copyWith(void Function(HeartBeat) updates) =>
      super.copyWith((message) => updates(message as HeartBeat)) as HeartBeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HeartBeat() / HeartBeat.new instead')
  static HeartBeat create() => HeartBeat._();
  static $pb.GeneratedMessage $_createMessage() => HeartBeat._();
  @$core.override
  HeartBeat createEmptyInstance() => HeartBeat._();
  @$core.pragma('dart2js:noInline')
  static HeartBeat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HeartBeat>(HeartBeat.$_createMessage);
  static HeartBeat? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  HeartBeatType get heartBeatType => $_getN(1);
  @$pb.TagNumber(2)
  set heartBeatType(HeartBeatType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeartBeatType() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeartBeatType() => $_clearField(2);
}

/// 消息ACK
class MessageAck extends $pb.GeneratedMessage {
  factory MessageAck({
    $fixnum.Int64? id,
    $fixnum.Int64? cid,
    $core.String? targetUid,
    $core.String? conversationId,
    $fixnum.Int64? time,
    Code? code,
  }) {
    final result = MessageAck._();
    if (id != null) result.id = id;
    if (cid != null) result.cid = cid;
    if (targetUid != null) result.targetUid = targetUid;
    if (conversationId != null) result.conversationId = conversationId;
    if (time != null) result.time = time;
    if (code != null) result.code = code;
    return result;
  }

  MessageAck._();

  factory MessageAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageAck()..mergeFromBuffer(data, registry);
  factory MessageAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MessageAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: MessageAck.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'cid', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'targetUid', protoName: 'targetUid')
    ..aOS(4, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..a<$fixnum.Int64>(5, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<Code>(6, _omitFieldNames ? '' : 'code', enumValues: Code.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageAck copyWith(void Function(MessageAck) updates) =>
      super.copyWith((message) => updates(message as MessageAck)) as MessageAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessageAck() / MessageAck.new instead')
  static MessageAck create() => MessageAck._();
  static $pb.GeneratedMessage $_createMessage() => MessageAck._();
  @$core.override
  MessageAck createEmptyInstance() => MessageAck._();
  @$core.pragma('dart2js:noInline')
  static MessageAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MessageAck>(MessageAck.$_createMessage);
  static MessageAck? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get cid => $_getI64(1);
  @$pb.TagNumber(2)
  set cid($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCid() => $_has(1);
  @$pb.TagNumber(2)
  void clearCid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetUid => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetUid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetUid() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetUid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get conversationId => $_getSZ(3);
  @$pb.TagNumber(4)
  set conversationId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConversationId() => $_has(3);
  @$pb.TagNumber(4)
  void clearConversationId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get time => $_getI64(4);
  @$pb.TagNumber(5)
  set time($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearTime() => $_clearField(5);

  @$pb.TagNumber(6)
  Code get code => $_getN(5);
  @$pb.TagNumber(6)
  set code(Code value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearCode() => $_clearField(6);
}

/// 消息内容
class MessageContent extends $pb.GeneratedMessage {
  factory MessageContent({
    $fixnum.Int64? id,
    $core.String? uid,
    $core.String? type,
    $core.String? content,
    $fixnum.Int64? time,
  }) {
    final result = MessageContent._();
    if (id != null) result.id = id;
    if (uid != null) result.uid = uid;
    if (type != null) result.type = type;
    if (content != null) result.content = content;
    if (time != null) result.time = time;
    return result;
  }

  MessageContent._();

  factory MessageContent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageContent()..mergeFromBuffer(data, registry);
  factory MessageContent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageContent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MessageContent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: MessageContent.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'uid')
    ..aOS(3, _omitFieldNames ? '' : 'type')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..a<$fixnum.Int64>(5, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageContent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageContent copyWith(void Function(MessageContent) updates) =>
      super.copyWith((message) => updates(message as MessageContent))
          as MessageContent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessageContent() / MessageContent.new instead')
  static MessageContent create() => MessageContent._();
  static $pb.GeneratedMessage $_createMessage() => MessageContent._();
  @$core.override
  MessageContent createEmptyInstance() => MessageContent._();
  @$core.pragma('dart2js:noInline')
  static MessageContent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MessageContent>(
          MessageContent.$_createMessage);
  static MessageContent? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uid => $_getSZ(1);
  @$pb.TagNumber(2)
  set uid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get type => $_getSZ(2);
  @$pb.TagNumber(3)
  set type($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get time => $_getI64(4);
  @$pb.TagNumber(5)
  set time($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearTime() => $_clearField(5);
}

/// 历史消息请求
class HisMessagesReq extends $pb.GeneratedMessage {
  factory HisMessagesReq({
    $fixnum.Int64? id,
    $core.String? conversationId,
    $fixnum.Int64? beginId,
  }) {
    final result = HisMessagesReq._();
    if (id != null) result.id = id;
    if (conversationId != null) result.conversationId = conversationId;
    if (beginId != null) result.beginId = beginId;
    return result;
  }

  HisMessagesReq._();

  factory HisMessagesReq.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HisMessagesReq()..mergeFromBuffer(data, registry);
  factory HisMessagesReq.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HisMessagesReq()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HisMessagesReq',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: HisMessagesReq.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'beginId', $pb.PbFieldType.OU6,
        protoName: 'beginId', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HisMessagesReq clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HisMessagesReq copyWith(void Function(HisMessagesReq) updates) =>
      super.copyWith((message) => updates(message as HisMessagesReq))
          as HisMessagesReq;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HisMessagesReq() / HisMessagesReq.new instead')
  static HisMessagesReq create() => HisMessagesReq._();
  static $pb.GeneratedMessage $_createMessage() => HisMessagesReq._();
  @$core.override
  HisMessagesReq createEmptyInstance() => HisMessagesReq._();
  @$core.pragma('dart2js:noInline')
  static HisMessagesReq getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HisMessagesReq>(
          HisMessagesReq.$_createMessage);
  static HisMessagesReq? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get conversationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set conversationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get beginId => $_getI64(2);
  @$pb.TagNumber(3)
  set beginId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBeginId() => $_has(2);
  @$pb.TagNumber(3)
  void clearBeginId() => $_clearField(3);
}

/// 历史消息响应
class HisMessagesAck extends $pb.GeneratedMessage {
  factory HisMessagesAck({
    $fixnum.Int64? id,
    $core.String? conversationId,
    ConversationType? convType,
    $core.Iterable<MessageContent>? messageList,
    $fixnum.Int64? unReadCount,
  }) {
    final result = HisMessagesAck._();
    if (id != null) result.id = id;
    if (conversationId != null) result.conversationId = conversationId;
    if (convType != null) result.convType = convType;
    if (messageList != null) result.messageList.addAll(messageList);
    if (unReadCount != null) result.unReadCount = unReadCount;
    return result;
  }

  HisMessagesAck._();

  factory HisMessagesAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HisMessagesAck()..mergeFromBuffer(data, registry);
  factory HisMessagesAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HisMessagesAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HisMessagesAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: HisMessagesAck.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..aE<ConversationType>(3, _omitFieldNames ? '' : 'convType',
        protoName: 'convType', enumValues: ConversationType.values)
    ..pPM<MessageContent>(4, _omitFieldNames ? '' : 'messageList',
        protoName: 'messageList', subBuilder: MessageContent.$_createMessage)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'unReadCount', $pb.PbFieldType.OU6,
        protoName: 'unReadCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HisMessagesAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HisMessagesAck copyWith(void Function(HisMessagesAck) updates) =>
      super.copyWith((message) => updates(message as HisMessagesAck))
          as HisMessagesAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HisMessagesAck() / HisMessagesAck.new instead')
  static HisMessagesAck create() => HisMessagesAck._();
  static $pb.GeneratedMessage $_createMessage() => HisMessagesAck._();
  @$core.override
  HisMessagesAck createEmptyInstance() => HisMessagesAck._();
  @$core.pragma('dart2js:noInline')
  static HisMessagesAck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HisMessagesAck>(
          HisMessagesAck.$_createMessage);
  static HisMessagesAck? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get conversationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set conversationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationId() => $_clearField(2);

  @$pb.TagNumber(3)
  ConversationType get convType => $_getN(2);
  @$pb.TagNumber(3)
  set convType(ConversationType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasConvType() => $_has(2);
  @$pb.TagNumber(3)
  void clearConvType() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<MessageContent> get messageList => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get unReadCount => $_getI64(4);
  @$pb.TagNumber(5)
  set unReadCount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnReadCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnReadCount() => $_clearField(5);
}

/// 会话操作请求  消息ID使用客户端生成
class ConversationReq extends $pb.GeneratedMessage {
  factory ConversationReq({
    $fixnum.Int64? id,
    OperationType? type,
    $core.String? conversationId,
  }) {
    final result = ConversationReq._();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  ConversationReq._();

  factory ConversationReq.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationReq()..mergeFromBuffer(data, registry);
  factory ConversationReq.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationReq()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConversationReq',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: ConversationReq.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<OperationType>(2, _omitFieldNames ? '' : 'type',
        enumValues: OperationType.values)
    ..aOS(3, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationReq clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationReq copyWith(void Function(ConversationReq) updates) =>
      super.copyWith((message) => updates(message as ConversationReq))
          as ConversationReq;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationReq() / ConversationReq.new instead')
  static ConversationReq create() => ConversationReq._();
  static $pb.GeneratedMessage $_createMessage() => ConversationReq._();
  @$core.override
  ConversationReq createEmptyInstance() => ConversationReq._();
  @$core.pragma('dart2js:noInline')
  static ConversationReq getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConversationReq>(
          ConversationReq.$_createMessage);
  static ConversationReq? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  OperationType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(OperationType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get conversationId => $_getSZ(2);
  @$pb.TagNumber(3)
  set conversationId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasConversationId() => $_has(2);
  @$pb.TagNumber(3)
  void clearConversationId() => $_clearField(3);
}

/// 会话操作结果
class ConversationAck extends $pb.GeneratedMessage {
  factory ConversationAck({
    $fixnum.Int64? id,
    Code? code,
    $fixnum.Int64? time,
    ConversationInfo? conversationInfo,
    $core.Iterable<ConversationInfo>? conversationList,
  }) {
    final result = ConversationAck._();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (time != null) result.time = time;
    if (conversationInfo != null) result.conversationInfo = conversationInfo;
    if (conversationList != null)
      result.conversationList.addAll(conversationList);
    return result;
  }

  ConversationAck._();

  factory ConversationAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationAck()..mergeFromBuffer(data, registry);
  factory ConversationAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConversationAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: ConversationAck.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<Code>(3, _omitFieldNames ? '' : 'code', enumValues: Code.values)
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ConversationInfo>(5, _omitFieldNames ? '' : 'conversationInfo',
        protoName: 'conversationInfo',
        subBuilder: ConversationInfo.$_createMessage)
    ..pPM<ConversationInfo>(6, _omitFieldNames ? '' : 'conversationList',
        protoName: 'conversationList',
        subBuilder: ConversationInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationAck copyWith(void Function(ConversationAck) updates) =>
      super.copyWith((message) => updates(message as ConversationAck))
          as ConversationAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationAck() / ConversationAck.new instead')
  static ConversationAck create() => ConversationAck._();
  static $pb.GeneratedMessage $_createMessage() => ConversationAck._();
  @$core.override
  ConversationAck createEmptyInstance() => ConversationAck._();
  @$core.pragma('dart2js:noInline')
  static ConversationAck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConversationAck>(
          ConversationAck.$_createMessage);
  static ConversationAck? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(3)
  Code get code => $_getN(1);
  @$pb.TagNumber(3)
  set code(Code value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(3)
  void clearCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get time => $_getI64(2);
  @$pb.TagNumber(4)
  set time($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(4)
  $core.bool hasTime() => $_has(2);
  @$pb.TagNumber(4)
  void clearTime() => $_clearField(4);

  @$pb.TagNumber(5)
  ConversationInfo get conversationInfo => $_getN(3);
  @$pb.TagNumber(5)
  set conversationInfo(ConversationInfo value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasConversationInfo() => $_has(3);
  @$pb.TagNumber(5)
  void clearConversationInfo() => $_clearField(5);
  @$pb.TagNumber(5)
  ConversationInfo ensureConversationInfo() => $_ensure(3);

  @$pb.TagNumber(6)
  $pb.PbList<ConversationInfo> get conversationList => $_getList(4);
}

/// 会话详情
class ConversationInfo extends $pb.GeneratedMessage {
  factory ConversationInfo({
    $core.String? conversationId,
    ConversationType? type,
    $core.Iterable<$core.String>? uidList,
    $core.String? groupId,
    $fixnum.Int64? readMsgId,
    MessageContent? lastContent,
    $fixnum.Int64? time,
  }) {
    final result = ConversationInfo._();
    if (conversationId != null) result.conversationId = conversationId;
    if (type != null) result.type = type;
    if (uidList != null) result.uidList.addAll(uidList);
    if (groupId != null) result.groupId = groupId;
    if (readMsgId != null) result.readMsgId = readMsgId;
    if (lastContent != null) result.lastContent = lastContent;
    if (time != null) result.time = time;
    return result;
  }

  ConversationInfo._();

  factory ConversationInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationInfo()..mergeFromBuffer(data, registry);
  factory ConversationInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConversationInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: ConversationInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..aE<ConversationType>(2, _omitFieldNames ? '' : 'type',
        enumValues: ConversationType.values)
    ..pPS(3, _omitFieldNames ? '' : 'uidList', protoName: 'uidList')
    ..aOS(4, _omitFieldNames ? '' : 'groupId', protoName: 'groupId')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'readMsgId', $pb.PbFieldType.OU6,
        protoName: 'readMsgId', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<MessageContent>(6, _omitFieldNames ? '' : 'lastContent',
        protoName: 'lastContent', subBuilder: MessageContent.$_createMessage)
    ..a<$fixnum.Int64>(7, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationInfo copyWith(void Function(ConversationInfo) updates) =>
      super.copyWith((message) => updates(message as ConversationInfo))
          as ConversationInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationInfo() / ConversationInfo.new instead')
  static ConversationInfo create() => ConversationInfo._();
  static $pb.GeneratedMessage $_createMessage() => ConversationInfo._();
  @$core.override
  ConversationInfo createEmptyInstance() => ConversationInfo._();
  @$core.pragma('dart2js:noInline')
  static ConversationInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConversationInfo>(
          ConversationInfo.$_createMessage);
  static ConversationInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get conversationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set conversationId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  ConversationType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(ConversationType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get uidList => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get groupId => $_getSZ(3);
  @$pb.TagNumber(4)
  set groupId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGroupId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGroupId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get readMsgId => $_getI64(4);
  @$pb.TagNumber(5)
  set readMsgId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReadMsgId() => $_has(4);
  @$pb.TagNumber(5)
  void clearReadMsgId() => $_clearField(5);

  @$pb.TagNumber(6)
  MessageContent get lastContent => $_getN(5);
  @$pb.TagNumber(6)
  set lastContent(MessageContent value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasLastContent() => $_has(5);
  @$pb.TagNumber(6)
  void clearLastContent() => $_clearField(6);
  @$pb.TagNumber(6)
  MessageContent ensureLastContent() => $_ensure(5);

  @$pb.TagNumber(7)
  $fixnum.Int64 get time => $_getI64(6);
  @$pb.TagNumber(7)
  set time($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearTime() => $_clearField(7);
}

/// 通知消息
class NotifyMessage extends $pb.GeneratedMessage {
  factory NotifyMessage({
    $fixnum.Int64? id,
    NotifyType? type,
    $core.String? targetUid,
    $core.String? conversationId,
    ConversationType? convType,
    $core.String? content,
    $fixnum.Int64? time,
    $core.String? fromUid,
  }) {
    final result = NotifyMessage._();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (targetUid != null) result.targetUid = targetUid;
    if (conversationId != null) result.conversationId = conversationId;
    if (convType != null) result.convType = convType;
    if (content != null) result.content = content;
    if (time != null) result.time = time;
    if (fromUid != null) result.fromUid = fromUid;
    return result;
  }

  NotifyMessage._();

  factory NotifyMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotifyMessage()..mergeFromBuffer(data, registry);
  factory NotifyMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotifyMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'com.snow.proto.message'),
      createEmptyInstance: NotifyMessage.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<NotifyType>(2, _omitFieldNames ? '' : 'type',
        enumValues: NotifyType.values)
    ..aOS(3, _omitFieldNames ? '' : 'targetUid', protoName: 'targetUid')
    ..aOS(4, _omitFieldNames ? '' : 'conversationId',
        protoName: 'conversationId')
    ..aE<ConversationType>(5, _omitFieldNames ? '' : 'convType',
        protoName: 'convType', enumValues: ConversationType.values)
    ..aOS(6, _omitFieldNames ? '' : 'content')
    ..a<$fixnum.Int64>(7, _omitFieldNames ? '' : 'time', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(8, _omitFieldNames ? '' : 'fromUid', protoName: 'fromUid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyMessage copyWith(void Function(NotifyMessage) updates) =>
      super.copyWith((message) => updates(message as NotifyMessage))
          as NotifyMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotifyMessage() / NotifyMessage.new instead')
  static NotifyMessage create() => NotifyMessage._();
  static $pb.GeneratedMessage $_createMessage() => NotifyMessage._();
  @$core.override
  NotifyMessage createEmptyInstance() => NotifyMessage._();
  @$core.pragma('dart2js:noInline')
  static NotifyMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotifyMessage>(
          NotifyMessage.$_createMessage);
  static NotifyMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  NotifyType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(NotifyType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetUid => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetUid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetUid() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetUid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get conversationId => $_getSZ(3);
  @$pb.TagNumber(4)
  set conversationId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConversationId() => $_has(3);
  @$pb.TagNumber(4)
  void clearConversationId() => $_clearField(4);

  @$pb.TagNumber(5)
  ConversationType get convType => $_getN(4);
  @$pb.TagNumber(5)
  set convType(ConversationType value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasConvType() => $_has(4);
  @$pb.TagNumber(5)
  void clearConvType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get content => $_getSZ(5);
  @$pb.TagNumber(6)
  set content($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasContent() => $_has(5);
  @$pb.TagNumber(6)
  void clearContent() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get time => $_getI64(6);
  @$pb.TagNumber(7)
  set time($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearTime() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get fromUid => $_getSZ(7);
  @$pb.TagNumber(8)
  set fromUid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFromUid() => $_has(7);
  @$pb.TagNumber(8)
  void clearFromUid() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
