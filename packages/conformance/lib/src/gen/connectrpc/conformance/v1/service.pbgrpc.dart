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
// Generated from connectrpc/conformance/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $0;

export 'service.pb.dart';

/// The service implemented by conformance test servers. This is implemented by
/// the reference servers, used to test clients, and is expected to be implemented
/// by test servers, since this is the service used by reference clients.
///
/// Test servers must implement the service as described.
@$pb.GrpcServiceName('connectrpc.conformance.v1.ConformanceService')
class ConformanceServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ConformanceServiceClient(super.channel, {super.options, super.interceptors});

  /// A unary operation. The request indicates the response headers and trailers
  /// and also indicates either a response message or an error to send back.
  ///
  /// Response message data is specified as bytes. The service should echo back
  /// request properties in the ConformancePayload and then include the message
  /// data in the data field.
  ///
  /// If the response_delay_ms duration is specified, the server should wait the
  /// given duration after reading the request before sending the corresponding
  /// response.
  ///
  /// Servers should allow the response definition to be unset in the request and
  /// if it is, set no response headers or trailers and return no response data.
  /// The returned payload should only contain the request info.
  $grpc.ResponseFuture<$0.UnaryResponse> unary(
    $0.UnaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unary, request, options: options);
  }

  /// A server-streaming operation. The request indicates the response headers,
  /// response messages, trailers, and an optional error to send back. The
  /// response data should be sent in the order indicated, and the server should
  /// wait between sending response messages as indicated.
  ///
  /// Response message data is specified as bytes. The service should echo back
  /// request properties in the first ConformancePayload, and then include the
  /// message data in the data field. Subsequent messages after the first one
  /// should contain only the data field.
  ///
  /// Servers should immediately send response headers on the stream before sleeping
  /// for any specified response delay and/or sending the first message so that
  /// clients can be unblocked reading response headers.
  ///
  /// If a response definition is not specified OR is specified, but response data
  /// is empty, the server should skip sending anything on the stream. When there
  /// are no responses to send, servers should throw an error if one is provided
  /// and return without error if one is not. Stream headers and trailers should
  /// still be set on the stream if provided regardless of whether a response is
  /// sent or an error is thrown.
  $grpc.ResponseStream<$0.ServerStreamResponse> serverStream(
    $0.ServerStreamRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$serverStream, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// A client-streaming operation. The first request indicates the response
  /// headers and trailers and also indicates either a response message or an
  /// error to send back.
  ///
  /// Response message data is specified as bytes. The service should echo back
  /// request properties, including all request messages in the order they were
  /// received, in the ConformancePayload and then include the message data in
  /// the data field.
  ///
  /// If the input stream is empty, the server's response will include no data,
  /// only the request properties (headers, timeout).
  ///
  /// Servers should only read the response definition from the first message in
  /// the stream and should ignore any definition set in subsequent messages.
  ///
  /// Servers should allow the response definition to be unset in the request and
  /// if it is, set no response headers or trailers and return no response data.
  /// The returned payload should only contain the request info.
  $grpc.ResponseFuture<$0.ClientStreamResponse> clientStream(
    $async.Stream<$0.ClientStreamRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$clientStream, request, options: options)
        .single;
  }

  /// A bidirectional-streaming operation. The first request indicates the response
  /// headers, response messages, trailers, and an optional error to send back.
  /// The response data should be sent in the order indicated, and the server
  /// should wait between sending response messages as indicated.
  ///
  /// Response message data is specified as bytes and should be included in the
  /// data field of the ConformancePayload in each response.
  ///
  /// Servers should send responses indicated according to the rules of half duplex
  /// vs. full duplex streams. Once all responses are sent, the server should either
  /// return an error if specified or close the stream without error.
  ///
  /// Servers should immediately send response headers on the stream before sleeping
  /// for any specified response delay and/or sending the first message so that
  /// clients can be unblocked reading response headers.
  ///
  /// If a response definition is not specified OR is specified, but response data
  /// is empty, the server should skip sending anything on the stream. Stream
  /// headers and trailers should always be set on the stream if provided
  /// regardless of whether a response is sent or an error is thrown.
  ///
  /// If the full_duplex field is true:
  /// - the handler should read one request and then send back one response, and
  ///   then alternate, reading another request and then sending back another response, etc.
  ///
  /// - if the server receives a request and has no responses to send, it
  ///   should throw the error specified in the request.
  ///
  /// - the service should echo back all request properties in the first response
  ///   including the last received request. Subsequent responses should only
  ///   echo back the last received request.
  ///
  /// - if the response_delay_ms duration is specified, the server should wait the given
  ///   duration after reading the request before sending the corresponding
  ///   response.
  ///
  /// If the full_duplex field is false:
  /// - the handler should read all requests until the client is done sending.
  ///   Once all requests are read, the server should then send back any responses
  ///   specified in the response definition.
  ///
  /// - the server should echo back all request properties, including all request
  ///   messages in the order they were received, in the first response. Subsequent
  ///   responses should only include the message data in the data field.
  ///
  /// - if the response_delay_ms duration is specified, the server should wait that
  ///   long in between sending each response message.
  $grpc.ResponseStream<$0.BidiStreamResponse> bidiStream(
    $async.Stream<$0.BidiStreamRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$bidiStream, request, options: options);
  }

  /// A unary endpoint that the server should not implement and should instead
  /// return an unimplemented error when invoked.
  $grpc.ResponseFuture<$0.UnimplementedResponse> unimplemented(
    $0.UnimplementedRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unimplemented, request, options: options);
  }

  /// A unary endpoint denoted as having no side effects (i.e. idempotent).
  /// Implementations should use an HTTP GET when invoking this endpoint and
  /// leverage query parameters to send data.
  $grpc.ResponseFuture<$0.IdempotentUnaryResponse> idempotentUnary(
    $0.IdempotentUnaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$idempotentUnary, request, options: options);
  }

  // method descriptors

  static final _$unary = $grpc.ClientMethod<$0.UnaryRequest, $0.UnaryResponse>(
      '/connectrpc.conformance.v1.ConformanceService/Unary',
      ($0.UnaryRequest value) => value.writeToBuffer(),
      $0.UnaryResponse.fromBuffer);
  static final _$serverStream =
      $grpc.ClientMethod<$0.ServerStreamRequest, $0.ServerStreamResponse>(
          '/connectrpc.conformance.v1.ConformanceService/ServerStream',
          ($0.ServerStreamRequest value) => value.writeToBuffer(),
          $0.ServerStreamResponse.fromBuffer);
  static final _$clientStream =
      $grpc.ClientMethod<$0.ClientStreamRequest, $0.ClientStreamResponse>(
          '/connectrpc.conformance.v1.ConformanceService/ClientStream',
          ($0.ClientStreamRequest value) => value.writeToBuffer(),
          $0.ClientStreamResponse.fromBuffer);
  static final _$bidiStream =
      $grpc.ClientMethod<$0.BidiStreamRequest, $0.BidiStreamResponse>(
          '/connectrpc.conformance.v1.ConformanceService/BidiStream',
          ($0.BidiStreamRequest value) => value.writeToBuffer(),
          $0.BidiStreamResponse.fromBuffer);
  static final _$unimplemented =
      $grpc.ClientMethod<$0.UnimplementedRequest, $0.UnimplementedResponse>(
          '/connectrpc.conformance.v1.ConformanceService/Unimplemented',
          ($0.UnimplementedRequest value) => value.writeToBuffer(),
          $0.UnimplementedResponse.fromBuffer);
  static final _$idempotentUnary =
      $grpc.ClientMethod<$0.IdempotentUnaryRequest, $0.IdempotentUnaryResponse>(
          '/connectrpc.conformance.v1.ConformanceService/IdempotentUnary',
          ($0.IdempotentUnaryRequest value) => value.writeToBuffer(),
          $0.IdempotentUnaryResponse.fromBuffer);
}

