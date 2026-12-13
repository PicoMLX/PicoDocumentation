---
name: pico-server-cluster
description: "Pair two Macs in a Pico AI Server Mac Cluster. Set up Thunderbolt or RDMA, choose the host model, and diagnose member forwarding or pairing failures."
keywords:
  - two Macs
  - Mac Cluster
  - Thunderbolt 5
  - RDMA
  - pairing code
  - host and member
  - 502 forwarding
---

# Set up a Mac Cluster

- Connect the Macs by Thunderbolt and open Pico on both. In **Settings → Server → Mac Cluster → Configure…**, turn on **Enable Clustering** and follow the checklist. Enable local network access and discovery as prompted.
- Choose the host and request pairing, then accept on the other Mac. For network pairing, follow the six-digit verification prompt when shown. On the host, choose a cluster-compatible **Default model** in **Settings → Web Chat**. If it is already the default, click **Use on Both Macs** when it appears.
- For RDMA, use Thunderbolt 5 on both Macs and macOS 26.2 or later with RDMA enabled and the Thunderbolt network service configured. Follow Pico's **Set Up RDMA** steps. A Thunderbolt link can still run without RDMA.
- The member forwards model and inference requests. If the host requires sign-in, use a key belonging to an account on the host. The member's own dashboard remains local.
- A vision-capable clustered model can answer image prompts: the host processes the image and both Macs run inference. Audio and video prompts are not supported in cluster mode, which needs cluster protocol 4 on both Macs.
- Verify pairing status on both Macs and test `GET /v1/models` against the member. A 503 means the member could not find the host. A 502 means forwarding failed after discovery. Use **Unpair…** to restore independent server operation.

[Set up a Mac Cluster](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/set-up-a-mac-cluster.md) · [Mac Cluster](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/networking/mac-cluster.md)
