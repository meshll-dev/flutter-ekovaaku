class AppConstants {
  // App Info
  static const String appName = 'EkoVaaku';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  // TODO: Replace with your backend URL
  static const String backendUrl = 'https://your-backend-url.com';
  
  // TODO: Replace with your OpenAI API key
  static const String openaiApiKey = 'sk-your-openai-key-here';
  static const String openaiModel = 'gpt-4';
  
  // Storage Keys
  static const String keySessionToken = 'session_token';
  static const String keyUser = 'user';
  static const String keyContacts = 'contacts';
  
  // Contact Profile Options
  static const List<String> relationshipTypes = [
    'Client',
    'Investor',
    'Employee',
    'Lead',
    'Partner',
  ];
  
  static const List<String> personalityTypes = [
    'Strict',
    'Friendly',
    'Formal',
    'Direct',
    'Emotional',
    'Professional',
  ];
  
  static const List<String> preferredTones = [
    'Very Formal',
    'Professional',
    'Friendly',
    'Persuasive',
    'Casual',
  ];
  
  static const List<String> communicationGoals = [
    'Close Deal',
    'Follow-up',
    'Networking',
    'Complaint',
    'Apology',
    'Negotiation',
  ];
  
  // Reply Intents
  static const List<String> replyIntents = [
    'Close Deal',
    'Follow up',
    'Apologize',
    'Negotiate',
    'Clarify',
    'Reject politely',
    'Ask for meeting',
    'Custom',
  ];
  
  // Reply Modification Types
  static const Map<String, String> modificationTypes = {
    'make_polite': 'Make Politer',
    'make_stronger': 'Make Stronger',
    'shorten': 'Shorten',
    'add_urgency': 'Add Urgency',
    'add_persuasion': 'Add Persuasion',
  };
}
