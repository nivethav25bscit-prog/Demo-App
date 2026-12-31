import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/message_analyzer.dart';
import 'package:scamora/widgets/scamora_button.dart';

/// Screen where users paste suspicious SMS messages, emails, or links
/// for basic rule-based warning analysis with a clear accuracy disclaimer.
class MessageCheckerScreen extends StatefulWidget {
  const MessageCheckerScreen({super.key});

  @override
  State<MessageCheckerScreen> createState() => _MessageCheckerScreenState();
}

class _MessageCheckerScreenState extends State<MessageCheckerScreen> {
  final _controller = TextEditingController();
  MessageAnalysisResult? _result;
  String? _inputError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _analyzeMessage() {
    FocusScope.of(context).unfocus();
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        _inputError = 'Please paste a message, email, or link to analyze.';
        _result = null;
      });
      return;
    }

    setState(() {
      _inputError = null;
      _result = MessageAnalyzer.analyze(text);
    });
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _inputError = null;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Suspicious Message Checker'),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.6),
              radius: 1.3,
              colors: [
                ScamoraColors.deepNavy,
                ScamoraColors.midnightBlack,
              ],
            ),
          ),
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(ScamoraSpacing.lg),
              children: [
                Text(
                  'Check a Message or Link',
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: ScamoraSpacing.xs),
                Text(
                  'Paste an SMS, email, or URL below to scan for common rule-based scam warning signs.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: ScamoraSpacing.md),
                Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.warningYellow.withValues(alpha: 0.1),
                    borderRadius: ScamoraRadius.button,
                    border: Border.all(
                      color: ScamoraColors.warningYellow.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: ScamoraColors.warningYellow,
                        size: 20,
                      ),
                      const SizedBox(width: ScamoraSpacing.sm),
                      Expanded(
                        child: Text(
                          'Disclaimer: This tool uses basic rule-based checks and cannot guarantee scam detection. Always verify directly with official sources.',
                          style: textTheme.labelMedium?.copyWith(
                            color: ScamoraColors.warningYellow,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),
                TextField(
                  controller: _controller,
                  maxLines: 5,
                  style: const TextStyle(color: ScamoraColors.white),
                  decoration: InputDecoration(
                    hintText:
                        'Paste suspicious SMS, email text, or link here...',
                    hintStyle: TextStyle(
                      color: ScamoraColors.white.withValues(alpha: 0.42),
                    ),
                    errorText: _inputError,
                    errorStyle: const TextStyle(color: ScamoraColors.dangerRed),
                    filled: true,
                    fillColor: ScamoraColors.deepNavy.withValues(alpha: 0.9),
                    border: OutlineInputBorder(
                      borderRadius: ScamoraRadius.button,
                      borderSide: BorderSide(
                        color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: ScamoraRadius.button,
                      borderSide: BorderSide(
                        color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: ScamoraRadius.button,
                      borderSide: const BorderSide(
                        color: ScamoraColors.neonCyan,
                        width: 1.6,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: ScamoraButton(
                        label: 'Analyze Message',
                        onPressed: _analyzeMessage,
                      ),
                    ),
                    if (_controller.text.isNotEmpty || _result != null) ...[
                      const SizedBox(width: ScamoraSpacing.sm),
                      ScamoraButton(
                        label: 'Clear',
                        variant: ScamoraButtonVariant.outlined,
                        onPressed: _clear,
                      ),
                    ],
                  ],
                ),
                if (_result != null) ...[
                  const SizedBox(height: ScamoraSpacing.lg),
                  _ResultCard(result: _result!),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});

  final MessageAnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final riskColor = result.riskLevel.color;

    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.md),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(color: riskColor.withValues(alpha: 0.7)),
        boxShadow: ScamoraShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: ScamoraSpacing.sm,
              vertical: ScamoraSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: riskColor.withValues(alpha: 0.16),
              borderRadius: ScamoraRadius.chip,
            ),
            child: Text(
              result.riskLevel.label,
              style: textTheme.labelMedium?.copyWith(
                color: riskColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: ScamoraSpacing.sm),
          Text(
            result.summary,
            style: textTheme.bodyLarge,
          ),
          if (result.indicators.isNotEmpty) ...[
            const SizedBox(height: ScamoraSpacing.md),
            Text(
              'Detected Risk Indicators',
              style: textTheme.titleMedium?.copyWith(color: riskColor),
            ),
            const SizedBox(height: ScamoraSpacing.xs),
            ...result.indicators.map(
              (indicator) => Padding(
                padding: const EdgeInsets.only(bottom: ScamoraSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 16,
                        color: riskColor,
                      ),
                    ),
                    const SizedBox(width: ScamoraSpacing.sm),
                    Expanded(
                      child: Text(
                        indicator,
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.white.withValues(alpha: 0.88),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
