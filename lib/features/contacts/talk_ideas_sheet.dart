import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../data/settings.dart';
import '../../domain/talk_ideas.dart';
import '../../l10n/l10n.dart';

/// Gesprächsideen über die KI des Familienservers (nur auf Tippen).
Future<void> showTalkIdeas(BuildContext context, Person person) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _IdeasSheet(person: person),
    );

/// Knopf „Gesprächsideen“ — nur sichtbar, wenn KI eingeschaltet und ein
/// Familienserver verbunden ist.
class TalkIdeasButton extends StatelessWidget {
  const TalkIdeasButton({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    return StreamBuilder<String?>(
      stream: s.settings.watch(SettingKeys.aiEnabled),
      builder: (context, snap) {
        if (snap.data != '1' || !s.hub.connected) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: OutlinedButton.icon(
            onPressed: () => showTalkIdeas(context, person),
            icon: const Icon(Icons.auto_awesome_outlined),
            label: Text(context.l10n.aiIdeas),
          ),
        );
      },
    );
  }
}

class _IdeasSheet extends StatefulWidget {
  const _IdeasSheet({required this.person});

  final Person person;

  @override
  State<_IdeasSheet> createState() => _IdeasSheetState();
}

class _IdeasSheetState extends State<_IdeasSheet> {
  late final Future<List<String>?> _ideas = _load();

  /// `null` = KI nicht verfügbar.
  Future<List<String>?> _load() async {
    final s = context.services;
    final lang = context.l10n.localeName;
    if (!await s.hub.aiAvailable()) return null;
    final last = (await s.people.lastContacts())[widget.person.id]?.$1;
    final out = await s.hub.aiJson(
      TalkIdeas.system,
      TalkIdeas.request(
        now: DateTime.now(),
        language: lang,
        lastContact: last,
        importance: widget.person.importance,
        note: widget.person.note,
      ),
      TalkIdeas.schema,
    );
    return TalkIdeas.parse(out);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: FutureBuilder<List<String>?>(
          future: _ideas,
          builder: (context, snap) {
            final theme = Theme.of(context);
            final Widget body;
            if (snap.connectionState != ConnectionState.done) {
              body = Column(
                children: [
                  const LinearProgressIndicator(),
                  const SizedBox(height: 12),
                  Text(l10n.aiThinking),
                ],
              );
            } else if (snap.hasError) {
              body = Text(l10n.aiFailed);
            } else if (snap.data == null) {
              body = Text(l10n.aiUnavailable);
            } else if (snap.data!.isEmpty) {
              body = Text(l10n.aiFailed);
            } else {
              body = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final idea in snap.data!)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.chat_outlined),
                        title: Text(idea),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.aiHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              );
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.aiIdeas, style: theme.textTheme.titleLarge),
                const SizedBox(height: 16),
                body,
              ],
            );
          },
        ),
      ),
    );
  }
}
