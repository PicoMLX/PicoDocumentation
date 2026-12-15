---
name: pico-server-accounts
description: "Set up Pico AI Server accounts, invitations, API keys, and Require Sign-In. Use role policies to limit which tool actions admins and non-admins can call."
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

- **Settings → Accounts → Require Sign-In** controls whether API requests need a per-account key. The setup wizard turns this on when the owner creates the first account. Users sign in with their invitation link. Apps use the corresponding API key.
- In **Settings → Tools → Server Tools → Role permissions**, choose **All enabled tools**, **Read-only tools**, or **Custom** for each role. Custom policies require you to select new actions explicitly. Pico rechecks the role policy and global tool settings before execution.
- Each enabled account can view the live Dashboard overview. Signed-in administrators can also see history and activity, export requests, and run benchmarks.
- With **Skills** enabled, the skill loaders remain available to recognized roles. A shared skill can describe a restricted tool. Calling that tool still requires the role's permission.
- External connectors have their own audience in **Settings → Tools → Connectors → Connector access**: **Everyone**, **Administrators only**, or **Selected users**. This needs sign-in on and narrows access on top of the role policy. With sign-in off, private connectors stay locked.
- Disabling sign-in lets clients on the reachable network call Pico without a key. Saved role policies take effect again when sign-in is restored. Pico can show a confirmation when local network access and enabled tools make this change consequential.

[Accounts and Tool Permissions](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/accounts-and-tool-permissions.md)
