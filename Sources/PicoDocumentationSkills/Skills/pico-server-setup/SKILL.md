---
name: pico-server-setup
description: "Install Pico AI Server on an Apple Silicon Mac, complete first-run setup, start or stop the server, and verify the listening port."
keywords:
  - first launch
  - setup wizard
  - server will not start
  - port 7426
  - Apple Silicon
---

# Set up Pico AI Server

- On an Apple Silicon Mac, open Pico AI Server and choose **Set up Pico**. On **How would you like to start?**, choose **Run AI on one Mac** for a single Mac. The **About this Mac** step rates the Mac and recommends a chat model; **Download** gets it, **Skip** continues, and **Show all models…** opens the browser. The optional ColBERT download supports automatic tool and skill selection.
- On **Who can use Pico?**, creating the first account makes it an administrator and turns on **Require Sign-In**. Continuing without accounts offers **Only This Mac** and **Allow Network Access**. Choose the scope the user needs.
- Choose **Start Server**, then **Open Web UI**. The WebUI shows **Downloads** until the first chat model is available. If a download stops and no transfer is active, choose **Open Model Settings** on the server Mac to retry.
- A fresh server uses port `7426`. Use the existing configuration for an installation that changed its port. `curl --fail --head http://127.0.0.1:7426/` tests reachability even with sign-in enabled. A successful response has status 200. Verify credentials and models separately with an authenticated `GET /v1/models`.
- If startup fails, check for an app already using the configured port. Start and stop the server from **Settings → Server** or the menu bar. Wait for **Starting…** or **Stopping…** to finish before retrying.

[Install and Run Pico AI Server](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/install-and-run-pico-ai-server.md)
