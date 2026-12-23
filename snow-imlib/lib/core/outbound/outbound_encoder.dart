import '../snow_im_context.dart';

abstract class OutboundEncoder<T> {
  OutboundEncoder? next;

  void encodeSend(SnowIMContext context, T data);
}
