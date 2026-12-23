// This is a generated file - do not edit.
//
// Generated from message.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use heartBeatTypeDescriptor instead')
const HeartBeatType$json = {
  '1': 'HeartBeatType',
  '2': [
    {'1': 'PING', '2': 0},
    {'1': 'PONG', '2': 1},
  ],
};

/// Descriptor for `HeartBeatType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List heartBeatTypeDescriptor =
    $convert.base64Decode('Cg1IZWFydEJlYXRUeXBlEggKBFBJTkcQABIICgRQT05HEAE=');

@$core.Deprecated('Use codeDescriptor instead')
const Code$json = {
  '1': 'Code',
  '2': [
    {'1': 'SUCCESS', '2': 0},
    {'1': 'CLIENT_ID_REPEAT', '2': 1},
    {'1': 'CONVER_TYPE_INVALID', '2': 2},
    {'1': 'KAFKA_ERROR', '2': 3},
    {'1': 'CONVER_ID_INVALID', '2': 4},
    {'1': 'NO_TARGET', '2': 5},
    {'1': 'TOKEN_INVALID', '2': 6},
    {'1': 'OPERATION_TYPE_INVALID', '2': 7},
  ],
};

/// Descriptor for `Code`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List codeDescriptor = $convert.base64Decode(
    'CgRDb2RlEgsKB1NVQ0NFU1MQABIUChBDTElFTlRfSURfUkVQRUFUEAESFwoTQ09OVkVSX1RZUE'
    'VfSU5WQUxJRBACEg8KC0tBRktBX0VSUk9SEAMSFQoRQ09OVkVSX0lEX0lOVkFMSUQQBBINCglO'
    'T19UQVJHRVQQBRIRCg1UT0tFTl9JTlZBTElEEAYSGgoWT1BFUkFUSU9OX1RZUEVfSU5WQUxJRB'
    'AH');

@$core.Deprecated('Use conversationTypeDescriptor instead')
const ConversationType$json = {
  '1': 'ConversationType',
  '2': [
    {'1': 'SINGLE', '2': 0},
    {'1': 'GROUP', '2': 1},
  ],
};

/// Descriptor for `ConversationType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List conversationTypeDescriptor = $convert
    .base64Decode('ChBDb252ZXJzYXRpb25UeXBlEgoKBlNJTkdMRRAAEgkKBUdST1VQEAE=');

@$core.Deprecated('Use operationTypeDescriptor instead')
const OperationType$json = {
  '1': 'OperationType',
  '2': [
    {'1': 'DETAIL', '2': 0},
    {'1': 'ALL', '2': 1},
  ],
};

/// Descriptor for `OperationType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List operationTypeDescriptor =
    $convert.base64Decode('Cg1PcGVyYXRpb25UeXBlEgoKBkRFVEFJTBAAEgcKA0FMTBAB');

@$core.Deprecated('Use notifyTypeDescriptor instead')
const NotifyType$json = {
  '1': 'NotifyType',
  '2': [
    {'1': 'USER', '2': 0},
    {'1': 'CONVERSATION', '2': 1},
  ],
};

/// Descriptor for `NotifyType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List notifyTypeDescriptor = $convert
    .base64Decode('CgpOb3RpZnlUeXBlEggKBFVTRVIQABIQCgxDT05WRVJTQVRJT04QAQ==');

@$core.Deprecated('Use snowMessageDescriptor instead')
const SnowMessage$json = {
  '1': 'SnowMessage',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.SnowMessage.Type',
      '10': 'type'
    },
    {
      '1': 'login',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.Login',
      '9': 0,
      '10': 'login'
    },
    {
      '1': 'loginAck',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.LoginAck',
      '9': 0,
      '10': 'loginAck'
    },
    {
      '1': 'serverInfo',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.ServerInfo',
      '9': 0,
      '10': 'serverInfo'
    },
    {
      '1': 'upDownMessage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.UpDownMessage',
      '9': 0,
      '10': 'upDownMessage'
    },
    {
      '1': 'heartBeat',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.HeartBeat',
      '9': 0,
      '10': 'heartBeat'
    },
    {
      '1': 'messageAck',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.MessageAck',
      '9': 0,
      '10': 'messageAck'
    },
    {
      '1': 'hisMessagesReq',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.HisMessagesReq',
      '9': 0,
      '10': 'hisMessagesReq'
    },
    {
      '1': 'hisMessagesAck',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.HisMessagesAck',
      '9': 0,
      '10': 'hisMessagesAck'
    },
    {
      '1': 'notifyMessage',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.NotifyMessage',
      '9': 0,
      '10': 'notifyMessage'
    },
    {
      '1': 'conversationReq',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.ConversationReq',
      '9': 0,
      '10': 'conversationReq'
    },
    {
      '1': 'conversationAck',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.ConversationAck',
      '9': 0,
      '10': 'conversationAck'
    },
  ],
  '4': [SnowMessage_Type$json],
  '8': [
    {'1': 'data'},
  ],
};

