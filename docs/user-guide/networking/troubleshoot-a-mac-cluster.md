---
title: Troubleshoot a Mac Cluster
sidebar_position: 6
---

If Pico says **Connected** but a model won't run, keep the Macs paired. **Connected** means the Macs can talk to each other for setup. Loading a model also requires a working connection for model data.

On either Mac, open **Settings → Connected Macs → Mac Cluster**. Choose **Review pair…** if available. Find the first step that didn't finish.

| What you see | Where to start |
| --- | --- |
| The other Mac is missing, or pairing stops | [Find the other Mac](#find-the-other-mac) |
| A connected pair is waiting for an address or can't connect | [Check the connection](#check-the-connection) |
| The Macs run over Thunderbolt without RDMA | [Check RDMA](#check-rdma) |
| You suspect a bad or miswired Thunderbolt cable, or support asks for a cable report | [Check the Thunderbolt cables](#check-the-thunderbolt-cables) |
| The model won't copy, or the copies differ | [Finish the model copy](#finish-the-model-copy) |
| No model is selected, preparation fails, or Pico is disconnecting | [Start the model](#start-the-model) |
| The model is ready but a request fails | [Finish a request](#finish-a-request) |
| The message disappeared, or Pico is running on one Mac again | [Look up an earlier failure](#look-up-an-earlier-failure) |

## Find the other Mac

1. Open Pico Server on both Macs. In **Settings → Server**, start each server and, under **Allow access for**, choose an option other than **Only This Mac**. Turn on **Discoverable on the network** in **Settings → Advanced → Network**. Turn on **Enable Clustering** on both Macs.
2. Check the cable or [Bonjour discovery](./bonjour-discovery.md). If several Macs appear, use **Choose a Mac**. If Pico asks for an update, install the same Pico Server version on both Macs. If a Mac is already in another cluster, choose an available Mac.
3. For a new pair, choose the host and click **Request pairing**. Accept the pending request on the other Mac. Follow the six-digit verification prompt if shown. For a saved pair, leave both apps open while they reconnect.

Once each Mac shows its role and the other Mac's name, continue on the **host**. You only need to accept a request when one appears.

## Check the connection

Open **Connection Details** when offered on the Mac named in the message. Check the highlighted socket on the picture of that Mac and the network service Pico identifies. A service name such as `Thunderbolt 4` can appear on a Thunderbolt 5 link. Use the picture to locate the socket. The numbers can differ between Macs.

| Diagnostic code | What to check |
| --- | --- |
| `noIPv4` | The selected link has no usable IPv4 address yet. Leave the cable connected while macOS assigns an address. If the message persists, open Network settings and check that the service for this link is active on each Mac. |
| `noPort` | Pico couldn't reserve a local TCP port. Let the previous connection close, then retry on the host. Moving the cable won't free a TCP port. |
| `linkChanged` | The link changed during preparation. Wait for both Macs to show a stable connection, then check the current service and retry. |
| `probe` | A TCP connection check failed. Look at the direction and stage below before changing any settings. |

For `beforeCopy` and `beforeStart`, the member checks the host. For `reverse`, the host checks the member. A `bind` failure points to the starting Mac's local address. A `timeout` means the check received no answer in time. Confirm that both apps are open and that the receiving Mac allows incoming connections to Pico Server. If a VPN or network filter is in use, check its local network policy.

For example, `beforeStart` with `timeout` and error `60` after pairing tells you the member couldn't complete the TCP check to the host. It doesn't identify a bad cable, a firewall rule, or a DHCP problem. A self-assigned `169.254.x.x` address can be normal for a direct link.

## Check RDMA

A cluster can run over TCP without remote direct memory access (RDMA). If the model works, you can keep using it.

1. For RDMA, check that both Macs have Thunderbolt 5 and macOS 26.2 or later. Connect them with a Thunderbolt 5 cable.
2. Open **Set Up RDMA** on each Mac. Follow the steps Pico shows for enabling RDMA and configuring the connected port's own network service.
3. Compare **IPv4 on link** and **IPv4 on port** in [Link details](#compare-the-two-macs). If only the bridge has an address, TCP may work while RDMA remains unavailable. An active RDMA port alone doesn't confirm that Pico used RDMA.
4. If Pico highlights another socket with its own service, check that socket on the pictured Mac. After any change, check the link again and start the model on the host. Look for RDMA on the active connection.

## Check the Thunderbolt cables

**Thunderbolt Diagnostics** reads each Mac's Thunderbolt ports so you can confirm the cabling before you pair, or collect a report for a support request. On each Mac, open **Settings → Connected Macs → Mac Cluster → Thunderbolt Diagnostics**. The check works without pairing, without loading a model, and without changing Network settings. Click **Refresh** to take a new snapshot. A speed is the negotiated link rate; an active RDMA port can still be bridged or lack its own IPv4 address, so read the port details rather than the speed alone.

### Compare the cabling on both Macs

1. Enter the same **Comparison code** on both Macs. The code only pairs two snapshots for comparison; it never selects a connection or changes how many cables inference uses. Closing and reopening the panel creates a new code.
2. Connect one cable and wait for the link to settle. On each Mac, click **Refresh**, then **Copy Diagnostic Report**. Save the two reports separately, labeled A and B.
3. To compare a pair, put Mac B's report on Mac A's clipboard and click **Compare with Clipboard** on Mac A. A match requires both ends to report each other's hardware tags. Missing or conflicting tags can leave a working link unmatched, so check the matched port pairs against the physical cable.
4. If you use more than one cable, repeat the capture with each cable connected, then swap the two plugs on one Mac and capture again. Keep inference idle while you change cables.

### What the report contains

The copied report is JSON. It includes the macOS and app build, port and interface numbers, link speeds, bridge and RDMA state, and the temporary hardware tags used for matching. Names, IP addresses, raw hardware IDs, and the comparison code stay out of the report, and Pico never uploads it. Share the labeled reports with support if asked, and leave out the comparison code.

## Finish the model copy

Check progress on both Macs. If bytes are still arriving, keep both apps open. A large copy can take time.

| Diagnostic code | What to do |
| --- | --- |
| `copyRoute` | Pico couldn't verify that the copy would use the selected link. Check the member's active service for that link. You can also install the same model files on both Macs to skip the copy. |
| `modelMismatch` | Pico couldn't verify matching files. Check that both Macs can read the same model variant and revision, including its configuration and weights. Complete any unfinished download. |
| `transferTimeout` | A reply needed to arrange the transfer didn't arrive in time. Check that both apps are still connected, then retry on the host. |
| `transfer` | Check the message on the receiving Mac, available disk space there, and access to the files on the host. Retry once the issue is resolved. |

Installing matching files avoids a transfer. Pico still has to connect the two Macs to start the model.

## Start the model

1. For **No model selected**, choose a compatible **Default model** on the host under **Settings → Models**. If it's already the default, click **Use on Both Macs** when offered.
2. For **Preparing…**, check the host for download, copy, or loading progress. If preparation fails with `start` or no specific code, look for the last connection or loading event on both Macs. Check the model's compatibility and available memory. Try a smaller compatible model to narrow down a loading failure.
3. For **Disconnecting…** or a message about finishing a previous connection, keep both apps open during cleanup. When **Try Again** appears, use it on the host. If Pico asks you to reopen both apps, follow **Show Instructions**.

## Finish a request

If a client fails only through the member, check the response body. A `503` that says Pico couldn't find the host points to discovery. A `502` that names a forwarding failure means the member found the host but couldn't forward the request. [Test the host and member separately](./mac-cluster.md#verify-it-worked) with the host's credentials.

For a request that reached the host, check its [diagnostic events](#look-up-an-earlier-failure). A stream can fail after HTTP `200`. For `/v1/chat/completions`, check for a final `data: [DONE]` and any earlier error. For `/v1/responses`, look for `response.completed`. A terminal `response.failed` or `response.incomplete` means the turn didn't finish successfully.

| Request phase | What to do |
| --- | --- |
| `member_ready` | The member accepted this generation. Check for a later error or a completed response. |
| `member_unavailable` or `not_ready` | Check that the member is connected and wait for **Cluster ready** on the host. |
| `link_failed` | Communication failed during the request. [Check the connection](#check-the-connection) on both Macs before retrying. |
| `turn_declined` | Pico declined this turn before generation. If the cluster is still ready, try a short text prompt. |
| `text_only` | Send text without attachments to this clustered model. |
| `member_only` | This Mac has only its share of the model. Run the operation on the host. |
| `already_connected` | Check the current session. Let any previous session finish disconnecting before starting another. |
| `unsupported_size` | Use one host and one member. This refers to the number of Macs. |

## Look up an earlier failure

### Review an attempt without loading a model

1. On the host, click **View Attempt…** if it appears with the failed startup. To find an earlier attempt, press **Shift-Command-L**, click **Cluster Attempts…**, and choose **Recent Attempts**.
2. Read the finding and the suggested check. **Reported by** identifies the Mac that observed the failure. The elapsed times start when this Mac began its part of the attempt.
3. Click **Copy attempt ID**. On the member, open **Shift-Command-L → Cluster Attempts…**, paste the ID into **Find by attempt ID**, and click **Find**. Compare the first error on each Mac. A member with a local-only ID can use **Recent Attempts** to review its own events.

Each Mac reads its own log, even after disconnection. If **Cluster Attempts…** is unavailable, search the log for `Mac Cluster` around the time of the problem. A missing entry leaves that part of the diagnosis open.

### Review recent issues in Web Chat

When **Review server issues** appears on the welcome screen, a signed-in administrator can expand a startup issue and choose **View attempt**. The timeline shows the latest attempt in that group from the host's log. The member can report a failure to the host before the connection closes. To see what the member recorded afterward, open its local log.

If you can use Web Chat, sign in and use a model that supports tools. Check that **System Information** is on in **Settings → Tools** if diagnostics are missing. A model that fits on one Mac can help you investigate after returning to standalone operation.

- **For your request**, include the value of `X-Pico-Request-Id` from the original response if available. Ask Pico to check `pico_diagnostics` with `section` set to `cluster` and that `request_id`. Signed-in users see current availability and their own recorded events. Forwarded requests run on the host.
- **For startup**, an administrator can inspect events across accounts, including preparation before any request. Try this prompt on the Mac you're investigating.

  `Check Mac Cluster diagnostics across all accounts. Compare the current status with the last startup failure. Trace that attempt, tell me which Mac reported the first problem, and check whether a later attempt succeeded.`

### Trace one startup

1. Start with `{"section":"cluster","scope":"all"}` in `pico_diagnostics`. Check **Current status** and the time of **Last failure**. An old failure can remain visible after a successful retry.
2. If the time matches, repeat the query with `scope` set to `all`, the `attempt_id` from `last_failure`, and `limit` set to `50`. Leave out `request_id`. Read the results from oldest to newest. A failure, a notice, and a reset can all describe one attempt. If the result includes an `assessment`, check its finding and suggested action. **Partial history** means some events may be missing.
3. Check the unfiltered results again for a later `ready` event. A retry can have a different attempt ID. Missing events can reflect recording settings, retention, account access, or an older Pico version.

### Compare the two Macs

In the administrator view, expand the event to see **Reported by** and **Link details** when available. **Local Mac** is the Mac returning diagnostics. When the role is known, **Reported by** shows **Host** or **Member**. A member forwards ordinary chat requests to the host. Match host-issued attempt IDs across Macs. Local IDs and elapsed times apply only on the Mac that recorded them.

- A route mismatch for `copyModel` can stop a copy. For `startRDMA`, Pico can fall back to TCP. Look for the transport and the outcome that followed.
- `probeComparison` compares the ordinary route after a TCP check with a specific source address failed. It can't tell you which interface that check actually used. Another active interface with a link-local address alone doesn't indicate a fault.
- If details are missing, look for the shared ID on the other Mac. Timestamps alone can't confirm a match. Avoid changing service order or IP settings based on a route comparison alone.

## Verify it worked

1. On the host, look for **Cluster ready** with the selected model. Check that the member reports **Model loaded on this Mac**.
2. In Web Chat on the host, select that model and send `Reply with the word ready.`
3. Confirm that you receive a complete reply. If the original problem involved a client, repeat the same request through the member.

If it still fails, include the time and time zone, Pico and macOS versions, each Mac's role, the visible message, and the relevant phase, code, and attempt or request ID in your report. Remove account details, addresses, API keys, pairing codes, and chat content before sharing excerpts.
