---
title: Manage Your Files
sidebar_position: 8
description: Use My Files in Pico Web Chat to upload documents, keep generated images in your Gallery, save a chat attachment to your documents, and preview an Office or PDF attachment inline.
---

When you sign in to Pico Web Chat, the server keeps a private set of folders for your account. **My Files** is where you reach them from the browser: the documents you upload, a **Gallery** of images Pico generated for you, and your downloads. Each account sees only its own files, and a second person signed in to the same server never sees yours.

## Before you start

My Files is per-account, so it needs accounts:

- The administrator has required sign-in (**Settings → Server → Allow access for**), and you are signed in. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).
- You are using the built-in [Web Chat](./use-the-webui.md).

## Open My Files

1. Open [Web Chat](./use-the-webui.md) and sign in.
2. Choose **My Files**.
3. Switch between **Documents**, **Images**, and **Downloads** to see each folder. **Images** is your Gallery, newest first.
4. Choose **Close My Files** to return to the chat.

The folders hold different things. **Documents** keeps files you upload. **Images** keeps pictures Pico generated for you. **Downloads** keeps files Pico produced for you to take away. Pico serves each listing and download only to you, over the connection you are already signed in on, and never caches private content in the browser.

## Upload a document

1. In **My Files → Documents**, choose the upload control and pick a file.
2. Wait for the upload to finish. The file joins your Documents list, and you can download it again to confirm its contents are intact.

A document must be 64 MiB or smaller. If an upload fails, Pico reports **Could not upload this file. Please try again.** and leaves your list unchanged.

## Keep a generated image in your Gallery

When Pico generates an image for you in a saved chat — through the [Image Generation tool](../enable-built-in-tools.md#generate-images) — it copies the finished picture to your **Gallery** as well as showing it in the chat. The Gallery copy is independent of the chat:

- Deleting the chat leaves the Gallery copy in place.
- Deleting the Gallery copy leaves the picture in the chat.

Older attachments do not appear in the Gallery on their own; only images generated after this behavior shipped are copied there.

To remove a Gallery image for good, open it and confirm the deletion. Pico asks first with **Delete file?**, because the removal is permanent, and it checks that the listing has not changed underneath you so a stale page cannot delete a file you did not mean to.

## Save a chat attachment to your documents

A file attached in a chat — one you uploaded, or one a tool produced — can be copied into your Documents so it outlives the chat.

1. Open the attachment in the chat.
2. Choose **Save to My Documents**.
3. Pico confirms with **Saved to My Documents**. The copy now appears under **My Files → Documents**.

The save makes a separate copy, so editing or deleting one copy leaves the other intact. If it fails, Pico reports **Could not save to My Documents. Please try again.** and leaves the original attachment available in the chat.

## Preview an attachment

For an Office or PDF file attached to a chat, you can read a text preview without downloading it. Pico extracts a bounded text excerpt on the server and shows it in the browser as plain text, with image recognition off and no external media loaded. The original file stays available to download in full.

1. In a chat, find a stored Office or PDF attachment.
2. Choose its preview control to open the excerpt.
3. Choose **Close preview** to return to the chat.

A preview is only ever of a file in your own chat. The same account-and-conversation boundary that governs downloads governs previews, so you cannot preview another account's attachment.

## Verify it worked

1. In **My Files → Documents**, upload a small file and download it again. Confirm the download matches what you uploaded.
2. In a saved chat, generate an image, then open **My Files → Images** and confirm the picture is there. Delete the chat and confirm the Gallery still holds the image.
3. From a chat attachment, choose **Save to My Documents**, then open **My Files → Documents** and confirm the copy is listed.
4. Sign in as a second person and confirm none of the first account's files appear.

## Troubleshooting

- **Symptom:** There is no **My Files** button.
  **Cause:** Sign-in is off, or you are not signed in, so there is no account to hold private files.
  **Fix:** Require sign-in (**Settings → Server → Allow access for → Only People You Invite**) and sign in.
- **Symptom:** A generated image is not in the Gallery.
  **Cause:** The Gallery holds images generated after this behavior shipped; older chat attachments are not copied in automatically.
  **Fix:** Generate a new image, or save the existing attachment with **Save to My Documents**.
- **Symptom:** A document upload is refused.
  **Cause:** The file is larger than 64 MiB.
  **Fix:** Upload a smaller file.
- **Symptom:** An Office or PDF preview shows only text, not the page layout.
  **Cause:** The preview is a bounded text excerpt, extracted with image recognition off.
  **Fix:** Download the original file to see its full formatting.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Search Your Documents](../documents/search-your-documents.md)
