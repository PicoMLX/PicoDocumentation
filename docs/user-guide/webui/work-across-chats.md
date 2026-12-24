---
title: Work Across Your Chats
sidebar_position: 6
description: Let a model in Pico Web Chat find your other saved chats, read one for reference, and relay a message into another — with your approval on every step.
---

Pico AI Server can work across the saved chats you own. From one chat you can
ask the model to list or search your other chats, read one for reference, and
relay a message into another — optionally asking that chat for a single reply.

Every one of these actions asks for your approval first, **including reading
another chat**. A different chat is a privacy boundary, so Pico never looks into
one or posts to one without you allowing that exact call. Only your own chats are
reachable, and only text you can already see in them.

## Before you start

Working across chats happens inside saved chats, so it needs accounts:

- The admin has required sign-in (**Settings → Server → Allow access for**), and you
  are signed in. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).
- You are using the built-in [Web Chat](./use-the-webui.md), so your chats are
  saved under your account. A stateless API request has no saved chat to work
  from.
- The chat uses a tool-capable model, so it can call the chat tools.
- Your role is allowed to call the tools. Reading tools are read-only; relaying
  is a write. A **Read-only actions** role can still find and read chats but cannot
  relay — add **Send to Chat** to a **Selected actions** policy to allow that. See
  [Limit tools by role](../accounts-and-tool-permissions.md#limit-tools-by-role).
- To ask a destination chat for a reply, a **Default model** is set in
  **Settings → Models**. The reply runs on that model, not the chat's selected
  model.

There is no separate switch to turn this on in **Settings → Tools**. The tools
become available whenever the conditions above hold, and each call still asks for
your approval.

## What the model can do

In a signed-in Web Chat, a tool-capable model can call four chat tools. Each one
asks for your approval every time it runs:

| Tool | What it does |
| --- | --- |
| **List Chats** (`list_chats`) | Lists your other recent saved chats by title and ID. |
| **Search Chats** (`search_chats`) | Finds your other saved chats by title and by visible message text, and can point to the exact matching message. The search can be narrowed to who asked or to a chat group. |
| **Read Chat** (`read_chat`) | Reads recent visible text on another chat's current branch, as reference material. |
| **Send to Chat** (`send_to_chat`) | Relays a standalone message into one other chat, and can ask that chat for one reply. |

## Find where you discussed something

A search of your other chats can point to the exact message, not just the chat.
Ask in plain language:

> Which chat did I ask about the CEDAR contract in?

**Search Chats** matches your other saved chats by title and by the visible
text of their messages. When a message matches, it returns that message's text,
who sent it, and when, together with a link that opens the chat at that message.
Pico answers with a short citation whose chat title is the link — for example,
*You asked in Weekly Review* — so you can click straight through. As before,
searching matches text literally and does not use the document search index.

You can narrow a search:

- **By who asked.** Ask where *you* raised something and Pico requires a
  matching **user** message, so a chat whose title contains the term but whose
  messages do not is left out. Finding an **assistant** answer works the same
  way.
- **By chat group.** Limit the search to a single group of chats by naming the
  group.

Reading and relaying are unchanged; only search gained message-level matches
and these filters.

## Relay a message to another chat

1. Open the [Web Chat](./use-the-webui.md) and sign in.
2. Ask for the relay in plain language, naming the destination chat, for example:

   > Send this summary to my Weekly Review chat.

   You can also phrase it as an explicit composer command, which Pico recognizes
   directly:

   - `send this to Weekly Review: here are the final numbers`
   - `relay "the results" to Planning`
   - `send your last answer to Research`

   Pico authorizes a single send that matches the command.
3. Pico shows an **approval card** with the message and the destination chat.
   Relaying always asks for approval, even if you chose **Always allow** for the
   tool. Approve the call to deliver it, or cancel to post nothing.
4. If more than one chat has the same or an ambiguous title, Pico asks you which
   chat to use before it sends.
5. After delivery, the result links to the receiving chat so you can open it. The
   delivered message records which chat it came from.

Keep Pico AI Server running and the destination chat available. A **busy** result
means the destination was mid-turn or had moved on, and **nothing was posted** —
ask again. Relaying the same message twice reports that it was already delivered
rather than posting a duplicate.

## Ask the other chat for a reply

To have the destination chat answer once, ask for a reply when you relay, for
example by adding **and ask for a reply**:

> Send your last answer to Research and ask for a reply.

The reply runs as a fresh turn in the destination chat on the server's **Default
model**, with no tools of its own, and posts there. If you continue the source
conversation or switch branches before it finishes, Pico skips the late reply so
your current work takes precedence. Without a default model set in
**Settings → Models**, Pico asks you to choose one before it can reply.

## What cross-chat can and can't see

- **Only your own chats.** Another account's chats are never listed, searched,
  read, or written. A chat you do not own looks the same as one that does not
  exist.
- **Only the current branch.** Reading and searching follow the destination
  chat's active branch and its parents. Other branches of the same chat are not
  read.
- **Only visible text.** Private reasoning, tool output, and hidden content are
  left out — only ordinary user and assistant messages and final answers are used
  as reference in another chat.
- **No document index.** Searching other chats matches text literally; it does
  not use the document search index or embeddings.
- **Archived and deleted chats are out of reach.** Search skips an archived chat
  unless you explicitly ask to include archived chats, and an archived chat can
  never be read from or relayed to while it stays archived — restore it first.
  A deleted chat is never listed, searched, read, or written. You archive and
  restore chats in Web Chat, or through the [Conversations
  API](../../reference/conversations/conversations-api.md).

## Verify it worked

1. In a signed-in Web Chat, open a second saved chat and give it a recognizable
   title, such as `Weekly Review`.
2. From another chat, ask the model to send a short message to `Weekly Review`,
   and approve the call.
3. Open `Weekly Review` from the result link and confirm the message is posted
   there, marked with the chat it came from.
4. Signed in as a **different** person, confirm the same request cannot find or
   reach that chat.

## Troubleshooting

- **Symptom:** The model says it cannot relay a message, or never offers to.
  **Cause:** You are not signed in, the chat is not saved, the model is not
  tool-capable, or your role withholds the tools.
  **Fix:** Require sign-in (**Settings → Server → Allow Access For**) and sign in, use the built-in Web Chat with
  a tool-capable model, and allow the chat tools for your role.
- **Symptom:** A relay returns **busy** and nothing arrives.
  **Cause:** The destination chat was generating a reply or had already moved on.
  **Fix:** Wait until that chat is idle and ask again.
- **Symptom:** You asked for a reply, but none is posted.
  **Cause:** No **Default model** is set in **Settings → Models**, or you
  continued the source chat and Pico skipped the late reply.
  **Fix:** Set a default model, and let the destination finish before you keep
  typing.
- **Symptom:** The model cannot find or reach a chat you know exists.
  **Cause:** The chat is archived, so it is left out of search and cannot be
  read or relayed to, or you are signed in as someone other than its owner.
  **Fix:** Restore the chat in Web Chat, or ask Pico to include archived chats
  when it searches; make sure you are signed in as the chat's owner.
- **Symptom:** A **Read-only actions** role can read other chats but cannot relay.
  **Cause:** Relaying is a write, which a read-only policy withholds.
  **Fix:** Switch the role to a **Selected actions** policy and allow **Send to Chat**, or
  use **All actions**.

## Next steps

- [Schedule Tasks in Chat](./schedule-tasks-in-chat.md)
- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Use the WebUI](./use-the-webui.md)
