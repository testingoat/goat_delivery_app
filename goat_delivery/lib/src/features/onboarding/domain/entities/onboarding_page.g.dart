// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnboardingPageImpl _$$OnboardingPageImplFromJson(Map<String, dynamic> json) =>
    _$OnboardingPageImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      description: json['description'] as String,
      imagePath: json['imagePath'] as String,
      animationPath: json['animationPath'] as String,
      backgroundColor: json['backgroundColor'] as String?,
      primaryColor: json['primaryColor'] as String?,
      secondaryColor: json['secondaryColor'] as String?,
      features: (json['features'] as List<dynamic>?)
          ?.map((e) => OnboardingFeature.fromJson(e as Map<String, dynamic>))
          .toList(),
      primaryAction: json['primaryAction'] == null
          ? null
          : OnboardingAction.fromJson(
              json['primaryAction'] as Map<String, dynamic>),
      secondaryAction: json['secondaryAction'] == null
          ? null
          : OnboardingAction.fromJson(
              json['secondaryAction'] as Map<String, dynamic>),
      isSkippable: json['isSkippable'] as bool?,
      order: (json['order'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$OnboardingPageImplToJson(
        _$OnboardingPageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'description': instance.description,
      'imagePath': instance.imagePath,
      'animationPath': instance.animationPath,
      'backgroundColor': instance.backgroundColor,
      'primaryColor': instance.primaryColor,
      'secondaryColor': instance.secondaryColor,
      'features': instance.features,
      'primaryAction': instance.primaryAction,
      'secondaryAction': instance.secondaryAction,
      'isSkippable': instance.isSkippable,
      'order': instance.order,
    };

_$OnboardingFeatureImpl _$$OnboardingFeatureImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingFeatureImpl(
      title: json['title'] as String,
      description: json['description'] as String,
      iconPath: json['iconPath'] as String,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$OnboardingFeatureImplToJson(
        _$OnboardingFeatureImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'iconPath': instance.iconPath,
      'color': instance.color,
    };

_$OnboardingActionImpl _$$OnboardingActionImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingActionImpl(
      text: json['text'] as String,
      type: $enumDecode(_$OnboardingActionTypeEnumMap, json['type']),
      route: json['route'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$OnboardingActionImplToJson(
        _$OnboardingActionImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'type': _$OnboardingActionTypeEnumMap[instance.type]!,
      'route': instance.route,
      'data': instance.data,
    };

const _$OnboardingActionTypeEnumMap = {
  OnboardingActionType.next: 'next',
  OnboardingActionType.skip: 'skip',
  OnboardingActionType.getStarted: 'get_started',
  OnboardingActionType.signUp: 'sign_up',
  OnboardingActionType.signIn: 'sign_in',
  OnboardingActionType.navigate: 'navigate',
  OnboardingActionType.custom: 'custom',
};

_$OnboardingStateImpl _$$OnboardingStateImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingStateImpl(
      currentPageIndex: (json['currentPageIndex'] as num?)?.toInt() ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      isSkipped: json['isSkipped'] as bool? ?? false,
      viewedPages: (json['viewedPages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      selectedUserRole: json['selectedUserRole'] as String?,
    );

Map<String, dynamic> _$$OnboardingStateImplToJson(
        _$OnboardingStateImpl instance) =>
    <String, dynamic>{
      'currentPageIndex': instance.currentPageIndex,
      'isCompleted': instance.isCompleted,
      'isSkipped': instance.isSkipped,
      'viewedPages': instance.viewedPages,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'selectedUserRole': instance.selectedUserRole,
    };
