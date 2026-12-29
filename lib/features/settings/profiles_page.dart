import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../data/repositories/profile_repository.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import '../../widgets/profiles.dart';

Future<void> openProfiles(BuildContext context) => Navigator.of(context).push(
  MaterialPageRoute<void>(builder: (_) => const ProfilesPage()),
);

/// Profile anlegen, umbenennen, entfernen.
class ProfilesPage extends StatelessWidget {
  const ProfilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.profilesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(context, null),
        icon: const Icon(Icons.person_add_alt),
        label: Text(l10n.profilesAdd),
      ),
      body: FutureBuilder<String>(
        future: s.profiles.selfId(),
        builder: (context, self) => StreamBuilder<List<Profile>>(
          stream: s.profiles.watchAll(),
          builder: (context, snapshot) {
            final all = snapshot.data ?? const [];
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(l10n.profilesIntro),
                ),
                for (final p in all)
                  Card(
                    child: ListTile(
                      leading: ProfileAvatar(p, radius: 20),
                      title: Text(profileLabel(context, p)),
                      subtitle: Text(
                        p.id == self.data
                            ? l10n.profileSelf
                            : p.hubNode.isNotEmpty && p.userId != null
                            ? l10n.profileFamily
                            : p.kind == ProfileKind.child
                            ? l10n.profileKindChild
                            : l10n.profileKindAdult,
                      ),
                      trailing: p.id == self.data || all.length < 2
                          ? null
                          : IconButton(
                              tooltip: l10n.profileRemove,
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _remove(context, p),
                            ),
                      onTap: () => _edit(context, p),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, Profile? p) async {
    final s = context.services;
    final l10n = context.l10n;
    final name = TextEditingController(text: p == null ? '' : p.name);
    var kind = p?.kind ?? ProfileKind.adult;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(p == null ? l10n.profilesAdd : l10n.profileRename),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: l10n.profileName,
                  hintText: p == null ? null : l10n.profileMe,
                ),
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: ProfileKind.adult, label: Text(l10n.profileKindAdult)),
                  ButtonSegment(value: ProfileKind.child, label: Text(l10n.profileKindChild)),
                ],
                selected: {kind},
                onSelectionChanged: (v) => setState(() => kind = v.first),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.commonSave),
            ),
          ],
        ),
      ),
    );
    final text = name.text.trim();
    name.dispose();
    if (ok != true) return;
    if (p == null) {
      if (text.isEmpty) return;
      await s.profiles.add(name: text, kind: kind);
    } else {
      await s.profiles.update(p.id, name: Value(text), kind: Value(kind));
    }
  }

  Future<void> _remove(BuildContext context, Profile p) async {
    final l10n = context.l10n;
    final ok = await confirm(
      context,
      title: '${l10n.profileRemove}: ${profileLabel(context, p)}',
      message: l10n.profileRemoveText,
      confirmLabel: l10n.profileRemove,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (ok && context.mounted) await context.services.profiles.remove(p.id);
  }
}
