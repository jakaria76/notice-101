import 'dart:async';
import 'dart:io';

/// Answers "is this device online right now?" with a real DNS lookup.
///
/// The notices API is a local mock, but the brief asks for the error state
/// to appear when the internet is turned off. The mock calls this before
/// answering, so airplane mode / Wi-Fi off really does fail the request,
/// and Retry really does succeed after reconnecting.
Future<bool> deviceHasInternet() async {
  try {
    final result = await InternetAddress.lookup('example.com')
        .timeout(const Duration(seconds: 3));
    return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
  } on SocketException {
    return false;
  } on TimeoutException {
    return false;
  }
}