@$core.Deprecated('Use snowMessageDescriptor instead')
const SnowMessage_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'Login', '2': 0},
    {'1': 'LoginAck', '2': 1},
    {'1': 'ServerInfo', '2': 2},
    {'1': 'UpDownMessage', '2': 3},
    {'1': 'HeartBeat', '2': 4},
    {'1': 'MessageAck', '2': 5},
    {'1': 'HisMessagesReq', '2': 6},
    {'1': 'HisMessagesAck', '2': 7},
    {'1': 'NotifyMessage', '2': 8},
    {'1': 'ConversationReq', '2': 9},
    {'1': 'ConversationAck', '2': 10},
  ],
};

/// Descriptor for `SnowMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List snowMessageDescriptor = $convert.base64Decode(
    'CgtTbm93TWVzc2FnZRI8CgR0eXBlGAEgASgOMiguY29tLnNub3cucHJvdG8ubWVzc2FnZS5Tbm'
    '93TWVzc2FnZS5UeXBlUgR0eXBlEjUKBWxvZ2luGAIgASgLMh0uY29tLnNub3cucHJvdG8ubWVz'
    'c2FnZS5Mb2dpbkgAUgVsb2dpbhI+Cghsb2dpbkFjaxgDIAEoCzIgLmNvbS5zbm93LnByb3RvLm'
    '1lc3NhZ2UuTG9naW5BY2tIAFIIbG9naW5BY2sSRAoKc2VydmVySW5mbxgEIAEoCzIiLmNvbS5z'
    'bm93LnByb3RvLm1lc3NhZ2UuU2VydmVySW5mb0gAUgpzZXJ2ZXJJbmZvEk0KDXVwRG93bk1lc3'
    'NhZ2UYBSABKAsyJS5jb20uc25vdy5wcm90by5tZXNzYWdlLlVwRG93bk1lc3NhZ2VIAFINdXBE'
    'b3duTWVzc2FnZRJBCgloZWFydEJlYXQYBiABKAsyIS5jb20uc25vdy5wcm90by5tZXNzYWdlLk'
    'hlYXJ0QmVhdEgAUgloZWFydEJlYXQSRAoKbWVzc2FnZUFjaxgHIAEoCzIiLmNvbS5zbm93LnBy'
    'b3RvLm1lc3NhZ2UuTWVzc2FnZUFja0gAUgptZXNzYWdlQWNrElAKDmhpc01lc3NhZ2VzUmVxGA'
    'ggASgLMiYuY29tLnNub3cucHJvdG8ubWVzc2FnZS5IaXNNZXNzYWdlc1JlcUgAUg5oaXNNZXNz'
    'YWdlc1JlcRJQCg5oaXNNZXNzYWdlc0FjaxgJIAEoCzImLmNvbS5zbm93LnByb3RvLm1lc3NhZ2'
    'UuSGlzTWVzc2FnZXNBY2tIAFIOaGlzTWVzc2FnZXNBY2sSTQoNbm90aWZ5TWVzc2FnZRgKIAEo'
    'CzIlLmNvbS5zbm93LnByb3RvLm1lc3NhZ2UuTm90aWZ5TWVzc2FnZUgAUg1ub3RpZnlNZXNzYW'
    'dlElMKD2NvbnZlcnNhdGlvblJlcRgLIAEoCzInLmNvbS5zbm93LnByb3RvLm1lc3NhZ2UuQ29u'
    'dmVyc2F0aW9uUmVxSABSD2NvbnZlcnNhdGlvblJlcRJTCg9jb252ZXJzYXRpb25BY2sYDCABKA'
    'syJy5jb20uc25vdy5wcm90by5tZXNzYWdlLkNvbnZlcnNhdGlvbkFja0gAUg9jb252ZXJzYXRp'
    'b25BY2sixgEKBFR5cGUSCQoFTG9naW4QABIMCghMb2dpbkFjaxABEg4KClNlcnZlckluZm8QAh'
    'IRCg1VcERvd25NZXNzYWdlEAMSDQoJSGVhcnRCZWF0EAQSDgoKTWVzc2FnZUFjaxAFEhIKDkhp'
    'c01lc3NhZ2VzUmVxEAYSEgoOSGlzTWVzc2FnZXNBY2sQBxIRCg1Ob3RpZnlNZXNzYWdlEAgSEw'
    'oPQ29udmVyc2F0aW9uUmVxEAkSEwoPQ29udmVyc2F0aW9uQWNrEApCBgoEZGF0YQ==');

