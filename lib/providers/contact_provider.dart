import 'package:flutter/foundation.dart';
import '../models/contact.dart';
import '../services/api_service.dart';
import '../services/openai_service.dart';
import 'package:uuid/uuid.dart';

class ContactProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final OpenAIService _openaiService = OpenAIService();
  
  List<Contact> _contacts = [];
  bool _isLoading = false;
  String? _error;

  List<Contact> get contacts => _contacts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load contacts
  Future<void> loadContacts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _contacts = await _apiService.getContacts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Create contact
  Future<bool> createContact({
    required String name,
    String? company,
    String? position,
    required String relationshipType,
    required String personalityType,
    required String preferredTone,
    required String communicationGoal,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final contactData = {
        'name': name,
        'company': company,
        'position': position,
        'relationship_type': relationshipType,
        'personality_type': personalityType,
        'preferred_tone': preferredTone,
        'communication_goal': communicationGoal,
      };

      final contact = await _apiService.createContact(contactData);
      if (contact != null) {
        _contacts.add(contact);
        _isLoading = false;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update contact
  Future<bool> updateContact(
    String contactId, {
    String? name,
    String? company,
    String? position,
    String? relationshipType,
    String? personalityType,
    String? preferredTone,
    String? communicationGoal,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final contactData = <String, dynamic>{};
      if (name != null) contactData['name'] = name;
      if (company != null) contactData['company'] = company;
      if (position != null) contactData['position'] = position;
      if (relationshipType != null) contactData['relationship_type'] = relationshipType;
      if (personalityType != null) contactData['personality_type'] = personalityType;
      if (preferredTone != null) contactData['preferred_tone'] = preferredTone;
      if (communicationGoal != null) contactData['communication_goal'] = communicationGoal;

      final updatedContact = await _apiService.updateContact(contactId, contactData);
      if (updatedContact != null) {
        final index = _contacts.indexWhere((c) => c.contactId == contactId);
        if (index != -1) {
          _contacts[index] = updatedContact;
        }
        _isLoading = false;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete contact
  Future<bool> deleteContact(String contactId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _apiService.deleteContact(contactId);
      if (success) {
        _contacts.removeWhere((c) => c.contactId == contactId);
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Get contact by ID
  Contact? getContactById(String contactId) {
    try {
      return _contacts.firstWhere((c) => c.contactId == contactId);
    } catch (e) {
      return null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
