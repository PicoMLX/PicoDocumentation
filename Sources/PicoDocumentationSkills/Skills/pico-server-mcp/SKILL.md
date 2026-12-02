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
  - Custom MCP Server
  - Connect Xcode
  - ColBERT tool selection
  - load_skill
---

# Configure tools and MCP

- **Settings → Tools** has two panes. **Server Tools** holds the built-ins, their role permissions, and the shared and per-user tool folders; **Connectors** holds the external MCP connections. General-purpose tools such as System Info, Skills, Files, and Scheduled Tasks start enabled. Personal-data tools require opt-in and may need macOS permissions.
- For an incoming MCP client, connect to `http://SERVER:7426/mcp` using Streamable HTTP. Modern stateless requests omit a session ID. A legacy client uses its returned `Mcp-Session-Id` and can close the session with DELETE. Send an account key when **Require Sign-In** is on.
- In the **Connectors** pane, choose **Add Connector…** to open a catalog (including **Xcode**, which connects through the PicoXcodeBridge companion) plus a **Custom MCP Server** option for connecting any MCP server by HTTP URL. Review each connector's **Trust This Connector** toggle and per-tool modes: **Ask First** requests approval, **Run Without Asking** removes that per-tool approval prompt, and **Off** hides the tool. Web Chat and Responses MCP can collect approvals for supported calls.
- With ColBERT installed, **Settings → Inference → Select tools automatically** helps Pico choose relevant tools. When an automatic tool request leaves a skill out of the initial lists, `search_tools` can find its catalog entry and `load_skill` reads its instructions.
- For shared MCP skills, use a client that supports the Skills capability. Pico shares its bundled presentation guidance and tool skills whose packages opt into sharing.

[Enable Built-in Tools](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/enable-built-in-tools.md) · [Endpoint Summary](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/endpoint-summary.md#mcp)
