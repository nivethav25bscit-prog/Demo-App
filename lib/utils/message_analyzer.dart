import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

enum MessageRiskLevel {
  low,
  medium,
  high,
}

extension MessageRiskLevelX on MessageRiskLevel {
  String get label => switch (this) {
        MessageRiskLevel.low => 'LOW RISK INDICATORS',
        MessageRiskLevel.medium => 'MODERATE RISK INDICATORS',
        MessageRiskLevel.high => 'HIGH RISK INDICATORS',
      };

  Color get color => switch (this) {
        MessageRiskLevel.low => ScamoraColors.emeraldGreen,
        MessageRiskLevel.medium => ScamoraColors.warningYellow,
        MessageRiskLevel.high => ScamoraColors.dangerRed,
      };
}

class MessageAnalysisResult {
  const MessageAnalysisResult({
    required this.riskLevel,
    required this.indicators,
    required this.summary,
  });

  final MessageRiskLevel riskLevel;
  final List<String> indicators;
  final String summary;
}

/// Basic rule-based analyzer for suspicious SMS messages, emails, or links.
/// Note: Rule-based checks cannot guarantee scam detection.
abstract final class MessageAnalyzer {
  static final RegExp _urlRegex = RegExp(
    r'(https?:\/\/[^\s]+|www\.[^\s]+|\b[a-z0-9-]+\.(xyz|top|tk|ml|ga|cf|club|click|link)\b)',
    caseSensitive: false,
  );
  static final RegExp _shortenerRegex = RegExp(
    r'\b(bit\.ly|tinyurl\.com|t\.co|rb\.gy|cutt\.ly|shorturl\.at)\b',
    caseSensitive: false,
  );
  static final RegExp _urgencyRegex = RegExp(
    r'\b(urgent|immediately|blocked|suspended|within\s+\d+\s*(hour|hr|minute|min)|expire|final\s+warning|act\s+now)\b',
    caseSensitive: false,
  );
  static final RegExp _sensitiveRequestRegex = RegExp(
    r'\b(otp|pin|cvv|password|kyc|upi\s*pin|bank\s*details|card\s*number|verify\s*account)\b',
    caseSensitive: false,
  );
  static final RegExp _lureRegex = RegExp(
    r'\b(won|winner|lottery|prize|cashback|guaranteed\s+return|registration\s+fee|processing\s+fee|refundable\s+fee|earn\s+daily)\b',
    caseSensitive: false,
  );
  static final RegExp _remoteAccessRegex = RegExp(
    r'\b(anydesk|teamviewer|quicksupport|screen\s*share|remote\s*access)\b',
    caseSensitive: false,
  );

  static MessageAnalysisResult analyze(String input) {
    final text = input.trim();
    final indicators = <String>[];

    if (_sensitiveRequestRegex.hasMatch(text)) {
      indicators.add(
        'Mentions sensitive credentials or verification (OTP, PIN, CVV, KYC, or bank details).',
      );
    }
    if (_urgencyRegex.hasMatch(text)) {
      indicators.add(
        'Uses high-urgency or threat language (e.g., account suspension or strict deadline).',
      );
    }
    if (_urlRegex.hasMatch(text)) {
      indicators.add(
        'Contains a web link or unusual domain that should be verified independently.',
      );
    }
    if (_shortenerRegex.hasMatch(text)) {
      indicators.add(
        'Uses a shortened URL that hides the true destination website.',
      );
    }
    if (_lureRegex.hasMatch(text)) {
      indicators.add(
        'Promises prizes, guaranteed returns, or asks for upfront registration/processing fees.',
      );
    }
    if (_remoteAccessRegex.hasMatch(text)) {
      indicators.add(
        'References remote-access or screen-sharing tools commonly abused in payment scams.',
      );
    }

    final MessageRiskLevel riskLevel;
    final String summary;
    if (indicators.length >= 2 ||
        (_sensitiveRequestRegex.hasMatch(text) && _urlRegex.hasMatch(text))) {
      riskLevel = MessageRiskLevel.high;
      summary =
          'Multiple common scam patterns were detected. Do not click links, share codes, or send money.';
    } else if (indicators.length == 1) {
      riskLevel = MessageRiskLevel.medium;
      summary =
          'One potential warning sign was detected. Verify the sender through an official app or phone number.';
    } else {
      riskLevel = MessageRiskLevel.low;
      summary =
          'No common rule-based red flags matched, but you should still verify unfamiliar senders independently.';
    }

    return MessageAnalysisResult(
      riskLevel: riskLevel,
      indicators: indicators,
      summary: summary,
    );
  }
}
