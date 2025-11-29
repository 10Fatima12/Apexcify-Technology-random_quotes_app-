import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/quote_provider.dart';

void showHistoryBottomSheet(BuildContext context) {
  final provider = Provider.of<QuoteProvider>(context, listen: false);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _HistorySheet(provider: provider),
  );
}

class _HistorySheet extends StatelessWidget {
  final QuoteProvider provider;
  const _HistorySheet({required this.provider});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) => Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quote History',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (provider.quotesHistory.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      provider.clearHistory();
                      Navigator.pop(context);
                    },
                    child: const Text('Clear'),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: provider.quotesHistory.isEmpty
                ? Center(
              child: Text('No quotes in history yet'),
            )
                : ListView.builder(
              controller: scrollController,
              itemCount: provider.quotesHistory.length,
              itemBuilder: (context, index) {
                final quote = provider.quotesHistory.reversed.toList()[index];
                return ListTile(
                  title: Text(
                    quote.text,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text('— ${quote.author}'),
                  trailing: Chip(label: Text(quote.category)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
