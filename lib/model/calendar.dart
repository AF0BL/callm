import 'device_id.dart';

class Calendar {
  final String id;
  final DeviceId ownerId;

  const Calendar({required this.id, required this.ownerId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Calendar && other.id == id && other.ownerId == ownerId);

  @override
  int get hashCode => Object.hash(id, ownerId);

  @override
  String toString() => 'Calendar($id, owner: $ownerId)';
}

