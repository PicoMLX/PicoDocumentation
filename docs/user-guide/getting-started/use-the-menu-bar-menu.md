---
title: Use the Menu Bar Menu
sidebar_position: 4
---

Pico AI Server runs as a menu bar app. The menu bar menu is the quickest way to check status and reach the common commands. This page covers what the menu shows and how to drive it.

## Open the menu

You can open and use the menu two ways:

- Click the Pico AI Server icon in the macOS menu bar to open the menu and keep it open, then click a command.
- Or press and hold the icon, slide down to a command, and release to run it.

The menu behaves like any standard macOS menu, so you can also move through it with the arrow keys and run the highlighted command with Return.

## Status at the top

The top of the menu shows a live status area: the current server status and a button that starts or stops the server. The button reads **Stop** while the server is running and **Start** while it is stopped. While the server is running, the status area also shows an IP-based server address with a copy button. Below the server status, the menu shows `Memory` and `Models in Memory`. When applicable, it also shows `Mac Cluster`, `Inference`, and `Downloads`. The status area keeps refreshing while the menu is open; if it is taller than your screen it scrolls, and the commands below it stay in place, so a command never moves out from under the pointer while you are reaching for it.

After a fatal MLX error, a badge appears on the menu bar icon and the next launch shows a notice above server status. If Pico skipped loading the default model at startup, the notice names the model. You can still load it manually. Choose **Dismiss** to clear the notice.

## Commands

Below the status area are the menu commands:

- **Open Pico Web Chat** — opens Pico's built-in web chat in your browser. Available only while the server is running with Web Chat enabled.
- **Open Dashboard** — `⌘⇧D` — opens Pico's dashboard in its own app window.
- **Downloads** — opens the Downloads window.
- **Documentation** — `⌘⇧?` — opens the online documentation. Hold Option to switch this command to **Open Discord**.
- **Settings…** — `⌘,` — opens the app settings. Hold Option to switch this command to **Set Up Pico…** (`⌘⌥,`).
- **Quit Pico AI Server** — `⌘Q` — quits the app.

**Open Pico Web Chat** is the first command below server status, so the chat is one click away. Benchmarks and logs no longer have their own menu commands: both now live in the Dashboard, and the Dashboard is also available in the browser from Web Chat. See [View the Dashboard](../webui/view-the-dashboard.md).

Commands that have a keyboard shortcut show it next to the command name. While the menu is open you can run any command by clicking it or by sliding to it and releasing; commands that list a shortcut can also be run by pressing that shortcut.

## Verify it worked

With the server running, open the menu and choose **Open Pico Web Chat**. Your browser opens Pico's built-in web chat at `http://localhost:7426/` (the default server port). If you changed the `Port` in settings, the command opens that port instead.

To confirm that address independently, open the same URL yourself (use your configured port if you changed it):

```bash
open http://localhost:7426/
```

If the web chat loads in both cases, the menu command is working.

## Troubleshooting

- **Symptom:** **Open Pico Web Chat** is dimmed and cannot be chosen.
  **Cause:** The server is not running.
  **Fix:** Use the `Start` button in the menu's status area (or start the server in the app), then reopen the menu and choose the command again.

## Next steps

- [Install and Run Pico AI Server](./install-and-run-pico-ai-server.md)
- [Connect a Client](./connect-a-client.md)
- [Use the WebUI](../webui/use-the-webui.md)
