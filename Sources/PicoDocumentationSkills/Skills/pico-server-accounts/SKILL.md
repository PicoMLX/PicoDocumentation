---
name: pico-server-accounts
description: "Set up Pico AI Server accounts, invitations, API keys, and who must sign in. Use role policies to limit which tool actions administrators and members can call."
keywords:
  - invite people
  - require sign-in
  - invalid API key
  - 401 unauthorized
  - admin permissions
  - read-only tools
  - custom allowlist
---

# Manage accounts and tool access

- **Settings → Server → Allow Access For** controls who can reach Pico and whether they sign in. **Only People You Invite** requires a per-account key. **Anyone on the Same Network** needs no sign-in. With **Only This Mac**, turn on **Require sign-in on this Mac** in **Settings → Advanced → Network** to require a key from local apps. The setup wizard requires sign-in when the owner creates the first account. Manage accounts and keys under **Settings → Server → People**. Users sign in with their invitation link. Apps use the corresponding API key.
- In **Settings → Tools**, under **Allowed Actions**, set **Administrators** and **Members** to **All actions**, **Read-only actions**, or **Selected actions**. With **Selected actions**, new actions stay off until you turn them on. Pico rechecks the role policy and global tool settings before execution.
- Each enabled account can view the live Dashboard overview. Signed-in administrators can also see history and activity, export requests, and run benchmarks.
- With **Skills** enabled, the skill loaders remain available to recognized roles. A shared skill can describe a restricted tool. Calling that tool still requires the role's permission.
- External connectors have their own audience in **Settings → Tools** under **Who Can Use Connectors**: **Everyone**, **Administrators**, or **Selected people**. This needs sign-in on and narrows access on top of the role policy. With sign-in off, private connectors stay locked.
- Choosing **Anyone on the Same Network** lets clients on the network call Pico without a key, so Pico asks for confirmation first. Saved role policies take effect again when sign-in is restored.

[Accounts and Tool Permissions](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/accounts-and-tool-permissions.md)
