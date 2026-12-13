---
title: Mac Cluster
sidebar_position: 4
---

A Mac Cluster links two Macs so they run larger models faster than one Mac could alone. One Mac is the **host** (the main Mac) and the other is a **member** (a worker). The host answers inference requests sent to the member, so a client can connect to either Mac and reach the same models.

This page explains what connecting to a cluster member means for a client — which server actually answers, which API key applies, and what the error responses are. Pico AI Server guides the two-Mac setup itself; for the on-screen steps, see [Set up a Mac Cluster](./set-up-a-mac-cluster.md). This page does not repeat them.

Two things to know before you start: clustering needs a Thunderbolt cable between the two Macs, and a member's own user accounts and API keys stop working until it leaves the cluster — the host checks sign-in on forwarded requests against its own accounts.

## Turn on clustering

Clustering is off until an admin turns it on. You can start it in the native app's `Settings` → `Server` → `Mac Cluster` → `Configure…` with the `Enable Clustering` switch, or with the same switch on the setup wizard's `Mac cluster` page. Pico AI Server then walks you through connecting the two Macs over Thunderbolt and confirming the pairing. For best results, use two Macs with the same chip and memory.

When both Macs have Thunderbolt 5 and RDMA turned on (macOS 26.2 or later), clustering uses RDMA, which transfers data directly between the Macs. Otherwise the Macs still cluster over the Thunderbolt cable, but responses may be slower.

## How a cluster answers requests

A member forwards client requests for models and inference to the host.

- The member forwards `Authorization` and `X-API-Key` to the host. It handles the browser's origin and connection headers locally. When the host requires sign-in, use an API key for an account on the **host**.
- Streamed responses stay streamed. Server-sent event tokens arrive through the member as the host generates them.
- A member keeps advertising itself over Bonjour, so clients that discover it still reach the host through it.
- Dashboard and cluster model-file requests are handled by the Mac that receives them.
- A vision-capable model that runs on the cluster can answer **image** prompts: the host processes the image, and both Macs run inference. **Audio** and **video** prompts are not supported in cluster mode. Clustered image prompts need both Macs on a Pico Server build that speaks cluster protocol 4.

If the host cannot be reached, the member returns an error that names the host, in the shape of the request's API — OpenAI by default, or Ollama for `/api/` paths:

- **503** — the host could not be found over Bonjour.
- **502** — the member found the host but forwarding failed. The member allows five seconds to establish the connection and supports long-running responses once connected.

To restore a member's own accounts, API keys, and models, unpair the Macs with `Unpair…` in the `Mac Cluster` settings or the menu bar.

## Verify it worked

From a client, send a request to the **member's** address and confirm the host answers it. For example, list the models the host serves:

```bash
curl --fail-with-body http://MEMBER_ADDRESS:7426/v1/models \
  -H "Authorization: Bearer HOST_API_KEY"
```

Replace `MEMBER_ADDRESS` with the member Mac's host name or IP address. Use the member's configured port if it differs from the default. Replace `HOST_API_KEY` with a key issued on the host. If the host has **Require Sign-In** off, omit the authorization header. The response lists the host's models. A chat request sent to the member is likewise answered by the host:

```bash
curl http://MEMBER_ADDRESS:7426/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer HOST_API_KEY" \
  -d '{
    "model": "MODEL_ID",
    "messages": [{"role": "user", "content": "Hello"}]
  }'
```

## Troubleshooting

- **Symptom:** A request to a member returns `503`.
  **Cause:** The member cannot find the host over Bonjour.
  **Fix:** Confirm the host is running and that both Macs are on a network that allows Bonjour (multicast DNS), then retry.
- **Symptom:** A request to a member returns `502`.
  **Cause:** The member found the host but could not forward the request.
  **Fix:** Confirm the host is running and reachable, then retry.
- **Symptom:** A client's API key or account suddenly stops working against one Mac.
  **Cause:** That Mac joined a cluster, so the host's accounts now apply.
  **Fix:** Use the host's API key, or have the admin unpair the Macs to restore its own accounts and keys.

:::caution
A member's own accounts and API keys do not work while it is in a cluster. The host applies its sign-in settings to forwarded requests.
:::

## Next steps

- [Bonjour Discovery](./bonjour-discovery.md)
- [Connect a Client](../getting-started/connect-a-client.md)
