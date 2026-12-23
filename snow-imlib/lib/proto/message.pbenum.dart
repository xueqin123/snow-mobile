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

import 'package:protobuf/protobuf.dart' as $pb;

class HeartBeatType extends $pb.ProtobufEnum {
  static const HeartBeatType PING =
      HeartBeatType._(0, _omitEnumNames ? '' : 'PING');
  static const HeartBeatType PONG =
      HeartBeatType._(1, _omitEnumNames ? '' : 'PONG');

  static const $core.List<HeartBeatType> values = <HeartBeatType>[
    PING,
    PONG,
  ];

  static final $core.List<HeartBeatType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static HeartBeatType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeartBeatType._(super.value, super.name);
}

class Code extends $pb.ProtobufEnum {
  static const Code SUCCESS = Code._(0, _omitEnumNames ? '' : 'SUCCESS');
  static const Code CLIENT_ID_REPEAT =
      Code._(1, _omitEnumNames ? '' : 'CLIENT_ID_REPEAT');
  static const Code CONVER_TYPE_INVALID =
      Code._(2, _omitEnumNames ? '' : 'CONVER_TYPE_INVALID');
  static const Code KAFKA_ERROR =
      Code._(3, _omitEnumNames ? '' : 'KAFKA_ERROR');
  static const Code CONVER_ID_INVALID =
      Code._(4, _omitEnumNames ? '' : 'CONVER_ID_INVALID');
  static const Code NO_TARGET = Code._(5, _omitEnumNames ? '' : 'NO_TARGET');
  static const Code TOKEN_INVALID =
      Code._(6, _omitEnumNames ? '' : 'TOKEN_INVALID');
  static const Code OPERATION_TYPE_INVALID =
      Code._(7, _omitEnumNames ? '' : 'OPERATION_TYPE_INVALID');

  static const $core.List<Code> values = <Code>[
    SUCCESS,
    CLIENT_ID_REPEAT,
    CONVER_TYPE_INVALID,
    KAFKA_ERROR,
    CONVER_ID_INVALID,
    NO_TARGET,
    TOKEN_INVALID,
    OPERATION_TYPE_INVALID,
  ];

  static final $core.List<Code?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static Code? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Code._(super.value, super.name);
}

/// 会话类型
class ConversationType extends $pb.ProtobufEnum {
  static const ConversationType SINGLE =
      ConversationType._(0, _omitEnumNames ? '' : 'SINGLE');
  static const ConversationType GROUP =
      ConversationType._(1, _omitEnumNames ? '' : 'GROUP');

  static const $core.List<ConversationType> values = <ConversationType>[
    SINGLE,
    GROUP,
  ];

  static final $core.List<ConversationType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ConversationType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ConversationType._(super.value, super.name);
}

class OperationType extends $pb.ProtobufEnum {
  static const OperationType DETAIL =
      OperationType._(0, _omitEnumNames ? '' : 'DETAIL');
  static const OperationType ALL =
      OperationType._(1, _omitEnumNames ? '' : 'ALL');

  static const $core.List<OperationType> values = <OperationType>[
    DETAIL,
    ALL,
  ];

  static final $core.List<OperationType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static OperationType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OperationType._(super.value, super.name);
}

class NotifyType extends $pb.ProtobufEnum {
  static const NotifyType USER = NotifyType._(0, _omitEnumNames ? '' : 'USER');
  static const NotifyType CONVERSATION =
      NotifyType._(1, _omitEnumNames ? '' : 'CONVERSATION');

  static const $core.List<NotifyType> values = <NotifyType>[
    USER,
    CONVERSATION,
  ];

  static final $core.List<NotifyType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static NotifyType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NotifyType._(super.value, super.name);
}

class SnowMessage_Type extends $pb.ProtobufEnum {
  static const SnowMessage_Type Login =
      SnowMessage_Type._(0, _omitEnumNames ? '' : 'Login');
  static const SnowMessage_Type LoginAck =
      SnowMessage_Type._(1, _omitEnumNames ? '' : 'LoginAck');
  static const SnowMessage_Type ServerInfo =
      SnowMessage_Type._(2, _omitEnumNames ? '' : 'ServerInfo');
  static const SnowMessage_Type UpDownMessage =
      SnowMessage_Type._(3, _omitEnumNames ? '' : 'UpDownMessage');
  static const SnowMessage_Type HeartBeat =
      SnowMessage_Type._(4, _omitEnumNames ? '' : 'HeartBeat');
  static const SnowMessage_Type MessageAck =
      SnowMessage_Type._(5, _omitEnumNames ? '' : 'MessageAck');
  static const SnowMessage_Type HisMessagesReq =
      SnowMessage_Type._(6, _omitEnumNames ? '' : 'HisMessagesReq');
  static const SnowMessage_Type HisMessagesAck =
      SnowMessage_Type._(7, _omitEnumNames ? '' : 'HisMessagesAck');
  static const SnowMessage_Type NotifyMessage =
      SnowMessage_Type._(8, _omitEnumNames ? '' : 'NotifyMessage');
  static const SnowMessage_Type ConversationReq =
      SnowMessage_Type._(9, _omitEnumNames ? '' : 'ConversationReq');
  static const SnowMessage_Type ConversationAck =
      SnowMessage_Type._(10, _omitEnumNames ? '' : 'ConversationAck');

  static const $core.List<SnowMessage_Type> values = <SnowMessage_Type>[
    Login,
    LoginAck,
    ServerInfo,
    UpDownMessage,
    HeartBeat,
    MessageAck,
    HisMessagesReq,
    HisMessagesAck,
    NotifyMessage,
    ConversationReq,
    ConversationAck,
  ];

  static final $core.List<SnowMessage_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static SnowMessage_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SnowMessage_Type._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
