---
title: Quick Start Roadmap
sidebar_position: 2
---

For the desktop app, [start a local chat](./picoone/start-a-chat-in-picoone.md) or [connect PicoOne to a server account](./picoone/connect-picoone-to-pico-server.md). The remaining steps cover hosting Pico AI Server and using its API.

Pico AI Server uses port `7426` by default. Open the server's root URL for the browser chat.

## Pick a route

1. If you just want it running on one Mac, read [Install and Run Pico AI Server](./getting-started/install-and-run-pico-ai-server.md), then open `http://127.0.0.1:7426`.
2. If you want to share it with other devices, read [Configure Settings](./getting-started/configure-settings.md), then [LAN Sharing Basics](./networking/lan-sharing-basics.md).
3. If you are building an API client, read [Connect a Client](./getting-started/connect-a-client.md), then [Models API](../reference/models/models-api.md) and [Chat API](../reference/chat/chat-api.md).
4. If you want browser chat plus external tools, read [Use the WebUI](./webui/use-the-webui.md) and [Enable Built-in Tools](./enable-built-in-tools.md).
5. To chat in Terminal, pipe text into a model, or get JSON for a script, [use the Pico CLI](./getting-started/use-the-pico-cli.md).

## Verify it worked

List the available models to confirm that the server accepts requests. Use the port shown in **Settings → Advanced → Network** if you changed it. When sign-in is required, add `-H "Authorization: Bearer YOUR_API_KEY"` to each command and replace `YOUR_API_KEY` with your account's key. See [Connect a Client](./getting-started/connect-a-client.md).

```bash
curl -fsS http://127.0.0.1:7426/v1/models
```

The server returns a JSON object with a `data` array. If you plan to share it on the LAN, also ask the server for its shareable address:

```bash
curl -fsS http://127.0.0.1:7426/ip
```

This returns the IP address that Pico AI Server can share on the local network.

## Troubleshooting

- **Symptom:** You can use the server locally, but another device cannot connect.
  **Cause:** Access is limited to **Only This Mac** (**Settings → Server → Allow Access For**), or the network blocks device-to-device traffic.
  **Fix:** Read [LAN Sharing Basics](./networking/lan-sharing-basics.md).
- **Symptom:** Your client connects but cannot find a model.
  **Cause:** The server has no available model yet.
  **Fix:** Check **Settings → Models** in the native app.

## Next steps

- [Install and Run Pico AI Server](./getting-started/install-and-run-pico-ai-server.md)
- [Connect a Client](./getting-started/connect-a-client.md)