@$pb.GrpcServiceName('connectrpc.conformance.v1.ConformanceService')
abstract class ConformanceServiceBase extends $grpc.Service {
  $core.String get $name => 'connectrpc.conformance.v1.ConformanceService';

  ConformanceServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.UnaryRequest, $0.UnaryResponse>(
        'Unary',
        unary_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UnaryRequest.fromBuffer(value),
        ($0.UnaryResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ServerStreamRequest, $0.ServerStreamResponse>(
            'ServerStream',
            serverStream_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.ServerStreamRequest.fromBuffer(value),
            ($0.ServerStreamResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ClientStreamRequest, $0.ClientStreamResponse>(
            'ClientStream',
            clientStream,
            true,
            false,
            ($core.List<$core.int> value) =>
                $0.ClientStreamRequest.fromBuffer(value),
            ($0.ClientStreamResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BidiStreamRequest, $0.BidiStreamResponse>(
        'BidiStream',
        bidiStream,
        true,
        true,
        ($core.List<$core.int> value) => $0.BidiStreamRequest.fromBuffer(value),
        ($0.BidiStreamResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UnimplementedRequest, $0.UnimplementedResponse>(
            'Unimplemented',
            unimplemented_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.UnimplementedRequest.fromBuffer(value),
            ($0.UnimplementedResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IdempotentUnaryRequest,
            $0.IdempotentUnaryResponse>(
        'IdempotentUnary',
        idempotentUnary_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.IdempotentUnaryRequest.fromBuffer(value),
        ($0.IdempotentUnaryResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.UnaryResponse> unary_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UnaryRequest> $request) async {
    return unary($call, await $request);
  }

  $async.Future<$0.UnaryResponse> unary(
      $grpc.ServiceCall call, $0.UnaryRequest request);

  $async.Stream<$0.ServerStreamResponse> serverStream_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ServerStreamRequest> $request) async* {
    yield* serverStream($call, await $request);
  }

  $async.Stream<$0.ServerStreamResponse> serverStream(
      $grpc.ServiceCall call, $0.ServerStreamRequest request);

  $async.Future<$0.ClientStreamResponse> clientStream(
      $grpc.ServiceCall call, $async.Stream<$0.ClientStreamRequest> request);

  $async.Stream<$0.BidiStreamResponse> bidiStream(
      $grpc.ServiceCall call, $async.Stream<$0.BidiStreamRequest> request);

  $async.Future<$0.UnimplementedResponse> unimplemented_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UnimplementedRequest> $request) async {
    return unimplemented($call, await $request);
  }

  $async.Future<$0.UnimplementedResponse> unimplemented(
      $grpc.ServiceCall call, $0.UnimplementedRequest request);

  $async.Future<$0.IdempotentUnaryResponse> idempotentUnary_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.IdempotentUnaryRequest> $request) async {
    return idempotentUnary($call, await $request);
  }

  $async.Future<$0.IdempotentUnaryResponse> idempotentUnary(
      $grpc.ServiceCall call, $0.IdempotentUnaryRequest request);
}
