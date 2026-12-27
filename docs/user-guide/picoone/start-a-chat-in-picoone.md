---
title: Start a chat in PicoOne
sidebar_position: 1
---

Run a local chat on an Apple silicon Mac with PicoOne installed. If Pico AI Server already downloaded a compatible model on this Mac, you can use it in PicoOne. You need an internet connection to download a new model. If someone already runs Pico AI Server for you, you can [use their server](./connect-picoone-to-pico-server.md) without downloading a model.

## Send your first message

1. Open PicoOne and choose **Use This Mac**. If a chat is open, click the location at the bottom of the sidebar to change it.
2. Open the model menu below the message field and select an installed model. If the list is empty, click **Choose a Model…**. Download a chat model in **Browse**, follow the transfer in **Downloads**, then click **Done**.
3. Type `Suggest three short names for a blue sailboat.` Press Shift-Return and type `Use one word per name.` The second sentence should appear on a new line in the same message.
4. Press Return or Command-Return to send both lines.

## Verify it worked

The answer appears under the model name. Click **New Chat**, then reopen the sailboat chat in the sidebar. The saved answer should reappear. You can search local chats by title or message text.

## Adjust the next reply

Open the model menu and choose **Generation Settings…**. Lower the temperature for more consistent wording. A longer context keeps more input available and uses more memory. The maximum output setting includes reasoning. Select another downloaded model to switch for the next reply.

**Stop** keeps the text already shown. If a save fails, choose **Retry Save** to keep the reply or **Discard** to return to the saved history.

## Try another answer

Leave the message field empty and select a model. Click **Regenerate** below the last answer, or **Retry** if no reply was saved. PicoOne sends the same question again. If the question had document excerpts, it uses the saved excerpts.

Open **Branches** in the toolbar to return to the previous answer. In server mode, the branch selection is saved on Pico AI Server.

## Troubleshoot a missing model

PicoOne and Pico AI Server share model files by default. Your local chats stay in PicoOne. Open **Manage Models…** and check the folder at the bottom of **Browse**. The default folder is `~/Library/Group Containers/group.com.starlingprotocol.pico/PicoCore/models`.

Wait for the download to finish, close the panel and choose **Refresh** from the model menu. The menu lists compatible MLX chat and vision models. An embedding model helps search documents and cannot answer a chat.

If memory is tight, choose **Memory…** and unload an idle model. Its files stay on disk.

Next, [search your documents](./search-documents-in-picoone.md) or [use local tools](./use-local-tools-in-picoone.md).
