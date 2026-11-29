# CoD2 Chat Translator

[English](README.md) · [Русский](README_RU.md) · [Українська](README_UK.md)

![CoD2 Chat Translator](qt_experiment/reference_art/panorama.webp)

> **Gaming should bring people together, not divide them.**

A free Windows utility for Call of Duty 2 multiplayer. Read chat in your own language, reply to players in other languages without leaving the game, and find friends on your favorite servers.

**[Download for Windows (64-bit)](https://github.com/kriskarter/cod2-chat-translator/releases/latest/download/CoD2ChatTranslator_Setup.exe)** · [Latest release](https://github.com/kriskarter/cod2-chat-translator/releases/latest) · [Screenshots](docs/images/stable_release/en/README.md)

![Main window](docs/images/stable_release/en/home.webp)

## What it does

- Translates incoming and outgoing chat in multiple languages. Smart Engine understands common gaming slang such as `gg` and `ns` and takes context into account.
- Shows incoming messages and an independent reply window over the game. Adjust their size, font, position and opacity separately.
- Monitors servers, maps, ping and player lists. Mark your favorites and get notified when friends join a monitored server.
- Keeps a searchable session history and optionally records translation experience on your PC.

The interface is available in English, Russian and Ukrainian. Translation supports more languages than the interface.

## Getting started

1. Download and run the Windows installer. Choose your language and installation folder.
2. Launch CoD2 Multiplayer, then open Settings → Profiles in the translator.
3. Select your game profile or locate `console_mp.log` manually. If logging is disabled, follow the prompt to enable it and restart the game.
4. On Home, choose the language for incoming messages and the language pair for replies.

| Key | Action |
| --- | --- |
| F8 | Toggle incoming translation |
| F9 | Open the reply window |
| Enter | Send the translated reply |
| Esc | Cancel input |
| F10 | Save a game screenshot and show its location |

Use Configure on the F8 or F9 card to position and resize the window. Compact F9 takes up less space; expanded mode is handy for longer messages.

![F9 settings](docs/images/stable_release/en/f9.webp)

## Servers and friends

Click Add server and enter an address and port, or paste a full address such as `example.com:12345`. The default port is 28960. The server name is optional. Select a server to see its map, ping and players. Add player nicknames to Friends to receive presence notifications while monitoring is running.

![Add server](docs/images/stable_release/en/add-server.webp)

## Translation history and dictionary

Online translation requires internet access. The shared dictionary can handle reviewed phrases offline. Links, email addresses and server addresses are kept intact.

History holds up to 200 messages from the current session. You can search, filter, copy or export them before closing the app.

Under Settings → Knowledge, you can manage dictionary updates and opt in to collecting translation experience locally. Export a ZIP if you want to review or share examples. Check its contents before sharing. A separate disk cache keeps eligible translations for seven days.

![Knowledge settings](docs/images/stable_release/en/knowledge.webp)

## Already using the translator?

Launch your existing stable version and accept the update when offered, or check manually under About. The app imports compatible settings from earlier versions. Keep your original profiles and the `before-1.22` backup until you have checked your servers, friends and window settings.

## Need help?

If incoming chat is missing, check F8 and the selected game log. If F9 does not open, focus the game, check that outgoing translation is enabled and make sure the game and translator have compatible Windows permissions.

Windows may show a SmartScreen warning because the installer has no Authenticode signature. Download it from this repository and verify the SHA-256 listed in the release.

[More troubleshooting](docs/TROUBLESHOOTING.md) · [Report a problem](https://github.com/kriskarter/cod2-chat-translator/issues) · [All releases](https://github.com/kriskarter/cod2-chat-translator/releases)

---

Made by kriskarter for the CoD2 community. Free to use, with no subscriptions or paid features. If it helps you, a GitHub star is always appreciated.

An unofficial utility, not affiliated with or endorsed by Activision.

[Copyright](COPYRIGHT.md) · [Third-party notices](THIRD_PARTY_NOTICES.txt) · [Security and privacy](SECURITY.md)
