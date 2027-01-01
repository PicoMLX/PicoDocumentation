---
title: LAN Sharing Basics
sidebar_position: 1
---

LAN Mode is controlled by the **Allow access for** setting in **Settings → Server**. When you allow access beyond **Only This Mac**, Pico AI Server listens on every interface. When you choose **Only This Mac**, only the local Mac can connect.

The default port is `7426`. A client on another device needs a routed path to the host Mac — same Wi-Fi or wired LAN is the simple case.

By default Pico serves plain HTTP, so anyone who can observe the LAN could read chats, files, and API keys. To encrypt the traffic and let clients verify the server, [turn on HTTPS](./use-https.md).

## Turn on LAN sharing

1. Open **Settings → Server**.
2. Under **Allow Access For**, choose **Only People You Invite** to require sign-in, or **Anyone on the Same Network** to allow access without a key.
3. The change applies immediately and restarts the server if it is running.
4. Copy the server address from the menu bar.

## Verify it worked

From another device on the same network, check that the server is reachable. Replace `SERVER` with the host name or IP address you copied, and use the configured port if it differs from the default.

```bash
curl --fail --head http://SERVER:7426/
```

Expect `HTTP/1.1 200 OK`. This check works when sign-in is required. To list models or send chat requests from another app, follow [Connect a Client](../getting-started/connect-a-client.md). To open the browser chat, load `http://SERVER:7426/` on the other device when Web Chat is enabled.

## Troubleshooting

- **Symptom:** The host Mac works, but another device cannot connect at all.
  **Cause:** LAN Mode is off, or the other device is not on a routed network path to the host.
  **Fix:** Turn LAN Mode on and test again on the same Wi-Fi or wired LAN first.
- **Symptom:** Devices on a guest network cannot see the server.
  **Cause:** Guest networks often block device-to-device traffic.
  **Fix:** Move both devices to the main LAN, or use a manually routed network.
- **Symptom:** Devices on different VLANs cannot connect.
  **Cause:** Inter-VLAN routing or firewall rules may block the port.
  **Fix:** Verify that TCP `7426` is allowed from the client network to the host Mac.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Hostnames, IP Addresses, and What to Copy](./hostnames-ip-addresses-and-what-to-copy.md)
- [Use HTTPS](./use-https.md)
- [Bonjour Discovery](./bonjour-discovery.md)
