import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/debug/debug_switches.dart';
import '../domain/notice_repository.dart';
import 'local/read_state_store.dart';
import 'notice_repository_impl.dart';
import 'remote/mock_notice_adapter.dart';
import 'remote/notice_api.dart';

part 'notice_data_providers.g.dart';

@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final debug = ref.read(debugSwitchesControllerProvider.notifier);
  return Dio(
      BaseOptions(
        baseUrl: 'https://mock.notice101.local',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
      ),
    )
    ..httpClientAdapter = MockNoticeAdapter(
      loadSeed: () => rootBundle.loadString('assets/mock/notices.json'),
      faults: MockFaults(
        takeFailNextLoad: debug.takeFailNextLoad,
        takeFailNextSave: debug.takeFailNextSave,
        takeEmptyNextLoad: debug.takeEmptyNextLoad,
      ),
    );
}

/// The real repository. Wired into the domain's `noticeRepositoryProvider`
/// in `main.dart`, so presentation never imports this file.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) => NoticeRepositoryImpl(
  api: NoticeApi(ref.watch(noticeDioProvider)),
  store: SharedPrefsReadStateStore(SharedPreferencesAsync()),
);
