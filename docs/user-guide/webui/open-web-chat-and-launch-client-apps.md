---
title: Open Pico Web Chat
sidebar_position: 2
---

Open the built-in browser chat from the menu bar and choose which models it offers. To connect another app, use the server address and API settings in [Connect a Client](../getting-started/connect-a-client.md).

## Open Web Chat

1. Start Pico AI Server.
2. In the menu bar, choose **Open Pico Web Chat**. Pico opens the chat in your default browser using the server's configured port.

You can also open it directly. Use the port shown in **Settings → Server** if you changed it.

```bash
open http://127.0.0.1:7426/
```

## Choose which models Web Chat offers {#set-the-launch-target}

In **Settings → Server → Web Chat**, turn on **Enable Web Chat** if needed and apply the change to restart the server. Use **Model selection** to choose which models the chat offers. The current server also serves the chat at its root URL when **Enable Web Chat** is off.

- **Default Model Only** uses the model chosen in **Settings → Inference**.
- **Allow Model Selection** lets people choose from available models in Web Chat.

Changing **Model selection** takes effect immediately.

## Verify it worked

Choose **Open Pico Web Chat** and confirm the chat opens on the configured port. Send a message to verify that the selected model responds.

## Troubleshooting

- If **Open Pico Web Chat** is dimmed, start the server and check **Enable Web Chat** in **Settings → Server**. Apply any change and reopen the menu.
- If the browser cannot connect, check that the address uses the port shown in **Settings → Server**.
- If the chat opens without a model, check that an installed model is selected under **Settings → Inference → Default model**.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Connect a Client](../getting-started/connect-a-client.md)
