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
4. Pick a model from the model selector.
   Look under **Loaded models**, **Favorites**, or **Local models**. Each group appears when it has entries.
5. Enter your question in the composer and send it.
6. Attach files when needed.
   Text files and PDFs are accepted. Images need a vision-capable model. Audio needs an audio-capable model.
   When a reply contains a chart, diagram, HTML snippet, or interactive card, the WebUI can render it inline. See [Preview Rich Content in Chat](./preview-rich-content.md).
7. Open the settings dialog when you want local chat behavior changes.
   The current sections are `General`, `Personalization` (where `Custom instructions` lives), `Connections`, `Data`, and `Advanced`.

When you leave `Custom instructions` unset, a new chat copies the server's [default system prompt](../getting-started/default-system-prompt.md) in as its first system message, and the `Custom instructions` field shows that default as its placeholder. Turn on `Start new chats without instructions` to start new chats blank instead. A later change to the server default reaches new chats only.

## Start from Explore Pico

A new chat opens on **Explore Pico**, the WebUI's landing view. It offers a set of **Featured examples** to try and a **Pico Help** button for the built-in guides.

1. Choose **New chat** at any time to return to **Explore Pico**.
2. On a featured example, choose **Try in Chat** to copy its prompt into the composer. Edit it if you like, then send.
3. Choose **Pico Help** to open the help panel. It opens on **About This Chat**, which reflects the current chat's settings, and lets you search the bundled **Help Topics**.

The featured examples depend on which tools are available — for instance, an example that asks for directions appears only when the Maps tool can answer it.

## Highlight a passage

1. Select a passage in a finished reply and choose **Highlight**. The highlighted passage stays with the message when you reopen the chat.
2. Click the passage and choose **Ask about this** to put the quotation in the composer. Add your question and send it.
3. To clear the mark, click the passage again and choose **Remove**.

## Where your chats are stored

When the admin enables user accounts (**Require Sign-In**, in the **Accounts** settings tab), the bundled web chat saves your conversations on the server under your account, so you can continue a chat in another browser or on another device signed in to the same account on that server. See the [Conversations API](../../reference/conversations/conversations-api.md) for how a client stores and reads those chats.

With user accounts off, server-side chat storage is unavailable: the Conversations API answers `501`.

## See what the server records

When Web Chat displays **What Pico logs**, review which request details the server keeps and for how long. Choose **OK** to dismiss it. Web Chat shows the notice again if the administrator increases recording. With sign-in on, your account remembers the dismissal across devices. With sign-in off, the browser remembers it.

The notice covers request metadata. The conversation messages described above are stored separately. See [Request History settings](../getting-started/configure-settings.md#choose-what-request-history-records) or the [recording notice endpoint](../../reference/endpoint-summary.md#recording-notice).

## Verify it worked

You can send a message, get a response, and find the conversation again in the sidebar. Try switching models and sending the same question again — the model selector shows which model answers.

## Troubleshooting

- **Symptom:** The WebUI loads, but the model picker is empty.
  **Cause:** No model is available, or the available model is hidden from the WebUI.
  **Fix:** Check the native app `Models` tab first.
- **Symptom:** An image upload is rejected.
  **Cause:** The selected model is not vision-capable.
  **Fix:** Switch to a model with vision support.
- **Symptom:** A PDF behaves like plain text instead of an image.
  **Cause:** The WebUI parses PDFs as text by default.
  **Fix:** Turn on `Parse PDF as image` in the WebUI settings when you use a vision model.

## Next steps

- [Schedule Tasks in Chat](./schedule-tasks-in-chat.md)
- [View the Dashboard](./view-the-dashboard.md)
- [Preview Rich Content in Chat](./preview-rich-content.md)
- [Open Pico Web Chat](./open-web-chat-and-launch-client-apps.md)
- [Chat API](../../reference/chat/chat-api.md)
