---
title: Enable Built-in Tools
sidebar_position: 3
description: Turn on Pico AI Server's built-in tools, including the system info tool, and expose them to your models and to MCP clients.
---

Pico AI Server ships with **built-in tools** that a model can call during a conversation. When a tool-capable model decides it needs one, Pico AI Server runs the tool and feeds the result back into the model's answer. Some tools, such as the calculator and System Info, run entirely on your Mac; others, such as web search and web fetch, reach out to the internet on your behalf.

Built-in tools are separate from the tools you connect through the Model Context Protocol (MCP). MCP connects Pico to *external* servers; built-in tools run *inside* Pico AI Server. Both are managed in Pico's settings, in the **Tools** tab, which has two views you switch between at the top: **Server Tools** (Pico's own tools and the role permissions) and **Connectors** (the external MCP servers Pico connects to).

This page shows how to enable built-in tools and uses the **System Info** tool as the worked example. You need a version of Pico AI Server that includes the **Tools** settings tab, and a model that supports tool (function) calling.

## Enable a built-in tool

1. Open **Settings** in Pico AI Server.
2. Select the **Tools** tab and choose the **Server Tools** view.
3. Turn on the individual tools you want to make available to models.

Tools must be enabled before Pico can offer them to a model. A request can see a smaller set based on the caller's role, the endpoint's approval rules, and automatic tool selection.

When you change which tools are enabled, Web Chat refreshes its **Tools** menu to match, showing a brief loading state while it fetches the current list.

## Which tools are on by default

Pico AI Server enables its general-purpose tools automatically the first time you run it, so a tool-capable model can use them without any setup. The tools that are on by default include **web search**, **web fetch**, **Maps**, a **calculator**, the current **time**, **skills**, **Files**, **Scheduled Tasks**, and **System Info**.

**Search the Web** uses DuckDuckGo by default. To use TinySearch, enter a key in **TinySearch API Key (Optional)** below the switch. Clear the key to switch back. The same switch enables `search_wikipedia` for introductions and links without a separate API key.

Pico asks the model to cite `search_web` results inline. To inspect the results in an interactive view, ask “Show me the sources in the source browser.” The model can then use `browse_web_sources` to display the existing results.

**Scheduled Tasks** lets a signed-in user ask for a reminder or a recurring model run in a saved chat. Creating or editing a task requires approval. See [Schedule Tasks in Chat](./webui/schedule-tasks-in-chat.md).

Your own choices always win. Once you turn a tool on or off in the **Tools** tab, Pico AI Server remembers that preference and applies it on every launch, regardless of the default.

Tools that read personal data or need a system permission stay **off until you turn them on**, so Pico never reaches into private data on your behalf. These opt-in tools include:

- **Music** — searching Apple Music checks your Apple Music authorization, even for catalog lookups.
- **Weather** — requests access to your location.

Turn these on only when you want them. Turning one on asks macOS for the matching permission: location for Weather, Apple Music for Music.

## Control web search in Web Chat

