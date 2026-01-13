import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/quote.dart';
import '../config/supabase_config.dart';
import '../config/constants.dart';
import 'supabase_service.dart';

class Collection {
  final String id;
  final String name;
  final String? description;
  final List<Quote> quotes;
  final DateTime createdAt;

  Collection({
    required this.id,
    required this.name,
    this.description,
    required this.quotes,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'quotes': quotes.map((q) => q.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Collection.fromJson(Map<String, dynamic> json) {
    return Collection(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      quotes: (json['quotes'] as List?)
              ?.map((q) => Quote.fromJson(q))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class CollectionsService {
  SupabaseClient? get _supabase {
    if (!SupabaseService.isInitialized) {
      return null;
    }
    try {
      return SupabaseService.client;
    } catch (e) {
      return null;
    }
  }

  Future<List<Collection>> getCollections() async {
    try {
      if (SupabaseService.isInitialized && _supabase != null && _supabase!.auth.currentUser != null) {
        // Get from Supabase
        final userId = _supabase!.auth.currentUser!.id;
        final collectionsResponse = await _supabase!
            .from(SupabaseConfig.collectionsTable)
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false);

        final collections = <Collection>[];
        for (var collectionData in collectionsResponse) {
          // Get quotes for this collection
          final quotesResponse = await _supabase!
              .from(SupabaseConfig.collectionQuotesTable)
              .select('quote_id, quotes(*)')
              .eq('collection_id', collectionData['id']);

          final quotes = (quotesResponse as List)
              .map((item) {
                if (item['quotes'] != null) {
                  return Quote.fromJson(item['quotes']);
                }
                return null;
              })
              .whereType<Quote>()
              .toList();

          collections.add(Collection(
            id: collectionData['id'],
            name: collectionData['name'],
            description: collectionData['description'],
            quotes: quotes,
            createdAt: DateTime.parse(collectionData['created_at']),
          ));
        }

        return collections;
      } else {
        // Get from local storage
        return await _getLocalCollections();
      }
    } catch (e) {
      return await _getLocalCollections();
    }
  }

  Future<List<Collection>> _getLocalCollections() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final collectionsJson = prefs.getStringList(AppConstants.collectionsKey) ?? [];
      
      return collectionsJson
          .map((jsonString) => Collection.fromJson(json.decode(jsonString)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> createCollection(String name, {String? description}) async {
    try {
      final collection = Collection(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        description: description,
        quotes: [],
        createdAt: DateTime.now(),
      );

      if (SupabaseService.isInitialized && _supabase != null && _supabase!.auth.currentUser != null) {
        // Save to Supabase
        final userId = _supabase!.auth.currentUser!.id;
        await _supabase!
            .from(SupabaseConfig.collectionsTable)
            .insert({
              'user_id': userId,
              'name': name,
              'description': description,
            })
            .select()
            .single();

        return true;
      } else {
        // Save locally
        final collections = await _getLocalCollections();
        collections.add(collection);
        return await _saveLocalCollections(collections);
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> addQuoteToCollection(String collectionId, Quote quote) async {
    try {
      if (SupabaseService.isInitialized && _supabase != null && _supabase!.auth.currentUser != null) {
        // Add to Supabase
        await _supabase!.from(SupabaseConfig.collectionQuotesTable).insert({
          'collection_id': collectionId,
          'quote_id': quote.id,
        });
        return true;
      } else {
        // Add to local collection
        final collections = await _getLocalCollections();
        final collection = collections.firstWhere((c) => c.id == collectionId);
        if (!collection.quotes.any((q) => q.id == quote.id)) {
          collection.quotes.add(quote);
          return await _saveLocalCollections(collections);
        }
        return true;
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeQuoteFromCollection(String collectionId, Quote quote) async {
    try {
      if (SupabaseService.isInitialized && _supabase != null && _supabase!.auth.currentUser != null) {
        // Remove from Supabase
        await _supabase!
            .from(SupabaseConfig.collectionQuotesTable)
            .delete()
            .eq('collection_id', collectionId)
            .eq('quote_id', quote.id);
        return true;
      } else {
        // Remove from local collection
        final collections = await _getLocalCollections();
        final collection = collections.firstWhere((c) => c.id == collectionId);
        collection.quotes.removeWhere((q) => q.id == quote.id);
        return await _saveLocalCollections(collections);
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCollection(String collectionId) async {
    try {
      if (SupabaseService.isInitialized && _supabase != null && _supabase!.auth.currentUser != null) {
        // Delete from Supabase
        await _supabase!
            .from(SupabaseConfig.collectionsTable)
            .delete()
            .eq('id', collectionId);
        return true;
      } else {
        // Delete from local
        final collections = await _getLocalCollections();
        collections.removeWhere((c) => c.id == collectionId);
        return await _saveLocalCollections(collections);
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> _saveLocalCollections(List<Collection> collections) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final collectionsJson = collections
          .map((collection) => json.encode(collection.toJson()))
          .toList();
      return await prefs.setStringList(AppConstants.collectionsKey, collectionsJson);
    } catch (e) {
      return false;
    }
  }
}
