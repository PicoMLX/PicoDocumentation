---
name: pico-server-cross-chat
description: "Work across your saved chats in Pico Web Chat: list, search, or read another chat and relay a message into one, with approval on every call."
keywords:
  - send to chat
  - list_chats
  - search_chats
  - read_chat
  - send_to_chat
  - cross-chat delivery
  - relay a message
  - approval card
  - current branch only
---

# Work across your saved chats

- Cross-chat tools run only in a signed-in, saved **Web Chat** turn you own. Sign-in must be required (**Settings → Server → Allow Access For → Only People You Invite**), and the model must support tools. There is no separate switch in **Settings → Tools**; the tools appear when those conditions hold. Scheduled runs and MCP sessions never get them.
- Four tools, each asking for approval on **every** call, including reads: **List Chats** (`list_chats`) returns other chats' titles and IDs; **Search Chats** (`search_chats`) matches titles and visible message text and, on a message match, returns the matching message with a link that opens the chat at it, and can be narrowed to who asked (a `user` or `assistant` message) or to a chat group; **Read Chat** (`read_chat`) reads recent visible text on another chat's current branch; **Send to Chat** (`send_to_chat`) relays one standalone message to another chat and can request one reply.
- Relay in plain language ("send this to my Weekly Review chat") or with a composer command: `send this to <chat>: <message>`, `relay "<text>" to <chat>`, or `send your last answer to <chat>`. Add **and ask for a reply** to request one reply. Pico shows an approval card with the message and destination; approving delivers, and the result links to the receiving chat. A **busy** result posted nothing; a repeat reports it was already delivered.
- A reply runs as a fresh turn on the server **Default model** (set in **Settings → Models**) with no tools, and is skipped if you continue the source chat or switch branches first.
- Privacy: only your own chats, only the active branch and its parents, and only visible user/assistant text — private reasoning and tool output are excluded. Search matches text literally, without the document index. Archived chats are skipped by search unless you ask to include them and can never be read from or relayed to; deleted chats are excluded everywhere. Archive and restore chats in Web Chat or through the Conversations API. See [Limit tools by role](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/accounts-and-tool-permissions.md#limit-tools-by-role): a **Read-only actions** role can read but not relay; add **Send to Chat** to a **Selected actions** policy to allow relaying.

[Work Across Your Chats](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/webui/work-across-chats.md)
