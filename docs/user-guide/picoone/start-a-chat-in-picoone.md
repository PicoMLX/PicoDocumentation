---
title: Start a chat in PicoOne
sidebar_position: 1
---

Run a local chat on an Apple silicon Mac with PicoOne installed. If Pico AI Server already downloaded a compatible model on this Mac, you can use it in PicoOne. You need an internet connection to download a new model. If someone already runs Pico AI Server for you, you can [use their server](./connect-picoone-to-pico-server.md) without downloading a model.

## Send your first message

1. Open PicoOne and choose **Use This Mac**. If a chat is open, click the location at the bottom of the sidebar to change it.
2. Open the model menu below the message field and select an installed model. If another app just downloaded a model, click **Refresh Models** on the empty chat screen. If the list stays empty, click **Choose a Model…**. Download a chat model in **Browse**, follow the transfer in **Downloads**, then click **Done**.
3. In a new chat, click **Try a Prompt**. PicoOne fills in `Suggest three short names for a blue sailboat.` and waits for you to send it. Press Shift-Return and type `Use one word per name.` The second sentence should appear on a new line in the same message.
4. Press Command-Return to send both lines. Return also sends by default.

## Verify it worked

The answer appears below your question. Click **Copy Markdown** to copy its source or **Reply Info** to see the model and available timing and token counts. Click **New Chat**, then reopen the sailboat chat in the sidebar. The saved answer should reappear. You can search local chats by title or message text.

## Organize conversations

Choose **File → New Folder…**, enter a name and click **Save**. Control-click a chat in the sidebar and choose **Move to Folder**. Choose **No Folder** to move it back. **Pin** keeps a chat at the top of the sidebar. **Unpin** returns the chat to its folder.

Deleting a folder keeps the chats. Deleting a chat removes its messages. On a server, these changes apply to your account across clients.

## Adjust the next reply

Use **Reasoning** beside the model menu to choose an effort level. **Automatic** uses the model default. Available levels depend on the model. **Reply Info** shows the requested setting. For a local answer, it also shows whether a reasoning preview arrived. A model can reason without returning a preview. PicoOne remembers separate choices for **This Mac** and Pico AI Server.

Open the model menu and choose **Generation Settings…**. Lower the temperature for more consistent wording. A longer context keeps more input available and uses more memory. The maximum output setting includes reasoning. Select another downloaded model to switch for the next reply.

Scroll up to read an earlier part of a long answer. Click **Jump to Latest** to return to the end.

## Queue a follow-up

Type another question while an answer is streaming. You can change the model or reasoning level for the next answer while the current one finishes. **Stop** changes to **Send**. Send the question to queue it or press Escape to stop the current answer. Click the × beside a queued message to remove it. PicoOne sends the questions in order after each answer saves.

With an empty message field, **Stop** keeps the text already shown. If you stop a reply or the connection fails, review any unsent questions in the message field before sending again. If a save fails, choose **Retry Save** to keep the reply or **Discard** to return to the saved history.

## Try another answer

Leave the message field empty and select a model. Click **Regenerate** below the last answer, or **Retry** if no reply was saved. PicoOne sends the same question again. If the question had document excerpts, it uses the saved excerpts.

To change a question, clear the message field and Control-click your earlier message. Choose **Edit in New Branch**, revise the question and send it. For a local question, check which document libraries are selected before sending. **Cancel Edit** leaves the original question intact.

Open **Branches** in the toolbar to return to the previous answer. In server mode, the branch selection is saved on Pico AI Server.

Unsent drafts stay in memory as you move between chats at one location. Save important text before quitting or changing locations.

## Set keyboard and startup preferences

Open **PicoOne → Settings…** with Command-Comma. In **General**, turn off **Send messages with Return** to use Return for a new line. Shift-Return always starts a new line. Command-Return always sends. The local reasoning preview appears only during a reply when the model provides it.

| Action | Shortcut |
| --- | --- |
| New chat | Command-N |
| New folder | Shift-Command-N |
| Refresh chats and models | Command-R |
| Locations and accounts | Shift-Command-L |
| Manage local models | Shift-Command-M |
| Document libraries | Shift-Command-D |
| Generate image | Shift-Command-T |
| Add files to a message | Command-O |
| Stop a reply or cancel an edit | Escape |

## Troubleshoot a missing model

PicoOne and Pico AI Server share model files by default. Your local chats stay in PicoOne. Open **Manage Models…** and check the folder at the bottom of **Browse**. The default folder is `~/Library/Group Containers/group.com.starlingprotocol.pico/PicoCore/models`.

Wait for the download to finish, close the panel and choose **Refresh** from the model menu. The menu lists compatible MLX chat and vision models. An embedding model helps search documents and cannot answer a chat.

If memory is tight, choose **Memory…** and unload an idle model. Its files stay on disk.

Next, [search your documents](./search-documents-in-picoone.md) or [use local tools](./use-local-tools-in-picoone.md).
