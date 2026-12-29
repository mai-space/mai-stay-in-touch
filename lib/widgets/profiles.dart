import 'package:flutter/material.dart';

import '../app/services.dart';
import '../data/app_database.dart';
import '../domain/phone.dart';
import '../features/settings/profiles_page.dart';
import '../l10n/l10n.dart';

/// Anzeigename eines Profils („Ich“, solange keiner vergeben ist).
String profileLabel(BuildContext context, Profile p) =>
    p.name.isEmpty ? context.l10n.profileMe : p.name;

Color? _parseColor(String hex) {
  final v = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  if (v == null || hex.length != 7) return null;
  return Color(0xFF000000 | v);
}

/// Rundes Profilbild mit Kürzel in der Profilfarbe.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar(this.profile, {super.key, this.radius = 16});

  final Profile profile;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = _parseColor(profile.color) ?? scheme.primary;
    final fg = ThemeData.estimateBrightnessForColor(bg) == Brightness.dark
        ? Colors.white
        : Colors.black87;
    final label = profile.short.isNotEmpty
        ? profile.short
        : Phone.initials(profileLabel(context, profile));
    return CircleAvatar(
      radius: radius,
      backgroundColor: bg,
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w700,
          fontSize: radius * 0.75,
        ),
      ),
    );
  }
}

/// AppBar-Knopf „Für wen?“: zeigt das aktive Profil, öffnet die Auswahl.
class ProfileButton extends StatelessWidget {
  const ProfileButton({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    return StreamBuilder<String>(
      stream: s.profiles.watchActiveId(),
      builder: (context, active) => StreamBuilder<List<Profile>>(
        stream: s.profiles.watchAll(),
        builder: (context, list) {
          final p = list.data?.where((p) => p.id == active.data).firstOrNull;
          if (p == null) return const SizedBox.shrink();
          return IconButton(
            tooltip: context.l10n.profileSwitch,
            icon: ProfileAvatar(p, radius: 14),
            onPressed: () => showProfileSheet(context),
          );
        },
      ),
    );
  }
}

/// Profilwahl als Chips (nur bei mehreren Profilen sichtbar).
class ProfileBar extends StatelessWidget {
  const ProfileBar({
    super.key,
    this.padding = const EdgeInsets.fromLTRB(16, 4, 16, 4),
  });

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final s = context.services;
    return StreamBuilder<String>(
      stream: s.profiles.watchActiveId(),
      builder: (context, active) => StreamBuilder<List<Profile>>(
        stream: s.profiles.watchAll(),
        builder: (context, list) {
          final all = list.data ?? const [];
          if (all.length < 2) return const SizedBox.shrink();
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: padding,
            child: Row(
              children: [
                for (final p in all) ...[
                  ChoiceChip(
                    avatar: ProfileAvatar(p, radius: 10),
                    label: Text(profileLabel(context, p)),
                    selected: p.id == active.data,
                    onSelected: (_) => s.profiles.setActive(p.id),
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

Future<void> showProfileSheet(BuildContext context) async {
  final s = context.services;
  final l10n = context.l10n;
  final all = await s.profiles.all();
  final active = await s.profiles.activeId();
  if (!context.mounted) return;
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(l10n.profileSwitch, style: Theme.of(sheet).textTheme.titleMedium),
          ),
          for (final p in all)
            ListTile(
              leading: ProfileAvatar(p),
              title: Text(profileLabel(context, p)),
              trailing: p.id == active ? const Icon(Icons.check) : null,
              onTap: () {
                s.profiles.setActive(p.id);
                Navigator.pop(sheet);
              },
            ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.manage_accounts_outlined),
            title: Text(l10n.profileManage),
            onTap: () {
              Navigator.pop(sheet);
              openProfiles(context);
            },
          ),
        ],
      ),
    ),
  );
}
