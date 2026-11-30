---
name: pico-server-connect
description: "Connect a phone, another computer, or an app to Pico AI Server. Diagnose a chat page that works on the server Mac only. Find the LAN address, choose the base URL, and fix Bonjour, firewall, or CORS errors."
keywords:
  - remote client
  - LAN sharing
  - Bonjour mDNS
  - base URL
  - connection refused
  - CORS 403
  - host 421
  - phone cannot connect
---

# Connect a client to Pico AI Server

- Use loopback for a client on the host Mac. For another device, turn on **Allow local network connections** in **Settings → Server**, apply the change, and copy the address from the menu bar. Use the configured port, which defaults to `7426`.
- Use `http://SERVER:7426/v1` as the base URL for OpenAI-compatible and Responses clients, and `http://SERVER:7426` for Ollama clients. Browser chat uses the root URL.
- `HEAD /` verifies reachability. `GET /v1/models` verifies API access and lists models. With **Require Sign-In** on, send `Authorization: Bearer YOUR_API_KEY` or `X-API-Key: YOUR_API_KEY`. A 401 means the key is missing or invalid.
- **Discoverable on the local network** advertises `_pico._tcp.`. Check discovery on a Mac with `dns-sd -B _pico._tcp`. Fall back to the copied IP address when mDNS cannot cross a network boundary. Guest Wi‑Fi, firewalls, and VLANs can block connections.
- Pico checks the request host separately from the API key. Use a name or IP that belongs to the host Mac when you get 421. For browser requests, check the Origin and the server's CORS setting when you get 403.

[Connect a Client](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/connect-a-client.md) · [Bonjour Discovery](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/bonjour-discovery.md)
