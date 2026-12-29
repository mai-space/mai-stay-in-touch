import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../data/repositories/family_repository.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import '../../widgets/labels.dart';
import '../../widgets/profiles.dart';
import 'contacts_page.dart';

/// Kontaktseite: „Mit der Familie teilen“ und wer zuletzt Kontakt hatte.
class FamilyShareCard extends StatelessWidget {
  const FamilyShareCard({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    final l10n = context.l10n;
    final shared = person.familyContactId != null;
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.family_restroom),
            title: Text(l10n.familyShare),
            subtitle: Text(l10n.familyShareText),
            value: shared,
            onChanged: (v) =>
                v ? s.family.share(person.id) : s.family.unshare(person.id),
          ),
          if (shared)
            StreamBuilder<void>(
              stream: s.suggestions.changes(),
              builder: (context, _) => FutureBuilder<(FamilyContactNote, Profile?)?>(
                future: _lastByOthers(s),
                builder: (context, snap) {
                  final v = snap.data;
                  if (v == null) return const SizedBox.shrink();
                  final (note, profile) = v;
                  return ListTile(
                    leading: profile == null
                        ? const Icon(Icons.history)
                        : ProfileAvatar(profile),
                    title: Text(
                      l10n.familyLastBy(
                        profile == null ? '?' : profileLabel(context, profile),
                        l10n.lastContact(note.at),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<(FamilyContactNote, Profile?)?> _lastByOthers(AppServices s) async {
    final fid = person.familyContactId;
    if (fid == null) return null;
    final note = (await s.family.lastByOthers(person.profileId))[fid];
    if (note == null) return null;
    return (note, await s.profiles.byId(note.profileId));
  }
}

/// Kontaktliste: von der Familie geteilte Kontakte zum Übernehmen.
class FamilyOffers extends StatelessWidget {
  const FamilyOffers({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    final l10n = context.l10n;
    return StreamBuilder<List<FamilyContact>>(
      stream: s.family.watchOffered(),
      builder: (context, snap) {
        final offers = snap.data ?? const [];
        if (offers.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionTitle(l10n.familyOffered),
              Card(
                child: Column(
                  children: [
                    for (final c in offers)
                      FutureBuilder<Profile?>(
                        future: s.profiles.byId(c.sharedBy),
                        builder: (context, by) => ListTile(
                          leading: PersonAvatar(c.name),
                          title: Text(c.name),
                          subtitle: by.data == null
                              ? null
                              : Text(l10n.familySharedBy(profileLabel(context, by.data!))),
                          trailing: TextButton(
                            onPressed: () async {
                              final id = await s.family.adopt(c.id);
                              if (!context.mounted) return;
                              showSnack(context, l10n.familyAdopted);
                              await openPerson(context, id);
                            },
                            child: Text(l10n.familyAdopt),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
