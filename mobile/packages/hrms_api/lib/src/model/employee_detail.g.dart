// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_detail.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmployeeDetailCWProxy {
  EmployeeDetail id(String id);

  EmployeeDetail empCode(String empCode);

  EmployeeDetail fullName(String fullName);

  EmployeeDetail phone(String phone);

  EmployeeDetail category(EmployeeCategory category);

  EmployeeDetail role(Role? role);

  EmployeeDetail employmentType(EmploymentType employmentType);

  EmployeeDetail status(EmployeeStatus status);

  EmployeeDetail designation(String? designation);

  EmployeeDetail depot(DepotSummary? depot);

  EmployeeDetail businessUnit(BusinessUnitRef? businessUnit);

  EmployeeDetail reportingTo(PersonRef? reportingTo);

  EmployeeDetail altPhone(String? altPhone);

  EmployeeDetail dob(String? dob);

  EmployeeDetail gender(Gender? gender);

  EmployeeDetail joiningDate(String joiningDate);

  EmployeeDetail exitDate(String? exitDate);

  EmployeeDetail exitReason(String? exitReason);

  EmployeeDetail rejectionReason(String? rejectionReason);

  EmployeeDetail approvedAt(DateTime? approvedAt);

  EmployeeDetail contractorName(String? contractorName);

  EmployeeDetail uan(String? uan);

  EmployeeDetail esicNo(String? esicNo);

  EmployeeDetail aadhaarLast4(String? aadhaarLast4);

  EmployeeDetail panMasked(String? panMasked);

  EmployeeDetail hasBankDetails(bool hasBankDetails);

  EmployeeDetail preferredChannel(PreferredChannel preferredChannel);

  EmployeeDetail hasPhoto(bool hasPhoto);

  EmployeeDetail hasLogin(bool hasLogin);

  EmployeeDetail businessUnits(List<BusinessUnitMembership> businessUnits);

  EmployeeDetail currentJob(EmployeeJobItem? currentJob);

  EmployeeDetail jobs(List<EmployeeJobItem> jobs);

  EmployeeDetail compliance(Compliance compliance);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `EmployeeDetail(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// EmployeeDetail(...).copyWith(id: 12, name: "My name")
  /// ````
  EmployeeDetail call({
    String id,
    String empCode,
    String fullName,
    String phone,
    EmployeeCategory category,
    Role? role,
    EmploymentType employmentType,
    EmployeeStatus status,
    String? designation,
    DepotSummary? depot,
    BusinessUnitRef? businessUnit,
    PersonRef? reportingTo,
    String? altPhone,
    String? dob,
    Gender? gender,
    String joiningDate,
    String? exitDate,
    String? exitReason,
    String? rejectionReason,
    DateTime? approvedAt,
    String? contractorName,
    String? uan,
    String? esicNo,
    String? aadhaarLast4,
    String? panMasked,
    bool hasBankDetails,
    PreferredChannel preferredChannel,
    bool hasPhoto,
    bool hasLogin,
    List<BusinessUnitMembership> businessUnits,
    EmployeeJobItem? currentJob,
    List<EmployeeJobItem> jobs,
    Compliance compliance,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfEmployeeDetail.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfEmployeeDetail.copyWith.fieldName(...)`
class _$EmployeeDetailCWProxyImpl implements _$EmployeeDetailCWProxy {
  const _$EmployeeDetailCWProxyImpl(this._value);

  final EmployeeDetail _value;

  @override
  EmployeeDetail id(String id) => this(id: id);

  @override
  EmployeeDetail empCode(String empCode) => this(empCode: empCode);

  @override
  EmployeeDetail fullName(String fullName) => this(fullName: fullName);

  @override
  EmployeeDetail phone(String phone) => this(phone: phone);

  @override
  EmployeeDetail category(EmployeeCategory category) =>
      this(category: category);

  @override
  EmployeeDetail role(Role? role) => this(role: role);

  @override
  EmployeeDetail employmentType(EmploymentType employmentType) =>
      this(employmentType: employmentType);

  @override
  EmployeeDetail status(EmployeeStatus status) => this(status: status);

  @override
  EmployeeDetail designation(String? designation) =>
      this(designation: designation);

  @override
  EmployeeDetail depot(DepotSummary? depot) => this(depot: depot);

  @override
  EmployeeDetail businessUnit(BusinessUnitRef? businessUnit) =>
      this(businessUnit: businessUnit);

