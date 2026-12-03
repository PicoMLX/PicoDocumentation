---
title: View the Dashboard
sidebar_position: 4
---

The **Dashboard** is Pico AI Server's live view of what the server is doing: current throughput, request history, and recent activity. It is now built into Web Chat, so you can open it in the browser next to your chats instead of only from the native app window.

Open Web Chat at `http://127.0.0.1:7426/` and choose **Dashboard** in the sidebar. It sits between **New Chat** and **Search**.

## What you can see

The Dashboard has four tabs:

- **Overview** — the live view: current throughput and load, refreshed on its own.
- **History** — recorded requests over a time range.
- **Activity** — a feed of recent request activity.
- **Benchmarks** — start and review model benchmark runs.

What you can open depends on how you reach the Dashboard and, when you sign in, on your account's role.

## Who can open what

- **On the same Mac.** When you open the Dashboard from Web Chat on the computer running Pico AI Server (over `localhost`), you get the full Dashboard without signing in — Overview, History, Activity, exports, and Benchmarks.
- **From another device.** A browser on another machine must sign in with a Pico account API key. The Dashboard page loads so you can enter the key.
  - A **regular account** sees the **Overview** tab only.
  - An **administrator** account also sees **History**, **Activity**, data **export**, and **Benchmarks**.

Opening the live Overview to every signed-in account needs **Require Sign-In** on, in the **Accounts** settings tab, so each person has an API key to sign in with. See [Configure Settings](../getting-started/configure-settings.md) and [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

:::note
The native **Open Dashboard** command (`⌘⇧D`) in the menu bar still opens the Dashboard in its own app window. The browser Dashboard described here is the same data, served inside Web Chat.
:::

## Run a benchmark

The **Benchmarks** tab is available to the local owner and to administrators.

1. Open the **Benchmarks** tab.
2. Choose a model and a profile.
3. Start the run and watch its progress. You can cancel a run in progress.
4. Review the most recent saved results — the Dashboard keeps the latest runs so you can compare them.

Benchmarks run on the server's models through the app's own benchmark coordinator, so a browser run and a native run share the same saved history.

## Export recorded requests

On the **History** tab, an administrator (or the local owner) can export recorded requests. An export contains recorded request metadata and is capped at the first 10,000 matching records; narrow the filters to export more. What is recorded, and for how long, is set in [Request History settings](../getting-started/configure-settings.md#choose-what-request-history-records).

## Verify it worked

- Open Web Chat on the server's Mac and choose **Dashboard**. The **Overview** tab shows live figures without asking you to sign in.
- Send a chat message or an API request, then watch **Overview** update and the request appear under **Activity**.

## Troubleshooting

- **Symptom:** From another device, the Dashboard loads but shows no data.
  **Cause:** The browser has not signed in, so telemetry is withheld.
  **Fix:** Sign in with a valid Pico account API key. Turn on **Require Sign-In** in the **Accounts** tab if accounts are not enabled yet.
- **Symptom:** A signed-in account sees only **Overview**.
  **Cause:** The account is a regular account, not an administrator.
  **Fix:** History, Activity, export, and Benchmarks need an administrator account, or open the Dashboard on the server's own Mac.
- **Symptom:** The **Dashboard** item is missing from the Web Chat sidebar.
  **Cause:** An older WebUI bundle, or Web Chat is not being served.
  **Fix:** Update Pico AI Server and confirm Web Chat is enabled in **Settings → Server → Web Chat**.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Monitor Inference Activity](../monitoring/monitor-inference-activity.md)
- [Configure Settings](../getting-started/configure-settings.md)
