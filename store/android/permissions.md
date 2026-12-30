# Begründung der Berechtigungen

Für Rückfragen im Review, die Datensicherheits-Angaben oder ein
Freitextfeld „Warum braucht die App diese Berechtigung?“. Jeweils
Deutsch und Englisch zum Kopieren.

## READ_CONTACTS (Kontakte lesen)

**Deutsch**

> Ruf durch schlägt jeden Tag eine Person vor, bei der sich der Nutzer
> melden könnte. Damit Nutzer ihre Kontakte nicht von Hand abtippen müssen,
> können sie auf eigenen Wunsch („Kontakte importieren“) Kontakte aus dem
> Adressbuch übernehmen. Die App liest dabei nur Name und Telefonnummer,
> der Nutzer wählt vor der Übernahme aus, wen er übernehmen möchte. Die
> Daten werden verschlüsselt auf dem Gerät gespeichert und nie an uns oder
> Dritte übertragen. Nur wenn der Nutzer selbst einen eigenen Familienserver
> (Mai Hub) einträgt, gleicht die App die Kontakte zwischen seinen eigenen
> Geräten ab – Ende-zu-Ende verschlüsselt, der Server kann sie nicht lesen;
> an Familienmitglieder gehen nie Telefonnummern. Ohne die Berechtigung
> bleibt die App voll nutzbar, Kontakte lassen sich dann von Hand anlegen.

**English**

> Ruf durch suggests one person per day whom the user could get in touch
> with. So that users don’t have to type their contacts by hand, they can
> choose to import contacts from their address book (“Import contacts”).
> The app reads only name and phone number, and the user selects who to
> import before anything is saved. The data is stored encrypted on the
> device and is never sent to us or any third party. Only if users enter
> their own family server (Mai Hub) does the app sync contacts between
> their own devices – end-to-end encrypted, so the server cannot read them;
> phone numbers are never shared with family members. Without the
> permission the app stays fully usable, and contacts can be added by hand.

## Weitere Berechtigungen (falls gefragt)

- **POST_NOTIFICATIONS** – tägliche, lokal geplante Benachrichtigung mit
  dem Vorschlag des Tages. / Daily, locally scheduled notification with
  the day’s suggestion.
- **RECEIVE_BOOT_COMPLETED** – die geplante Benachrichtigung nach einem
  Neustart wiederherstellen. / Restore the scheduled notification after a
  reboot.
- **INTERNET** – ausschließlich für den optionalen, selbst betriebenen
  Familienserver (Mai Hub), den der Nutzer in den Einstellungen einträgt:
  Abgleich zwischen eigenen Geräten und mit der Familie, Ende-zu-Ende
  verschlüsselt; Gesprächsideen mit KI nur auf Tippen über das KI-Gateway
  dieses Servers. Verbindungen nur zu dieser Adresse und nur über HTTPS
  (`network_security_config.xml`). Ohne eingetragenen Server kein
  Netzverkehr; keine Werbung, Analyse oder Absturz-SDKs. Die Uhr-App hat
  keine Internet-Berechtigung. / *Only for the optional, self-hosted family
  server (Mai Hub) that the user enters in the settings: sync between the
  user’s own devices and with family, end-to-end encrypted; AI conversation
  ideas only on tap via that server’s AI gateway. Connections only to that
  address and only over HTTPS. Without a server there is no network traffic;
  no ads, analytics or crash SDKs. The watch app has no internet
  permission.*
- **Keine** Telefon-, Anruflisten- oder SMS-Berechtigung: Anrufen öffnet
  die Wähl-App (`ACTION_DIAL`), WhatsApp über einen `wa.me`-Link.