@$core.Deprecated('Use loginDescriptor instead')
const Login$json = {
  '1': 'Login',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'uid', '3': 2, '4': 1, '5': 9, '10': 'uid'},
    {'1': 'token', '3': 3, '4': 1, '5': 9, '10': 'token'},
  ],
};

/// Descriptor for `Login`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginDescriptor = $convert.base64Decode(
    'CgVMb2dpbhIOCgJpZBgBIAEoBFICaWQSEAoDdWlkGAIgASgJUgN1aWQSFAoFdG9rZW4YAyABKA'
    'lSBXRva2Vu');

@$core.Deprecated('Use loginAckDescriptor instead')
const LoginAck$json = {
  '1': 'LoginAck',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {
      '1': 'code',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.Code',
      '10': 'code'
    },
    {'1': 'msg', '3': 3, '4': 1, '5': 9, '10': 'msg'},
    {'1': 'time', '3': 4, '4': 1, '5': 4, '10': 'time'},
  ],
};

/// Descriptor for `LoginAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginAckDescriptor = $convert.base64Decode(
    'CghMb2dpbkFjaxIOCgJpZBgBIAEoBFICaWQSMAoEY29kZRgCIAEoDjIcLmNvbS5zbm93LnByb3'
    'RvLm1lc3NhZ2UuQ29kZVIEY29kZRIQCgNtc2cYAyABKAlSA21zZxISCgR0aW1lGAQgASgEUgR0'
    'aW1l');

@$core.Deprecated('Use serverInfoDescriptor instead')
const ServerInfo$json = {
  '1': 'ServerInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'ip', '3': 2, '4': 1, '5': 9, '10': 'ip'},
    {'1': 'port', '3': 3, '4': 1, '5': 13, '10': 'port'},
  ],
};

/// Descriptor for `ServerInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serverInfoDescriptor = $convert.base64Decode(
    'CgpTZXJ2ZXJJbmZvEg4KAmlkGAEgASgEUgJpZBIOCgJpcBgCIAEoCVICaXASEgoEcG9ydBgDIA'
    'EoDVIEcG9ydA==');

@$core.Deprecated('Use upDownMessageDescriptor instead')
const UpDownMessage$json = {
  '1': 'UpDownMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'cid', '3': 2, '4': 1, '5': 4, '10': 'cid'},
    {'1': 'fromUid', '3': 3, '4': 1, '5': 9, '10': 'fromUid'},
    {'1': 'targetUid', '3': 4, '4': 1, '5': 9, '10': 'targetUid'},
    {'1': 'groupId', '3': 5, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'conversationId', '3': 6, '4': 1, '5': 9, '10': 'conversationId'},
    {
      '1': 'conversationType',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.ConversationType',
      '10': 'conversationType'
    },
    {
      '1': 'content',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.MessageContent',
      '10': 'content'
    },
  ],
};