  @override
  EmployeeDetail reportingTo(PersonRef? reportingTo) =>
      this(reportingTo: reportingTo);

  @override
  EmployeeDetail altPhone(String? altPhone) => this(altPhone: altPhone);

  @override
  EmployeeDetail dob(String? dob) => this(dob: dob);

  @override
  EmployeeDetail gender(Gender? gender) => this(gender: gender);

  @override
  EmployeeDetail joiningDate(String joiningDate) =>
      this(joiningDate: joiningDate);

  @override
  EmployeeDetail exitDate(String? exitDate) => this(exitDate: exitDate);

  @override
  EmployeeDetail exitReason(String? exitReason) => this(exitReason: exitReason);

  @override
  EmployeeDetail rejectionReason(String? rejectionReason) =>
      this(rejectionReason: rejectionReason);

  @override
  EmployeeDetail approvedAt(DateTime? approvedAt) =>
      this(approvedAt: approvedAt);

  @override
  EmployeeDetail contractorName(String? contractorName) =>
      this(contractorName: contractorName);

  @override
  EmployeeDetail uan(String? uan) => this(uan: uan);

  @override
  EmployeeDetail esicNo(String? esicNo) => this(esicNo: esicNo);

  @override
  EmployeeDetail aadhaarLast4(String? aadhaarLast4) =>
      this(aadhaarLast4: aadhaarLast4);

  @override
  EmployeeDetail panMasked(String? panMasked) => this(panMasked: panMasked);

  @override
  EmployeeDetail hasBankDetails(bool hasBankDetails) =>
      this(hasBankDetails: hasBankDetails);

  @override
  EmployeeDetail preferredChannel(PreferredChannel preferredChannel) =>
      this(preferredChannel: preferredChannel);

  @override
  EmployeeDetail hasPhoto(bool hasPhoto) => this(hasPhoto: hasPhoto);

  @override
  EmployeeDetail hasLogin(bool hasLogin) => this(hasLogin: hasLogin);

  @override
  EmployeeDetail businessUnits(List<BusinessUnitMembership> businessUnits) =>
      this(businessUnits: businessUnits);

  @override
  EmployeeDetail currentJob(EmployeeJobItem? currentJob) =>
      this(currentJob: currentJob);

  @override
  EmployeeDetail jobs(List<EmployeeJobItem> jobs) => this(jobs: jobs);

