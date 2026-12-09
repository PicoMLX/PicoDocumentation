---
name: pico-server-request-history
description: "Explain Pico AI Server request recording and account or IP retention. Fetch and acknowledge the privacy notice in a client or diagnose failed requests."
keywords:
  - request history
  - recording notice
  - privacy policy
  - seven days
  - account IP address
  - X-Pico-Request-Id
  - pico_diagnostics
---

# Configure recording and diagnose requests

- Open **Settings → General → Request History → Manage…** to change recording or retention. In that panel, **With accounts and IP addresses** records metadata plus the caller's account when signed in and the source IP. This is the default. Identifiers expire after seven days.
- **Without accounts** keeps timing, outcome, token counts, client, and model while omitting account and IP. **Off** stops new request history. Warnings and errors still go into logs. Prompts and replies can be stored separately as saved conversations.
- **Keep request details** offers 7, 30, or 90 days. The default is 30. Reducing retention removes older request details. Hourly totals are retained for one year.
- A client reads `GET /v1/pico/recording_notice` using its usual API key when sign-in is required. Show the returned `text` and link to `privacy_policy_url` when present. If `acknowledged` is `true`, the account already dismissed this version. If it is `false`, show the notice and POST `{"version":N}` to the same path when the user dismisses it, using the returned `version` as `N`. A successful acknowledgment returns 204.
- If `acknowledged` is `null`, store the dismissed version locally for that server. Show the notice again if the server returns a newer version after the administrator expands recording.
- If System Info and tool use are available, use `pico_diagnostics` for effective settings and scoped events. An `X-Pico-Request-Id` from the client's response lets the tool find the request. Use the caller's account scope. Admin scope can also include unattributed events.

[Configure Settings](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/configure-settings.md) · [Recording Notice API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/endpoint-summary.md#recording-notice)
