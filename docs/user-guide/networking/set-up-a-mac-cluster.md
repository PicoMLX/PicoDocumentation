---
title: Set up a Mac Cluster
sidebar_position: 5
---

A Mac Cluster links two Macs over Thunderbolt so they run a model together: the pair pools its memory to fit a model too large for either Mac alone, and both Macs work on each response, which can improve performance. One Mac is the **host** and the other is a **member**. The member forwards model and inference requests to the host, so a client reaches the same models through either Mac.

This page covers setting up and ending a cluster from Pico AI Server. For what clustering means to a connecting client — which server answers and which API key applies — see [Mac Cluster](./mac-cluster.md).

Before you start:

- Two Macs, each running Pico AI Server. A cluster works best with two Macs that have the same chip and memory.
- A Thunderbolt cable between the two Macs. Thunderbolt 5 on both Macs unlocks the fastest link (RDMA); without it, a cluster still works, but transfers may be slower.
- On each Mac, the server running with `Allow local network connections` and `Discoverable on the local network` on, so the two Macs can find each other. Pico's setup checklist flags any of these that's off and gives you a button to fix it.

## Open the cluster setup

1. On the Mac you want to set the cluster up from, open `Settings` → `Server`.
2. Under `Run with Another Mac`, next to `Mac Cluster`, click `Configure…`.
3. In the sheet, turn on `Enable Clustering`. Pico opens the guided setup; if it doesn't, click `Set up pair…`.

You can also reach this during first-run setup: on the setup wizard's `Mac cluster` step, turn on `Enable Clustering`.

## Pair the two Macs

Pico walks you through the setup as a short checklist, one step at a time.

1. **Open Pico on your other Mac** and turn on `Enable Clustering` there too. When both are ready, the step reads `Pico Server is open on both Macs`.
2. **Connect the two Macs with a Thunderbolt cable.** Once the cable is in, the step reads `Connected` with the link and speed, such as `Thunderbolt 5 · 80 Gb/s`. When both Macs have Thunderbolt 5, use a Thunderbolt 5 cable for the fastest link.
3. **Choose the other Mac.** If more than one Mac is nearby, pick it from the `Choose a Mac` menu.
4. On the `Choose the host` step, decide which Mac runs the models. `Host on this Mac` is on by default — leave it on to host here, or turn it off to make the other Mac the host. Then click `Request pairing`.
5. **Confirm on the other Mac.** That Mac shows a prompt — `"<name>" is asking this Mac to host`, or `"<name>" wants to add this Mac to its cluster` — with an `Accept and host` or `Join` button. Click it to confirm. (If the Macs pair over a network instead of a direct cable, the other Mac shows a six-digit code to type on this Mac.)
6. When pairing finishes, the step reads `Connected`. Click `Done`. (In first-run setup, the host shows `Choose a model` instead, which takes you to the setup wizard's model step.)
7. **Choose the model.** On the host, the cluster shows `No model selected`: click `Choose Model…` to open `Inference` settings, then pick the `Default model`. The cluster runs that model on both Macs. The member shows `Choose a model on "<host>" to run it on both Macs.`

## Verify it worked

On the host, the cluster shows `This Mac is the host`; on the member, `This Mac is a cluster member` — each with the link, for example `Connected over Thunderbolt 5 with RDMA`. Once the model is loaded on both Macs, the model row reads `<model> runs on both Macs`.

Confirm from a client that either Mac answers. A request sent to the **member** is answered by the host — for example, list the models the host serves:

```bash
curl --fail-with-body http://MEMBER_ADDRESS:7426/v1/models \
  -H "Authorization: Bearer HOST_API_KEY"
```

Replace `MEMBER_ADDRESS` with the member Mac's host name or IP address. Use the member's configured port if it differs from the default. Replace `HOST_API_KEY` with an API key issued by the **host**, which checks the request against its own accounts. The response lists the host's models. If the host doesn't require sign-in, you can omit the `Authorization` header. See [Mac Cluster](./mac-cluster.md) for how authentication and errors work when a client talks to a member.

## Keep the cluster across restarts

Once paired, the two Macs stay paired across restarts — you don't set the cluster up again each time. Quit and reopen Pico on either Mac and the pair reconnects on its own over the Thunderbolt cable: you'll see `Waiting for "<name>"…`, then `Reconnecting to "<name>"…`, while it restores. Keep Pico open on both Macs and keep the cable connected.

## Get the fastest link (RDMA)

On two Thunderbolt 5 Macs, a cluster can move model data directly over Thunderbolt 5 (RDMA), which is faster than running over the cable as plain TCP. RDMA needs, on both Macs:

- Thunderbolt 5 ports, connected by a Thunderbolt 5 cable.
- macOS 26.2 or later.
- RDMA turned on, then a restart. On macOS 27 or later, turn it on in `Privacy & Security` → `Developer Tools`. On earlier macOS, start up in macOS Recovery, open `Utilities` → `Terminal`, enter `rdma_ctl enable`, and restart.
- An IP address on the Thunderbolt port — its own active network service, with `Configure IPv4` set to `Using DHCP`.

The setup checklist's `Set Up RDMA` steps walk you through whatever is missing and open the right macOS settings for you. A Mac without Thunderbolt 5 can still cluster; it just runs without RDMA.

## End the cluster

Click `Unpair…` — from `Settings` → `Server` → `Mac Cluster` → `Configure…`, or from Pico's menu bar item — then confirm `Unpair Macs`. Clustering turns off on both Macs; if the other Mac is offline, it unpairs once the two Macs can reach each other again. Unpairing restores each Mac's own models, accounts, and API keys.

## Troubleshooting

- **Symptom:** The other Mac doesn't appear in the checklist.
  **Cause:** Pico isn't open there with clustering on, or a Mac can't be discovered.
  **Fix:** Open Pico on the other Mac and turn on `Enable Clustering`, and make sure both Macs have the server running with `Allow local network connections` and `Discoverable on the local network` on. The checklist names whichever is missing, with a button to fix it.
- **Symptom:** The step reads `Update Pico Server on both Macs`.
  **Cause:** The two Macs run incompatible versions of Pico.
  **Fix:** Update both Macs to the same version, then try again.
- **Symptom:** The step reads `"<name>" is in another cluster`.
  **Cause:** That Mac is already paired.
  **Fix:** Unpair it there first, or pair with a different Mac.
- **Symptom:** The step reads `Try connecting to "<name>" again`.
  **Cause:** Pico couldn't connect to the other Mac.
  **Fix:** Make sure Pico is open on that Mac, then click `Try Again`.
- **Symptom:** The pair runs without RDMA even over a Thunderbolt 5 cable.
  **Cause:** One RDMA requirement isn't met — Thunderbolt 4 on one Mac, macOS older than 26.2, RDMA off, or no IP address on the Thunderbolt port.
  **Fix:** Open the `Set Up RDMA` steps and follow what each one names.

:::caution
While a Mac is a member, the host answers every request, and the host's accounts and API keys apply — the member's own accounts and keys don't work until you unpair. See [Mac Cluster](./mac-cluster.md) for what this means for clients.
:::

## Next steps

- [Mac Cluster](./mac-cluster.md) — what connecting to a cluster member means for a client
- [Bonjour Discovery](./bonjour-discovery.md)
