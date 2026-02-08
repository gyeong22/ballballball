import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../my_profile_provider.dart';
import 'companion_history_widget.dart';
import 'profile_section_card.dart';

class CompanionHistorySection extends ConsumerWidget {
  final int totalCount;
  final void Function(int companionId, bool isClosed) onTap;

  const CompanionHistorySection({
    super.key,
    required this.totalCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companionsAsync = ref.watch(myParticipatedCompanionsProvider);

    return ProfileSectionCard(
      child: companionsAsync.when(
        loading: () => CompanionHistoryWidget(
          totalCount: totalCount,
          items: const [],
          onTap: null,
        ),
        error: (e, s) => CompanionHistoryWidget(
          totalCount: totalCount,
          items: const [],
          onTap: null,
          showError: true,
        ),
        data: (companions) => CompanionHistoryWidget(
          totalCount: totalCount,
          items: companions
              .map((c) => CompanionHistoryItem(
                    title: c.title,
                    onTap: () => onTap(c.id, c.isClosed),
                  ))
              .toList(),
          onTap: null,
        ),
      ),
    );
  }
}
