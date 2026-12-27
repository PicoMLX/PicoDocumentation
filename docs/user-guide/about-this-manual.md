---
title: About This Manual
sidebar_position: 1
---

Choose where you want to run the model and save the conversation.

| What you want to do | Where to start |
| --- | --- |
| Chat on a Mac with your own model and documents | [Start a chat in PicoOne](./picoone/start-a-chat-in-picoone.md) |
| Continue a WebUI chat in a native Mac app | [Connect PicoOne to Pico Server](./picoone/connect-picoone-to-pico-server.md) |
| Host models, manage accounts or serve an API | [Install and Run Pico AI Server](./getting-started/install-and-run-pico-ai-server.md) |

PicoOne is a desktop app. In **Use This Mac**, it runs models and saves chats on your Mac without starting an HTTP server. In **Connect to Pico Server**, it uses the models and history of your server account. Switching locations leaves each history where it was.

Pico AI Server hosts the WebUI, exposes OpenAI-compatible and Ollama-compatible endpoints, and can share the service on your local network.

## Check that the server is reachable

For server tasks, run this command on the host Mac. Skip this check for local PicoOne chats.

```bash
curl -fsS http://127.0.0.1:7426/v1/models
```

A successful request returns a JSON object with a `data` array. An empty array means the server is reachable and has no available models. When sign-in is required, send your API key as shown in [Connect a Client](./getting-started/connect-a-client.md). If the connection is refused, read [Install and Run Pico AI Server](./getting-started/install-and-run-pico-ai-server.md).

Unless a page says otherwise, examples use `http://127.0.0.1:7426` and run on the Mac that hosts Pico AI Server. If you changed the port in **Settings → Advanced → Network**, use that port in the examples. If sign-in is required, include your account's API key in API requests.

## How this manual is organized

- **Getting Started with Pico AI Server** installs the app, walks through settings, and connects a first client.
- **Networking & Sharing** covers LAN Mode, server addresses, and Bonjour discovery.
- **WebUI** covers browser chat, passage highlights, [scheduled tasks](./webui/schedule-tasks-in-chat.md), and the [Dashboard](./webui/view-the-dashboard.md).
- **MCP & Tools** covers built-in tools, account permissions, and [Pico Sandbox](./pico-sandbox.md).
- **Documents** explains how to [index and search an account’s private folders](./documents/search-your-documents.md).
- **Reference** documents the HTTP API surface, endpoint by endpoint.

## Verify it worked

In PicoOne, send `Reply with the word ready.` and look for a reply under the selected model. For the server, check the model list above. See the [Quick Start Roadmap](./quick-start-roadmap.md) for the next task.
- Only need the endpoint list? Open the [Endpoint Summary](../reference/endpoint-summary.md).
