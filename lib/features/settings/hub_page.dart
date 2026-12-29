import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../app/services.dart';
import '../../data/settings.dart';
import '../../l10n/l10n.dart';
import '../../sync/hub_adapter.dart';
import '../../sync/hub_service.dart';
import '../../widgets/common.dart';

Future<void> openHub(BuildContext context) => Navigator.of(context).push(
  MaterialPageRoute<void>(builder: (_) => const HubPage()),
);

/// Fehlermeldung für die Oberfläche.
String hubError(BuildContext context, Object e) {
  final l10n = context.l10n;
  if (e is HubSetupException) {
    return switch (e.reason) {
      'protocol' => l10n.hubErrorProtocol,
      'link' => l10n.hubErrorLink,
      _ => l10n.hubErrorServer,
    };
  }
  if (e is HubApiException) return l10n.hubErrorGeneric(e.message);
  return l10n.hubErrorGeneric('$e');
}

/// Familienserver: verbinden, Status, Familie, Kopplung, KI-Freigabe.
class HubPage extends StatelessWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hub = context.services.hub;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.hubTitle)),
      body: ValueListenableBuilder<HubStatus>(
        valueListenable: hub.status,
        builder: (context, status, _) => status.connected
            ? _Connected(status: status)
            : const _NotConnected(),
      ),
    );
  }
}

class _NotConnected extends StatelessWidget {
  const _NotConnected();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Text(l10n.hubIntro),
        const SizedBox(height: 8),
        Text(
          l10n.hubNotConnected,
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person_add_alt),
                title: Text(l10n.hubConnectNew),
                subtitle: Text(l10n.hubConnectNewText),
                onTap: () => _connect(context, _Mode.register),
              ),
              ListTile(
                leading: const Icon(Icons.link),
                title: Text(l10n.hubConnectPair),
                subtitle: Text(l10n.hubConnectPairText),
                onTap: () => _connect(context, _Mode.pair),
              ),
              ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text(l10n.hubConnectRecover),
                subtitle: Text(l10n.hubConnectRecoverText),
                onTap: () => _connect(context, _Mode.recover),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _Mode { register, pair, recover }

Future<void> _connect(BuildContext context, _Mode mode) async {
  final ok = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _ConnectDialog(mode: mode),
  );
  if (ok == true && context.mounted && mode == _Mode.register) {
    await _offerRecovery(context);
  }
}

class _ConnectDialog extends StatefulWidget {
  const _ConnectDialog({required this.mode});

  final _Mode mode;

  @override
  State<_ConnectDialog> createState() => _ConnectDialogState();
}

class _ConnectDialogState extends State<_ConnectDialog> {
  final _server = TextEditingController();
  final _handle = TextEditingController();
  final _code = TextEditingController();
  final _link = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_server, _handle, _code, _link]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final hub = context.services.hub;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      switch (widget.mode) {
        case _Mode.register:
          final linkText = _link.text.trim();
          InviteLink? invite;
          if (linkText.isNotEmpty) {
            final l = HubLink.tryParse(linkText);
            if (l is! InviteLink) throw const HubSetupException('link');
            invite = l;
          }
          await hub.register(
            server: invite?.server ?? _server.text,
            handle: _handle.text,
            setupCode: _code.text.trim().isEmpty ? null : _code.text.trim(),
            invite: invite,
          );
        case _Mode.pair:
          final l = HubLink.tryParse(_link.text);
          if (l is! DeviceLink) throw const HubSetupException('link');
          await hub.pair(l);
        case _Mode.recover:
          await hub.recover(
            server: _server.text,
            handle: _handle.text,
            recoveryKey: _code.text,
          );
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = hubError(context, e);
      });
    }
  }

  Future<void> _paste(TextEditingController c) async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null) c.text = data!.text!.trim();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final mode = widget.mode;
    Widget field(
      TextEditingController c,
      String label, {
      String? hint,
      bool paste = false,
      TextInputType? type,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        enabled: !_busy,
        keyboardType: type,
        autocorrect: false,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          suffixIcon: paste
              ? IconButton(
                  icon: const Icon(Icons.content_paste),
                  onPressed: () => _paste(c),
                )
              : null,
        ),
      ),
    );
    return AlertDialog(
      title: Text(switch (mode) {
        _Mode.register => l10n.hubConnectNew,
        _Mode.pair => l10n.hubConnectPair,
        _Mode.recover => l10n.hubConnectRecover,
      }),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (mode == _Mode.register) ...[
              field(_link, l10n.hubInvite, paste: true),
              field(_server, l10n.hubServer, hint: l10n.hubServerHint, type: TextInputType.url),
              field(_handle, l10n.hubHandle, hint: l10n.hubHandleHint),
              field(_code, l10n.hubSetupCode),
            ],
            if (mode == _Mode.pair) field(_link, l10n.hubLink, paste: true),
            if (mode == _Mode.recover) ...[
              field(_server, l10n.hubServer, hint: l10n.hubServerHint, type: TextInputType.url),
              field(_handle, l10n.hubHandle),
              field(_code, l10n.hubRecoveryKey, paste: true),
            ],
            if (_busy) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              Text(l10n.hubConnecting),
            ],
            if (_error != null)
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context, false),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(l10n.hubConnect),
        ),
      ],
    );
  }
}

