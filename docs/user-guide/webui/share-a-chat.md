---
title: Share a Chat
sidebar_position: 7
description: Share a saved Web Chat read-only with other accounts on your Pico AI Server, or with a link that needs no sign-in, and read the chats other people share with you.
---

A saved chat in Pico Web Chat belongs to you, but you can let other people read it. Sharing is **read-only and live**: a reader sees your chat as it stands, new messages appear as you send them, and the moment you stop sharing their access ends. Readers never get a copy, and they can never reply into your chat.

You can share in two ways, together or on their own:

- **With people on this server.** Pick the accounts that may read the chat. Each signed-in reader finds it under **Shared with me**.
- **With a link.** Turn on a link that anyone on your network can open without an account. The administrator allows or forbids these links for the whole server.

## Before you start

Sharing lives inside saved chats, so it needs accounts:

- The administrator has required sign-in (**Settings → Server → Allow access for**), and you are signed in. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).
- You are using the built-in [Web Chat](./use-the-webui.md), so the chat is saved under your account. A stateless API request has no saved chat to share.
- To share with a link, the administrator has left **Allow links to shared chats** on in **Settings → Server → Web Chat**. When it is off, the link option is unavailable and any link already handed out stops working.

## Share a chat with people

1. Open the saved chat you want to share in [Web Chat](./use-the-webui.md).
2. Choose **Share** on the chat to open the **Share chat** dialog.
3. Under the people on your server, turn on **Share with** for each account that may read the chat. Each name shows its email when two people share a name, so you can tell them apart.
4. Close the dialog. The people you chose can now open the chat under **Shared with me**.

Only human accounts other than you appear in the list, and the administrator's **Default** account is left out. Turning a person off removes their access at once, and the chat leaves their **Shared with me** list.

## Turn on a link

A link lets someone read the chat without signing in — useful for a quick look on a phone or from an account you have not invited.

1. In the **Share chat** dialog, turn on the link. Pico shows **Anyone on your network with the link can read this chat.**
2. Choose **Copy link**. Pico confirms with **Link copied**, and the dialog shows the address other devices on your network can use.
3. Share the link however you like. Anyone who opens it reads the chat with no account, and sees new messages as you send them.

Turning the link off, or stopping the share, breaks the old link for good. If you turn a link on again later, Pico issues a new one; the previous address stays dead.

## Read a chat shared with you

1. Open [Web Chat](./use-the-webui.md) and sign in.
2. Go to **Shared with me**. Each entry shows the chat and **Shared by** its owner.
3. Open one to read it. The view updates on its own as the owner adds messages. When the owner stops sharing, the chat shows **This chat isn't shared anymore** and closes.

A chat opened from a link behaves the same way, without the sign-in. If the link stops working — the owner turned it off, or the administrator forbade links — the page reports that the link no longer works.

## What a reader sees

A reader gets only what people and the assistant said, plus the files shown with those messages. Pico builds a reader's view field by field, so nothing private leaks in by accident:

- **Left out:** your private reasoning, raw tool output, and system or synthetic prompts. A reply step that only called tools, with no visible text, does not appear.
- **Citations:** web-source citations stay, because they point at public pages. Citations of your own documents are removed, so a reader never learns a private filename.
- **Attached files:** a file shown in a visible message can be opened. Pico asks the reader's browser not to cache it, and stopping the share blocks any further request for it. What revocation can't do is pull back a copy a reader already downloaded — as with any file you hand someone, what they have already saved or seen, they keep.

## Verify it worked

1. Share a saved chat with a second account and open that account in another browser. Confirm the chat appears under **Shared with me** and reads the same as yours.
2. Send a new message in the original chat and confirm it appears in the reader's view without a reload.
3. Turn the share off. Confirm the reader's view reports that the chat is no longer shared.
4. If links are allowed, turn one on, open it in a private browser window with no account, and confirm it reads the chat. Turn the link off and confirm the same address stops working.

## Troubleshooting

- **Symptom:** There is no way to share a chat.
  **Cause:** You are not signed in, or the chat is not a saved Web Chat conversation.
  **Fix:** Require sign-in (**Settings → Server → Allow access for → Only People You Invite**), sign in, and share from the built-in Web Chat.
- **Symptom:** The link option is missing or a link you shared stopped working.
  **Cause:** The administrator turned off **Allow links to shared chats**, which also ends links already open.
  **Fix:** Ask the administrator to turn **Allow links to shared chats** back on in **Settings → Server → Web Chat**, then share a new link. Sharing with named accounts still works regardless of this setting.
- **Symptom:** A reader sees fewer messages than you do.
  **Cause:** Reasoning, tool output, and reply steps with no visible text are left out by design.
  **Fix:** None needed — only the messages people and the assistant can read are shared.
- **Symptom:** A link reports too many readers.
  **Cause:** A link supports a limited number of live readers at once.
  **Fix:** Ask some readers to close the page, or share with named accounts instead.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Work Across Your Chats](./work-across-chats.md)
- [Conversations API](../../reference/conversations/conversations-api.md#sharing)