/// Descriptor for `UpDownMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upDownMessageDescriptor = $convert.base64Decode(
    'Cg1VcERvd25NZXNzYWdlEg4KAmlkGAEgASgEUgJpZBIQCgNjaWQYAiABKARSA2NpZBIYCgdmcm'
    '9tVWlkGAMgASgJUgdmcm9tVWlkEhwKCXRhcmdldFVpZBgEIAEoCVIJdGFyZ2V0VWlkEhgKB2dy'
    'b3VwSWQYBSABKAlSB2dyb3VwSWQSJgoOY29udmVyc2F0aW9uSWQYBiABKAlSDmNvbnZlcnNhdG'
    'lvbklkElQKEGNvbnZlcnNhdGlvblR5cGUYByABKA4yKC5jb20uc25vdy5wcm90by5tZXNzYWdl'
    'LkNvbnZlcnNhdGlvblR5cGVSEGNvbnZlcnNhdGlvblR5cGUSQAoHY29udGVudBgIIAEoCzImLm'
    'NvbS5zbm93LnByb3RvLm1lc3NhZ2UuTWVzc2FnZUNvbnRlbnRSB2NvbnRlbnQ=');

@$core.Deprecated('Use heartBeatDescriptor instead')
const HeartBeat$json = {
  '1': 'HeartBeat',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {
      '1': 'heartBeatType',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.HeartBeatType',
      '10': 'heartBeatType'
    },
  ],
};

/// Descriptor for `HeartBeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List heartBeatDescriptor = $convert.base64Decode(
    'CglIZWFydEJlYXQSDgoCaWQYASABKARSAmlkEksKDWhlYXJ0QmVhdFR5cGUYAiABKA4yJS5jb2'
    '0uc25vdy5wcm90by5tZXNzYWdlLkhlYXJ0QmVhdFR5cGVSDWhlYXJ0QmVhdFR5cGU=');

@$core.Deprecated('Use messageAckDescriptor instead')
const MessageAck$json = {
  '1': 'MessageAck',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'cid', '3': 2, '4': 1, '5': 4, '10': 'cid'},
    {'1': 'targetUid', '3': 3, '4': 1, '5': 9, '10': 'targetUid'},
    {'1': 'conversationId', '3': 4, '4': 1, '5': 9, '10': 'conversationId'},
    {'1': 'time', '3': 5, '4': 1, '5': 4, '10': 'time'},
    {
      '1': 'code',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.Code',
      '10': 'code'
    },
  ],
};

/// Descriptor for `MessageAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageAckDescriptor = $convert.base64Decode(
    'CgpNZXNzYWdlQWNrEg4KAmlkGAEgASgEUgJpZBIQCgNjaWQYAiABKARSA2NpZBIcCgl0YXJnZX'
    'RVaWQYAyABKAlSCXRhcmdldFVpZBImCg5jb252ZXJzYXRpb25JZBgEIAEoCVIOY29udmVyc2F0'
    'aW9uSWQSEgoEdGltZRgFIAEoBFIEdGltZRIwCgRjb2RlGAYgASgOMhwuY29tLnNub3cucHJvdG'
    '8ubWVzc2FnZS5Db2RlUgRjb2Rl');

@$core.Deprecated('Use messageContentDescriptor instead')
const MessageContent$json = {
  '1': 'MessageContent',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'uid', '3': 2, '4': 1, '5': 9, '10': 'uid'},
    {'1': 'type', '3': 3, '4': 1, '5': 9, '10': 'type'},
    {'1': 'content', '3': 4, '4': 1, '5': 9, '10': 'content'},
    {'1': 'time', '3': 5, '4': 1, '5': 4, '10': 'time'},
  ],
};

/// Descriptor for `MessageContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageContentDescriptor = $convert.base64Decode(
    'Cg5NZXNzYWdlQ29udGVudBIOCgJpZBgBIAEoBFICaWQSEAoDdWlkGAIgASgJUgN1aWQSEgoEdH'
    'lwZRgDIAEoCVIEdHlwZRIYCgdjb250ZW50GAQgASgJUgdjb250ZW50EhIKBHRpbWUYBSABKARS'
    'BHRpbWU=');

@$core.Deprecated('Use hisMessagesReqDescriptor instead')
const HisMessagesReq$json = {
  '1': 'HisMessagesReq',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'conversationId', '3': 2, '4': 1, '5': 9, '10': 'conversationId'},
    {'1': 'beginId', '3': 3, '4': 1, '5': 4, '10': 'beginId'},
  ],
};

