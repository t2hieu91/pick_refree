// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LoginCommandClientEnum _$loginCommandClientEnum_WEB =
    const LoginCommandClientEnum._('WEB');
const LoginCommandClientEnum _$loginCommandClientEnum_MOBILE =
    const LoginCommandClientEnum._('MOBILE');

LoginCommandClientEnum _$loginCommandClientEnumValueOf(String name) {
  switch (name) {
    case 'WEB':
      return _$loginCommandClientEnum_WEB;
    case 'MOBILE':
      return _$loginCommandClientEnum_MOBILE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoginCommandClientEnum> _$loginCommandClientEnumValues =
    BuiltSet<LoginCommandClientEnum>(const <LoginCommandClientEnum>[
      _$loginCommandClientEnum_WEB,
      _$loginCommandClientEnum_MOBILE,
    ]);

Serializer<LoginCommandClientEnum> _$loginCommandClientEnumSerializer =
    _$LoginCommandClientEnumSerializer();

class _$LoginCommandClientEnumSerializer
    implements PrimitiveSerializer<LoginCommandClientEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WEB': 'WEB',
    'MOBILE': 'MOBILE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WEB': 'WEB',
    'MOBILE': 'MOBILE',
  };

  @override
  final Iterable<Type> types = const <Type>[LoginCommandClientEnum];
  @override
  final String wireName = 'LoginCommandClientEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoginCommandClientEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoginCommandClientEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoginCommandClientEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoginCommand extends LoginCommand {
  @override
  final LoginCommandClientEnum client;
  @override
  final String? deviceLabel;
  @override
  final String password;
  @override
  final String username;

  factory _$LoginCommand([void Function(LoginCommandBuilder)? updates]) =>
      (LoginCommandBuilder()..update(updates))._build();

  _$LoginCommand._({
    required this.client,
    this.deviceLabel,
    required this.password,
    required this.username,
  }) : super._();
  @override
  LoginCommand rebuild(void Function(LoginCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoginCommandBuilder toBuilder() => LoginCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginCommand &&
        client == other.client &&
        deviceLabel == other.deviceLabel &&
        password == other.password &&
        username == other.username;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, client.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, username.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoginCommand')
          ..add('client', client)
          ..add('deviceLabel', deviceLabel)
          ..add('password', password)
          ..add('username', username))
        .toString();
  }
}

class LoginCommandBuilder
    implements Builder<LoginCommand, LoginCommandBuilder> {
  _$LoginCommand? _$v;

  LoginCommandClientEnum? _client;
  LoginCommandClientEnum? get client => _$this._client;
  set client(LoginCommandClientEnum? client) => _$this._client = client;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _username;
  String? get username => _$this._username;
  set username(String? username) => _$this._username = username;

  LoginCommandBuilder() {
    LoginCommand._defaults(this);
  }

  LoginCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _client = $v.client;
      _deviceLabel = $v.deviceLabel;
      _password = $v.password;
      _username = $v.username;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginCommand other) {
    _$v = other as _$LoginCommand;
  }

  @override
  void update(void Function(LoginCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginCommand build() => _build();

  _$LoginCommand _build() {
    final _$result =
        _$v ??
        _$LoginCommand._(
          client: BuiltValueNullFieldError.checkNotNull(
            client,
            r'LoginCommand',
            'client',
          ),
          deviceLabel: deviceLabel,
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'LoginCommand',
            'password',
          ),
          username: BuiltValueNullFieldError.checkNotNull(
            username,
            r'LoginCommand',
            'username',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
