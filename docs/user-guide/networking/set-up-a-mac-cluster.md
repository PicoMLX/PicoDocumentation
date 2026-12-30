---
title: Set up a Mac Cluster
sidebar_position: 5
---

Use a Mac Cluster to run a model across two Macs. Choose one Mac as the **host**. It handles model selection, sign-in, and inference requests. The other Mac is the **member**. Both run part of the model.

Open Pico Server on both Macs. The setup checklist pairs them over a Thunderbolt cable. If both Macs support Thunderbolt 5 and you want the fastest link, turn on RDMA **first**: it is the opening step of the checklist because it needs a restart, so do it before you connect the cable and pair. See [Get the fastest link (RDMA)](#get-the-fastest-link-rdma). A cluster can also run over TCP, including with a Thunderbolt 4 Mac, without RDMA.

## Open the cluster setup

1. On each Mac, open **Settings → Server** and start the server. Under **Allow access for**, choose an option other than **Only This Mac** so the Macs can reach each other. Then open **Settings → Advanced → Network** and turn on **Discoverable on the network**.
2. Open **Settings → Connected Macs** and, next to **Mac Cluster**, click **Set Up…**.
3. Turn on **Enable Clustering**. If setup doesn't open, click **Set up pair…**. For a saved pair, click **Review pair…** when available.

During first-run setup, you can also turn on **Enable Clustering** on the **Mac cluster** step.

The checklist then walks both Macs through the same steps in order:

1. **Set Up RDMA** — Thunderbolt 5 only. This step comes first because it needs a restart. Skip it if either Mac lacks Thunderbolt 5; the cluster then runs over TCP. Setup reopens at the checklist after the restart, so you continue where you left off.
2. **Connect the cable** between the two Macs' Thunderbolt ports.
3. **Open Pico Server on the other Mac.**
4. **Pair** the Macs.
5. **Check the connection.**

Each Mac keeps its own full copy of the model, so both need enough free space. The pair's specs page sizes memory from the smaller Mac and reports the free space of whichever Mac has less.

## Pair the two Macs

1. Check the connection shown in setup. For a direct cable, look for Thunderbolt and the link speed. If more than one Mac appears, select the other Mac from **Choose a Mac**.
2. On **Choose the host**, leave **Host on this Mac** on to host here, or turn it off to host on the other Mac. Click **Request pairing**.
3. On the other Mac, confirm the request with **Accept and host** or **Join**. For network pairing, enter the six-digit code on the requesting Mac when prompted.
4. When the pair shows **Connected**, click **Done**. During first-run setup, use **Choose a model** on the host if offered.
5. On the host, click **Choose Model…** or open **Settings → Models**. Select a cluster-compatible **Default model**. If it's already the default, click **Use on Both Macs** when available. Keep both apps open while Pico prepares the model.

## Verify it worked

1. Confirm that the host shows **Cluster ready** and the member shows **Model loaded on this Mac**. The model row in settings identifies the model running on both Macs.
2. Open Web Chat on the host, select that model, and send `Reply with the word ready.` Check that you receive a complete reply.
3. If you connect through the member, [verify forwarding and inference](./mac-cluster.md#verify-it-worked) using the host's credentials.

## Keep the cluster across restarts

The Macs remember their pairing. When you reopen Pico Server, leave it running on both Macs and keep the connection available. You may see **Waiting** and **Reconnecting** while the pair restores. Check the selected model again once they reconnect.

## Get the fastest link (RDMA)

Remote direct memory access (RDMA) lets the Macs transfer data directly over Thunderbolt 5. A cluster can also run over TCP, including with a Thunderbolt 4 Mac. When you use RDMA, do it first: it is the opening step of the setup checklist, before you connect the cable and pair, because it needs a restart.

1. Check for Thunderbolt 5 on both Macs, a Thunderbolt 5 cable, and macOS 26.2 or later on each Mac.
2. Open **Set Up RDMA** in the checklist. Follow the steps shown for each Mac and restart when prompted.
3. Check that the connected Thunderbolt port on each Mac has its own active network service and IPv4 address. Follow Pico's highlighted port diagram when available. A Thunderbolt Bridge address alone can support TCP.
4. Start the model and check the connection for RDMA. If Pico still shows Thunderbolt without RDMA, [compare the two Macs](./troubleshoot-a-mac-cluster.md#check-rdma).

## End the cluster

Choose **Unpair…** in **Settings → Connected Macs → Mac Cluster** or in Pico's menu bar item. Confirm **Unpair Macs**. This turns clustering off on both Macs and restores independent operation. If the other Mac is offline, it unpairs when the Macs can reach each other again.

## Troubleshooting

- If setup shows **Update Pico Server on both Macs**, the Macs use different versions of the cluster protocol. Update both to the same Pico Server release and try pairing again.
- If the other Mac doesn't appear, [check discovery and pairing](./troubleshoot-a-mac-cluster.md#find-the-other-mac).
- If setup shows **Connected** but the model won't run, [check the connection](./troubleshoot-a-mac-cluster.md#check-the-connection) before pairing again.
- If the member says to try again on the host, [check model preparation](./troubleshoot-a-mac-cluster.md#start-the-model) there.

## Next steps

- [Mac Cluster](./mac-cluster.md) explains which account and API key apply to forwarded requests.
- [Troubleshoot a Mac Cluster](./troubleshoot-a-mac-cluster.md) covers failure messages, diagnostic events, and recovery.
