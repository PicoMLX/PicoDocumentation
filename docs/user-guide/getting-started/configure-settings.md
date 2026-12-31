---
title: Configure Settings
sidebar_position: 2
---

Open **Settings** to control who can reach Pico, choose the default model and how it answers, turn tools and connectors on, set up document search, and connect other Macs.

Before you start, open Pico AI Server and keep a terminal ready so you can test with `curl` after a change.

## Open Settings

Open **Settings** from the Pico AI Server menu bar, or press `Cmd+,`. The window opens on the pane you used last. A pane that no longer exists in this version opens **Server** instead.

Settings is organized like macOS System Settings: a **sidebar** lists the panes, and a **search field** at the top of the sidebar finds a setting by its name or by what you used to call it. Searching for **Accounts**, **Web Chat**, or **Library**, for example, points you to the pane that now holds that setting.

## How every pane works

Each pane follows one pattern:

- A **switch** turns something on or off.
- An **ⓘ** button after a row opens a sheet with the rest of that feature's settings. Each sheet has **Done** at the bottom right. When something can be removed, that button sits at the bottom left.

There is no **Apply** button. A server change takes effect immediately, and restarts the server if it is running.

## What each pane controls

- **Server** — Whether the server is on, its **Address**, who may reach it (**Allow access for**), the **People** who can sign in, **Web Chat**, **Open at Login**, and whether the Mac stays awake. Problems appear here, each with the button that fixes it. See [Choose who can reach Pico](#choose-who-can-reach-pico).
- **Models** — The **Default model**, model **Memory** (loading and unloading), **Responses** (the default **Instructions** and **Maximum length**), and **Storage & Accounts** (where models are kept, LM Studio, and Hugging Face). **Browse Models…** opens the model browser in its own window, and **Manage Engines** jumps to the **Engines** pane.
- **Engines** — The engines that run your models: built-in **MLX**, the **EngineRouter** companion connection, and any **external engines** it provides. The **Default model** row sits at the top, and each engine's model folders are configured here. See [Choose an engine](#choose-an-engine).
- **Tools** — **Connectors** (the external MCP servers Pico connects to), the built-in tools grouped by what they reach, **Who Can Use Connectors**, and **Allowed actions** by role. See [Enable Built-in Tools](../enable-built-in-tools.md).
- **Documents** — **Document Search** on this Mac, the **Shared Libraries** people can search together, and each person's **Personal Folders**. See [Search Your Documents](../documents/search-your-documents.md).
- **Connected Macs** — **Mac Cluster** (run larger models across two Macs), the **Document Server** another Mac provides, and whether **this Mac** offers itself as a document server.
- **Advanced** — Settings most people never need: the **Network** options (**Name**, **Port**, **Discoverable on the network**, CORS, and **Require sign-in on this Mac**), tool selection, and **Request History**.

## Choose who can reach Pico

Open **Settings → Server**. Under **Allow Access For**, pick one:

- **Only This Mac** — Other devices can't connect. If sign-in is on, apps on this Mac still need an API key.
- **Only People You Invite** — People sign in from any device on your network. When no one can sign in yet, Pico asks you to invite the first person.
- **Anyone on the Same Network** — No sign-in required. This includes the tools you turn on, so Pico confirms the choice first.

When sign-in is on, a **People** row shows how many people can sign in. Open it to manage the list and copy each person's API key. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

The server's **Address** appears here while the server is running. Use **Copy Address** to share it, or see [Connect a Client](./connect-a-client.md).

## Set the default model and Web Chat behavior {#choose-a-default-model}

1. Open **Settings → Models** and choose a **Default model**. It applies to new chats and API requests that omit a model, even when Web Chat is off.
2. Click **Copy Model ID** to use the same identifier with [Pico CLI](./use-the-pico-cli.md) or an API client.
3. To offer browser chat, open **Settings → Server** and turn on **Web Chat**. Open its **ⓘ** and turn on **Allow people to choose a model** to show a model picker. Turning off Web Chat leaves the API available.

On a [Mac Cluster](../networking/set-up-a-mac-cluster.md), choosing a compatible model on the host selects it on both Macs. If the default and cluster selection differ, choose **Use on Both Macs** when available. Loading or unloading a model through the API leaves the saved default unchanged.

## Choose an engine

An **engine** runs your models. **Built-in MLX** runs the models you download in Pico. The **EngineRouter** companion app can add external engines that run models from their own folders, so an external model needs no catalog entry or copy in Pico's library.

Engines live in **Settings → Engines**, directly below **Models** in the sidebar. There is no single global engine choice any more — you pick which models each engine runs, and the **Default model** row decides what new chats and model-free API requests use.

1. Open **Settings → Engines**. **Available** lists built-in MLX and, under **EngineRouter**, each external engine your companion build provides.
2. At the top, the **Default model** row shows the selected model and its engine. Its picker shares its selection and Mac Cluster behavior with the one in **Settings → Models**.
3. Expand an external engine to see the models in its folder. Use its configuration button — **Choose Folder…**, **Configure…**, or **Restore Access…** — to set or repair the model folder or its linked cache in EngineRouter.
4. Open **Settings → Models** to see external models listed beside your downloaded MLX models.

If an external engine is missing, check the **EngineRouter** section in **Settings → Engines**:

- **Connected.** After installing a different EngineRouter build, let active requests finish and click **Reconnect** to refresh the list.
- EngineRouter is **not installed or won't connect.** Choose **Download EngineRouter…** to open its GitHub Releases page, download a build, and install it. External engines stay unavailable until the companion connects, while built-in MLX keeps working as an offline default.

## Choose what Request History records

Open **Settings → Advanced**. The **Request History** row shows the current mode. Open it to reach the recording, retention, privacy notice, and history-clearing controls, then set **Record requests** to the level you want.

- **With accounts and IP addresses** is the default. Pico records the client, model, token counts, timing, and outcome of each request, plus the IP address and any signed-in account. Pico removes accounts and IP addresses after seven days.
- **Without accounts** records the client, model, token counts, timing, and outcome. Pico offers to remove accounts and IP addresses from existing records when you switch to this mode.
- **Off** stops request history. Pico retains log entries, including warnings and errors, for seven days. You can choose to delete recorded history when you switch off recording.

Pico stores request history on the server Mac. It excludes prompts, responses, tool arguments, credentials, and raw error messages. Choose seven, 30, or 90 days under **Keep request details**. The default is 30 days. Shortening retention removes older request details. Hourly usage totals are kept for one year.

**Notice shown to people** previews the recording notice. Enter an HTTPS URL in **Privacy policy** to include a link in the notice. Web Chat shows the notice again when you switch to a mode that records more data. Client developers can read the policy through the [recording notice endpoint](../../reference/endpoint-summary.md#recording-notice). To trace an individual inference request, see [Diagnose a request](../monitoring/monitor-inference-activity.md#diagnose-a-request).

## Manage model memory

Open **Settings → Models → Memory**. Turn on **Load default model when Pico opens** to preload the selected model at launch so the first response comes sooner. It is off by default. Preloading applies to locally available models on a standalone Mac that run in the built-in engine. If the last launch ended with a fatal MLX error while loading the same model, Pico skips its preload once and shows a notice in the menu bar.

**Remove inactive models from memory** sets how long an unused model stays in memory. The default is after 20 minutes. When models are loaded, an **In memory now** row lists them; choose **Free Up Memory** to unload idle models at once. A model that is answering a request stays in memory.

## Set the default instructions and response length

Open **Settings → Models → Responses**:

- **Instructions** is the default system prompt. New chats use it, and so do apps that don't send their own. Choose **Edit…** to change it, or **Use Default** to restore the shipped prompt. Leave it empty to use none. See [Default System Prompt](./default-system-prompt.md).
- **Maximum length** caps the tokens in a response, reasoning included. Apps can set their own limit. The default is 4,096 tokens; **Unlimited** removes the cap.

## Choose tools for requests

Open **Settings → Advanced → Models**. **Send only relevant tools** is on when a small tool-picking model (ColBERT) is installed; when many tools are on, the model gets the ones that fit each request. Install the model from **Browse Models…** if the row says it's needed. See [Download Models During Setup](./download-models-during-setup.md) and [Enable Built-in Tools](../enable-built-in-tools.md).

## Change where models are stored

Model storage lives in **Settings → Models**, under **Storage & Accounts**. You cannot move the library while the server is running.

1. Open **Settings → Models** and open the **ⓘ** on the **Model location** row.
2. The **Folder** row shows the current model folder. Use **Show in Finder** to open it.
3. To move the library, first turn Pico off — the sheet offers **Turn Off Pico** while it's running — then click **Move…** and choose a folder or drive. Pico creates a models folder in the location you choose and moves your downloaded models into it.
4. Optional: click **Use Default…** to switch back to the built-in library shared with other Pico apps. Your current models stay where they are, and Pico uses the models in its default library instead.

To use models you already downloaded with LM Studio, turn on **Use models from LM Studio** and choose that folder. To download private, organization-owned, or gated models you have access to, sign in under **Hugging Face** in the same section.

## Change a network setting

The server name, port, and the CORS and discovery options live in **Settings → Advanced → Network**. Changing the name, port, or a network option restarts the server, so make the change, let the server come back, and confirm it still responds before you move on.

1. Open **Settings → Advanced** and review the **Network** controls you need:
   - **Name** — the server's name on the network.
   - **Port**.
   - **Discoverable on the network** — Bonjour discovery, available only when other devices can connect.
   - **Allow requests from websites** — cross-origin requests (CORS), for web apps you develop.
   - **Require sign-in on this Mac** — apps on this Mac need an API key.
2. The change is applied when you finish editing a field or leave the pane. While the server restarts, wait for it to come back up.

To start or stop the server, or to change who can reach it, use **Settings → Server**.

## Verify it worked

After the server restarts, check that it is listening. Use the new port if you changed it.

```bash
curl --fail --head http://127.0.0.1:7426/
```

Expect `HTTP/1.1 200 OK`. To check from another device, copy the server address from the menu bar and follow [LAN Sharing Basics](../networking/lan-sharing-basics.md#verify-it-worked).

## Troubleshooting

- **Symptom:** The WebUI stops working after you turn on **Allow requests from websites**.
  **Likely cause:** Enabling CORS can interfere with the browser chat.
  **Fix:** Turn **Allow requests from websites** back off in **Settings → Advanced → Network** unless a separate client needs it.
- **Symptom:** The server no longer answers on the old port.
  **Likely cause:** You changed **Port** in **Settings → Advanced → Network**, which restarted the server.
  **Fix:** Use the new server address everywhere.
- **Symptom:** **Move…** is disabled on the **Model location** sheet.
  **Likely cause:** The server is running, and the library cannot move while it is serving models.
  **Fix:** Choose **Turn Off Pico** on the sheet, then move the library.

## Next steps

- [Connect a Client](./connect-a-client.md)
- [LAN Sharing Basics](../networking/lan-sharing-basics.md)
