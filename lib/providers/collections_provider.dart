import 'package:flutter/foundation.dart';
import '../models/quote.dart';
import '../services/collections_service.dart';

class CollectionsProvider with ChangeNotifier {
  final CollectionsService _service = CollectionsService();

  List<Collection> _collections = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Collection> get collections => _collections;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  CollectionsProvider() {
    loadCollections();
  }

  Future<void> loadCollections() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _collections = await _service.getCollections();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error loading collections: $e';
      notifyListeners();
    }
  }

  Future<bool> createCollection(String name, {String? description}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _service.createCollection(name, description: description);
      if (success) {
        await loadCollections();
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error creating collection: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> addQuoteToCollection(String collectionId, Quote quote) async {
    try {
      final success = await _service.addQuoteToCollection(collectionId, quote);
      if (success) {
        await loadCollections();
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeQuoteFromCollection(String collectionId, Quote quote) async {
    try {
      final success = await _service.removeQuoteFromCollection(collectionId, quote);
      if (success) {
        await loadCollections();
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCollection(String collectionId) async {
    try {
      final success = await _service.deleteCollection(collectionId);
      if (success) {
        await loadCollections();
      }
      return success;
    } catch (e) {
      return false;
    }
  }
}
