import 'package:flutter/material.dart';
import '../../providers/quote_provider.dart';
import '../../widgets/action_button.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class ActionsSection extends StatelessWidget {
  final QuoteProvider provider;

  const ActionsSection({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        ActionButton(
          icon: Icons.refresh_rounded,
          label: 'New Quote',
          onPressed: provider.getRandomQuote,
          isPrimary: true,
        ),
        ActionButton(
          icon: Icons.share_rounded,
          label: 'Share',
          onPressed: () => _shareQuote(),
        ),
        ActionButton(
          icon: Icons.copy_rounded,
          label: 'Copy',
          onPressed: () => _copyQuote(context),
        ),
      ],
    );
  }

  void _shareQuote() {
    if (provider.currentQuote == null) return;
    Share.share('"${provider.currentQuote!.text}" — ${provider.currentQuote!.author}');
  }

  void _copyQuote(BuildContext context) {
    if (provider.currentQuote == null) return;

    Clipboard.setData(
      ClipboardData(text: '"${provider.currentQuote!.text}" - ${provider.currentQuote!.author}'),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quote copied!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}

