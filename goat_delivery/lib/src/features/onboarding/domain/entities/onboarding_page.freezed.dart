// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OnboardingPage _$OnboardingPageFromJson(Map<String, dynamic> json) {
  return _OnboardingPage.fromJson(json);
}

/// @nodoc
mixin _$OnboardingPage {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get subtitle => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;
  String get animationPath => throw _privateConstructorUsedError;
  String? get backgroundColor => throw _privateConstructorUsedError;
  String? get primaryColor => throw _privateConstructorUsedError;
  String? get secondaryColor => throw _privateConstructorUsedError;
  List<OnboardingFeature>? get features => throw _privateConstructorUsedError;
  OnboardingAction? get primaryAction => throw _privateConstructorUsedError;
  OnboardingAction? get secondaryAction => throw _privateConstructorUsedError;
  bool? get isSkippable => throw _privateConstructorUsedError;
  int? get order => throw _privateConstructorUsedError;

  /// Serializes this OnboardingPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingPageCopyWith<OnboardingPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingPageCopyWith<$Res> {
  factory $OnboardingPageCopyWith(
          OnboardingPage value, $Res Function(OnboardingPage) then) =
      _$OnboardingPageCopyWithImpl<$Res, OnboardingPage>;
  @useResult
  $Res call(
      {String id,
      String title,
      String subtitle,
      String description,
      String imagePath,
      String animationPath,
      String? backgroundColor,
      String? primaryColor,
      String? secondaryColor,
      List<OnboardingFeature>? features,
      OnboardingAction? primaryAction,
      OnboardingAction? secondaryAction,
      bool? isSkippable,
      int? order});

  $OnboardingActionCopyWith<$Res>? get primaryAction;
  $OnboardingActionCopyWith<$Res>? get secondaryAction;
}

