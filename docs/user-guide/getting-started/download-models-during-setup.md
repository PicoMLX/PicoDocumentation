---
title: Download Models During Setup
sidebar_position: 4
---

Pico AI Server downloads models onto your Mac. The first-run flow offers a recommended set, and a Downloads window shows progress for anything you add later. The goal here is simple: install a chat model and confirm the server lists it on port `7426`.

## Download a model during setup

1. Launch Pico AI Server and continue the first-run flow to the model step. On a single Mac, this is the **Choose your AI.** step, which rates your Mac and marks the suggested chat model **Recommended** (with a **Larger model** alternative).
   Setup offers a recommended chat model and a small (about 380 MB) ColBERT tool retrieval model together. Each entry shows its purpose (`Answers your questions` or `Finds tools for your requests`), its size, and whether it is already installed.
2. Choose how much to download:
   - Click `Download` to get the recommended chat and tool models. The button shows the total size, and only models you do not already have count toward it.
   - Click `Skip` to continue without downloading now.
   - Click `Show all models…` to choose a different chat model instead.
3. Finish setup and choose **Open Web UI**. The browser shows **Downloads** while the first chat model is queued or downloading, including a percentage when available. It opens chat as soon as a chat model is ready, even if the retrieval model is still downloading.

ColBERT is registered as an embedding model used for tool retrieval, so it is not offered as a chat default.

## Turn on local image generation (optional)

The **Choose your AI.** step can also offer **Generate images locally**, an on-device image model.

1. The option is unchecked by default and shows the download size and a license note, such as **DreamLite · Noncommercial use only**. It appears only for an image model this Mac can load, and only when that model is not already installed or downloading.
2. Leave it unchecked to skip image generation, or check it to download the image model with the rest of your selection.
3. Pico loads the image model automatically after its download finishes. Skipping the option or canceling the download never loads a model. The Ready screen shows loading status and offers a retry if loading fails.

Local image generation needs user accounts, so set those up during setup if you plan to use it. You can add or change the image model later in **Settings → Tools**; the image model is never used as the chat default. DreamLite is the default image model, and FLUX.2 Klein is an alternative that needs about 7.3 GB to download plus a 6.7 GB compiled cache. See [Enable Built-in Tools](../enable-built-in-tools.md#generate-images).

## Watch and manage downloads

When a download starts — during setup or later from Settings — a compact Downloads window opens in the upper-right corner and shows each model's progress.

1. Reopen the Downloads window at any time from the `Window` menu, or from the menu extra.
2. Leave downloads running in the background. Closing the Downloads window does not stop them.
3. Expect up to two downloads at once. Setup and Settings share two download slots. Further models show `Queued` and start in order as a slot frees up.
4. Cancel a download with the cancel button on its row:
   - Canceling a `Queued` row removes it immediately.
   - Canceling an active transfer stops its network request but keeps the partial files, so a later retry can continue from them. Other downloads keep going.

## Verify it worked

After a chat model finishes downloading, confirm the server lists it:

```bash
curl -fsS http://127.0.0.1:7426/v1/models
```

When sign-in is required, send your API key as shown in [Connect a Client](./connect-a-client.md).

The model you downloaded should appear in the JSON response. These endpoints only list installed models; they do not download anything (see [Models API](../../reference/models/models-api.md)).

## Troubleshooting

- **Symptom:** A download stays at `Queued` and does not start.
  **Cause:** Two other downloads already hold the two available slots.
  **Fix:** Wait for one to finish, or cancel it; the queued model starts when a slot frees up.
- **Symptom:** A transfer failed partway and you want to try again.
  **Cause:** The network request was canceled or interrupted.
  **Fix:** Start the download again. Pico keeps the partial files from a canceled active transfer and continues from them.
- **Symptom:** The WebUI opens, but no model is usable.
  **Cause:** No chat model has finished downloading yet.
  **Fix:** Check the WebUI's **Downloads** screen. If no transfer is active, choose **Open Model Settings** on the server Mac and start or retry the chat model download. On another device, ask the person running Pico to retry.

## Next steps

- [Download and Manage Models](./download-and-manage-models.md)
- [Configure Settings](./configure-settings.md)
- [Connect a Client](./connect-a-client.md)