/// Descriptor for `HisMessagesReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hisMessagesReqDescriptor = $convert.base64Decode(
    'Cg5IaXNNZXNzYWdlc1JlcRIOCgJpZBgBIAEoBFICaWQSJgoOY29udmVyc2F0aW9uSWQYAiABKA'
    'lSDmNvbnZlcnNhdGlvbklkEhgKB2JlZ2luSWQYAyABKARSB2JlZ2luSWQ=');

@$core.Deprecated('Use hisMessagesAckDescriptor instead')
const HisMessagesAck$json = {
  '1': 'HisMessagesAck',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'conversationId', '3': 2, '4': 1, '5': 9, '10': 'conversationId'},
    {
      '1': 'convType',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.ConversationType',
      '10': 'convType'
    },
    {
      '1': 'messageList',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.com.snow.proto.message.MessageContent',
      '10': 'messageList'
    },
    {'1': 'unReadCount', '3': 5, '4': 1, '5': 4, '10': 'unReadCount'},
  ],
};

/// Descriptor for `HisMessagesAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hisMessagesAckDescriptor = $convert.base64Decode(
    'Cg5IaXNNZXNzYWdlc0FjaxIOCgJpZBgBIAEoBFICaWQSJgoOY29udmVyc2F0aW9uSWQYAiABKA'
    'lSDmNvbnZlcnNhdGlvbklkEkQKCGNvbnZUeXBlGAMgASgOMiguY29tLnNub3cucHJvdG8ubWVz'
    'c2FnZS5Db252ZXJzYXRpb25UeXBlUghjb252VHlwZRJICgttZXNzYWdlTGlzdBgEIAMoCzImLm'
    'NvbS5zbm93LnByb3RvLm1lc3NhZ2UuTWVzc2FnZUNvbnRlbnRSC21lc3NhZ2VMaXN0EiAKC3Vu'
    'UmVhZENvdW50GAUgASgEUgt1blJlYWRDb3VudA==');

@$core.Deprecated('Use conversationReqDescriptor instead')
const ConversationReq$json = {
  '1': 'ConversationReq',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {
      '1': 'type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.OperationType',
      '10': 'type'
    },
    {'1': 'conversationId', '3': 3, '4': 1, '5': 9, '10': 'conversationId'},
  ],
};

/// Descriptor for `ConversationReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationReqDescriptor = $convert.base64Decode(
    'Cg9Db252ZXJzYXRpb25SZXESDgoCaWQYASABKARSAmlkEjkKBHR5cGUYAiABKA4yJS5jb20uc2'
    '5vdy5wcm90by5tZXNzYWdlLk9wZXJhdGlvblR5cGVSBHR5cGUSJgoOY29udmVyc2F0aW9uSWQY'
    'AyABKAlSDmNvbnZlcnNhdGlvbklk');

@$core.Deprecated('Use conversationAckDescriptor instead')
const ConversationAck$json = {
  '1': 'ConversationAck',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {
      '1': 'code',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.Code',
      '10': 'code'
    },
    {'1': 'time', '3': 4, '4': 1, '5': 4, '10': 'time'},
    {
      '1': 'conversationInfo',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.ConversationInfo',
      '10': 'conversationInfo'
    },
    {
      '1': 'conversationList',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.com.snow.proto.message.ConversationInfo',
      '10': 'conversationList'
    },
  ],
};

/// Descriptor for `ConversationAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationAckDescriptor = $convert.base64Decode(
    'Cg9Db252ZXJzYXRpb25BY2sSDgoCaWQYASABKARSAmlkEjAKBGNvZGUYAyABKA4yHC5jb20uc2'
    '5vdy5wcm90by5tZXNzYWdlLkNvZGVSBGNvZGUSEgoEdGltZRgEIAEoBFIEdGltZRJUChBjb252'
    'ZXJzYXRpb25JbmZvGAUgASgLMiguY29tLnNub3cucHJvdG8ubWVzc2FnZS5Db252ZXJzYXRpb2'
    '5JbmZvUhBjb252ZXJzYXRpb25JbmZvElQKEGNvbnZlcnNhdGlvbkxpc3QYBiADKAsyKC5jb20u'
    'c25vdy5wcm90by5tZXNzYWdlLkNvbnZlcnNhdGlvbkluZm9SEGNvbnZlcnNhdGlvbkxpc3Q=');

