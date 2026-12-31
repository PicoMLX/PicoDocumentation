---
title: Accounts and Tool Permissions
sidebar_position: 4
description: Require sign-in for Pico AI Server and limit which built-in tools administrators and members can call.
---

Pico AI Server starts open: anyone who can reach the Mac can send requests, and every enabled tool is available to every caller. Pico's **Server** and **Tools** settings let you tighten both halves of that — who may connect at all, and which tools each person's role may call. This page is for the admin running the server.

Who may connect is set in **Settings → Server**, under **Allow Access For**; the people who can sign in are managed on the **People** page there. If you remember these as the **Accounts** or **Access** tab, they moved into the **Server** pane.

## Require people to sign in

The setup wizard requires sign-in when you create your account; it stays off only if you clicked **Skip account setup…** during setup and continued without accounts. With it off, Pico does not ask for credentials.

1. Open **Settings → Server** in Pico AI Server.
2. Under **Allow Access For**, choose **Only People You Invite**.

The three choices under **Allow Access For** decide who can reach Pico:

- **Only This Mac** — "Other devices can't connect." If sign-in is on, apps on this Mac still need an API key.
- **Only People You Invite** — "People sign in from any device on your network." When no one can sign in yet, Pico asks you to invite the first person.
- **Anyone on the Same Network** — "No sign-in required. This includes the tools you turn on."

To require a key from apps on this Mac without letting other devices connect, keep **Only This Mac** and turn on **Require sign-in on this Mac** in **Settings → Advanced → Network**.

With sign-in on, an app authenticates as a person by sending that person's API key. A request that arrives with no key, or a key you have not issued, is refused with `401 Unauthorized`.

### Pico asks before it opens the door

Choosing **Anyone on the Same Network** is the moment that exposes your machine, so Pico confirms it:

> **Allow anyone on the same network?** They can use Pico and the tools you turn on without signing in.

Choose **Allow Anyone** to proceed, or cancel to keep sign-in on. When no tools or MCP servers are enabled, the message leaves out the part about tools.

## Remove a person

To remove an account, open **Settings → Server → People**, open the person's details, and choose **Delete Person…**. Pico asks you to confirm in an alert that names the person and offers a single checkbox, **Also delete files and workspaces**, unchecked each time you open it:

- Leave the box unchecked to remove only the account. The confirmation button reads **Delete Person**, and the person's files are retained on the Mac under their original account ID.
- Check the box to remove the account **and** its files. The button changes to **Delete Person and Files**.

Deleting files covers that account's Pico-managed personal folder — including its Images gallery — and all of its session workspaces. It does not touch shared folders, external document libraries, or other people's accounts. Cancel is the default button, so pressing Return or Escape by reflex keeps the account.

Pico removes the account from the conversation store first; if that step fails, nothing is deleted and the person keeps their access and files. You cannot delete the last administrator.

## Allow or forbid links to shared chats

People can [share a saved chat](./webui/share-a-chat.md) read-only. Sharing with named accounts is always available, but the link that lets someone read a chat **without** signing in is yours to allow:

1. Open **Settings → Server** and open the **ⓘ** on **Web Chat**.
2. Turn **Allow links to shared chats** on or off. It ships on.

The footer explains the stakes: *Anyone on your network who has the link can read the chat without signing in.* Turning it off ends any links that are already open — a reader on a link loses access at once — while chats shared with named accounts keep working.

## Open the Dashboard from another device

With accounts enabled, each person can open **Dashboard** in Web Chat and use their account key to view the live **Overview**. Administrators can also see request history and activity, export recorded requests, and run benchmarks. [View the Dashboard](./webui/view-the-dashboard.md) explains how local access works.

## Limit tools by role

Signing people in also gives you two roles to assign tools to: **Administrators** and **Members**. Each role has its own tool policy, and until you choose a restriction, both roles keep full access to every enabled tool.

In **Settings → Tools**, under **Allowed Actions**, set the **Administrators** and **Members** policies to one of:

- **All actions** — the role can call any tool you've turned on in **Settings → Tools**, including actions from tools and connectors you add later. This is the starting point for both roles.
- **Read-only actions** — the role can call only actions that Pico or a connector you trust marks as read-only, such as listing files; actions that write files, send non-GET web requests, drive the browser, or change Calendar, Reminders, or Contacts are withheld.
- **Selected actions** — you select the tool actions the role may call. New actions stay off until you turn them on.

Role limits only make sense once people sign in, so the **Allowed Actions** section appears only while sign-in is required. Your saved policies are preserved while sign-in is off and take effect again when you turn it back on.

### How a limit is enforced

A role's policy shapes both what a caller sees and what actually runs:

