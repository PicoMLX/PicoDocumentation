---
title: Hostnames, IP Addresses, and What to Copy
sidebar_position: 2
---

Use this page when you need a stable server address for another person or another app. Pico AI Server exposes helper endpoints for both host name and IP address, and the menu extra copies an IP-based server address by default.

Pico AI Server must be running. Allow access beyond **Only This Mac** (**Settings → Server → Allow Access For**) to connect from another device. When sign-in is required, add `-H "Authorization: Bearer YOUR_API_KEY"` to the commands below and replace `YOUR_API_KEY` with your account's key. See [Connect a Client](../getting-started/connect-a-client.md).

## Choose an address to share

1. Query the current host name:

   ```bash
   curl -fsS http://127.0.0.1:7426/hostname
   ```

2. Query the current IP address:

   ```bash
   curl -fsS http://127.0.0.1:7426/ip
   ```

3. Compare both values, then decide which one to share:
   - Prefer a host name when your clients resolve local names reliably.
   - Prefer the IP-based server address when you need the least surprising copy-and-paste result. The menu extra copy button uses an IP-based address.
4. When you share the address, include the scheme and port, for example `http://192.168.1.20:7426`. Share the port shown in **Settings → Advanced → Network** if it differs from the default.

## Verify it worked

Use the address you chose from another device:

```bash
curl -fsS http://SERVER:7426/v1/models
```

Replace `SERVER` with the host name or IP address you shared, and use that server's port. A successful response returns the model list as JSON.

## Troubleshooting

- **Symptom:** The host name changes or does not resolve.
  **Cause:** Local name resolution depends on Bonjour discovery and the client network.
  **Fix:** Share the IP-based server address instead.
- **Symptom:** The IP address changes after a router restart.
  **Cause:** DHCP assigned a new address.
  **Fix:** Update the shared server address, or make the address stable in your network infrastructure.
- **Symptom:** The copied server address works inside your home, but not elsewhere.
  **Cause:** The address is only valid on that LAN.
  **Fix:** Treat it as a LAN address, not a public internet address.

## Next steps

- [Bonjour Discovery](./bonjour-discovery.md)
- [Connect a Client](../getting-started/connect-a-client.md)
