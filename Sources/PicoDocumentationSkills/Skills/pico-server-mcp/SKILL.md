---
name: pico-server-mcp
description: "Configure Pico AI Server built-in tools or external Model Context Protocol servers. Use Pico as an MCP server, understand approvals, and find installed skill instructions."
keywords:
  - Model Context Protocol
  - Streamable HTTP
  - /mcp endpoint
  - Ask First
  - Run Without Asking
  - Add Connector
  - Pico Sandbox
  - Manage Skills
  - TinySearch
  - ColBERT tool selection
  - load_skill
---

# Configure tools and MCP

- Open **Settings → Tools → Server Tools** for built-ins and role permissions. **Search the Web** uses DuckDuckGo by default, switches to TinySearch when you supply a key, and enables a separate Wikipedia search. Click **Manage Skills…** to import a skill, link a folder, or choose **Add from GitHub** to install skills from a public repository with per-repository automatic updates. Pico loads changes between chat turns.
- For an incoming MCP client, connect to `http://SERVER:7426/mcp` using Streamable HTTP. Modern stateless requests omit a session ID. A legacy client uses its returned `Mcp-Session-Id` and can close the session with DELETE. Send an account key when **Require Sign-In** is on.
- Choose **Settings → Tools → Connectors → Add Connector…** for an app such as Xcode or Pico Sandbox, or choose **Custom MCP Server** for an HTTP endpoint. Review **Trust This Connector** and its per-tool modes. **Ask First** requests approval, **Run Without Asking** removes that per-tool approval prompt, and **Off** hides the tool. Web Chat and Responses MCP can collect approvals for supported calls. With **Require Sign-In** on, **Connector access** sets each connection's audience — **Everyone**, **Administrators only**, or **Selected users** — on top of the role policy. The bundled **DBngin** connector can expose a PostgreSQL database for read-only browsing after you turn on **Allow read-only PostgreSQL browsing** and verify a dedicated reader login.
- To connect Xcode, open Xcode and Pico Xcode Bridge on the server Mac first. The bridge requires macOS 26 or later and Xcode 26.3 or later selected with `xcode-select`. Use **Check for Updates…** in the bridge's menu if that command is available.
- With ColBERT installed, **Settings → Engines → Select tools automatically** helps Pico choose relevant tools. When an automatic tool request leaves a skill out of the initial lists, `search_tools` can find its catalog entry and `load_skill` reads its instructions.
- For shared MCP skills, use a client that supports the Skills capability. Pico shares its bundled presentation guidance and tool skills whose packages opt into sharing.

[Enable Built-in Tools](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/enable-built-in-tools.md) · [Connect Pico Sandbox](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/pico-sandbox.md) · [Endpoint Summary](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/endpoint-summary.md#mcp)
