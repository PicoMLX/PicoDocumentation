---
name: pico-server-web-chat
description: "Use Pico's built-in browser chat. Fix the model picker or an attachment, find Custom instructions, and understand conversation sync and rich previews."
keywords:
  - Open Pico Web Chat
  - browser chat
  - custom instructions
  - PDF attachment
  - rich previews
  - conversation sidebar
  - highlight a passage
  - ask about this
  - model picker
  - Thinking
  - Document search
  - Search deeper
---

# Use Pico Web Chat

- Choose **Open Pico Web Chat** in the Mac menu bar, or open the server's root URL with the configured port. The default on the same Mac is `http://127.0.0.1:7426/`.
- In **Settings → Web Chat**, turn on **Enable Web Chat** and choose a **Default model**. Turn on **Allow users to switch models** to let people select another model. If a model is missing, check **Settings → Models** and **Settings → Engines**.
- Select the model name in the composer for response settings, even with a fixed model. **Thinking** depends on model support. For **Document search**, **Auto** chooses how far to look, **Quick** checks close matches, and **Thorough** can follow references. This choice stays with the chat. Web search is a separate tool.
- Review the cited sources below the answer. When available, **Search deeper** retries the question once using a thorough document search. The chat preference stays the same. Choose **Previous version** to see the original reply.
- Images need a vision-capable model, and audio needs an audio-capable model. For a PDF, Web Chat normally extracts text. Enable **Parse PDF as image** with a vision model when the visual layout matters.
- Under **Personalization**, **Custom instructions** supplies instructions for new chats. Otherwise Web Chat copies the current server default into each new chat. **Start new chats without instructions** starts them blank.
- A new chat opens on **Explore Pico**. Select **Try in Chat** on a featured example to fill the composer, or **Pico Help** for **About This Chat** and the searchable **Help Topics**. Choose **New chat** to return to it.
- Select a passage in a chat message and choose **Highlight**. Click the mark and choose **Ask about this** to quote it in the composer, or **Remove** to clear it.
- With **Require Sign-In** on, you can reopen saved conversations on another device signed in to the same account on the same server. Server-side Conversations storage is unavailable when accounts are off. Request recording follows the separate recording notice shown in the browser.

[Use the WebUI](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/webui/use-the-webui.md) · [Open Pico Web Chat](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/webui/open-web-chat-and-launch-client-apps.md)