Future<void> _offerRecovery(BuildContext context) async {
  final hub = context.services.hub;
  final l10n = context.l10n;
  try {
    final key = await hub.setupRecovery();
    if (!context.mounted) return;
    await _showSecret(context, l10n.hubRecoveryKey, l10n.hubRecoveryShow, key, qr: false);
  } catch (e) {
    if (context.mounted) showSnack(context, hubError(context, e));
  }
}

/// Zeigt einen Link/Schlüssel zum Abschreiben, Kopieren oder Scannen.
Future<void> _showSecret(
  BuildContext context,
  String title,
  String text,
  String secret, {
  bool qr = true,
}) {
  final l10n = context.l10n;
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text),
            const SizedBox(height: 16),
            if (qr)
              SizedBox(
                width: 220,
                height: 220,
                child: QrImageView(
                  data: secret,
                  backgroundColor: Colors.white,
                ),
              ),
            const SizedBox(height: 12),
            SelectableText(
              secret,
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: secret));
            if (context.mounted) showSnack(context, l10n.hubCopied);
          },
          child: Text(l10n.hubCopy),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonDone),
        ),
      ],
    ),
  );
}

class _Connected extends StatefulWidget {
  const _Connected({required this.status});

  final HubStatus status;

  @override
  State<_Connected> createState() => _ConnectedState();
}

