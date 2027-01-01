---
title: Connect Pico Sandbox
sidebar_label: Connect Pico Sandbox
description: Connect the experimental Pico Sandbox companion and verify that a chat can read a file from its own Linux computer.
---

Pico Sandbox gives each Pico account its own Ubuntu 24.04 disk on the server Mac. Files stay on that disk between chats. To use the experimental connector, you need the separate Pico Sandbox app on an Apple silicon Mac running macOS 26 or later. Check the [companion's releases](https://github.com/PicoMLX/PicoSandbox/releases) for a stable download. If the list is empty, these steps apply to Macs with a development build installed.

## Connect the companion

1. Open **Pico Sandbox** on the Mac running Pico AI Server. Wait until its menu bar item says **Serving Pico** and shows a loopback address.
2. In Pico AI Server, open **Settings → Tools → Connectors**. Choose **Add Connector…**, select **Pico Sandbox**, then click **Add**. Pico reads the address and token from the running companion.
3. Check the connector row for **Connected** and the number of tools found. Open its details to review the permissions. The preset lets the model read a text file and list checkpoints without asking. Running a command, writing a file, or changing a checkpoint asks for approval.

If several people share the server, require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) so each person uses their own account. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).

## Verify it worked

In Web Chat, choose a model that supports tool calls and send this request:

```text
Use Pico Sandbox to read /etc/os-release. Quote the PRETTY_NAME line from the file.
```

Look for a sandbox file-read call in the conversation. Its result should identify Ubuntu 24.04. The file comes from the Linux guest on the server Mac.

## Edit a private Fil workspace

When the connected Pico Sandbox advertises Fil, Pico offers two more tools, `fil` and `fil_open`, so a chat model can build and edit a private workspace canvas. Each account's canvas lives on that account's own sandbox disk and is private to it, the same way sandbox files are. The canvas content stays out of debug response previews.

- Pico adds `fil` and `fil_open` with the **Ask First** permission when the companion first advertises them. It upgrades the saved preset once and keeps any explicit administrator choices, including tools you turned off.
- The first Fil call may take longer while the companion installs its workspace support. Later calls are quicker.
- The older standalone Fil connector, which uses an agent key instead of a per-account sandbox canvas, still works. Choose the per-account sandbox canvas when you want each person's workspace kept private on the server Mac.

An older Pico Sandbox build that does not advertise Fil exposes only its existing tools. Update the companion to offer Fil.

## Manage internet access and disk space

In the **Pico Sandbox** menu, open **Settings…**. Under **Internet access**, **Allowed hosts only** lets you list one host per line. **Any public website** permits public sites. **Off** disables guest internet access. Changes apply to the next connection. The sandbox can reach ports 80 and 443 on permitted public hosts. It cannot reach the Mac or other devices on your LAN.

Before changing a sandbox you may want to recover, ask it to create a checkpoint. This stops running programs and saves the account's disk. Restoring a checkpoint or resetting the sandbox saves the current disk first. The sandbox keeps up to ten checkpoints. If the Mac drops below 10 GB of free space, free space on the Mac or delete an unneeded checkpoint before running another command.

## Troubleshooting

- **Pico cannot find the companion.** Check the Pico Sandbox menu on the server Mac. If a development build reports a missing kernel, run `sh scripts/fetch-kernel.sh` from the matching PicoSandbox source checkout, then reopen the app. Once the menu says **Serving Pico**, open the connector's **ⓘ** in Pico's **Settings → Tools** and choose **Try Again**.
- **A site returns 403 from the sandbox proxy.** In the companion's **Settings…**, check **Internet access** and the allowed hosts. If the site should be reachable, add its host and retry.
- **You need to check for an update.** In an updater-enabled build, choose **Check for Updates…** in the Pico Sandbox menu. To check automatically, turn on **Check for Updates Automatically** in the companion's settings. A prepared automatic update installs when you quit the companion.
