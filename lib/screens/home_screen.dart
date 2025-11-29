import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

import '../providers/quote_provider.dart';
import '../widgets/quote_card.dart';
import '../widgets/action_button.dart';
import '../widgets/category_chip.dart';
import '../util/responsive_helper.dart';

import 'widgets/home_appbar.dart';
import 'widgets/category_filter.dart';
import 'widgets/actions_section.dart';
import 'widgets/history_bottom_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);
    final provider = Provider.of<QuoteProvider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.1),
              Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              HomeAppBar(onHistoryTap: () {
                showHistoryBottomSheet(context);
              }),
              const SizedBox(height: 16),
              CategoryFilter(provider: provider),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: responsive.wp(5),
                      vertical: responsive.hp(2),
                    ),
                    child: Column(
                      children: [
                        QuoteCard(
                          quote: provider.currentQuote,
                          isAnimating: provider.isAnimating,
                        ),
                        SizedBox(height: responsive.hp(4)),
                        ActionsSection(provider: provider),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
