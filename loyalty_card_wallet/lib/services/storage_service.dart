import 'package:hive/hive.dart';
import '../models/loyalty_card.dart';
import '../utils/constants.dart';

class StorageService {
  late Box<LoyaltyCard> _box;

  Future<void> init() async {
    _box = await Hive.openBox<LoyaltyCard>(AppConstants.hiveBoxName);
  }

  List<LoyaltyCard> getCards() {
    return _box.values.toList();
  }

  Future<void> addCard(LoyaltyCard card) async {
    await _box.put(card.id, card);
  }

  Future<void> deleteCard(String id) async {
    await _box.delete(id);
  }
}
