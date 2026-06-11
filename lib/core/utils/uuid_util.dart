import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// UUID v4 생성
String generateUuid() => _uuid.v4();
