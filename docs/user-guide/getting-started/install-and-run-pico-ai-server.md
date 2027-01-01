---
title: Install and Run Pico AI Server
sidebar_position: 1
---

This page gets Pico AI Server running and proves the WebUI and API are alive. The goal is simple: start the server, open the browser chat, and confirm the default endpoint responds on port `7426`.

Pico AI Server is a macOS app for Apple Silicon Macs — it runs models with MLX, which requires an M-series chip, so Intel Macs are not supported. The default server port is `7426`.

## Start the server

1. Launch Pico AI Server and click `Set up Pico`.
   On **How will you use this Mac?**, choose a role. Under **Set up a new server**, pick **Run Pico on this Mac** for a single Mac (recommended — your team can still connect from a browser), or **Run Pico on two Macs** to combine two Macs' memory for a larger model. Under **Extend an existing server**, **Join as the second Mac** adds a worker to an existing server and **Add a document server** indexes and searches files for one; both two-Mac roles require Thunderbolt 5 on both Macs (see [Set Up a Mac Cluster](../networking/set-up-a-mac-cluster.md)).
   For a single Mac, choose **Run Pico on this Mac**. The next step, **Choose your AI.**, rates your Mac's chip, memory, and storage and recommends a model. Click `Download` to get it (the button shows the total size), `Skip` to continue without it, or `Show all models…` to pick a different one. See [Download Models During Setup](./download-models-during-setup.md).
2. On the **Access** step (**Create your account.**), enter your **First name** and **Email** — both required — and an optional **Last name**. The email address is also used when you invite people. This account lives on your server, with no cloud account required, and the first one you create becomes an **administrator**. You can change account roles later in **Settings**.
   To run without accounts, click `Skip account setup…` and confirm **Only this Mac (recommended)** or **Anyone on my local network** in the **Continue without accounts?** dialog. The **Allow other devices to connect** toggle decides whether people can sign in from other devices on your local network.
3. Invite your team (optional).
   When you allow other devices to connect — or pair two Macs — setup adds an **Invite your team.** step. Pico opens a separate email draft for each person you add; you review and send them in your mail app, and can retry any draft that fails to open.
   If you set up accounts, setup then shows a **Put your knowledge to work.** step. Pick or drop one folder on this Mac or a mounted network drive, then review who can search it — by default only you, or **Selected people**, **Administrators**, or **Everyone signed in**. If a paired Mac will process the files, setup shows the destination and asks for your consent before sending them. Choose **Set up later** to leave document search off. The same step also offers **Connect** buttons for apps such as Pages, Numbers, and Keynote, with the rest in a searchable directory. See [Search Your Documents](../documents/search-your-documents.md).
4. On the Ready page, set `Open Pico at login` and, with network access, `Keep This Mac Awake`, then click `Start Server`.
   Once the server is running with these settings, an Apple silicon Mac on macOS 26 shows a `Faster text generation` tip noting that some models generate text faster on macOS Golden Gate, with an `Open Software Update…` link. The upgrade is optional — you can finish setup without it.
5. Click `Open Web UI`.
   Pico opens the WebUI at `http://localhost:7426/` for you. If you created an account, the WebUI opens already signed in to it; if your browser is already signed in to a different account, that session is kept. The handoff still works while a model is finishing its download.
   If your first chat model is still downloading, the WebUI shows **Downloads** at the same address. Chat opens automatically when a chat model is ready.
6. If you want LAN access, choose **Only People You Invite** or **Anyone on the Same Network** under **Settings → Server → Allow Access For**.
   Pico AI Server then binds to `0.0.0.0`.
7. If you want local-only access, choose **Only This Mac**.
   Pico AI Server then binds to `127.0.0.1`.
8. Use the menu extra when you need quick control.
   When the server is running, it shows the status, a `Start` or `Stop` button, and an IP-based server address with a copy button. Check **Models in Memory** for resident models and their [inference activity](../monitoring/monitor-inference-activity.md).
   While the server is starting up or shutting down, the status reads `Starting…` or `Stopping…` and the `Start`/`Stop` button is disabled until the transition finishes.
   The menu extra also has a `Memory` section with a usage bar and legend. The legend breaks memory into `Apps` (everything other than the models), `Inactive` (inactive pages macOS can reclaim), `MLX` (memory the loaded models are actively using), `Cache` (reclaimable MLX memory, which the system can free under pressure), and `Free`, alongside a memory `Pressure` indicator. Use the `GB` / `%` button to switch the legend between gigabytes and percentages.

## Run setup again later

To reopen the first-run flow after initial setup, choose **Help → Setup Assistant…** in Pico AI Server. The command always appears below **Pico Server Help**. If the setup window is already open, choosing it again brings that window to the front. You can also hold Option over **Settings…** in the menu extra to switch it to **Set Up Pico…**.

## Verify it worked

Check that the server is listening. This check also works when sign-in is required.

```bash
curl --fail --head http://127.0.0.1:7426/
```

Expect `HTTP/1.1 200 OK`. Use the port shown in **Settings → Advanced → Network** if you changed it. Open `http://127.0.0.1:7426/` in your browser to verify Web Chat. To verify your account key and list available models, follow [Connect a Client](./connect-a-client.md#verify-it-worked).

## Troubleshooting

- **Symptom:** The browser opens a blank page or cannot connect.
  **Cause:** The server is not running yet.
  **Fix:** Use the native app or the menu extra to start the server, then reload the page.
- **Symptom:** The `Start` or `Stop` button in the menu extra is grayed out and clicking it does nothing.
  **Cause:** The server is mid-transition — the status shows `Starting…` or `Stopping…`, and the control is disabled while a start or stop is in flight.
  **Fix:** Wait for the status to settle, then click again. When it reads `Server Running` or `Server Stopped`, the button re-enables on its own. If it instead reads `Server Error` (red dot), the last start or stop failed — click `Start` to try again, or open the native app to see the reported error.
- **Symptom:** Another device on your LAN cannot connect.
  **Cause:** Access is limited to **Only This Mac** (**Settings → Server → Allow Access For**), or the network blocks device-to-device traffic.
  **Fix:** Choose **Only People You Invite** or **Anyone on the Same Network**, then test again from the other device.
- **Symptom:** The WebUI opens, but no model is usable.
  **Cause:** No model is available yet.
  **Fix:** Open **Settings → Models** in the native app, choose **Browse Models…**, and download a model; see [Download and Manage Models](./download-and-manage-models.md). If the first download stopped and no transfer is active, choose **Open Model Settings** on the browser's **Downloads** screen on the server Mac. From another device, ask the person running Pico to retry.
- **Symptom:** Setup reports that the server could not start.
  **Cause:** Pico AI Server could not bind its port.
  **Fix:** Use the retry option on the startup page. Before it continues, Pico verifies that this instance actually bound the port. If it keeps failing, make sure no other app — or another copy of Pico AI Server — is already using port `7426`.

## Next steps

- [Download Models During Setup](./download-models-during-setup.md)
- [Configure Settings](./configure-settings.md)
- [Download and Manage Models](./download-and-manage-models.md)
- [Use the WebUI](../webui/use-the-webui.md)
- [Monitor Inference Activity](../monitoring/monitor-inference-activity.md)