- Restricted tools are filtered out of the tool list that chat requests and MCP clients receive, so a model in that role is never offered a tool it may not use.
- Before any tool runs, Pico rechecks the current account, role, policy, and the global tool switches — including for a call that was approved earlier. A tool that leaves a role's allowance between approval and execution does not run.

The role policy applies to both chat and `/mcp`. With **Skills** enabled, both roles can use `load_skill` and `load_skill_reference`, including with **Selected actions** or **Read-only actions** selected. A shared skill can describe a restricted tool. The role policy still governs calls to that tool.

## Choose who can use a connector

Role limits apply to Pico's own built-in tools. The external MCP servers you add as **Connectors** have a separate, per-connection audience. Open **Settings → Tools** and, under **Who Can Use Connectors**, set each connection to one of:

- **Everyone** — the shared default, which keeps a connector's existing behavior for every caller.
- **Administrators** — only an active administrator account may use it.
- **Selected people** — only the accounts you check. Check administrators explicitly if they also need access.

Choosing audiences needs sign-in on; with sign-in off, every private connector stays locked. The audience narrows access on top of the **Allowed Actions** role policy and the connector's own per-tool action settings — it never widens them. Renaming a connector or a person keeps their permissions. A change to an audience takes effect on later tool calls, including calls from an open chat or MCP session, but does not remove results already saved in a conversation.

### Browse a DBngin PostgreSQL database read-only

The bundled **DBngin** connector can expose a PostgreSQL database for read-only browsing in chat. It is a separate opt-in, off until you enable it, and it works only when sign-in is required. DBngin administration stays limited to administrators with connector access; members can see server listings only when allowed.

1. In DBngin, start the PostgreSQL server you want to share, and prepare a dedicated read-only PostgreSQL login. Everyone allowed to browse uses that one login and sees the same data.
2. Edit the DBngin connector and set **List Servers** (`list_servers`) and **Browse PostgreSQL** (`browse_postgres`) to **Always Allow**.
3. Set the connector's audience, turn on **Let people read PostgreSQL data**, choose the local server, enter the dedicated role and any password, and select **Verify and Save Login**. Repeat for each server you share.

Pico connects to the running server over loopback; it never starts a server. The reader refuses privileged logins (including the `postgres` superuser) and omits writable tables, views, system schemas, and Pico's private document indexes. The model supplies no SQL, host, port, or login. Credentials are stored in the Mac's Keychain, and **Remove Login** deletes them. Previews are bounded — up to 200 databases, 500 tables, 64 columns, and 25 rows per page. On a shared Mac, configure database authentication separately, because the Pico account check only protects access made through Pico.

## Verify it worked

1. In **Settings → Server**, choose **Only People You Invite** under **Allow Access For** and enable at least one tool in **Settings → Tools**. Then choose **Anyone on the Same Network** — the **Allow anyone on the same network?** confirmation appears.
2. With sign-in on, open **Settings → Tools** and set **Members** to **Read-only actions** under **Allowed Actions**. A member's requests no longer list a write-capable tool such as a file writer.

From a client that signs in as a person, list the models the server offers, sending that person's API key:

```bash
curl http://127.0.0.1:7426/v1/models \
  -H "Authorization: Bearer YOUR_API_KEY"
```

Replace `YOUR_API_KEY` with the key issued to the signing-in account. When sign-in is required, a signed-in request still gets its JSON list of models back; the account's role decides which tools, not which models, it may call.

## Troubleshooting

- **Symptom:** You can't find the role tool policies.
  **Cause:** Sign-in is off, so there are no roles to apply a policy to, and the **Allowed Actions** section is hidden.
  **Fix:** Require sign-in (**Settings → Server → Allow Access For → Only People You Invite**), then set each role's policy under **Allowed Actions**. Your earlier choices are still there.
- **Symptom:** A model stopped calling a tool you expected it to use.
  **Cause:** The caller's role is on **Read-only actions** or a **Selected actions** list that excludes the tool.
  **Fix:** Add the tool's action to that role's **Selected actions** list, or switch the role to **All actions**.
- **Symptom:** You added a new tool, but a restricted role can't reach it.
  **Cause:** A **Selected actions** policy names actions explicitly and excludes anything it hasn't been told to allow.
  **Fix:** Open the role's **Selected actions** list and select the new action.
- **Symptom:** Choosing **Anyone on the Same Network** didn't mention the tools you turned on.
  **Cause:** No tools or MCP servers were enabled, so there was nothing extra to expose.
  **Fix:** None needed — Pico leaves that part out of the confirmation when it has nothing to warn about.

## Next steps

- [Enable Built-in Tools](./enable-built-in-tools.md)
- [LAN Sharing Basics](./networking/lan-sharing-basics.md)
