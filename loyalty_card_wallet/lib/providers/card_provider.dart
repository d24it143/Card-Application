import 'package:flutter/material.dart';
import '../models/loyalty_card.dart';
import '../services/storage_service.dart';

class CardProvider with ChangeNotifier {
  final StorageService _storageService;
  List<LoyaltyCard> _cards = [];

  CardProvider(this._storageService) {
    _loadCards();
  }

  List<LoyaltyCard> get cards => _cards;

  void _loadCards() {
    _cards = _storageService.getCards();
    notifyListeners();
  }

  Future<void> addCard(LoyaltyCard card) async {
    await _storageService.addCard(card);
    _loadCards();
  }

  Future<void> deleteCard(String id) async {
    await _storageService.deleteCard(id);
    _loadCards();
  }
}
