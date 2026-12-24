---
title: Connect a Client
sidebar_position: 4
---

Use this page when another app needs to talk to Pico AI Server. The job is to copy the right server address, choose the correct compatibility layer, and prove the client can list models before you try chat.

Pico AI Server must be running. For another device on your LAN, Pico must allow access beyond **Only This Mac** (**Settings → Server → Allow Access For**).

## Connect the client

1. Get the server address. On the same Mac, use `127.0.0.1`. For a client on another device, copy the IP-based address from the menu bar while the server is running.
2. Choose the base URL your client expects:
   - OpenAI-compatible client: `http://SERVER:7426/v1`
   - OpenResponses client: `http://SERVER:7426/v1`
   - Ollama-compatible client: `http://SERVER:7426`
   - Browser chat: `http://SERVER:7426/`

   Replace `SERVER` with the host name or IP address. Use the port shown in **Settings → Advanced → Network** if it differs from the default.
3. If sign-in is required, enter your account's API key in the client. In the native app, an administrator can find keys under **Settings → Server → People**. Pico accepts either `Authorization: Bearer YOUR_API_KEY` or `X-API-Key: YOUR_API_KEY` on API requests. [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)

## Verify it worked

List the models before you send a chat request. Replace `SERVER` with the host name or IP address and `YOUR_API_KEY` with the key for your account. If **Require Sign-In** is off, leave out the `-H` argument.

```bash
curl --fail-with-body --include http://SERVER:7426/v1/models \
  -H "Authorization: Bearer YOUR_API_KEY"
```

Expect `200 OK` and a JSON object with a `data` array. An empty array means you connected successfully and have no models available yet. A `401 Unauthorized` means Pico requires a valid API key. Check the key in **Settings → Server → People**, then retry.

## Troubleshooting

- **Symptom:** The client works with `127.0.0.1` but not from another device.
  **Cause:** You are still using a local-only address.
  **Fix:** Use the LAN server address from the host Mac.
- **Symptom:** A `.local` host name works on one device but not another.
  **Cause:** Bonjour discovery or mDNS resolution is not working on that client network.
  **Fix:** Fall back to the IP-based server address.
- **Symptom:** The client reaches the server but chat requests fail with model errors.
  **Cause:** The requested model is not available.
  **Fix:** List models first and use one of the returned IDs.

## Next steps

- [Hostnames, IP Addresses, and What to Copy](../networking/hostnames-ip-addresses-and-what-to-copy.md)
- [Chat API](../../reference/chat/chat-api.md)