@$core.Deprecated('Use conversationInfoDescriptor instead')
const ConversationInfo$json = {
  '1': 'ConversationInfo',
  '2': [
    {'1': 'conversationId', '3': 1, '4': 1, '5': 9, '10': 'conversationId'},
    {
      '1': 'type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.ConversationType',
      '10': 'type'
    },
    {'1': 'uidList', '3': 3, '4': 3, '5': 9, '10': 'uidList'},
    {'1': 'groupId', '3': 4, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'readMsgId', '3': 5, '4': 1, '5': 4, '10': 'readMsgId'},
    {
      '1': 'lastContent',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.com.snow.proto.message.MessageContent',
      '10': 'lastContent'
    },
    {'1': 'time', '3': 7, '4': 1, '5': 4, '10': 'time'},
  ],
};

/// Descriptor for `ConversationInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationInfoDescriptor = $convert.base64Decode(
    'ChBDb252ZXJzYXRpb25JbmZvEiYKDmNvbnZlcnNhdGlvbklkGAEgASgJUg5jb252ZXJzYXRpb2'
    '5JZBI8CgR0eXBlGAIgASgOMiguY29tLnNub3cucHJvdG8ubWVzc2FnZS5Db252ZXJzYXRpb25U'
    'eXBlUgR0eXBlEhgKB3VpZExpc3QYAyADKAlSB3VpZExpc3QSGAoHZ3JvdXBJZBgEIAEoCVIHZ3'
    'JvdXBJZBIcCglyZWFkTXNnSWQYBSABKARSCXJlYWRNc2dJZBJICgtsYXN0Q29udGVudBgGIAEo'
    'CzImLmNvbS5zbm93LnByb3RvLm1lc3NhZ2UuTWVzc2FnZUNvbnRlbnRSC2xhc3RDb250ZW50Eh'
    'IKBHRpbWUYByABKARSBHRpbWU=');

@$core.Deprecated('Use notifyMessageDescriptor instead')
const NotifyMessage$json = {
  '1': 'NotifyMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {
      '1': 'type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.NotifyType',
      '10': 'type'
    },
    {'1': 'targetUid', '3': 3, '4': 1, '5': 9, '10': 'targetUid'},
    {'1': 'conversationId', '3': 4, '4': 1, '5': 9, '10': 'conversationId'},
    {
      '1': 'convType',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.com.snow.proto.message.ConversationType',
      '10': 'convType'
    },
    {'1': 'content', '3': 6, '4': 1, '5': 9, '10': 'content'},
    {'1': 'time', '3': 7, '4': 1, '5': 4, '10': 'time'},
    {'1': 'fromUid', '3': 8, '4': 1, '5': 9, '10': 'fromUid'},
  ],
};

/// Descriptor for `NotifyMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notifyMessageDescriptor = $convert.base64Decode(
    'Cg1Ob3RpZnlNZXNzYWdlEg4KAmlkGAEgASgEUgJpZBI2CgR0eXBlGAIgASgOMiIuY29tLnNub3'
    'cucHJvdG8ubWVzc2FnZS5Ob3RpZnlUeXBlUgR0eXBlEhwKCXRhcmdldFVpZBgDIAEoCVIJdGFy'
    'Z2V0VWlkEiYKDmNvbnZlcnNhdGlvbklkGAQgASgJUg5jb252ZXJzYXRpb25JZBJECghjb252VH'
    'lwZRgFIAEoDjIoLmNvbS5zbm93LnByb3RvLm1lc3NhZ2UuQ29udmVyc2F0aW9uVHlwZVIIY29u'
    'dlR5cGUSGAoHY29udGVudBgGIAEoCVIHY29udGVudBISCgR0aW1lGAcgASgEUgR0aW1lEhgKB2'
    'Zyb21VaWQYCCABKAlSB2Zyb21VaWQ=');
