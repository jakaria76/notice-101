// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeDto {

 String get id; String get category; String get titleEn; String get titleBn; String get bodyEn; String get bodyBn; DateTime get publishedAt; bool get isRead; String? get link;
/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeDtoCopyWith<NoticeDto> get copyWith => _$NoticeDtoCopyWithImpl<NoticeDto>(this as NoticeDto, _$identity);

  /// Serializes this NoticeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.titleBn, _this.titleBn) || other.titleBn == _this.titleBn)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.bodyBn, _this.bodyBn) || other.bodyBn == _this.bodyBn)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeDto;
  return Object.hash(runtimeType,_this.id,_this.category,_this.titleEn,_this.titleBn,_this.bodyEn,_this.bodyBn,_this.publishedAt,_this.isRead,_this.link);
}

@override
String toString() {
  final _this = this as NoticeDto;
  return 'NoticeDto(id: ${_this.id}, category: ${_this.category}, titleEn: ${_this.titleEn}, titleBn: ${_this.titleBn}, bodyEn: ${_this.bodyEn}, bodyBn: ${_this.bodyBn}, publishedAt: ${_this.publishedAt}, isRead: ${_this.isRead}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $NoticeDtoCopyWith<$Res>  {
  factory $NoticeDtoCopyWith(NoticeDto value, $Res Function(NoticeDto) _then) = _$NoticeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String category, String titleEn, String titleBn, String bodyEn, String bodyBn, DateTime publishedAt, bool isRead, String? link
});




}
/// @nodoc
class _$NoticeDtoCopyWithImpl<$Res>
    implements $NoticeDtoCopyWith<$Res> {
  _$NoticeDtoCopyWithImpl(this._self, this._then);

  final NoticeDto _self;
  final $Res Function(NoticeDto) _then;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,Object? link = freezed,}) {
  return _then(NoticeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeDto].
extension NoticeDtoPatterns on NoticeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  DateTime publishedAt,  bool isRead,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.link);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  DateTime publishedAt,  bool isRead,  String? link)  $default,) {final _that = this;
switch (_that) {
case _NoticeDto():
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.link);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  DateTime publishedAt,  bool isRead,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeDto implements NoticeDto {
  const _NoticeDto({required this.id, required this.category, required this.titleEn, required this.titleBn, required this.bodyEn, required this.bodyBn, required this.publishedAt, required this.isRead, this.link});
  factory _NoticeDto.fromJson(Map<String, dynamic> json) => _$NoticeDtoFromJson(json);

@override final  String id;
@override final  String category;
@override final  String titleEn;
@override final  String titleBn;
@override final  String bodyEn;
@override final  String bodyBn;
@override final  DateTime publishedAt;
@override final  bool isRead;
@override final  String? link;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeDtoCopyWith<_NoticeDto> get copyWith => __$NoticeDtoCopyWithImpl<_NoticeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead,link);
}

@override
String toString() {
    return 'NoticeDto(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, link: $link)';
}


}

