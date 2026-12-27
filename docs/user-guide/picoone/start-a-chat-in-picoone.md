---
title: Start a chat in PicoOne
sidebar_position: 1
---

Run a local chat on an Apple silicon Mac with PicoOne installed. You need an internet connection for the initial model download. If someone already runs Pico AI Server for you, you can [use their server](./connect-picoone-to-pico-server.md) without downloading a model.

## Send your first message

1. Open PicoOne and choose **Use This Mac**. If a chat is open, click the location at the bottom of the sidebar to change it.
2. Click **Choose a Model…**. If a model is already selected, open its menu and choose **Manage Models…**.
3. In **Browse**, download a chat model that fits your Mac. Follow the transfer in **Downloads**. Click **Done** and select the model from the toolbar.
4. Type `Suggest three short names for a blue sailboat.` and press Command-Return.

## Verify it worked

The answer appears under the model name. Click **New Chat**, then reopen the sailboat chat in the sidebar. The saved answer should reappear. You can search local chats by title or message text.

## Adjust the next reply

Open the model menu and choose **Generation Settings…**. Lower the temperature for more consistent wording. A longer context keeps more input available and uses more memory. The maximum output setting includes reasoning. Select another downloaded model to switch for the next reply.

**Stop** keeps the text already shown. If a save fails, choose **Retry Save** to keep the reply or **Discard** to return to the saved history.

## Troubleshoot a missing model

Check **Downloads** for an unfinished transfer. Close the panel and choose **Refresh** from the model menu. An embedding model helps search documents and cannot answer a chat. If memory is tight, choose **Memory…** and unload an idle model. Its files stay on disk.

Next, [search your documents](./search-documents-in-picoone.md) or [use local tools](./use-local-tools-in-picoone.md).