Select the model name and look for **Search** or **Web search**. Leave **Auto** selected for everyday questions. Choose **Quick** for one lookup or **Thorough** to check more sources when available. The [search setting](./webui/use-the-webui.md#choose-how-pico-answers) applies to the current chat. It leaves tool permissions and approval requirements in place.

Web queries go to an external search provider. Without a TinySearch key, Pico uses DuckDuckGo and limits a search to one initial query and at most one follow-up after a successful lookup. **Thorough** respects this limit. If you need to keep a question private, turn off web tools before asking it.

## Use skills in chat

With **Skills** enabled, a tool-capable model can load instructions from `SKILL.md` files. Pico uses bundled skills, skills you install, and skills exported by PicoXcodeBridge. Enabled MCP servers can supply standalone skills and skills linked to their tools.

Open **Settings → Tools → Server Tools → Manage Skills…** and choose how to add instructions:

- Choose **Import Skills…** to copy a standalone `SKILL.md`, or select the skill's folder to include its reference files. You can also drag the file or folder into the skill manager.
- Choose **Link Skills Folder…** to keep a collection in its existing location. For example, press **Shift-Command-G** in the picker to enter `~/.agents/skills`. Edit linked skills in their source folder. Pico picks up changes between chat turns. **Unlink** removes the collection from Pico and preserves its files.
- Choose **Add from GitHub…** to install skills from a public repository. Paste a repository or skill-folder URL, or pick one from the recommended list, then select the skills you want. Pico downloads the selected skills — their instructions and companion files — so they work offline. Automatic updates are on by default, with one switch per repository that covers current and future selections; the updater uses read-only GitHub requests and records applied revisions and any update failures in the local log. You can also update or remove an individual skill. A skill you override locally keeps precedence over the installed copy.

If a draft appears under **Personal Skills** in the native skill manager, select it to review its changes. Choose **Approve** to make that version available in chat. While an edit is pending, chats use the last approved version.

When the ColBERT model is available and **Select tools automatically** is on, Pico can rank large skill lists using the first user message with text. It reuses those lists for later turns while the catalog and selector stay the same. When tool choice is automatic and Pico runs the tools, the model can use `search_tools` to find skills left out of the initial lists and `load_skill` to read their instructions. See [Configure Settings](./getting-started/configure-settings.md).

## The System Info tool

The **System Info** tool lets a model ask about the Mac it is running on. When enabled, the model can report details such as:

- **Hardware** — Mac model identifier, chip name, architecture, CPU core counts (total, performance, and efficiency), and thermal state
- **Memory** — physical RAM, an available-memory estimate, and MLX active, cache, peak, and cache-limit figures (the cache limit is the ceiling MLX keeps its reusable buffer cache under)
- **Operating system** — name, version, and build
- **Host app** — Pico AI Server's name, version, and build

System Info ships enabled by default. You can turn it on or off in the **Tools** tab like any other built-in tool.

### Try it now

With a tool-capable model installed and the **System Info** tool enabled, ask a question that needs host details. From the Web Chat, or over the API:

```bash
curl -fsS http://127.0.0.1:7426/v1/chat/completions \
  -H "Authorization: Bearer ${PICO_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      { "role": "user", "content": "What Mac and chip am I running on, and how much RAM does it have?" }
    ]
  }'
```

Set `PICO_API_KEY` to your account key and replace `MODEL_NAME` with the ID of an installed tool-capable model from `GET /v1/models`. With sign-in off, omit the authorization header.

The model calls the System Info tool and answers with your machine's model, chip, and memory instead of guessing.

### Verify it worked

- The reply names your actual Mac model, chip, and RAM — not a generic or made-up machine.
- With the **System Info** tool turned **off**, the same question can no longer be answered from live host data.

## Share tools with connected apps

A tool's switch controls its availability in chat and to MCP clients at `/mcp`. The tools a caller can actually use depend on their role and the request. For example, scheduling tools require a stored chat.

With **Require Sign-In** on, MCP clients connect as the signed-in user and see the tools their role permits. With sign-in off, they connect without credentials and see the enabled tools. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md) and the [MCP endpoint](../reference/endpoint-summary.md#mcp).

When the set of tools a connected client may use changes — because you enabled or disabled a tool, edited a connector, or changed that caller's permissions — Pico notifies MCP clients that opened a stream, the same way Web Chat refreshes its **Tools** menu. See [Live tool-list updates](../reference/endpoint-summary.md#live-tool-list-updates).

With **Skills** enabled, clients that support the MCP Skills capability can list shared skills and read their files. Pico shares the bundled `presentation-guidance` skill and tool skills whose packages explicitly opt in to MCP sharing.

## Tools that need approval

Not every tool runs automatically. Pico AI Server sorts tools by what they can do:

- **Read-only** tools, such as **System Info**, only report information. They run without asking.
- **Tools that change something** — writing or deleting files, sending a non-GET web request, browser actions that click or type, or writing to Calendar, Reminders, or Contacts — require approval before they run.

A plain `/v1/chat/completions`, Ollama, or Responses request that does not opt into approvals is offered only the tools that need no approval. To let a client use tools that need approval, use the Responses MCP opt-in (see the [OpenResponses API](../reference/openresponses-api.md)) or Pico's built-in Web Chat, which prompts you before each such call and offers an **Always allow** option.

## Connect external MCP servers

The **Connectors** view of the **Tools** tab lists the external MCP servers Pico connects to. Their tools appear alongside the built-in ones and follow the same approval rules.

To add one, click **Add Connector…**. You can pick an app from the catalog — which includes **Xcode** — for setup instructions, or choose **Custom MCP Server** to add any server by its URL. Each connector in the list has an **info** button beside its switch; open it to see the connector's details.

- **On/Off switch.** A connector's details open with a live **On/Off** switch as the first row, matching the switch in the list. Turning it off disconnects the connector and withdraws its tools.
- **Trust This Connector.** Turn this on if you trust the connector to identify its read-only tools. Under the default per-tool policy, trusted read-only tools run without asking.
- **Per-tool modes.** Open a server to set each tool to **Ask First** (the default), **Run Without Asking**, or **Off**. An **Off** tool is never offered to your models or to `/mcp` clients. **Run Without Asking** lifts approval for that one tool — your choice, not a claim about the tool. **New Tools** sets the mode for tools the server adds later.
- **Connector access.** With **Require Sign-In** on, **Connector access** sets who may use each connection — **Everyone**, **Administrators only**, or **Selected users**. This audience is separate from the Server Tools role policy and narrows access on top of it. See [Choose who can use a connector](./accounts-and-tool-permissions.md#choose-who-can-use-a-connector).
- **Pico Sandbox** (macOS). This optional companion runs commands in a Linux virtual machine. See [Connect Pico Sandbox](./pico-sandbox.md).
- **Xcode** needs macOS 26 or later and Xcode 26.3 or later selected with `xcode-select`. Open Xcode and **Pico Xcode Bridge** on the server Mac, then select **Xcode** under **Add Connector…** and save the connection. The preset allows read-only tools, asks before builds and tests, and leaves the rest **Off**. In updater-enabled builds, choose **Check for Updates…** from the bridge’s menu bar item. See the [Pico Xcode Bridge setup guide](https://github.com/PicoMLX/PicoXcodeBridge#install).

## Privacy and LAN access

Some tools reveal information about your machine. The **System Info** tool, for example, participates in the LAN-access privacy warning: if you expose Pico AI Server over your local network, enabling it lets connecting clients learn details about your host.

- Enable only the tools you actually need.
- If you share Pico AI Server on a LAN, turn on **Require Sign-In** in the **Accounts** tab so untrusted clients cannot trigger tool calls. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).
- Review the privacy warning shown in the **Tools** tab before turning on tools that expose host or network information.
