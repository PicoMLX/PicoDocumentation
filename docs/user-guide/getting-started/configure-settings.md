---
title: Configure Settings
sidebar_position: 2
---

Open **Settings** to choose an engine and default model, manage storage, and control how clients connect.

Before you start, open Pico AI Server and keep a terminal ready so you can test with `curl` after a change.

## Open Settings

Open **Settings** from the Pico AI Server menu bar, or press `Cmd+,`. The window opens on the tab you used last.

## What each tab controls

- **General** — Startup (`Open at Login`), energy (`Prevent automatic sleep while Pico is running`), and [Request History](#choose-what-request-history-records).
- **Engines** — The `Engine` that runs chat models, plus the [default system prompt](./default-system-prompt.md), `Default response limit`, [model loading and unloading](#manage-model-memory), and [automatic tool selection](#choose-tools-for-requests). See [Choose the engine](#choose-the-engine).
- **Web Chat** — Whether Web Chat is on, whether people can switch models in it, and the `Default model` used for new chats and requests that omit a model. See [Set the default model and Web Chat behavior](#choose-a-default-model).
- **Models** — Browse, download, and manage language and embedding models.
- **Library** — Where models are stored, linked libraries such as LM Studio, and your Hugging Face account.
- **Server** — Start and stop the server, set the `Server name`, control network access and discovery, the `Port`, CORS, and Mac Cluster. Applying a change here restarts the server.
- **Tools** — Two views: `Server Tools` (Pico's own tools, role permissions, and the shared and personal tool folders) and `Connectors` (the external MCP servers Pico connects to). See [Enable Built-in Tools](../enable-built-in-tools.md).
- **Documents** — Private document search: where Pico processes documents (`This Mac` or a paired document Mac), the per-account `Private Folders` it indexes (each person's `My Documents` and any folders you link), and `Shared Libraries` scoped to the people you choose. See [Search Your Documents](../documents/search-your-documents.md).
- **Accounts** — `Require Sign-In` and the `People` list with each person's API key. An enabled account can view the live Dashboard overview. Administrators can also open history, activity, exports, and benchmarks. See [View the Dashboard](../webui/view-the-dashboard.md).

## Choose the engine

1. Open **Settings → Engines** and choose the **Engine** for chat models. MLX is built in. EngineRouter can provide additional engines.
2. Open **Settings → Web Chat** and check which models appear under **Default model**. The engine menu in **Models** only filters the catalog.

If an engine is missing, check the status in **Settings → Engines**.

- **EngineRouter is connected.** After installing a different EngineRouter build, let active requests finish and click **Reconnect** to refresh the list.
- **EngineRouter is missing.** Pico can temporarily use MLX for compatible models. Choose **Keep Using MLX** to save that choice, or install EngineRouter and click **Try Again** if offered.
- **The selected engine shows (not available).** Check that your installed EngineRouter build provides the engine, or choose another engine from the menu.

## Set the default model and Web Chat behavior {#choose-a-default-model}

1. Open **Settings → Web Chat** and choose a **Default model**. It applies to new chats and API requests that omit a model, even when **Enable Web Chat** is off.
2. Click **Copy Model ID** to use the same identifier with [Pico CLI](./use-the-pico-cli.md) or an API client.
3. To offer browser chat, turn on **Enable Web Chat**. Turn on **Allow users to switch models** to show a model picker. Turning off Web Chat leaves the API available.

On a [Mac Cluster](../networking/set-up-a-mac-cluster.md), choosing a compatible model on the host selects it on both Macs. If the default and cluster selection differ, choose **Use on Both Macs** when available. Loading or unloading a model through the API leaves the saved default unchanged.

## Choose what request history records

In **Settings → General**, the **Request History** row shows the current recording mode. Click **Manage…** to open the recording, retention, privacy notice, and history-clearing controls, then set **Record requests** to the level you want.

- **With accounts and IP addresses** is the default. Pico records the client, model, token counts, timing, and outcome of each request, plus the IP address and any signed-in account. Pico removes accounts and IP addresses after seven days.
- **Without accounts** records the client, model, token counts, timing, and outcome. Pico offers to remove accounts and IP addresses from existing records when you switch to this mode.
- **Off** stops request history. Pico retains log entries, including warnings and errors, for seven days. You can choose to delete recorded history when you switch off recording.

Pico stores request history on the server Mac. It excludes prompts, responses, tool arguments, credentials, and raw error messages. Choose seven, 30, or 90 days under **Keep request details**. The default is 30 days. Shortening retention removes older request details. Hourly usage totals are kept for one year.

**Notice shown to people** previews the recording notice. Enter an HTTPS URL in **Privacy policy** to include a link in the notice. Web Chat shows the notice again when you switch to a mode that records more data. Client developers can read the policy through the [recording notice endpoint](../../reference/endpoint-summary.md#recording-notice). To trace an individual inference request, see [Diagnose a request](../monitoring/monitor-inference-activity.md#diagnose-a-request).

## Manage model memory

In **Settings → Engines → Memory**, turn on **Load default model at startup** to preload the selected model when Pico launches. It is off by default. Preloading applies to locally available models on a standalone Mac that run in the built-in engine. If the last launch ended with a fatal MLX error while loading the same model, Pico skips its preload once and shows a notice in the menu bar.

**Unload idle models after** sets how long an unused model stays in memory. The default is 20 minutes. Choose **Unload Idle Models Now** to free the memory occupied by idle models immediately.

## Choose tools for requests

In **Settings → Engines → Tools**, **Select tools automatically** is on by default. When the ColBERT model is installed, Pico uses it to choose tools relevant to the request. See [Download Models During Setup](./download-models-during-setup.md) and [Enable Built-in Tools](../enable-built-in-tools.md).

## Change where models are stored

Model storage lives in the **Library** tab. You cannot move the library while the server is running.

1. Open Settings and select the **Library** tab.
2. Read the `Location` row to see the current model folder. Use `Show in Finder` to open it.
3. To move the library, first stop the server in the **Server** tab, then click `Move Library…` and choose a folder or drive. Pico Server creates a models folder in the location you choose and moves your downloaded models into it.
4. Optional: click `Use Default Location…` to switch back to the built-in library. Your current models stay where they are, and Pico Server uses the models in its default library instead.

To download private, organization-owned, or gated models you have access to, sign in under `Hugging Face` in the same tab.

## Change a network setting

The server's network settings live in the **Server** tab. Applying a change to the server name, connections, port, or CORS restarts the server, so make the change, apply it, and confirm the server still responds before you move on.

1. Open Settings and select the **Server** tab.
2. Review the controls you need:
   - `Status` and the `Start Server` / `Stop Server` button.
   - `Server name`.
   - `Allow local network connections` — when off, only apps on this Mac can connect.
   - `Discoverable on the local network` — Bonjour discovery, available only when local network connections are on.
   - `Port`.
   - `Allow cross-origin requests (CORS)`.
3. Click `Apply and Restart Server`. When the server is stopped, the same button reads `Apply and Start Server`.

The app saves the configuration and restarts the server. While that restart is in flight, the button is disabled until the server finishes coming back up. Changes in the **Web Chat** tab take effect without a restart.

## Verify it worked

After the server restarts, check that it is listening. Use the new port if you changed it.

```bash
curl --fail --head http://127.0.0.1:7426/
```

Expect `HTTP/1.1 200 OK`. To check from another device, copy the server address from the menu bar and follow [LAN Sharing Basics](../networking/lan-sharing-basics.md#verify-it-worked).

## Troubleshooting

- **Symptom:** The WebUI stops working after you turn on `Allow cross-origin requests (CORS)`.
  **Likely cause:** Enabling CORS can interfere with the browser chat.
  **Fix:** Turn CORS back off unless a separate client needs it.
- **Symptom:** The server no longer answers on the old port.
  **Likely cause:** You changed `Port` and applied the change, which restarted the server.
  **Fix:** Use the new server address everywhere.
- **Symptom:** `Move Library…` is disabled.
  **Likely cause:** The server is running, and the library cannot move while it is serving models.
  **Fix:** Stop the server in the **Server** tab, then move the library.

## Next steps

- [Connect a Client](./connect-a-client.md)
- [LAN Sharing Basics](../networking/lan-sharing-basics.md)
