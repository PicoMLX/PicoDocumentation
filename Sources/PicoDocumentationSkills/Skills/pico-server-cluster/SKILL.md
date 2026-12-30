---
name: pico-server-cluster
description: "Set up or troubleshoot a Pico AI Server Mac Cluster. Use for pairing, a connected pair that won't load a model, Thunderbolt without RDMA, copy or connection timeouts, member forwarding, and distributed inference failures."
keywords:
  - two Macs
  - Thunderbolt Bridge
  - RDMA
  - pairing code
  - Try again on the host
  - pico_diagnostics
  - attempt_id
  - 502 or 503
---

# Troubleshoot a Mac Cluster

Identify the host, the member, and the last step that worked. Start at that step. Give one action on the affected Mac and explain what result to look for. Keep an existing pair intact unless the user wants to end it.

## Find the evidence

- For one failed request, use `pico_diagnostics` on the host with `section: cluster` and the original `request_id` from `X-Pico-Request-Id` if available. Keep the caller's own scope. Personal results omit startup IDs and network snapshots. Use `pico-server-request-history` for request logs and recording limits.
- For startup, a signed-in admin can query `{"section":"cluster","scope":"all"}` on the affected Mac even after returning to standalone operation. Check `availability` and the timestamp of `last_failure`. If it matches, repeat with its `attempt_id`, `scope: all`, and `limit: 50`. Read oldest first. Check the unfiltered results for a newer `ready`. Several rows can describe one attempt.
- With the default severity and no request filter, use the selected attempt's `assessment` when available. Explain its `finding`, `reporter`, and `action` using `evidence`. Mention partial history when `limited` is true. Keep incomplete outcomes, unknown causes, and failures after readiness distinct.
- Use `section: guide` for field meanings. Web Chat on the member normally forwards to the host. For an independent view, open **Shift-Command-L → Cluster Attempts…** on each Mac and use **Find** with the host-issued ID. A local-only ID stays on that Mac. Never join timelines by elapsed time or timestamp alone.
- If the view is unavailable, search the local log for `Mac Cluster`. Request only relevant redacted lines. An administrator can also expand a startup group under **Review server issues** and choose **View attempt** for the latest recorded sequence in that group.

## Act on the first failed step

- **Discovery or pairing.** On both Macs, open **Settings → Connected Macs**, click **Set Up…** next to **Mac Cluster**, and turn on **Enable Clustering**. Check that both servers are running, that **Settings → Server → Allow Access For** is not **Only This Mac**, and that **Discoverable on the network** is on in **Settings → Advanced → Network**. Choose the host, request pairing, and accept on the other Mac only when prompted. For network pairing, follow the six-digit verification prompt. If setup shows **Update Pico Server on both Macs**, the Macs use different cluster protocols. Update both to the same Pico Server release and retry pairing.
- **Image prompts.** Check that the host has selected a vision-capable model. The host encodes the images for both Macs. A cluster also accepts video when the selected model can read video; a model that reads only images or only text refuses a video by name. Audio attachments are not supported in cluster mode.
- **Connected but waiting.** Check **Connection Details** on the named Mac. Use the highlighted socket on its picture. A service label such as Thunderbolt 4 doesn't establish the link generation. For `noIPv4` check the active service, for `linkChanged` wait for the link to settle, and for `noPort` let the previous session release its TCP port.
- **Connection check.** `beforeCopy` and `beforeStart` go from member to host. `reverse` goes from host to member. For `bind` check the starting Mac's address. For `timeout` check both apps and whether the receiving Mac permits Pico connections. An unbound route comparison cannot establish where the failed check went. Avoid guessing at DHCP, firewall, VPN, or cable faults.
- **Thunderbolt without RDMA.** TCP can work. For RDMA, follow **Set Up RDMA** on both Macs. Each needs Thunderbolt 5, macOS 26.2 or later, RDMA enabled, and an active service with IPv4 directly on the connected port. IPv4 only on the bridge can explain fallback. A TCP timeout needs separate investigation.
- **Cable check.** Before pairing, or to collect a support report, open **Settings → Connected Macs → Mac Cluster → Thunderbolt Diagnostics** on each Mac. It needs no pairing, model, or Network change. Enter the same comparison code on both, click **Refresh** and **Copy Diagnostic Report** on each, then **Compare with Clipboard** to confirm both ends report each other's hardware tags. The report is local JSON with ports, link speeds, bridge and RDMA state, and temporary tags; names, IP addresses, raw IDs, and the code are excluded and nothing is uploaded. A match never selects a link or changes how many cables inference uses.
- **Copy or load.** For `copyRoute` or `modelMismatch`, check the link or install matching model files on both Macs. For `transferTimeout` or `transfer`, check progress, connectivity, free space, and the receiving Mac's message. For `start` check the preceding connection or load event. Wait for cleanup, then retry on the host.
- **Client or generation.** A member error naming a missing host (`503`) points to discovery. A forwarding error (`502`) follows discovery. Use the host's credentials and compare a request sent directly to the host. `member_ready` means the member accepted a turn. For `link_failed` check the connection. For `turn_declined` or `text_only` try a short text-only prompt if ready.

## Verify recovery

On the host, select a compatible **Default model** in **Settings → Models**. If already selected, click **Use on Both Macs** when offered. Confirm **Cluster ready**, then complete a short prompt with that model. A model list tests forwarding alone. Repeat the original client request if needed.

[Set up a Mac Cluster](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/set-up-a-mac-cluster.md) · [Troubleshoot a Mac Cluster](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/troubleshoot-a-mac-cluster.md) · [Check member forwarding](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/mac-cluster.md)