class _ConnectedState extends State<_Connected> {
  Future<List<Map<String, dynamic>>>? _families;
  Future<String>? _fingerprint;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reload();
  }

  void _reload() {
    final hub = context.services.hub;
    _families = hub.families();
    _fingerprint = hub.fingerprint();
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (mounted) showSnack(context, hubError(context, e));
    }
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = context.services.hub;
    final status = widget.status;
    final theme = Theme.of(context);
    final last = status.lastSync;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        if (status.identityChanged != null)
          Card(
            color: theme.colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.hubIdentityChanged),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => _run(
                      () => hub.acceptChangedIdentity(status.identityChanged!),
                    ),
                    child: Text(l10n.hubIdentityAccept),
                  ),
                ],
              ),
            ),
          ),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.cloud_done_outlined),
                title: Text(l10n.hubConnectedAs(status.handle)),
                subtitle: Text(status.server),
              ),
              ListTile(
                leading: status.syncing
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync),
                title: Text(status.syncing ? l10n.hubSyncing : l10n.hubSyncNow),
                subtitle: Text(
                  status.error != null
                      ? l10n.hubSyncError
                      : last == null
                      ? l10n.hubNeverSynced
                      : l10n.hubLastSync(
                          DateFormat.yMMMd(l10n.localeName).add_Hm().format(last),
                        ),
                ),
                onTap: status.syncing ? null : () => _run(hub.syncNow),
              ),
            ],
          ),
        ),
        SectionTitle(l10n.hubFamily),
        FutureBuilder<List<Map<String, dynamic>>>(
          future: _families,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              );
            }
            final families = snap.data ?? const [];
            return Card(
              child: Column(
                children: [
                  if (snap.hasError)
                    ListTile(title: Text(hubError(context, snap.error!))),
                  if (!snap.hasError && families.isEmpty)
                    ListTile(title: Text(l10n.hubNoFamily)),
                  for (final f in families) ..._family(context, f),
                  if (!snap.hasError && families.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.group_add_outlined),
                      title: Text(l10n.hubFamilyCreate),
                      onTap: () => _createFamily(context),
                    ),
                  ListTile(
                    leading: const Icon(Icons.qr_code_2),
                    title: Text(l10n.hubFamilyJoin),
                    onTap: () => _join(context),
                  ),
                ],
              ),
            );
          },
        ),
        SectionTitle(l10n.hubTitle),
        Card(
          child: Column(
            children: [
              FutureBuilder<String>(
                future: _fingerprint,
                builder: (context, fp) => ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: Text(l10n.hubFingerprint),
                  subtitle: Text(
                    '${fp.data ?? '…'}\n${l10n.hubFingerprintText}',
                  ),
                  isThreeLine: true,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.devices_other),
                title: Text(l10n.hubPairOther),
                subtitle: Text(l10n.hubPairOtherText),
                onTap: () => _run(() async {
                  final link = await hub.createDeviceLink();
                  if (!context.mounted) return;
                  await _showSecret(context, l10n.hubPairOther, l10n.hubLinkShow, link.encode());
                }),
              ),
              ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text(l10n.hubRecoverySetup),
                subtitle: Text(l10n.hubRecoverySetupText),
                onTap: () => _offerRecovery(context),
              ),
              ListTile(
                leading: Icon(Icons.link_off, color: theme.colorScheme.error),
                title: Text(l10n.hubDisconnect),
                subtitle: Text(l10n.hubDisconnectText),
                onTap: () async {
                  final ok = await confirm(
                    context,
                    title: l10n.hubDisconnect,
                    message: l10n.hubDisconnectText,
                    confirmLabel: l10n.hubDisconnect,
                    cancelLabel: l10n.commonCancel,
                    destructive: true,
                  );
                  if (ok) await hub.disconnect();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _family(BuildContext context, Map<String, dynamic> f) {
    final l10n = context.l10n;
    final hub = context.services.hub;
    final admin = f['role'] == 'admin';
    final members = (f['members'] as List? ?? const []).cast<Map>();
    final aiApps = (((f['settings'] as Map?)?['ai_apps'] as List?) ?? const []);
    return [
      FutureBuilder<String?>(
        future: context.services.settings.get(SettingKeys.hubFamilyName),
        builder: (context, name) => ListTile(
          leading: const Icon(Icons.family_restroom),
          title: Text((name.data ?? '').isEmpty ? l10n.hubFamily : name.data!),
          subtitle: Text(
            l10n.hubFamilyMembers(members.map((m) => m['handle']).join(', ')),
          ),
        ),
      ),
      if (admin)
        ListTile(
          leading: const Icon(Icons.person_add_alt),
          title: Text(l10n.hubFamilyInvite),
          subtitle: Text(l10n.hubFamilyInviteText),
          onTap: () => _run(() async {
            final invite = await hub.createInvite(f['family_id'] as String);
            if (!context.mounted) return;
            await _showSecret(
              context,
              l10n.hubFamilyInvite,
              l10n.hubFamilyInviteText,
              invite.encode(),
            );
          }),
        ),
      if (admin)
        SwitchListTile(
          secondary: const Icon(Icons.auto_awesome_outlined),
          title: Text(l10n.hubAiAllow),
          value: aiApps.contains(hubAppId),
          onChanged: (v) => _run(() => hub.setAiAllowed(f, v)),
        ),
    ];
  }

  Future<void> _createFamily(BuildContext context) async {
    final l10n = context.l10n;
    final name = await _askText(context, l10n.hubFamilyCreate, l10n.hubFamilyName);
    if (name == null || name.isEmpty || !context.mounted) return;
    await _run(() => context.services.hub.createFamily(name));
  }

  Future<void> _join(BuildContext context) async {
    final l10n = context.l10n;
    final text = await _askText(context, l10n.hubFamilyJoin, l10n.hubInvite, paste: true);
    if (text == null || text.isEmpty || !context.mounted) return;
    final link = HubLink.tryParse(text);
    if (link is! InviteLink) {
      showSnack(context, l10n.hubErrorLink);
      return;
    }
    await _run(() => context.services.hub.joinFamily(link));
    if (context.mounted) showSnack(context, l10n.hubFamilyWaiting);
  }
}

Future<String?> _askText(
  BuildContext context,
  String title,
  String label, {
  bool paste = false,
}) async {
  final l10n = context.l10n;
  final c = TextEditingController();
  final out = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: c,
        autofocus: true,
        autocorrect: false,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: paste
              ? IconButton(
                  icon: const Icon(Icons.content_paste),
                  onPressed: () async {
                    final d = await Clipboard.getData(Clipboard.kTextPlain);
                    if (d?.text != null) c.text = d!.text!.trim();
                  },
                )
              : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, c.text.trim()),
          child: Text(l10n.commonSave),
        ),
      ],
    ),
  );
  c.dispose();
  return out;
}
