import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory { exams, classes, general }

/// A notice as the app understands it. Independent of the JSON shape.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    Uri? link,
  }) = _Notice;

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasAttachment => link != null;
}
