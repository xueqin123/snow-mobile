import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:crypto/crypto.dart';
import 'package:mime/mime.dart';

/// 腾讯云对象存储工具类
class Cos {
  Dio dio = Dio();
  String id;
  String key;
  String host;
  String token;
  Cos(this.id, this.key, this.host, this.token);

  Future<String> upload(String path, List<int> bytes, {Map<String, String>? params, Map<String, String>? headers, Function(int, int)? progress}) async {
    String url = host + path;
    params = params ?? Map<String, String>();
    String mimeType = lookupMimeType(path) ?? '';
    print("upload path:$path mimeType:$mimeType");
    Options options = Options();
    options.headers = headers ?? Map<String, String>();
    options.headers![Headers.contentLengthHeader] = bytes.length.toString();
    options.headers!['Authorization'] = sign('put', path, headers: options.headers, params: params);
    options.headers![Headers.contentTypeHeader] = mimeType;
    options.headers!['x-cos-security-token'] = token;
    try {
      Response response = await dio.put(url,
          data: Stream.fromIterable(bytes.map((e) => [e])),
          onSendProgress: progress ??
              (int count, int total) {
                double progress = (count / total) * 100;
                if (progress % 5 == 0) print('上传进度---> ${progress.round()}%');
              },
          queryParameters: params,
          options: options);
      return response.statusCode == 200 ? url : '';
    } on DioException catch (e) {
      print('Error: $e');
      return '';
    }
  }

  Future<bool> delete(String path, {Map<String, String>? params, Map<String, String>? headers}) async {
    String url = host + path;
    params = params ?? Map<String, String>();
    Options options = Options();
    options.headers = headers ?? Map<String, String>();
    options.headers!['Authorization'] = sign('DELETE', path, headers: options.headers, params: params);
    try {
      Response response = await dio.delete(url, queryParameters: params, options: options);
      return response.statusCode == 204 ? true : false;
    } on DioException catch (e) {
      print('Error:' + (e.message ?? ''));
      return false;
    }
  }

  Future<bool> download(String urlPath, String savePath, {Function(int, int)? progress}) async {
    try {
      await dio.download(urlPath, savePath,
          options: Options(receiveTimeout: Duration.zero),
          onReceiveProgress: progress ??
              (int count, int total) {
                double progress = (count / total) * 100;
                if (progress % 5 == 0) print('下载进度---> ${progress.round()}%');
              });
      return true;
    } on DioException catch (e) {
      print('Error:' + (e.message ?? ''));
      return false;
    }
  }

  String sign(String httpMethod, String httpUrl, {Map<String, dynamic>? headers, Map<String, dynamic>? params, int expire = 10}) {
    final Map<String, dynamic> h = headers ?? <String, dynamic>{};
    final Map<String, dynamic> p = params ?? <String, dynamic>{};
    final Map<String, String> lowerHeaders = h.map((key, value) => MapEntry(key.toLowerCase(), value.toString()));
    final Map<String, String> lowerParams = p.map((key, value) => MapEntry(key.toLowerCase(), value.toString()));
    List<String> headerKeys = lowerHeaders.keys.toList();
    headerKeys.sort();
    String headerList = headerKeys.join(';');
    String httpHeaders = headerKeys.map((item) => '$item=${Uri.encodeFull(lowerHeaders[item] ?? '')}').join('&');
    List<String> paramKeys = lowerParams.keys.toList();
    paramKeys.sort();
    String urlParamList = paramKeys.join(';');
    String httpParameters = paramKeys.map((item) => '$item=${Uri.encodeFull(lowerParams[item] ?? '')}').join('&');
    String httpString = '${httpMethod.toLowerCase()}\n$httpUrl\n$httpParameters\n$httpHeaders\n';
    String httpStringData = sha1.convert(utf8.encode(httpString)).toString();
    int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    String keyTime = '$timestamp;${timestamp + expire}';
    String signKey = Hmac(sha1, utf8.encode(key)).convert(utf8.encode(keyTime)).toString();
    String stringToSign = 'sha1\n$keyTime\n$httpStringData\n';
    String signature = Hmac(sha1, utf8.encode(signKey)).convert(utf8.encode(stringToSign)).toString();
    return 'q-sign-algorithm=sha1&q-ak=$id&q-sign-time=$keyTime&q-key-time=$keyTime&q-header-list=$headerList&q-url-param-list=$urlParamList&q-signature=$signature';
  }
}
