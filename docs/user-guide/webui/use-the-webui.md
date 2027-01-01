---
title: Use the WebUI
sidebar_position: 1
---

The WebUI is the browser chat served from the root URL. It gives you a chat landing screen, a conversation sidebar, file attachments, a model selector, and a local settings dialog for day-to-day use.

Open `http://127.0.0.1:7426/` on the server Mac. While the first chat model downloads, the WebUI shows its progress, then opens chat when the model is available. See [Download Models During Setup](../getting-started/download-models-during-setup.md).

## Chat in the browser

1. Open the WebUI in your browser:

   ```bash
   open http://127.0.0.1:7426/
   ```

2. Start from the **Explore Pico** landing screen or use `New chat`.
3. Use the conversation sidebar to search, rename, delete, or stop a conversation.
4. If the server allows model switching, pick a model from the model selector.
   Look under **Loaded models**, **Favorites**, or **Local models**. Each group appears when it has entries.
5. Enter your question in the composer and send it.
6. Attach files when needed.
   Text files and PDFs are accepted. Images need a vision-capable model. Audio needs an audio-capable model.
   When a reply contains a chart, diagram, HTML snippet, or interactive card, the WebUI can render it inline. See [Preview Rich Content in Chat](./preview-rich-content.md).
7. Open the settings dialog when you want local chat behavior changes.
   The current sections are `General`, `Personalization` (where `Custom instructions` lives), `Connections`, `Data`, and `Advanced`.

When you leave `Custom instructions` unset, a new chat copies the server's [default system prompt](../getting-started/default-system-prompt.md) in as its first system message, and the `Custom instructions` field shows that default as its placeholder. Turn on `Start new chats without instructions` to start new chats blank instead. A later change to the server default reaches new chats only.

## Choose how Pico answers

1. In the message composer, select the model name. Even if the server uses a fixed model, you can open this menu when the model or server offers response settings.
2. If **Thinking** appears, choose how much effort the model should spend reasoning, or leave **Model default** selected. The choices depend on the model.
3. Under **Search**, choose how far Pico should look. If only one source is available, the menu says **Document search** or **Web search**. Web Chat remembers this choice for the conversation.

   - **Auto** (default) plans web searches based on your question. For news and comparisons, it looks for other sources that support the answer. For documents, it reads nearby passages when a match needs context.
   - **Quick** focuses on the closest passages or makes one web query and reads up to two pages. Try it for a single fact.
   - **Thorough** can follow references in your documents and checks web results for corroboration. Allow more time for comparisons and exceptions.

You can change **Thinking** and **Search** independently. Choosing a depth leaves the model free to answer without searching. To ask for a search, name the [document library](../documents/search-your-documents.md) or ask for public web sources. Depth never turns on a tool. [Web search](../enable-built-in-tools.md) sends queries to an external provider. Keep private details out of questions you want to send to the web.

When a question needs both your documents and the web, **Auto** can search each source and cite both in one answer. If a source is unavailable or your access changes, Pico may ask you to narrow the question or answer from your documents alone.

## Review a web query

When you’re signed in and both searches are enabled, Pico may ask **Search the web for this?** if it needs help separating a public question from private details. For example, you might want to check whether Eurostar allows the bike on your receipt.

1. Review the suggested query or enter one if the field is blank. Keep it public, such as `Eurostar assembled bicycle policy`. Leave out your name, receipt number and other private details.
2. Choose **Search and continue** to send the text in the field to the search provider. Pico makes one web query, reads up to two pages, then searches your documents to answer the original question. Choose **Documents only** to skip the web lookup.

The choice applies to this answer. **Search deeper** stays hidden for answers you confirm this way. If the prompt expires after 10 minutes or you reload the page, regenerate the original reply to start again.

## Check sources and search deeper