/// @nodoc
class _$OnboardingPageCopyWithImpl<$Res, $Val extends OnboardingPage>
    implements $OnboardingPageCopyWith<$Res> {
  _$OnboardingPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subtitle = null,
    Object? description = null,
    Object? imagePath = null,
    Object? animationPath = null,
    Object? backgroundColor = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColor = freezed,
    Object? features = freezed,
    Object? primaryAction = freezed,
    Object? secondaryAction = freezed,
    Object? isSkippable = freezed,
    Object? order = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      animationPath: null == animationPath
          ? _value.animationPath
          : animationPath // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundColor: freezed == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryColor: freezed == primaryColor
          ? _value.primaryColor
          : primaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      secondaryColor: freezed == secondaryColor
          ? _value.secondaryColor
          : secondaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      features: freezed == features
          ? _value.features
          : features // ignore: cast_nullable_to_non_nullable
              as List<OnboardingFeature>?,
      primaryAction: freezed == primaryAction
          ? _value.primaryAction
          : primaryAction // ignore: cast_nullable_to_non_nullable
              as OnboardingAction?,
      secondaryAction: freezed == secondaryAction
          ? _value.secondaryAction
          : secondaryAction // ignore: cast_nullable_to_non_nullable
              as OnboardingAction?,
      isSkippable: freezed == isSkippable
          ? _value.isSkippable
          : isSkippable // ignore: cast_nullable_to_non_nullable
              as bool?,
      order: freezed == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OnboardingActionCopyWith<$Res>? get primaryAction {
    if (_value.primaryAction == null) {
      return null;
    }

    return $OnboardingActionCopyWith<$Res>(_value.primaryAction!, (value) {
      return _then(_value.copyWith(primaryAction: value) as $Val);
    });
  }

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OnboardingActionCopyWith<$Res>? get secondaryAction {
    if (_value.secondaryAction == null) {
      return null;
    }

    return $OnboardingActionCopyWith<$Res>(_value.secondaryAction!, (value) {
      return _then(_value.copyWith(secondaryAction: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OnboardingPageImplCopyWith<$Res>
    implements $OnboardingPageCopyWith<$Res> {
  factory _$$OnboardingPageImplCopyWith(_$OnboardingPageImpl value,
          $Res Function(_$OnboardingPageImpl) then) =
      __$$OnboardingPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String subtitle,
      String description,
      String imagePath,
      String animationPath,
      String? backgroundColor,
      String? primaryColor,
      String? secondaryColor,
      List<OnboardingFeature>? features,
      OnboardingAction? primaryAction,
      OnboardingAction? secondaryAction,
      bool? isSkippable,
      int? order});

  @override
  $OnboardingActionCopyWith<$Res>? get primaryAction;
  @override
  $OnboardingActionCopyWith<$Res>? get secondaryAction;
}

/// @nodoc
class __$$OnboardingPageImplCopyWithImpl<$Res>
    extends _$OnboardingPageCopyWithImpl<$Res, _$OnboardingPageImpl>
    implements _$$OnboardingPageImplCopyWith<$Res> {
  __$$OnboardingPageImplCopyWithImpl(
      _$OnboardingPageImpl _value, $Res Function(_$OnboardingPageImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subtitle = null,
    Object? description = null,
    Object? imagePath = null,
    Object? animationPath = null,
    Object? backgroundColor = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColor = freezed,
    Object? features = freezed,
    Object? primaryAction = freezed,
    Object? secondaryAction = freezed,
    Object? isSkippable = freezed,
    Object? order = freezed,
  }) {
    return _then(_$OnboardingPageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      animationPath: null == animationPath
          ? _value.animationPath
          : animationPath // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundColor: freezed == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryColor: freezed == primaryColor
          ? _value.primaryColor
          : primaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      secondaryColor: freezed == secondaryColor
          ? _value.secondaryColor
          : secondaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      features: freezed == features
          ? _value._features
          : features // ignore: cast_nullable_to_non_nullable
              as List<OnboardingFeature>?,
      primaryAction: freezed == primaryAction
          ? _value.primaryAction
          : primaryAction // ignore: cast_nullable_to_non_nullable
              as OnboardingAction?,
      secondaryAction: freezed == secondaryAction
          ? _value.secondaryAction
          : secondaryAction // ignore: cast_nullable_to_non_nullable
              as OnboardingAction?,
      isSkippable: freezed == isSkippable
          ? _value.isSkippable
          : isSkippable // ignore: cast_nullable_to_non_nullable
              as bool?,
      order: freezed == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingPageImpl implements _OnboardingPage {
  const _$OnboardingPageImpl(
      {required this.id,
      required this.title,
      required this.subtitle,
      required this.description,
      required this.imagePath,
      required this.animationPath,
      this.backgroundColor,
      this.primaryColor,
      this.secondaryColor,
      final List<OnboardingFeature>? features,
      this.primaryAction,
      this.secondaryAction,
      this.isSkippable,
      this.order})
      : _features = features;

  factory _$OnboardingPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingPageImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String description;
  @override
  final String imagePath;
  @override
  final String animationPath;
  @override
  final String? backgroundColor;
  @override
  final String? primaryColor;
  @override
  final String? secondaryColor;
  final List<OnboardingFeature>? _features;
  @override
  List<OnboardingFeature>? get features {
    final value = _features;
    if (value == null) return null;
    if (_features is EqualUnmodifiableListView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final OnboardingAction? primaryAction;
  @override
  final OnboardingAction? secondaryAction;
  @override
  final bool? isSkippable;
  @override
  final int? order;

  @override
  String toString() {
    return 'OnboardingPage(id: $id, title: $title, subtitle: $subtitle, description: $description, imagePath: $imagePath, animationPath: $animationPath, backgroundColor: $backgroundColor, primaryColor: $primaryColor, secondaryColor: $secondaryColor, features: $features, primaryAction: $primaryAction, secondaryAction: $secondaryAction, isSkippable: $isSkippable, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingPageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.animationPath, animationPath) ||
                other.animationPath == animationPath) &&
            (identical(other.backgroundColor, backgroundColor) ||
                other.backgroundColor == backgroundColor) &&
            (identical(other.primaryColor, primaryColor) ||
                other.primaryColor == primaryColor) &&
            (identical(other.secondaryColor, secondaryColor) ||
                other.secondaryColor == secondaryColor) &&
            const DeepCollectionEquality().equals(other._features, _features) &&
            (identical(other.primaryAction, primaryAction) ||
                other.primaryAction == primaryAction) &&
            (identical(other.secondaryAction, secondaryAction) ||
                other.secondaryAction == secondaryAction) &&
            (identical(other.isSkippable, isSkippable) ||
                other.isSkippable == isSkippable) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      subtitle,
      description,
      imagePath,
      animationPath,
      backgroundColor,
      primaryColor,
      secondaryColor,
      const DeepCollectionEquality().hash(_features),
      primaryAction,
      secondaryAction,
      isSkippable,
      order);

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingPageImplCopyWith<_$OnboardingPageImpl> get copyWith =>
      __$$OnboardingPageImplCopyWithImpl<_$OnboardingPageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingPageImplToJson(
      this,
    );
  }
}

abstract class _OnboardingPage implements OnboardingPage {
  const factory _OnboardingPage(
      {required final String id,
      required final String title,
      required final String subtitle,
      required final String description,
      required final String imagePath,
      required final String animationPath,
      final String? backgroundColor,
      final String? primaryColor,
      final String? secondaryColor,
      final List<OnboardingFeature>? features,
      final OnboardingAction? primaryAction,
      final OnboardingAction? secondaryAction,
      final bool? isSkippable,
      final int? order}) = _$OnboardingPageImpl;

  factory _OnboardingPage.fromJson(Map<String, dynamic> json) =
      _$OnboardingPageImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get subtitle;
  @override
  String get description;
  @override
  String get imagePath;
  @override
  String get animationPath;
  @override
  String? get backgroundColor;
  @override
  String? get primaryColor;
  @override
  String? get secondaryColor;
  @override
  List<OnboardingFeature>? get features;
  @override
  OnboardingAction? get primaryAction;
  @override
  OnboardingAction? get secondaryAction;
  @override
  bool? get isSkippable;
  @override
  int? get order;

  /// Create a copy of OnboardingPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingPageImplCopyWith<_$OnboardingPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnboardingFeature _$OnboardingFeatureFromJson(Map<String, dynamic> json) {
  return _OnboardingFeature.fromJson(json);
}

/// @nodoc
mixin _$OnboardingFeature {
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get iconPath => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  /// Serializes this OnboardingFeature to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingFeature
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingFeatureCopyWith<OnboardingFeature> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingFeatureCopyWith<$Res> {
  factory $OnboardingFeatureCopyWith(
          OnboardingFeature value, $Res Function(OnboardingFeature) then) =
      _$OnboardingFeatureCopyWithImpl<$Res, OnboardingFeature>;
  @useResult
  $Res call({String title, String description, String iconPath, String? color});
}

/// @nodoc
class _$OnboardingFeatureCopyWithImpl<$Res, $Val extends OnboardingFeature>
    implements $OnboardingFeatureCopyWith<$Res> {
  _$OnboardingFeatureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingFeature
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? iconPath = null,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      iconPath: null == iconPath
          ? _value.iconPath
          : iconPath // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingFeatureImplCopyWith<$Res>
    implements $OnboardingFeatureCopyWith<$Res> {
  factory _$$OnboardingFeatureImplCopyWith(_$OnboardingFeatureImpl value,
          $Res Function(_$OnboardingFeatureImpl) then) =
      __$$OnboardingFeatureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String description, String iconPath, String? color});
}

/// @nodoc
class __$$OnboardingFeatureImplCopyWithImpl<$Res>
    extends _$OnboardingFeatureCopyWithImpl<$Res, _$OnboardingFeatureImpl>
    implements _$$OnboardingFeatureImplCopyWith<$Res> {
  __$$OnboardingFeatureImplCopyWithImpl(_$OnboardingFeatureImpl _value,
      $Res Function(_$OnboardingFeatureImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingFeature
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? iconPath = null,
    Object? color = freezed,
  }) {
    return _then(_$OnboardingFeatureImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      iconPath: null == iconPath
          ? _value.iconPath
          : iconPath // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingFeatureImpl implements _OnboardingFeature {
  const _$OnboardingFeatureImpl(
      {required this.title,
      required this.description,
      required this.iconPath,
      this.color});

  factory _$OnboardingFeatureImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingFeatureImplFromJson(json);

  @override
  final String title;
  @override
  final String description;
  @override
  final String iconPath;
  @override
  final String? color;

  @override
  String toString() {
    return 'OnboardingFeature(title: $title, description: $description, iconPath: $iconPath, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingFeatureImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconPath, iconPath) ||
                other.iconPath == iconPath) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, description, iconPath, color);

  /// Create a copy of OnboardingFeature
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingFeatureImplCopyWith<_$OnboardingFeatureImpl> get copyWith =>
      __$$OnboardingFeatureImplCopyWithImpl<_$OnboardingFeatureImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingFeatureImplToJson(
      this,
    );
  }
}

abstract class _OnboardingFeature implements OnboardingFeature {
  const factory _OnboardingFeature(
      {required final String title,
      required final String description,
      required final String iconPath,
      final String? color}) = _$OnboardingFeatureImpl;

  factory _OnboardingFeature.fromJson(Map<String, dynamic> json) =
      _$OnboardingFeatureImpl.fromJson;

  @override
  String get title;
  @override
  String get description;
  @override
  String get iconPath;
  @override
  String? get color;

  /// Create a copy of OnboardingFeature
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingFeatureImplCopyWith<_$OnboardingFeatureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnboardingAction _$OnboardingActionFromJson(Map<String, dynamic> json) {
  return _OnboardingAction.fromJson(json);
}

/// @nodoc
mixin _$OnboardingAction {
  String get text => throw _privateConstructorUsedError;
  OnboardingActionType get type => throw _privateConstructorUsedError;
  String? get route => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;

  /// Serializes this OnboardingAction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingActionCopyWith<OnboardingAction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingActionCopyWith<$Res> {
  factory $OnboardingActionCopyWith(
          OnboardingAction value, $Res Function(OnboardingAction) then) =
      _$OnboardingActionCopyWithImpl<$Res, OnboardingAction>;
  @useResult
  $Res call(
      {String text,
      OnboardingActionType type,
      String? route,
      Map<String, dynamic>? data});
}

/// @nodoc
class _$OnboardingActionCopyWithImpl<$Res, $Val extends OnboardingAction>
    implements $OnboardingActionCopyWith<$Res> {
  _$OnboardingActionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? type = null,
    Object? route = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as OnboardingActionType,
      route: freezed == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingActionImplCopyWith<$Res>
    implements $OnboardingActionCopyWith<$Res> {
  factory _$$OnboardingActionImplCopyWith(_$OnboardingActionImpl value,
          $Res Function(_$OnboardingActionImpl) then) =
      __$$OnboardingActionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String text,
      OnboardingActionType type,
      String? route,
      Map<String, dynamic>? data});
}

/// @nodoc
class __$$OnboardingActionImplCopyWithImpl<$Res>
    extends _$OnboardingActionCopyWithImpl<$Res, _$OnboardingActionImpl>
    implements _$$OnboardingActionImplCopyWith<$Res> {
  __$$OnboardingActionImplCopyWithImpl(_$OnboardingActionImpl _value,
      $Res Function(_$OnboardingActionImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? type = null,
    Object? route = freezed,
    Object? data = freezed,
  }) {
    return _then(_$OnboardingActionImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as OnboardingActionType,
      route: freezed == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingActionImpl implements _OnboardingAction {
  const _$OnboardingActionImpl(
      {required this.text,
      required this.type,
      this.route,
      final Map<String, dynamic>? data})
      : _data = data;

  factory _$OnboardingActionImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingActionImplFromJson(json);

  @override
  final String text;
  @override
  final OnboardingActionType type;
  @override
  final String? route;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'OnboardingAction(text: $text, type: $type, route: $route, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingActionImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.route, route) || other.route == route) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, type, route,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of OnboardingAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingActionImplCopyWith<_$OnboardingActionImpl> get copyWith =>
      __$$OnboardingActionImplCopyWithImpl<_$OnboardingActionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingActionImplToJson(
      this,
    );
  }
}

abstract class _OnboardingAction implements OnboardingAction {
  const factory _OnboardingAction(
      {required final String text,
      required final OnboardingActionType type,
      final String? route,
      final Map<String, dynamic>? data}) = _$OnboardingActionImpl;

  factory _OnboardingAction.fromJson(Map<String, dynamic> json) =
      _$OnboardingActionImpl.fromJson;

  @override
  String get text;
  @override
  OnboardingActionType get type;
  @override
  String? get route;
  @override
  Map<String, dynamic>? get data;

  /// Create a copy of OnboardingAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingActionImplCopyWith<_$OnboardingActionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnboardingState _$OnboardingStateFromJson(Map<String, dynamic> json) {
  return _OnboardingState.fromJson(json);
}

/// @nodoc
mixin _$OnboardingState {
  int get currentPageIndex => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  bool get isSkipped => throw _privateConstructorUsedError;
  List<String> get viewedPages => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String? get selectedUserRole => throw _privateConstructorUsedError;

  /// Serializes this OnboardingState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingStateCopyWith<OnboardingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingStateCopyWith<$Res> {
  factory $OnboardingStateCopyWith(
          OnboardingState value, $Res Function(OnboardingState) then) =
      _$OnboardingStateCopyWithImpl<$Res, OnboardingState>;
  @useResult
  $Res call(
      {int currentPageIndex,
      bool isCompleted,
      bool isSkipped,
      List<String> viewedPages,
      DateTime? startedAt,
      DateTime? completedAt,
      String? selectedUserRole});
}

/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res, $Val extends OnboardingState>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPageIndex = null,
    Object? isCompleted = null,
    Object? isSkipped = null,
    Object? viewedPages = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? selectedUserRole = freezed,
  }) {
    return _then(_value.copyWith(
      currentPageIndex: null == currentPageIndex
          ? _value.currentPageIndex
          : currentPageIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      isSkipped: null == isSkipped
          ? _value.isSkipped
          : isSkipped // ignore: cast_nullable_to_non_nullable
              as bool,
      viewedPages: null == viewedPages
          ? _value.viewedPages
          : viewedPages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      selectedUserRole: freezed == selectedUserRole
          ? _value.selectedUserRole
          : selectedUserRole // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingStateImplCopyWith<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  factory _$$OnboardingStateImplCopyWith(_$OnboardingStateImpl value,
          $Res Function(_$OnboardingStateImpl) then) =
      __$$OnboardingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int currentPageIndex,
      bool isCompleted,
      bool isSkipped,
      List<String> viewedPages,
      DateTime? startedAt,
      DateTime? completedAt,
      String? selectedUserRole});
}

/// @nodoc
class __$$OnboardingStateImplCopyWithImpl<$Res>
    extends _$OnboardingStateCopyWithImpl<$Res, _$OnboardingStateImpl>
    implements _$$OnboardingStateImplCopyWith<$Res> {
  __$$OnboardingStateImplCopyWithImpl(
      _$OnboardingStateImpl _value, $Res Function(_$OnboardingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPageIndex = null,
    Object? isCompleted = null,
    Object? isSkipped = null,
    Object? viewedPages = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? selectedUserRole = freezed,
  }) {
    return _then(_$OnboardingStateImpl(
      currentPageIndex: null == currentPageIndex
          ? _value.currentPageIndex
          : currentPageIndex // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      isSkipped: null == isSkipped
          ? _value.isSkipped
          : isSkipped // ignore: cast_nullable_to_non_nullable
              as bool,
      viewedPages: null == viewedPages
          ? _value._viewedPages
          : viewedPages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      selectedUserRole: freezed == selectedUserRole
          ? _value.selectedUserRole
          : selectedUserRole // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingStateImpl implements _OnboardingState {
  const _$OnboardingStateImpl(
      {this.currentPageIndex = 0,
      this.isCompleted = false,
      this.isSkipped = false,
      final List<String> viewedPages = const [],
      this.startedAt,
      this.completedAt,
      this.selectedUserRole})
      : _viewedPages = viewedPages;

  factory _$OnboardingStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingStateImplFromJson(json);

  @override
  @JsonKey()
  final int currentPageIndex;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final bool isSkipped;
  final List<String> _viewedPages;
  @override
  @JsonKey()
  List<String> get viewedPages {
    if (_viewedPages is EqualUnmodifiableListView) return _viewedPages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_viewedPages);
  }

  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? selectedUserRole;

  @override
  String toString() {
    return 'OnboardingState(currentPageIndex: $currentPageIndex, isCompleted: $isCompleted, isSkipped: $isSkipped, viewedPages: $viewedPages, startedAt: $startedAt, completedAt: $completedAt, selectedUserRole: $selectedUserRole)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingStateImpl &&
            (identical(other.currentPageIndex, currentPageIndex) ||
                other.currentPageIndex == currentPageIndex) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.isSkipped, isSkipped) ||
                other.isSkipped == isSkipped) &&
            const DeepCollectionEquality()
                .equals(other._viewedPages, _viewedPages) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.selectedUserRole, selectedUserRole) ||
                other.selectedUserRole == selectedUserRole));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentPageIndex,
      isCompleted,
      isSkipped,
      const DeepCollectionEquality().hash(_viewedPages),
      startedAt,
      completedAt,
      selectedUserRole);

  /// Create a copy of OnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingStateImplCopyWith<_$OnboardingStateImpl> get copyWith =>
      __$$OnboardingStateImplCopyWithImpl<_$OnboardingStateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingStateImplToJson(
      this,
    );
  }
}

abstract class _OnboardingState implements OnboardingState {
  const factory _OnboardingState(
      {final int currentPageIndex,
      final bool isCompleted,
      final bool isSkipped,
      final List<String> viewedPages,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final String? selectedUserRole}) = _$OnboardingStateImpl;

  factory _OnboardingState.fromJson(Map<String, dynamic> json) =
      _$OnboardingStateImpl.fromJson;

  @override
  int get currentPageIndex;
  @override
  bool get isCompleted;
  @override
  bool get isSkipped;
  @override
  List<String> get viewedPages;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  String? get selectedUserRole;

  /// Create a copy of OnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingStateImplCopyWith<_$OnboardingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
