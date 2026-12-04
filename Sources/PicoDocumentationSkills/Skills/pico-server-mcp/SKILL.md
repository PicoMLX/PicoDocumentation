---
name: pico-server-mcp
description: "Configure Pico AI Server built-in tools or external Model Context Protocol servers. Use Pico as an MCP server, understand approvals, and find installed skill instructions."
keywords:
  - Model Context Protocol
  - Streamable HTTP
  - /mcp endpoint
  - Ask First
  - Run Without Asking
  - Connect Xcode
  - ColBERT tool selection
  - load_skill
---

# Configure tools and MCP

- Use **Settings → Tools** for built-ins, role permissions, and external MCP connections. General-purpose tools such as System Info and Skills start enabled. Personal-data tools require opt-in and may need macOS permissions.
- For an incoming MCP client, connect to `http://SERVER:7426/mcp` using Streamable HTTP. Modern stateless requests omit a session ID. A legacy client uses its returned `Mcp-Session-Id` and can close the session with DELETE. Send an account key when **Require Sign-In** is on.
- When adding an external MCP server, review its trust and per-tool modes. **Ask First** requests approval, **Run Without Asking** removes that per-tool approval prompt, and **Off** hides the tool. Web Chat and Responses MCP can collect approvals for supported calls.
- On the **Skills** row, **Manage Skills…** opens the skill manager (Mac and iOS). Use **Import Skills…** to copy in a skill folder or a standalone `SKILL.md`, or **Link Skills Folder…** to keep an external folder in sync (read-only; the Mac picker starts at `~/.agents/skills`). Pico validates imports, flags conflicts, lets a user copy win over a same-named linked skill, and refreshes installed and linked skills between turns in a chat.
- With ColBERT installed, **Settings → Inference → Select tools automatically** helps Pico choose relevant tools. When an automatic tool request leaves a skill out of the initial lists, `search_tools` can find its catalog entry and `load_skill` reads its instructions.
- For shared MCP skills, use a client that supports the Skills capability. Pico shares its bundled presentation guidance and tool skills whose packages opt into sharing.

[Enable Built-in Tools](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/enable-built-in-tools.md) · [Endpoint Summary](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/endpoint-summary.md#mcp)
