---
title: Format Documents with a Paired Mac
sidebar_position: 10
description: Let a paired Mac suggest outline formatting for saved Web Chats while your chat model keeps control of the document.
---

In a saved Web Chat, the selected chat model owns the document. It decides what to write and can use the Office tools directly. When you pair a second Mac, that Mac can suggest layout for a finished outline — headings, paragraphs, and bullets — while your chat model stays responsible for reviewing and publishing the result. No document model runs by default, and this feature applies to Pico AI Server saved Web Chats. PicoOne keeps using its own selected model.

## Set up paired formatting

1. Pair a document Mac in **Settings → Connected Macs**. Enable its filesystem tools and allow the account to use both `create_document` and `draft_document`.
2. On the document Mac, install `mlx-community/Qwen3.5-4B-4bit` for local MLX. In **Connected Macs**, turn on **Allow this Mac to format outlines**.
3. On the primary Mac, turn on **Offer paired formatting in saved Web Chats**. These two switches are specific to the pair and independent of document search and answers.
4. Start a saved Web Chat with a model that supports tool calls. Ask it to use `draft_document` to format a finished outline, then create a Word report, PDF, or PowerPoint deck.

## Approve an outline transfer

The first time the chat model calls `draft_document`, Pico shows the format, the title, the plain outline lines, and an opaque route token. Review the content before you allow the transfer — the outline may contain sensitive information, and the model can include sensitive details in the text itself.

Approving sends only the outline text over the authenticated connection. Pico does not attach the rest of the conversation, your files, account identifiers, or paths. Denying the request sends no outline.

The document Mac has no file tools for this step. It can only suggest one of three roles — heading, paragraph, or bullet — for each line. The primary Mac validates the roles and formats the original text locally. The draft comes back as Markdown for review with `saved: false`, and your chat model can revise it. Only the existing `create_document` tool publishes a file, under the usual permissions and approval policy. Approving an outline grants no write permission.

## Verify it worked

Ask the chat model to draft and format a short outline, approve the transfer, and confirm a formatted Markdown draft appears for review without a file being saved. Then ask it to create the document and confirm the saved chat's preview and download show the finished file. Sign in as another account and confirm it cannot open the first account's file.

## Limits and fallback

- An outline has 1–32 lines, a title of at most 120 UTF-8 bytes, at most 512 bytes per line, and at most 6,144 bytes in total. Keep slide bodies short. Layout is limited to headings, paragraphs, and bullets.
- A disabled or disconnected route is hidden from discovery. An older peer, an unavailable model, a busy worker, a stale approval, or an invalid response leaves formatting to the primary Mac. A valid, short outline still gets a plain local draft when the worker cannot return roles. The tool never tries a different pair or downloads a checkpoint.
- Paired formatting does not delegate rewrites, file edits, spreadsheet formulas, asset processing, or independent document generation. Use the normal Office tools for those, and do not assume a model will always call a particular tool or finish a save.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Manage Your Files](./manage-your-files.md)
