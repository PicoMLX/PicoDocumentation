---
title: View the Dashboard
sidebar_position: 5
---

Choose **Dashboard** in the Web Chat sidebar to see how fast the server is generating and which models are active. To open the dashboard directly on the server Mac, run this command with the server running. Use your configured port if you changed it.

```bash
open http://127.0.0.1:7426/dashboard/
```

The Mac app also opens its own dashboard when you choose **Open Dashboard** from the menu bar or press `⌘⇧D`.

## Check your access

- A browser connected directly to `localhost` or `127.0.0.1` on the server Mac has full access when it opens the standalone dashboard without a key.
- With an account key, your role determines access even on the server Mac. Any enabled account can view **Overview**. Administrators can also open **History**, **Activity**, and **Benchmarks**, and export records.
- From another device, open Web Chat using your Pico invitation or enter your account key on the standalone dashboard. The server must allow local network connections for a device on the LAN to reach it.

Web Chat uses the account already connected in that browser. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

## Inspect activity

1. Open **Overview** while a chat request is running. Four live readings sit across the top: **Decode** and **Active requests** above the decode chart, and **Prefill** and **Context** above an equally sized prefill chart. Each reading shows the peak and average for the time window you select. The two charts share a time cursor and use independent scales, so you can compare decode and prefill trends side by side. Secondary charts move under **Additional trends**, while the model details and the live data table stay in view. On the web, you can move between the linked charts with the keyboard.
2. With full access, open **History** to compare usage and outcomes over a longer period. Open **Activity** to inspect an individual request's model, timing, and token counts.
3. To save recorded request metadata, set the filters under **History** or **Activity**, choose CSV or JSONL, and select **Export**. An export includes up to 10,000 matching records. Narrow the date range if the export reports that it reached the limit.

The [request history settings](../getting-started/configure-settings.md#choose-what-request-history-records) control which records are available. Live monitoring continues when recording is off.

## Run a benchmark

1. With full access, open **Benchmarks** and select an available chat model.
2. Choose **Golden Set Health Check** for text capability checks or **Serving Speed** to measure single-stream inference speed.
3. Choose **Run Benchmark**. You can track progress or cancel the run here. Pico runs one benchmark at a time.
4. Select a finished run to inspect its metrics. The browser shows the 50 most recent saved runs from the same history as the Mac app.

## Verify it worked

Open **Overview**, send a chat request, and watch the generation speed or active request count change while the model answers. With full access and request history enabled, open **Activity** and locate the completed request.

## Troubleshooting

- If the standalone dashboard opens on a second device but shows no data, sign in with an enabled Pico account. The page itself can load before you authenticate.
- If you can see **Overview** and need benchmark or history access, use an administrator account or open the dashboard in the native Mac app.
- If **Activity** has no new records, check **Settings → Advanced → Request History** on the server Mac.

## Next steps

- [Monitor Inference Activity](../monitoring/monitor-inference-activity.md)
- [Use the WebUI](./use-the-webui.md)