  @override
  EmployeeDetail compliance(Compliance compliance) =>
      this(compliance: compliance);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `EmployeeDetail(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// EmployeeDetail(...).copyWith(id: 12, name: "My name")
  /// ````
  EmployeeDetail call({
    Object? id = const $CopyWithPlaceholder(),
    Object? empCode = const $CopyWithPlaceholder(),
    Object? fullName = const $CopyWithPlaceholder(),
    Object? phone = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? employmentType = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? designation = const $CopyWithPlaceholder(),
    Object? depot = const $CopyWithPlaceholder(),
    Object? businessUnit = const $CopyWithPlaceholder(),
    Object? reportingTo = const $CopyWithPlaceholder(),
    Object? altPhone = const $CopyWithPlaceholder(),
    Object? dob = const $CopyWithPlaceholder(),
    Object? gender = const $CopyWithPlaceholder(),
    Object? joiningDate = const $CopyWithPlaceholder(),
    Object? exitDate = const $CopyWithPlaceholder(),
    Object? exitReason = const $CopyWithPlaceholder(),
    Object? rejectionReason = const $CopyWithPlaceholder(),
    Object? approvedAt = const $CopyWithPlaceholder(),
    Object? contractorName = const $CopyWithPlaceholder(),
    Object? uan = const $CopyWithPlaceholder(),
    Object? esicNo = const $CopyWithPlaceholder(),
    Object? aadhaarLast4 = const $CopyWithPlaceholder(),
    Object? panMasked = const $CopyWithPlaceholder(),
    Object? hasBankDetails = const $CopyWithPlaceholder(),
    Object? preferredChannel = const $CopyWithPlaceholder(),
    Object? hasPhoto = const $CopyWithPlaceholder(),
    Object? hasLogin = const $CopyWithPlaceholder(),
    Object? businessUnits = const $CopyWithPlaceholder(),
    Object? currentJob = const $CopyWithPlaceholder(),
    Object? jobs = const $CopyWithPlaceholder(),
    Object? compliance = const $CopyWithPlaceholder(),
  }) {
    return EmployeeDetail(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      empCode: empCode == const $CopyWithPlaceholder()
          ? _value.empCode
          // ignore: cast_nullable_to_non_nullable
          : empCode as String,
      fullName: fullName == const $CopyWithPlaceholder()
          ? _value.fullName
          // ignore: cast_nullable_to_non_nullable
          : fullName as String,
      phone: phone == const $CopyWithPlaceholder()
          ? _value.phone
          // ignore: cast_nullable_to_non_nullable
          : phone as String,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as EmployeeCategory,
      role: role == const $CopyWithPlaceholder()
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role?,
      employmentType: employmentType == const $CopyWithPlaceholder()
          ? _value.employmentType
          // ignore: cast_nullable_to_non_nullable
          : employmentType as EmploymentType,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as EmployeeStatus,
      designation: designation == const $CopyWithPlaceholder()
          ? _value.designation
          // ignore: cast_nullable_to_non_nullable
          : designation as String?,
      depot: depot == const $CopyWithPlaceholder()
          ? _value.depot
          // ignore: cast_nullable_to_non_nullable
          : depot as DepotSummary?,
      businessUnit: businessUnit == const $CopyWithPlaceholder()
          ? _value.businessUnit
          // ignore: cast_nullable_to_non_nullable
          : businessUnit as BusinessUnitRef?,
      reportingTo: reportingTo == const $CopyWithPlaceholder()
          ? _value.reportingTo
          // ignore: cast_nullable_to_non_nullable
          : reportingTo as PersonRef?,
      altPhone: altPhone == const $CopyWithPlaceholder()
          ? _value.altPhone
          // ignore: cast_nullable_to_non_nullable
          : altPhone as String?,
      dob: dob == const $CopyWithPlaceholder()
          ? _value.dob
          // ignore: cast_nullable_to_non_nullable
          : dob as String?,
      gender: gender == const $CopyWithPlaceholder()
          ? _value.gender
          // ignore: cast_nullable_to_non_nullable
          : gender as Gender?,
      joiningDate: joiningDate == const $CopyWithPlaceholder()
          ? _value.joiningDate
          // ignore: cast_nullable_to_non_nullable
          : joiningDate as String,
      exitDate: exitDate == const $CopyWithPlaceholder()
          ? _value.exitDate
          // ignore: cast_nullable_to_non_nullable
          : exitDate as String?,
      exitReason: exitReason == const $CopyWithPlaceholder()
          ? _value.exitReason
          // ignore: cast_nullable_to_non_nullable
          : exitReason as String?,
      rejectionReason: rejectionReason == const $CopyWithPlaceholder()
          ? _value.rejectionReason
          // ignore: cast_nullable_to_non_nullable
          : rejectionReason as String?,
      approvedAt: approvedAt == const $CopyWithPlaceholder()
          ? _value.approvedAt
          // ignore: cast_nullable_to_non_nullable
          : approvedAt as DateTime?,
      contractorName: contractorName == const $CopyWithPlaceholder()
          ? _value.contractorName
          // ignore: cast_nullable_to_non_nullable
          : contractorName as String?,
      uan: uan == const $CopyWithPlaceholder()
          ? _value.uan
          // ignore: cast_nullable_to_non_nullable
          : uan as String?,
      esicNo: esicNo == const $CopyWithPlaceholder()
          ? _value.esicNo
          // ignore: cast_nullable_to_non_nullable
          : esicNo as String?,
      aadhaarLast4: aadhaarLast4 == const $CopyWithPlaceholder()
          ? _value.aadhaarLast4
          // ignore: cast_nullable_to_non_nullable
          : aadhaarLast4 as String?,
      panMasked: panMasked == const $CopyWithPlaceholder()
          ? _value.panMasked
          // ignore: cast_nullable_to_non_nullable
          : panMasked as String?,
      hasBankDetails: hasBankDetails == const $CopyWithPlaceholder()
          ? _value.hasBankDetails
          // ignore: cast_nullable_to_non_nullable
          : hasBankDetails as bool,
      preferredChannel: preferredChannel == const $CopyWithPlaceholder()
          ? _value.preferredChannel
          // ignore: cast_nullable_to_non_nullable
          : preferredChannel as PreferredChannel,
      hasPhoto: hasPhoto == const $CopyWithPlaceholder()
          ? _value.hasPhoto
          // ignore: cast_nullable_to_non_nullable
          : hasPhoto as bool,
      hasLogin: hasLogin == const $CopyWithPlaceholder()
          ? _value.hasLogin
          // ignore: cast_nullable_to_non_nullable
          : hasLogin as bool,
      businessUnits: businessUnits == const $CopyWithPlaceholder()
          ? _value.businessUnits
          // ignore: cast_nullable_to_non_nullable
          : businessUnits as List<BusinessUnitMembership>,
      currentJob: currentJob == const $CopyWithPlaceholder()
          ? _value.currentJob
          // ignore: cast_nullable_to_non_nullable
          : currentJob as EmployeeJobItem?,
      jobs: jobs == const $CopyWithPlaceholder()
          ? _value.jobs
          // ignore: cast_nullable_to_non_nullable
          : jobs as List<EmployeeJobItem>,
      compliance: compliance == const $CopyWithPlaceholder()
          ? _value.compliance
          // ignore: cast_nullable_to_non_nullable
          : compliance as Compliance,
    );
  }
}

extension $EmployeeDetailCopyWith on EmployeeDetail {
  /// Returns a callable class that can be used as follows: `instanceOfEmployeeDetail.copyWith(...)` or like so:`instanceOfEmployeeDetail.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmployeeDetailCWProxy get copyWith => _$EmployeeDetailCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeDetail _$EmployeeDetailFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('EmployeeDetail', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'empCode',
      'fullName',
      'phone',
      'category',
      'role',
      'employmentType',
      'status',
      'designation',
      'depot',
      'businessUnit',
      'reportingTo',
      'altPhone',
      'dob',
      'gender',
      'joiningDate',
      'exitDate',
      'exitReason',
      'rejectionReason',
      'approvedAt',
      'contractorName',
      'uan',
      'esicNo',
      'aadhaarLast4',
      'panMasked',
      'hasBankDetails',
      'preferredChannel',
      'hasPhoto',
      'hasLogin',
      'businessUnits',
      'currentJob',
      'jobs',
      'compliance',
    ],
  );
  final val = EmployeeDetail(
    id: $checkedConvert('id', (v) => v as String),
    empCode: $checkedConvert('empCode', (v) => v as String),
    fullName: $checkedConvert('fullName', (v) => v as String),
    phone: $checkedConvert('phone', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecode(_$EmployeeCategoryEnumMap, v),
    ),
    role: $checkedConvert('role', (v) => $enumDecodeNullable(_$RoleEnumMap, v)),
    employmentType: $checkedConvert(
      'employmentType',
      (v) => $enumDecode(_$EmploymentTypeEnumMap, v),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$EmployeeStatusEnumMap, v),
    ),
    designation: $checkedConvert('designation', (v) => v as String?),
    depot: $checkedConvert(
      'depot',
      (v) =>
          v == null ? null : DepotSummary.fromJson(v as Map<String, dynamic>),
    ),
    businessUnit: $checkedConvert(
      'businessUnit',
      (v) => v == null
          ? null
          : BusinessUnitRef.fromJson(v as Map<String, dynamic>),
    ),
    reportingTo: $checkedConvert(
      'reportingTo',
      (v) => v == null ? null : PersonRef.fromJson(v as Map<String, dynamic>),
    ),
    altPhone: $checkedConvert('altPhone', (v) => v as String?),
    dob: $checkedConvert('dob', (v) => v as String?),
    gender: $checkedConvert(
      'gender',
      (v) => $enumDecodeNullable(_$GenderEnumMap, v),
    ),
    joiningDate: $checkedConvert('joiningDate', (v) => v as String),
    exitDate: $checkedConvert('exitDate', (v) => v as String?),
    exitReason: $checkedConvert('exitReason', (v) => v as String?),
    rejectionReason: $checkedConvert('rejectionReason', (v) => v as String?),
    approvedAt: $checkedConvert(
      'approvedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    contractorName: $checkedConvert('contractorName', (v) => v as String?),
    uan: $checkedConvert('uan', (v) => v as String?),
    esicNo: $checkedConvert('esicNo', (v) => v as String?),
    aadhaarLast4: $checkedConvert('aadhaarLast4', (v) => v as String?),
    panMasked: $checkedConvert('panMasked', (v) => v as String?),
    hasBankDetails: $checkedConvert('hasBankDetails', (v) => v as bool),
    preferredChannel: $checkedConvert(
      'preferredChannel',
      (v) => $enumDecode(_$PreferredChannelEnumMap, v),
    ),
    hasPhoto: $checkedConvert('hasPhoto', (v) => v as bool),
    hasLogin: $checkedConvert('hasLogin', (v) => v as bool),
    businessUnits: $checkedConvert(
      'businessUnits',
      (v) => (v as List<dynamic>)
          .map(
            (e) => BusinessUnitMembership.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    currentJob: $checkedConvert(
      'currentJob',
      (v) => v == null
          ? null
          : EmployeeJobItem.fromJson(v as Map<String, dynamic>),
    ),
    jobs: $checkedConvert(
      'jobs',
      (v) => (v as List<dynamic>)
          .map((e) => EmployeeJobItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    compliance: $checkedConvert(
      'compliance',
      (v) => Compliance.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$EmployeeDetailToJson(EmployeeDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'empCode': instance.empCode,
      'fullName': instance.fullName,
      'phone': instance.phone,
      'category': _$EmployeeCategoryEnumMap[instance.category]!,
      'role': _$RoleEnumMap[instance.role],
      'employmentType': _$EmploymentTypeEnumMap[instance.employmentType]!,
      'status': _$EmployeeStatusEnumMap[instance.status]!,
      'designation': instance.designation,
      'depot': instance.depot?.toJson(),
      'businessUnit': instance.businessUnit?.toJson(),
      'reportingTo': instance.reportingTo?.toJson(),
      'altPhone': instance.altPhone,
      'dob': instance.dob,
      'gender': _$GenderEnumMap[instance.gender],
      'joiningDate': instance.joiningDate,
      'exitDate': instance.exitDate,
      'exitReason': instance.exitReason,
      'rejectionReason': instance.rejectionReason,
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'contractorName': instance.contractorName,
      'uan': instance.uan,
      'esicNo': instance.esicNo,
      'aadhaarLast4': instance.aadhaarLast4,
      'panMasked': instance.panMasked,
      'hasBankDetails': instance.hasBankDetails,
      'preferredChannel': _$PreferredChannelEnumMap[instance.preferredChannel]!,
      'hasPhoto': instance.hasPhoto,
      'hasLogin': instance.hasLogin,
      'businessUnits': instance.businessUnits.map((e) => e.toJson()).toList(),
      'currentJob': instance.currentJob?.toJson(),
      'jobs': instance.jobs.map((e) => e.toJson()).toList(),
      'compliance': instance.compliance.toJson(),
    };

const _$EmployeeCategoryEnumMap = {
  EmployeeCategory.DRIVER: 'DRIVER',
  EmployeeCategory.LOADMAN: 'LOADMAN',
  EmployeeCategory.CONDUCTOR: 'CONDUCTOR',
  EmployeeCategory.HELPER: 'HELPER',
  EmployeeCategory.MECHANIC: 'MECHANIC',
  EmployeeCategory.DEPOT_STAFF: 'DEPOT_STAFF',
  EmployeeCategory.OFFICE: 'OFFICE',
};

const _$RoleEnumMap = {
  Role.DIRECTOR: 'DIRECTOR',
  Role.HR: 'HR',
  Role.OPERATIONAL_MANAGER: 'OPERATIONAL_MANAGER',
  Role.REGIONAL_MANAGER: 'REGIONAL_MANAGER',
};

const _$EmploymentTypeEnumMap = {
  EmploymentType.PERMANENT: 'PERMANENT',
  EmploymentType.FIXED_TERM: 'FIXED_TERM',
  EmploymentType.CONTRACT: 'CONTRACT',
};

const _$EmployeeStatusEnumMap = {
  EmployeeStatus.ACTIVE: 'ACTIVE',
  EmployeeStatus.ON_NOTICE: 'ON_NOTICE',
  EmployeeStatus.EXITED: 'EXITED',
  EmployeeStatus.SUSPENDED: 'SUSPENDED',
  EmployeeStatus.PENDING_APPROVAL: 'PENDING_APPROVAL',
  EmployeeStatus.REJECTED: 'REJECTED',
};

const _$GenderEnumMap = {
  Gender.MALE: 'MALE',
  Gender.FEMALE: 'FEMALE',
  Gender.OTHER: 'OTHER',
};

const _$PreferredChannelEnumMap = {
  PreferredChannel.WHATSAPP: 'WHATSAPP',
  PreferredChannel.SMS: 'SMS',
};
