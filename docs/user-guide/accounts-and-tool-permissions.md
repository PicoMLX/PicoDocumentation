---
title: Accounts and Tool Permissions
sidebar_position: 4
description: Require sign-in for Pico AI Server and limit which built-in tools admins and non-admins can call.
---

Pico AI Server starts open: anyone who can reach the Mac can send requests, and every enabled tool is available to every caller. The **Accounts** settings let you tighten both halves of that — who may connect at all, and which tools each person's role may call. This page is for the admin running the server.

You need a version of Pico AI Server whose settings include the **Accounts** tab. If you remember this tab as **Access**, it was renamed; the stored tab is the same, so Pico still opens where you left it.

## Require people to sign in

The setup wizard turns on **Require Sign-In** when you create your account; it stays off only if you chose **Continue without accounts…**. With it off, Pico does not ask for credentials.

1. Open **Settings** in Pico AI Server.
2. Select the **Accounts** tab.
3. Turn on **Require Sign-In**.

The toggle's footnote tells you which rule is in force:

- **On** — "People sign in with the link in their invitation. Apps connect with that person's API key."
- **Off** — "Anyone who can connect to this Mac can use Pico without an API key."

With sign-in on, an app authenticates as a person by sending that person's API key. A request that arrives with no key, or a key you have not issued, is refused with `401 Unauthorized`. Buttons elsewhere in the app that used to read "Access Settings…" now read "Accounts Settings…" and bring you to this same tab.

### Pico asks before it opens the door

Turning **Require Sign-In** back off is the moment that exposes your machine, so Pico confirms it — but only when the exposure is real. When local network connections are on *and* at least one tool or MCP server is enabled, you'll see:

> **Turn Off Sign-In?** Anyone on your local network will be able to use Pico and its enabled tools without an API key.

Choose **Turn Off** to proceed or **Cancel** to keep sign-in on. If local network access is off, or every tool is disabled, there's nothing extra to expose, so Pico turns sign-in off immediately without the prompt.

## Open the Dashboard from another device

With accounts enabled, each person can open **Dashboard** in Web Chat and use their account key to view the live **Overview**. Administrators can also see request history and activity, export recorded requests, and run benchmarks. [View the Dashboard](./webui/view-the-dashboard.md) explains how local access works.

## Limit tools by role

Signing people in also gives you two roles to assign tools to: **admin** and **non-admin**. Each role has its own tool policy, and until you choose a restriction, both roles keep full access to every enabled tool.

In **Settings → Tools → Server Tools → Role permissions**, set the **Admins** and **Non-admins** policies to one of:

- **All enabled tools** — the role can call any tool you've turned on in the **Tools** tab. This is the starting point for both roles.
- **Read-only tools** — the role can call only tools that read; tools that write files, send non-GET web requests, drive the browser, or change Calendar, Reminders, or Contacts are withheld.
- **Custom** — you select the tool actions the role may call. New actions require an explicit selection.

Role limits only make sense once people sign in. With **Require Sign-In** off, everyone connects the same anonymous way, so the role controls stay visible but disabled, next to a **Set up accounts** link that points you back to sign-in. Your saved policies are preserved while sign-in is off and take effect again when you turn it back on.

### How a limit is enforced

A role's policy shapes both what a caller sees and what actually runs:

- Restricted tools are filtered out of the tool list that chat requests and MCP clients receive, so a model in that role is never offered a tool it may not use.
- Before any tool runs, Pico rechecks the current account, role, policy, and the global tool switches — including for a call that was approved earlier. A tool that leaves a role's allowance between approval and execution does not run.

The role policy applies to both chat and `/mcp`. With **Skills** enabled, both roles can use `load_skill` and `load_skill_reference`, including with **Custom** or **Read-only tools** selected. A shared skill can describe a restricted tool. The role policy still governs calls to that tool.

## Choose who can use a connector

Role limits apply to Pico's own built-in tools. The external MCP servers you add as **Connectors** have a separate, per-connection audience. Open **Settings → Tools → Connectors → Connector access** and set each configured connection to one of:

