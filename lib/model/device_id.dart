import 'dart:math';

class DeviceId {
  final String value;

  const DeviceId(this.value);

  static DeviceId generate() {
    final r = Random.secure();
    return DeviceId(
      List.generate(16, (_) => r.nextInt(36).toRadixString(36)).join(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is DeviceId && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'DeviceId($value)';
}
