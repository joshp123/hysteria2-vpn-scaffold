# Hiddify on macOS

Hiddify is the simple open-source Mac client for this scaffold. It supports
Hysteria2, TUN mode, and country-aware routing.

Install:

```bash
./scripts/install-hiddify-mac
```

Import:

```bash
./scripts/copy-hiddify-uri
```

Then in Hiddify:

1. Add profile from Clipboard.
2. Settings -> General -> Language -> English.
3. Settings -> Routing -> Region -> China.
4. Settings -> Routing -> Bypass LAN -> on.
5. Settings -> Inbound -> Service mode -> VPN.
6. Home -> Connect.

Do not use plain "Set system proxy" mode if the goal is full-device routing.
Use VPN mode.

