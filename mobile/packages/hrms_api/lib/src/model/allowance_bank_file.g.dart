// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allowance_bank_file.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AllowanceBankFileCWProxy {
  AllowanceBankFile url(String url);

  AllowanceBankFile method(AllowanceBankFileMethodEnum method);

  AllowanceBankFile headers(Map<String, String> headers);

  AllowanceBankFile expiresAt(DateTime expiresAt);

  AllowanceBankFile fileName(String fileName);

  AllowanceBankFile contentType(String contentType);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankFile(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankFile(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankFile call({
    String url,
    AllowanceBankFileMethodEnum method,
    Map<String, String> headers,
    DateTime expiresAt,
    String fileName,
    String contentType,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAllowanceBankFile.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAllowanceBankFile.copyWith.fieldName(...)`
class _$AllowanceBankFileCWProxyImpl implements _$AllowanceBankFileCWProxy {
  const _$AllowanceBankFileCWProxyImpl(this._value);

  final AllowanceBankFile _value;

  @override
  AllowanceBankFile url(String url) => this(url: url);

  @override
  AllowanceBankFile method(AllowanceBankFileMethodEnum method) =>
      this(method: method);

  @override
  AllowanceBankFile headers(Map<String, String> headers) =>
      this(headers: headers);

  @override
  AllowanceBankFile expiresAt(DateTime expiresAt) => this(expiresAt: expiresAt);

  @override
  AllowanceBankFile fileName(String fileName) => this(fileName: fileName);

  @override
  AllowanceBankFile contentType(String contentType) =>
      this(contentType: contentType);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AllowanceBankFile(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AllowanceBankFile(...).copyWith(id: 12, name: "My name")
  /// ````
  AllowanceBankFile call({
    Object? url = const $CopyWithPlaceholder(),
    Object? method = const $CopyWithPlaceholder(),
    Object? headers = const $CopyWithPlaceholder(),
    Object? expiresAt = const $CopyWithPlaceholder(),
    Object? fileName = const $CopyWithPlaceholder(),
    Object? contentType = const $CopyWithPlaceholder(),
  }) {
    return AllowanceBankFile(
      url: url == const $CopyWithPlaceholder()
          ? _value.url
          // ignore: cast_nullable_to_non_nullable
          : url as String,
      method: method == const $CopyWithPlaceholder()
          ? _value.method
          // ignore: cast_nullable_to_non_nullable
          : method as AllowanceBankFileMethodEnum,
      headers: headers == const $CopyWithPlaceholder()
          ? _value.headers
          // ignore: cast_nullable_to_non_nullable
          : headers as Map<String, String>,
      expiresAt: expiresAt == const $CopyWithPlaceholder()
          ? _value.expiresAt
          // ignore: cast_nullable_to_non_nullable
          : expiresAt as DateTime,
      fileName: fileName == const $CopyWithPlaceholder()
          ? _value.fileName
          // ignore: cast_nullable_to_non_nullable
          : fileName as String,
      contentType: contentType == const $CopyWithPlaceholder()
          ? _value.contentType
          // ignore: cast_nullable_to_non_nullable
          : contentType as String,
    );
  }
}

extension $AllowanceBankFileCopyWith on AllowanceBankFile {
  /// Returns a callable class that can be used as follows: `instanceOfAllowanceBankFile.copyWith(...)` or like so:`instanceOfAllowanceBankFile.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AllowanceBankFileCWProxy get copyWith =>
      _$AllowanceBankFileCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllowanceBankFile _$AllowanceBankFileFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AllowanceBankFile', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'url',
          'method',
          'headers',
          'expiresAt',
          'fileName',
          'contentType',
        ],
      );
      final val = AllowanceBankFile(
        url: $checkedConvert('url', (v) => v as String),
        method: $checkedConvert(
          'method',
          (v) => $enumDecode(_$AllowanceBankFileMethodEnumEnumMap, v),
        ),
        headers: $checkedConvert(
          'headers',
          (v) => Map<String, String>.from(v as Map),
        ),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => DateTime.parse(v as String),
        ),
        fileName: $checkedConvert('fileName', (v) => v as String),
        contentType: $checkedConvert('contentType', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$AllowanceBankFileToJson(AllowanceBankFile instance) =>
    <String, dynamic>{
      'url': instance.url,
      'method': _$AllowanceBankFileMethodEnumEnumMap[instance.method]!,
      'headers': instance.headers,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'fileName': instance.fileName,
      'contentType': instance.contentType,
    };

const _$AllowanceBankFileMethodEnumEnumMap = {
  AllowanceBankFileMethodEnum.GET: 'GET',
  AllowanceBankFileMethodEnum.PUT: 'PUT',
};
