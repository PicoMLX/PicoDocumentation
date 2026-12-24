---
title: Open Pico Web Chat
sidebar_position: 2
---

Open the built-in browser chat from the menu bar and choose which models it offers. To connect another app, use the server address and API settings in [Connect a Client](../getting-started/connect-a-client.md).

## Open Web Chat

1. Start Pico AI Server.
2. In the menu bar, choose **Open Pico Web Chat**. Pico opens the chat in your default browser using the server's configured port.

You can also open it directly. Use the port shown in **Settings → Advanced → Network** if you changed it.

```bash
open http://127.0.0.1:7426/
```

## Choose which models Web Chat offers {#set-the-launch-target}

1. Open **Settings → Server** and turn on **Web Chat**.
2. Open **Settings → Models** and choose a **Default model** for new chats. The same default applies to API requests that omit a model.
3. Open the **ⓘ** next to **Web Chat** and turn on **Allow people to choose a model** to show a model picker in Web Chat. Leave it off to use only the default model.

These settings take effect immediately, without restarting the server. Turning off **Web Chat** stops Pico from serving the chat page at its root URL right away; API clients can still connect.

## Verify it worked

Choose **Open Pico Web Chat** and confirm the chat opens on the configured port. Send a message to verify that the selected model responds.

## Troubleshooting

- If **Open Pico Web Chat** is dimmed, start the server and check that **Web Chat** is on in **Settings → Server**. Reopen the menu.
- If the browser cannot connect, check that the address uses the port shown in **Settings → Advanced → Network**.
- If the chat opens without a model, check that an installed model is selected under **Settings → Models → Default model**.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Connect a Client](../getting-started/connect-a-client.md)
