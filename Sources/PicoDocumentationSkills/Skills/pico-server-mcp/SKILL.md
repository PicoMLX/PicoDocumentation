---
name: pico-server-mcp
description: "Configure Pico AI Server built-in tools or external Model Context Protocol servers. Use Pico as an MCP server, understand approvals, and find installed skill instructions."
keywords:
  - Model Context Protocol
  - Streamable HTTP
  - /mcp endpoint
  - tools/list_changed
  - listChanged capability
  - subscriptions/listen
  - MCP Swift SDK 1.0.0
  - Ask First
  - Always Allow
  - Add Connector
  - Pico Sandbox
  - Manage Skills
  - TinySearch
  - ColBERT tool selection
  - load_skill
---

# Configure tools and MCP

- Open **Settings → Tools** for the built-in tools, connectors, and **Allowed Actions** by role. **Web Search** uses DuckDuckGo by default, switches to TinySearch when you enter a **TinySearch key** behind its **ⓘ**, and also enables Wikipedia search (`search_wikipedia`) and `browse_web_sources`. A model answers from `search_web` with inline citations in chat and opens the `browse_web_sources` source browser only when you explicitly ask to browse the sources. Open the **ⓘ** next to **Skills** and choose **Manage Skills…** to import a skill or link a folder. Pico loads changes between chat turns.
- For an incoming MCP client, connect to `http://SERVER:7426/mcp` using Streamable HTTP. Modern stateless requests omit a session ID. A legacy client uses its returned `Mcp-Session-Id` and can close the session with DELETE. Send an account key when sign-in is required. Pico uses the official MCP Swift SDK 1.0.0.
- Pico's `/mcp` server advertises `tools.listChanged` and sends a payload-free `notifications/tools/list_changed` when the caller's visible tool set changes — a tool toggled, a connector edited, or that caller's permissions changed. Receive it over a legacy session's `GET /mcp` SSE stream, or a stateless `subscriptions/listen` request with `notifications.toolsListChanged`, then re-fetch `tools/list`. A stateless client that opens no such stream sees the capability at `initialize` but gets no push. The notification carries no tool data, and each caller still re-lists only the tools their role permits.
- In **Settings → Tools**, under **Connectors**, choose **Add Connector…** for an app such as Xcode or Pico Sandbox, or choose **Enter Address…** there for an HTTP endpoint. Review **Trust this connector** and its per-tool modes. **Ask First** requests approval, **Always Allow** removes that per-tool approval prompt, and **Off** hides the tool. Web Chat and Responses MCP can collect approvals for supported calls.
- To connect Xcode, open Xcode and Pico MCP Bridge on the server Mac first. The Xcode connector requires macOS 26 or later and Xcode 26.3 or later selected with `xcode-select`. Use **Check for Updates…** in the bridge's menu if that command is available.
- With ColBERT installed, **Send only relevant tools** in **Settings → Advanced** helps Pico choose relevant tools. When an automatic tool request leaves a skill out of the initial lists, `search_tools` can find its catalog entry and `load_skill` reads its instructions.
- Interactive app views (MCP Apps) are offered only for read-only tools that need no approval. Pico rechecks the caller's permissions on every call, so a saved card or iframe cannot grant tool access.
- For shared MCP skills, use a client that supports the Skills capability. Pico shares its bundled presentation guidance and tool skills whose packages opt into sharing.

[Enable Built-in Tools](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/enable-built-in-tools.md) · [Connect Pico Sandbox](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/pico-sandbox.md) · [Endpoint Summary](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/endpoint-summary.md#mcp)