/// @nodoc
abstract mixin class _$NoticeDtoCopyWith<$Res> implements $NoticeDtoCopyWith<$Res> {
  factory _$NoticeDtoCopyWith(_NoticeDto value, $Res Function(_NoticeDto) _then) = __$NoticeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String titleEn, String titleBn, String bodyEn, String bodyBn, DateTime publishedAt, bool isRead, String? link
});




}
/// @nodoc
class __$NoticeDtoCopyWithImpl<$Res>
    implements _$NoticeDtoCopyWith<$Res> {
  __$NoticeDtoCopyWithImpl(this._self, this._then);

  final _NoticeDto _self;
  final $Res Function(_NoticeDto) _then;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,Object? link = freezed,}) {
  return _then(_NoticeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NoticesResponseDto {

 DateTime get serverTime; List<NoticeDto> get notices;
/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesResponseDtoCopyWith<NoticesResponseDto> get copyWith => _$NoticesResponseDtoCopyWithImpl<NoticesResponseDto>(this as NoticesResponseDto, _$identity);

  /// Serializes this NoticesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesResponseDto&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticesResponseDto;
  return Object.hash(runtimeType,_this.serverTime,const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as NoticesResponseDto;
  return 'NoticesResponseDto(serverTime: ${_this.serverTime}, notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $NoticesResponseDtoCopyWith<$Res>  {
  factory $NoticesResponseDtoCopyWith(NoticesResponseDto value, $Res Function(NoticesResponseDto) _then) = _$NoticesResponseDtoCopyWithImpl;
@useResult
$Res call({
 DateTime serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class _$NoticesResponseDtoCopyWithImpl<$Res>
    implements $NoticesResponseDtoCopyWith<$Res> {
  _$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final NoticesResponseDto _self;
  final $Res Function(NoticesResponseDto) _then;

/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(NoticesResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesResponseDto].
extension NoticesResponseDtoPatterns on NoticesResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticesResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime serverTime,  List<NoticeDto> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime serverTime,  List<NoticeDto> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticesResponseDto():
return $default(_that.serverTime,_that.notices);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime serverTime,  List<NoticeDto> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticesResponseDto implements NoticesResponseDto {
  const _NoticesResponseDto({required this.serverTime, required  List<NoticeDto> notices}): _notices = notices;
  factory _NoticesResponseDto.fromJson(Map<String, dynamic> json) => _$NoticesResponseDtoFromJson(json);

@override final  DateTime serverTime;
 final  List<NoticeDto> _notices;
@override List<NoticeDto> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesResponseDtoCopyWith<_NoticesResponseDto> get copyWith => __$NoticesResponseDtoCopyWithImpl<_NoticesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));
}

@override
String toString() {
    return 'NoticesResponseDto(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticesResponseDtoCopyWith<$Res> implements $NoticesResponseDtoCopyWith<$Res> {
  factory _$NoticesResponseDtoCopyWith(_NoticesResponseDto value, $Res Function(_NoticesResponseDto) _then) = __$NoticesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class __$NoticesResponseDtoCopyWithImpl<$Res>
    implements _$NoticesResponseDtoCopyWith<$Res> {
  __$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final _NoticesResponseDto _self;
  final $Res Function(_NoticesResponseDto) _then;

/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticesResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}


}


/// @nodoc
mixin _$ReadStateResponseDto {

 String get id; bool get isRead;
/// Create a copy of ReadStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadStateResponseDtoCopyWith<ReadStateResponseDto> get copyWith => _$ReadStateResponseDtoCopyWithImpl<ReadStateResponseDto>(this as ReadStateResponseDto, _$identity);

  /// Serializes this ReadStateResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadStateResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadStateResponseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadStateResponseDto;
  return Object.hash(runtimeType,_this.id,_this.isRead);
}

@override
String toString() {
  final _this = this as ReadStateResponseDto;
  return 'ReadStateResponseDto(id: ${_this.id}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $ReadStateResponseDtoCopyWith<$Res>  {
  factory $ReadStateResponseDtoCopyWith(ReadStateResponseDto value, $Res Function(ReadStateResponseDto) _then) = _$ReadStateResponseDtoCopyWithImpl;
@useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class _$ReadStateResponseDtoCopyWithImpl<$Res>
    implements $ReadStateResponseDtoCopyWith<$Res> {
  _$ReadStateResponseDtoCopyWithImpl(this._self, this._then);

  final ReadStateResponseDto _self;
  final $Res Function(ReadStateResponseDto) _then;

/// Create a copy of ReadStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(ReadStateResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadStateResponseDto].
extension ReadStateResponseDtoPatterns on ReadStateResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadStateResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadStateResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadStateResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadStateResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadStateResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadStateResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadStateResponseDto() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _ReadStateResponseDto():
return $default(_that.id,_that.isRead);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _ReadStateResponseDto() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadStateResponseDto implements ReadStateResponseDto {
  const _ReadStateResponseDto({required this.id, required this.isRead});
  factory _ReadStateResponseDto.fromJson(Map<String, dynamic> json) => _$ReadStateResponseDtoFromJson(json);

@override final  String id;
@override final  bool isRead;

/// Create a copy of ReadStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadStateResponseDtoCopyWith<_ReadStateResponseDto> get copyWith => __$ReadStateResponseDtoCopyWithImpl<_ReadStateResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadStateResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadStateResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isRead);
}

@override
String toString() {
    return 'ReadStateResponseDto(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$ReadStateResponseDtoCopyWith<$Res> implements $ReadStateResponseDtoCopyWith<$Res> {
  factory _$ReadStateResponseDtoCopyWith(_ReadStateResponseDto value, $Res Function(_ReadStateResponseDto) _then) = __$ReadStateResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class __$ReadStateResponseDtoCopyWithImpl<$Res>
    implements _$ReadStateResponseDtoCopyWith<$Res> {
  __$ReadStateResponseDtoCopyWithImpl(this._self, this._then);

  final _ReadStateResponseDto _self;
  final $Res Function(_ReadStateResponseDto) _then;

/// Create a copy of ReadStateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_ReadStateResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MarkAllReadResponseDto {

 int get updated;
/// Create a copy of MarkAllReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadResponseDtoCopyWith<MarkAllReadResponseDto> get copyWith => _$MarkAllReadResponseDtoCopyWithImpl<MarkAllReadResponseDto>(this as MarkAllReadResponseDto, _$identity);

  /// Serializes this MarkAllReadResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkAllReadResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadResponseDto&&(identical(other.updated, _this.updated) || other.updated == _this.updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkAllReadResponseDto;
  return Object.hash(runtimeType,_this.updated);
}

@override
String toString() {
  final _this = this as MarkAllReadResponseDto;
  return 'MarkAllReadResponseDto(updated: ${_this.updated})';
}


}

/// @nodoc
abstract mixin class $MarkAllReadResponseDtoCopyWith<$Res>  {
  factory $MarkAllReadResponseDtoCopyWith(MarkAllReadResponseDto value, $Res Function(MarkAllReadResponseDto) _then) = _$MarkAllReadResponseDtoCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$MarkAllReadResponseDtoCopyWithImpl<$Res>
    implements $MarkAllReadResponseDtoCopyWith<$Res> {
  _$MarkAllReadResponseDtoCopyWithImpl(this._self, this._then);

  final MarkAllReadResponseDto _self;
  final $Res Function(MarkAllReadResponseDto) _then;

/// Create a copy of MarkAllReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(MarkAllReadResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkAllReadResponseDto].
extension MarkAllReadResponseDtoPatterns on MarkAllReadResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkAllReadResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkAllReadResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkAllReadResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkAllReadResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkAllReadResponseDto() when $default != null:
return $default(_that.updated);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated)  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseDto():
return $default(_that.updated);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated)?  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseDto() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkAllReadResponseDto implements MarkAllReadResponseDto {
  const _MarkAllReadResponseDto({required this.updated});
  factory _MarkAllReadResponseDto.fromJson(Map<String, dynamic> json) => _$MarkAllReadResponseDtoFromJson(json);

@override final  int updated;

/// Create a copy of MarkAllReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAllReadResponseDtoCopyWith<_MarkAllReadResponseDto> get copyWith => __$MarkAllReadResponseDtoCopyWithImpl<_MarkAllReadResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkAllReadResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllReadResponseDto&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updated);
}

@override
String toString() {
    return 'MarkAllReadResponseDto(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$MarkAllReadResponseDtoCopyWith<$Res> implements $MarkAllReadResponseDtoCopyWith<$Res> {
  factory _$MarkAllReadResponseDtoCopyWith(_MarkAllReadResponseDto value, $Res Function(_MarkAllReadResponseDto) _then) = __$MarkAllReadResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$MarkAllReadResponseDtoCopyWithImpl<$Res>
    implements _$MarkAllReadResponseDtoCopyWith<$Res> {
  __$MarkAllReadResponseDtoCopyWithImpl(this._self, this._then);

  final _MarkAllReadResponseDto _self;
  final $Res Function(_MarkAllReadResponseDto) _then;

/// Create a copy of MarkAllReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_MarkAllReadResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
