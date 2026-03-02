import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/constants.dart';
import '../models/contact.dart';
import '../models/reply_variation.dart';

/// OpenAI Service for direct API integration
/// Use this if you don't have a backend API
class OpenAIService {
  final String apiKey = AppConstants.openaiApiKey;
  final String model = AppConstants.openaiModel;
  final String baseUrl = 'https://api.openai.com/v1';

  Future<List<ReplyVariation>> generateReply({
    required Contact contact,
    required String platform,
    required String originalMessage,
    String? intent,
  }) async {
    final variations = <ReplyVariation>[];
    final types = ['Safe Professional', 'Persuasive', 'Short & Direct'];

    for (final type in types) {
      final prompt = _buildPrompt(
        contact: contact,
        platform: platform,
        originalMessage: originalMessage,
        intent: intent,
        variationType: type,
      );

      final text = await _callOpenAI(prompt);
      if (text != null) {
        variations.add(ReplyVariation(type: type, text: text));
      }
    }

    return variations;
  }

  Future<String?> modifyReply({
    required String replyText,
    required String modification,
    required String platform,
  }) async {
    final modificationPrompts = {
      'make_polite': 'Make this reply more polite and courteous while keeping the same message:',
      'make_stronger': 'Make this reply more assertive and stronger while keeping it professional:',
      'shorten': 'Shorten this reply to the absolute minimum while keeping the core message:',
      'add_urgency': 'Add a sense of urgency to this reply without being pushy:',
      'add_persuasion': 'Add persuasive psychology principles to make this reply more compelling:',
    };

    final promptPrefix = modificationPrompts[modification] ?? 'Improve this reply:';
    final platformContext = platform == 'WhatsApp'
        ? 'Keep it short and conversational for WhatsApp.'
        : 'Maintain email format and professionalism.';

    final prompt = '''
You are an expert communication editor. $platformContext

RULES:
- Return ONLY the modified reply text
- Do not add explanations or commentary
- Sound natural and human
- Maintain appropriate tone for the platform

$promptPrefix

$replyText
''';

    return await _callOpenAI(prompt);
  }

  String _buildPrompt({
    required Contact contact,
    required String platform,
    required String originalMessage,
    String? intent,
    required String variationType,
  }) {
    final platformInstructions = platform == 'WhatsApp'
        ? 'Keep it SHORT and conversational. 2-3 sentences max. No formal greetings or signatures. WhatsApp style - direct and friendly.'
        : 'Use proper email format with greeting, body, and closing. Be professional and well-structured.';

    final toneMapping = {
      'Very Formal': 'extremely formal and respectful',
      'Professional': 'professional and courteous',
      'Friendly': 'warm and friendly',
      'Persuasive': 'persuasive and compelling',
      'Casual': 'casual and relaxed',
    };

    final personalityContext = {
      'Strict': 'This person values rules, precision, and formality. Be clear and structured.',
      'Friendly': 'This person is warm and personable. You can be more casual.',
      'Formal': 'This person expects professionalism. Maintain formal tone.',
      'Direct': 'This person values brevity. Get to the point quickly.',
      'Emotional': 'This person values empathy. Show understanding and warmth.',
      'Professional': 'This person values competence and clarity. Be precise and professional.',
    };

    final relationshipContext = {
      'Client': 'This is a paying client. Prioritize their satisfaction and show value.',
      'Investor': 'This is an investor. Be concise, data-focused, and credible.',
      'Employee': 'This is an employee. Be clear, supportive, and professional.',
      'Lead': 'This is a potential customer. Be persuasive and value-driven.',
      'Partner': 'This is a business partner. Be collaborative and strategic.',
    };

    final intentInstructions = intent != null
        ? '\nIntent: $intent. Make sure the reply aligns with this goal.'
        : '';

    final variationInstructions = {
      'Safe Professional': 'Create a SAFE, diplomatic, professional reply. Avoid risks. Be courteous and measured.',
      'Persuasive': 'Create a PERSUASIVE reply that compels action. Use persuasive techniques subtly. Be confident and value-focused.',
      'Short & Direct': 'Create the SHORTEST possible reply. Maximum 1-2 sentences. Get straight to the point.',
    };

    return '''
You are an expert communication assistant. Generate a reply based on these parameters:

Recipient Profile:
- Name: ${contact.name}
- Position: ${contact.position ?? 'Unknown'}
- Company: ${contact.company ?? 'Unknown'}
- Relationship: ${contact.relationshipType} - ${relationshipContext[contact.relationshipType]}
- Personality: ${contact.personalityType} - ${personalityContext[contact.personalityType]}
- Preferred Tone: ${toneMapping[contact.preferredTone] ?? 'professional'}
- Communication Goal: ${contact.communicationGoal}

Platform: $platform
$platformInstructions

Variation Type: $variationType
${variationInstructions[variationType]}
$intentInstructions

RULES:
- Sound natural and human, never robotic
- Adapt tone to recipient's personality and preferences
- Match the platform's communication style
- Do not use emojis unless the tone is very casual
- Be culturally neutral and globally professional
- DO NOT add any explanations or meta-commentary
- Return ONLY the reply text itself

Original message received:
$originalMessage

Generate the $variationType reply:
''';
  }

  Future<String?> _callOpenAI(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'user', 'content': prompt},
          ],
          'temperature': 0.7,
          'max_tokens': 500,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].toString().trim();
      } else {
        print('OpenAI API error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error calling OpenAI: $e');
      return null;
    }
  }
}
