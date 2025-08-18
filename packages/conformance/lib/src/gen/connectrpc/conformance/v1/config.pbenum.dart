// Copyright 2024-2025 The Connect Authors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

// This is a generated file - do not edit.
//
// Generated from connectrpc/conformance/v1/config.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

enum HTTPVersion implements $pb.ProtobufEnum {
  HTTP_VERSION_UNSPECIFIED(0, _omitEnumNames ? '' : 'HTTP_VERSION_UNSPECIFIED'),

  HTTP_VERSION_1(1, _omitEnumNames ? '' : 'HTTP_VERSION_1'),

  HTTP_VERSION_2(2, _omitEnumNames ? '' : 'HTTP_VERSION_2'),

  HTTP_VERSION_3(3, _omitEnumNames ? '' : 'HTTP_VERSION_3'),
  ;

  static final $core.Map<$core.int, HTTPVersion> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static HTTPVersion? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const HTTPVersion(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

enum Protocol implements $pb.ProtobufEnum {
  PROTOCOL_UNSPECIFIED(0, _omitEnumNames ? '' : 'PROTOCOL_UNSPECIFIED'),

  PROTOCOL_CONNECT(1, _omitEnumNames ? '' : 'PROTOCOL_CONNECT'),

  PROTOCOL_GRPC(2, _omitEnumNames ? '' : 'PROTOCOL_GRPC'),

  PROTOCOL_GRPC_WEB(3, _omitEnumNames ? '' : 'PROTOCOL_GRPC_WEB'),
  ;

  static final $core.Map<$core.int, Protocol> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static Protocol? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const Protocol(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

enum Codec implements $pb.ProtobufEnum {
  CODEC_UNSPECIFIED(0, _omitEnumNames ? '' : 'CODEC_UNSPECIFIED'),

  CODEC_PROTO(1, _omitEnumNames ? '' : 'CODEC_PROTO'),

  CODEC_JSON(2, _omitEnumNames ? '' : 'CODEC_JSON'),

  @$core.Deprecated('This enum value is deprecated')
  CODEC_TEXT(3, _omitEnumNames ? '' : 'CODEC_TEXT'),
  ;

  static final $core.Map<$core.int, Codec> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static Codec? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const Codec(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

enum Compression implements $pb.ProtobufEnum {
  COMPRESSION_UNSPECIFIED(0, _omitEnumNames ? '' : 'COMPRESSION_UNSPECIFIED'),

  COMPRESSION_IDENTITY(1, _omitEnumNames ? '' : 'COMPRESSION_IDENTITY'),

  COMPRESSION_GZIP(2, _omitEnumNames ? '' : 'COMPRESSION_GZIP'),

  COMPRESSION_BR(3, _omitEnumNames ? '' : 'COMPRESSION_BR'),

  COMPRESSION_ZSTD(4, _omitEnumNames ? '' : 'COMPRESSION_ZSTD'),

  COMPRESSION_DEFLATE(5, _omitEnumNames ? '' : 'COMPRESSION_DEFLATE'),

  COMPRESSION_SNAPPY(6, _omitEnumNames ? '' : 'COMPRESSION_SNAPPY'),
  ;

  static final $core.Map<$core.int, Compression> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static Compression? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const Compression(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

enum StreamType implements $pb.ProtobufEnum {
  STREAM_TYPE_UNSPECIFIED(0, _omitEnumNames ? '' : 'STREAM_TYPE_UNSPECIFIED'),

  STREAM_TYPE_UNARY(1, _omitEnumNames ? '' : 'STREAM_TYPE_UNARY'),

  STREAM_TYPE_CLIENT_STREAM(
      2, _omitEnumNames ? '' : 'STREAM_TYPE_CLIENT_STREAM'),

  STREAM_TYPE_SERVER_STREAM(
      3, _omitEnumNames ? '' : 'STREAM_TYPE_SERVER_STREAM'),

  STREAM_TYPE_HALF_DUPLEX_BIDI_STREAM(
      4, _omitEnumNames ? '' : 'STREAM_TYPE_HALF_DUPLEX_BIDI_STREAM'),

  STREAM_TYPE_FULL_DUPLEX_BIDI_STREAM(
      5, _omitEnumNames ? '' : 'STREAM_TYPE_FULL_DUPLEX_BIDI_STREAM'),
  ;

  static final $core.Map<$core.int, StreamType> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static StreamType? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const StreamType(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

enum Code implements $pb.ProtobufEnum {
  CODE_UNSPECIFIED(0, _omitEnumNames ? '' : 'CODE_UNSPECIFIED'),

  CODE_CANCELED(1, _omitEnumNames ? '' : 'CODE_CANCELED'),

  CODE_UNKNOWN(2, _omitEnumNames ? '' : 'CODE_UNKNOWN'),

  CODE_INVALID_ARGUMENT(3, _omitEnumNames ? '' : 'CODE_INVALID_ARGUMENT'),

  CODE_DEADLINE_EXCEEDED(4, _omitEnumNames ? '' : 'CODE_DEADLINE_EXCEEDED'),

  CODE_NOT_FOUND(5, _omitEnumNames ? '' : 'CODE_NOT_FOUND'),

  CODE_ALREADY_EXISTS(6, _omitEnumNames ? '' : 'CODE_ALREADY_EXISTS'),

  CODE_PERMISSION_DENIED(7, _omitEnumNames ? '' : 'CODE_PERMISSION_DENIED'),

  CODE_RESOURCE_EXHAUSTED(8, _omitEnumNames ? '' : 'CODE_RESOURCE_EXHAUSTED'),

  CODE_FAILED_PRECONDITION(9, _omitEnumNames ? '' : 'CODE_FAILED_PRECONDITION'),

  CODE_ABORTED(10, _omitEnumNames ? '' : 'CODE_ABORTED'),

  CODE_OUT_OF_RANGE(11, _omitEnumNames ? '' : 'CODE_OUT_OF_RANGE'),

  CODE_UNIMPLEMENTED(12, _omitEnumNames ? '' : 'CODE_UNIMPLEMENTED'),

  CODE_INTERNAL(13, _omitEnumNames ? '' : 'CODE_INTERNAL'),

  CODE_UNAVAILABLE(14, _omitEnumNames ? '' : 'CODE_UNAVAILABLE'),

  CODE_DATA_LOSS(15, _omitEnumNames ? '' : 'CODE_DATA_LOSS'),

  CODE_UNAUTHENTICATED(16, _omitEnumNames ? '' : 'CODE_UNAUTHENTICATED'),
  ;

  static final $core.Map<$core.int, Code> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static Code? valueOf($core.int value) => _byValue[value];

  @$core.override
  final $core.int value;

  @$core.override
  final $core.String name;

  const Code(this.value, this.name);

  /// Returns this enum's [name] or the [value] if names are not represented.
  @$core.override
  $core.String toString() => name == '' ? value.toString() : name;
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
