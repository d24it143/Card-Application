import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'loyalty_card.g.dart';

@HiveType(typeId: 0)
class LoyaltyCard extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String encryptedNumber;

  @HiveField(3)
  final String maskedNumber;

  @HiveField(4)
  final DateTime? expiryDate;

  @HiveField(5)
  final int colorValue;

  LoyaltyCard({
    String? id,
    required this.name,
    required this.encryptedNumber,
    required this.maskedNumber,
    this.expiryDate,
    required this.colorValue,
  }) : id = id ?? const Uuid().v4();
}