1. Select a linked label such as `[W1]` in the answer to open the cited web page. Below the answer, check the site names, cited files and any page numbers or sections. If the answer cites more than three sources, use the button below the list to see the rest.
2. If you need more detail, choose **Search deeper** when it appears. Pico retries the question once with **Thorough** for the original source. For an answer that used both sources, the retry searches only your documents. Your chat's search setting stays the same.
3. Use **Previous version** and **Next version** below the answer to compare the two replies.

**Search deeper** can appear after **Quick** or when **Auto** runs a quick lookup. Pico hides it when a deeper retry is unavailable or would send private information to the web. If you see **Web search was limited** or **Thorough web search was limited**, Pico reached a request or provider limit. Check the cited sources or ask a narrower follow-up.

## Start from Explore Pico

A new chat opens on **Explore Pico**, the WebUI's landing view. It offers a set of **Featured examples** to try and a **Pico Help** button for the built-in guides.

1. Choose **New chat** at any time to return to **Explore Pico**.
2. On a featured example, choose **Try in Chat** to copy its prompt into the composer. Edit it if you like, then send.
3. Choose **Pico Help** to open the help panel. It opens on **About This Chat**, which reflects the current chat's settings, and lets you search the bundled **Help Topics**.

The available tools determine which examples appear. For example, the directions prompt requires Maps.

## Highlight a passage

1. Select a passage in a finished reply and choose **Highlight**. The highlighted passage stays with the message when you reopen the chat.
2. Click the passage and choose **Ask about this** to put the quotation in the composer. Add your question and send it.
3. To clear the mark, click the passage again and choose **Remove**.

## Where your chats are stored

When the admin enables user accounts (sign-in, under **Settings → Server → Allow access for**), the bundled web chat saves your conversations on the server under your account, so you can continue a chat in another browser or on another device signed in to the same account on that server. See the [Conversations API](../../reference/conversations/conversations-api.md) for how a client stores and reads those chats.

With user accounts off, server-side chat storage is unavailable: the Conversations API answers `501`.

## See what the server records

When Web Chat displays **What Pico logs**, review which request details the server keeps and for how long. Choose **OK** to dismiss it. Web Chat shows the notice again if the administrator increases recording. With sign-in on, your account remembers the dismissal across devices. With sign-in off, the browser remembers it.

The notice covers request metadata. The conversation messages described above are stored separately. See [Request History settings](../getting-started/configure-settings.md#choose-what-request-history-records) or the [recording notice endpoint](../../reference/endpoint-summary.md#recording-notice).

## Verify it worked

You can send a message, get a response, and find the conversation again in the sidebar. Try switching models and sending the same question again — the model selector shows which model answers.

## Troubleshooting

- **Thinking** is missing. The current model may not support it. Choose a model that supports reasoning if your server allows switching.
- **Document search** is missing. On a desktop, open **+ → Tools** and check that **Search Documents** is enabled under **Pico**. If the tool is missing, ask the administrator to check [document search and role permissions](../documents/search-your-documents.md#search-from-chat).
- **Symptom:** The WebUI loads, but the model picker is empty.
  **Cause:** No model is available, or the available model is hidden from the WebUI.
  **Fix:** Check **Settings → Models** in the native app first.
- **Symptom:** An image upload is rejected.
  **Cause:** The selected model is not vision-capable.
  **Fix:** Switch to a model with vision support.
- **Symptom:** A PDF behaves like plain text instead of an image.
  **Cause:** The WebUI parses PDFs as text by default.
  **Fix:** Turn on `Parse PDF as image` in the WebUI settings when you use a vision model.

## Next steps

- [Schedule Tasks in Chat](./schedule-tasks-in-chat.md)
- [Talk with Live Voice](./talk-with-live-voice.md)
- [View the Dashboard](./view-the-dashboard.md)
- [Preview Rich Content in Chat](./preview-rich-content.md)
- [Open Pico Web Chat](./open-web-chat-and-launch-client-apps.md)
- [Chat API](../../reference/chat/chat-api.md)
