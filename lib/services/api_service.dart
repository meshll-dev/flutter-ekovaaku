import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/constants.dart';
import '../models/contact.dart';
import '../models/reply_variation.dart';
import 'storage_service.dart';

class ApiService {
  final StorageService _storage = StorageService();
  final String baseUrl = AppConstants.backendUrl;

  Map<String, String> _getHeaders() {
    final token = _storage.getSessionToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // ==================== Contact APIs ====================

  Future<List<Contact>> getContacts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/contacts'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Contact.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load contacts: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting contacts: $e');
      return [];
    }
  }

  Future<Contact?> createContact(Map<String, dynamic> contactData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/contacts'),
        headers: _getHeaders(),
        body: jsonEncode(contactData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Contact.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to create contact: ${response.statusCode}');
      }
    } catch (e) {
      print('Error creating contact: $e');
      return null;
    }
  }

  Future<Contact?> updateContact(String contactId, Map<String, dynamic> contactData) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/api/contacts/$contactId'),
        headers: _getHeaders(),
        body: jsonEncode(contactData),
      );

      if (response.statusCode == 200) {
        return Contact.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to update contact: ${response.statusCode}');
      }
    } catch (e) {
      print('Error updating contact: $e');
      return null;
    }
  }

  Future<bool> deleteContact(String contactId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/api/contacts/$contactId'),
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error deleting contact: $e');
      return false;
    }
  }

  // ==================== AI Reply APIs ====================

  Future<List<ReplyVariation>> generateReply({
    required String contactId,
    required String platform,
    required String originalMessage,
    String? intent,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/generate-reply'),
        headers: _getHeaders(),
        body: jsonEncode({
          'contact_id': contactId,
          'platform': platform,
          'original_message': originalMessage,
          'intent': intent,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> variations = data['variations'];
        return variations.map((json) => ReplyVariation.fromJson(json)).toList();
      } else {
        throw Exception('Failed to generate reply: ${response.statusCode}');
      }
    } catch (e) {
      print('Error generating reply: $e');
      return [];
    }
  }

  Future<String?> modifyReply({
    required String replyText,
    required String modification,
    required String platform,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/modify-reply'),
        headers: _getHeaders(),
        body: jsonEncode({
          'reply_text': replyText,
          'modification': modification,
          'platform': platform,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['modified_reply'];
      } else {
        throw Exception('Failed to modify reply: ${response.statusCode}');
      }
    } catch (e) {
      print('Error modifying reply: $e');
      return null;
    }
  }
}