- **Everyone** — the shared default, which keeps a connector's existing behavior for every caller.
- **Administrators only** — only an active administrator account may use it.
- **Selected users** — only the accounts you check. Check administrators explicitly if they also need access.

Choosing audiences needs **Require Sign-In** on; with sign-in off, every private connector stays locked. The audience narrows access on top of the Server Tools role policy and the connector's own per-tool action settings — it never widens them. Renaming a connector or a person keeps their permissions. A change to an audience takes effect on later tool calls, including calls from an open chat or MCP session, but does not remove results already saved in a conversation.

### Browse a DBngin PostgreSQL database read-only

The bundled **DBngin** connector can expose a PostgreSQL database for read-only browsing in chat. It is a separate opt-in, off until you enable it, and it requires **Require Sign-In**. DBngin administration stays limited to administrators with connector access; members can see server listings only when allowed.

1. In DBngin, start the PostgreSQL server you want to share, and prepare a dedicated read-only PostgreSQL login. Everyone allowed to browse uses that one login and sees the same data.
2. Edit the DBngin connector and set **List Servers** (`list_servers`) and **Browse PostgreSQL** (`browse_postgres`) to **Run Without Asking**.
3. Set the connector's audience, turn on **Allow read-only PostgreSQL browsing**, choose the local server, enter the dedicated role and any password, and select **Verify and Save Login**. Repeat for each server you share.

Pico connects to the running server over loopback; it never starts a server. The reader refuses privileged logins (including the `postgres` superuser) and omits writable tables, views, system schemas, and Pico's private document indexes. The model supplies no SQL, host, port, or login. Credentials are stored in the Mac's Keychain, and **Remove Login** deletes them. Previews are bounded — up to 200 databases, 500 tables, 64 columns, and 25 rows per page. On a shared Mac, configure database authentication separately, because the Pico account check only protects access made through Pico.

## Verify it worked

In the **Accounts** tab:

1. Turn on **Require Sign-In**, enable at least one tool in the **Tools** tab, and make sure local network connections are on. Turn **Require Sign-In** off again — the **Turn Off Sign-In?** confirmation appears.
2. With sign-in on, open the **Tools** tab and set **Non-admins** to **Read-only tools**. A non-admin's requests no longer list a write-capable tool such as a file writer.

From a client that signs in as a person, list the models the server offers, sending that person's API key:

```bash
curl http://127.0.0.1:7426/v1/models \
  -H "Authorization: Bearer YOUR_API_KEY"
```

Replace `YOUR_API_KEY` with the key issued to the signing-in account. With **Require Sign-In** on, a signed-in request still gets its JSON list of models back; the account's role decides which tools, not which models, it may call.

## Troubleshooting

- **Symptom:** The role (admin / non-admin) tool policies are grayed out.
  **Cause:** **Require Sign-In** is off, so there are no roles to apply a policy to.
  **Fix:** Turn on **Require Sign-In** (or follow the **Set up accounts** link), then set each role's policy. Your earlier choices are still there.
- **Symptom:** A model stopped calling a tool you expected it to use.
  **Cause:** The caller's role is on **Read-only tools** or a **Custom** list that excludes the tool.
  **Fix:** Add the tool's action to that role's **Custom** list, or switch the role to **All enabled tools**.
- **Symptom:** You added a new tool, but a restricted role can't reach it.
  **Cause:** A **Custom** policy names actions explicitly and excludes anything it hasn't been told to allow.
  **Fix:** Open the role's **Custom** list and select the new action.
- **Symptom:** Turning off **Require Sign-In** didn't prompt you.
  **Cause:** Local network connections were off, or every tool was disabled, so there was nothing extra to expose.
  **Fix:** None needed — Pico skips the confirmation when it has nothing to warn about.

## Next steps

- [Enable Built-in Tools](./enable-built-in-tools.md)
- [LAN Sharing Basics](./networking/lan-sharing-basics.md)
