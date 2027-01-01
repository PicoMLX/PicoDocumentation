---
title: Use HTTPS
sidebar_position: 7
description: Turn on HTTPS for Pico AI Server, export and trust its root certificate, or import your own, so clients connect over an encrypted, verified connection.
---

Pico AI Server uses HTTP by default. On a trusted network that is convenient, but anyone who can observe or modify the connection could read chats, files, and personal API keys. HTTPS encrypts the traffic and lets a client confirm it reached the right server.

HTTPS does not decide *who* can use Pico. To require individual accounts, set **Allow Access For** to **Only People You Invite**. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

Choose an approach before you start:

- **Automatic certificates** suit a local network without your own domain. Pico runs its own local authority and issues the server certificate. Each client trusts Pico's public root once.
- **An imported certificate** suits a hostname your users can already reach. Devices that already trust its issuer connect at that hostname without installing Pico's root.

## Turn on automatic certificates

1. On the Mac running Pico, open **Settings → Server** and turn on **Use HTTPS**. This restarts a running listener on the same port. HTTP stays the default until you turn this on.
2. Under **Server certificate**, choose **Set Up & Manage**, then **Export Root Certificate**. Pico creates the certificates on this Mac and exports only the public root. The private keys stay in Keychain.
3. Share the `.cer` file over a direct channel, such as AirDrop or removable media. Before trusting it, compare **Root SHA-256** in Pico with the file's SHA-256 fingerprint over a separate trusted channel. Never install an unexpected root that arrives with a sign-in link.
4. [Trust the root](#trust-picos-root-on-each-platform) on every device that will use Pico, including the server Mac for local apps.
5. Copy the **HTTPS** address from Server settings, or send an updated invitation. Reopen Web Chat and sign in again. Browsers keep HTTP and HTTPS settings separate, and an old HTTP link will not redirect, so update saved bookmarks, API base URLs, and MCP configurations.

For a [Mac Cluster](./mac-cluster.md), turn on **Use HTTPS** on both Macs so forwarding keeps working; the two Macs must use the same public scheme. Each Mac manages its own web certificate. Document Server pairing works independently of the web scheme.

### Trust Pico's root on each platform

A root certificate is powerful: someone with its signing key could impersonate other sites to a device that trusts it. Trust it only if you trust the administrator and the Mac. If only one app needs access, prefer pointing that app at the CA file instead of changing system trust.

| Device | Steps |
|---|---|
| macOS | Open the certificate in Keychain Access and add it to the **login** keychain. Double-click the new Pico Server CA, expand **Trust**, set **Secure Sockets Layer (SSL)** to **Always Trust**, then close the window and confirm. |
| iPhone and iPad | Open the file, then install the downloaded profile under **Settings → General → VPN & Device Management**. Open **General → About → Certificate Trust Settings** and enable full trust for the root. |
| Windows | Open the file and choose **Install Certificate → Current User → Place all certificates in the following store → Browse → Trusted Root Certification Authorities**. Finish and confirm. |
| Android | In Settings, search for **Install a certificate**, choose **CA certificate**, unlock the device, and select the file. Menu names vary, and many apps ignore user-installed roots. |

Some browsers, SDKs, and command-line clients keep their own certificate store. Close and reopen the client after installing trust. If a managed device blocks installation, ask its administrator.

## Import a server certificate

Use a password-protected PKCS#12 file (`.p12` or `.pfx`, up to 2 MiB) that holds one TLS server certificate, its matching private key, and any intermediate certificates. Choose a P-256 key or an RSA key of at least 2048 bits. For a private CA this Mac does not already trust, include its public root in the file. Never import the CA's private key, and never send the PKCS#12 file to users.

1. Configure local DNS so the hostname on the certificate points to the server Mac. For example, `pico.example.com` might resolve to `192.168.1.20`. For a wildcard certificate, decide the exact hostname clients will use.
2. In **Settings → Server**, turn on **Use HTTPS**. Under **Server certificate**, choose **Set Up & Manage → Import Certificate**. Importing keeps your existing network access settings.
3. Enter the hostname without a scheme or port, choose the file, enter its password, then choose **Review Certificate**. Check the issuer, expiration, and SHA-256 fingerprint. **Trusted on this Mac** describes this Mac's trust only; other devices may still need your organization's CA.
4. Choose **Use Certificate**. Pico saves the identity in Keychain and restarts a running listener. Pico does not save the file password or install a trusted root, so protect the original file and keep a secure backup.

A public issuer cannot certify internal names or private IPs, but a publicly trusted hostname can point to a private IP on your LAN. Pico imports and serves the certificate offline; arrange issuance and renewal with your CA.

Connections on the server Mac that use `localhost` or `127.0.0.1`, including the local setup handoff and the MCP bridge, keep using a separate Pico certificate. Export Pico's public root under **Set Up & Manage** and trust it on that Mac for those connections.

## Point apps and APIs at the HTTPS address

Use the hostname and port shown in Server settings. If the server address is `https://studio.local:7426`, then:

- Web Chat opens at `https://studio.local:7426`.
- The OpenAI-compatible base URL is `https://studio.local:7426/v1`.
- The MCP endpoint is `https://studio.local:7426/mcp`.

With an imported certificate, substitute its configured hostname. Use `localhost` only on the server Mac. An IP address or Bonjour alias may fail certificate checks for an imported hostname.

- **PicoOne** uses system trust. Check the destination shown by Nearby Servers, or enter the full HTTPS address. Existing HTTP accounts stay tied to their old address, so reconnect using the new URL and your key.
- **Pico CLI** accepts `pico --host https://127.0.0.1:7426 list` or the `PICO_HOST` variable. Set `PICO_API_KEY` for an account. See [Use the Pico CLI](../getting-started/use-the-pico-cli.md).
- **curl and SDKs** can usually load a CA bundle without changing system trust. For an automatic certificate, convert Pico's public DER file to PEM on a trusted computer and check its fingerprint first.

```sh
python3 -c 'import hashlib, pathlib, ssl; data = pathlib.Path("Pico-Root.cer").read_bytes(); print(hashlib.sha256(data).hexdigest(":").upper()); pathlib.Path("Pico-Root.pem").write_text(ssl.DER_cert_to_PEM_cert(data))'
curl --cacert Pico-Root.pem https://studio.local:7426/v1/models
```

An `HTTP 401` response means TLS succeeded and the account still needs a key. Configure the client's normal bearer-token setting. Never put personal keys in shared screenshots or diagnostics.

## Verify it worked

From another device on the network that trusts the root, open the HTTPS address in a browser and confirm Web Chat loads without a certificate warning before you share the URL.

To check from the command line with an automatic certificate, export and convert the root as shown above, then:

```sh
curl --cacert Pico-Root.pem --head https://studio.local:7426/v1/models
```

A `401` or `200` status shows that TLS was negotiated and verified. A certificate error means trust is not yet installed for that client.

## Renew, replace, or stop

For automatic certificates, Pico checks the identity at startup and every minute while serving HTTPS. The 90-day server certificate renews automatically during its last 30 days, and open connections finish while new handshakes use the new leaf. When the Mac's Bonjour name or LAN address changes, allow up to a minute and use the new address; the same trusted root still works.

- **Renew Server Certificate** issues a new server key and certificate under the existing root.
- **Replace Local Authority** changes trust and restarts a running server. Use it for an expiring ten-year root, a lost Keychain item, or suspected compromise. Remove the old root from every device and repeat setup. A replacement cannot revoke a root that is already installed on a device.
- For an imported certificate, choose **Replace Certificate** and review the new file before the old one expires. Pico keeps the previous selection if validation fails. To remove an imported identity, choose **Use Automatic Certificate** and confirm.
- To stop using HTTPS, confirm the change in Settings. If an imported certificate expires or becomes unavailable, Pico will not fall back to another certificate or to HTTP for that hostname.

## Troubleshooting

- **A browser warns about the certificate.** Stop before entering credentials. Verify the address against Settings, the root fingerprint against the server owner, and the clock on both devices. The server certificate fingerprint differs from the root fingerprint and changes on renewal. Never disable certificate checks or bypass the warning. If you suspect a key traveled over an untrusted HTTP connection, replace that personal API key.
- **The imported hostname fails certificate checks from another device.** Confirm local DNS resolves the exact hostname on the certificate to the server Mac, and that the device trusts the issuer. An IP address or Bonjour alias will not match the hostname.
- **Renewal fails and the server stops accepting new connections.** If Keychain is temporarily unavailable, unlock the Mac and retry. Pico cannot serve new handshakes with an expired certificate and will not switch to HTTP; it reports the error in Server settings.

## Next steps

- [LAN Sharing Basics](./lan-sharing-basics.md)
- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Connect a Client](../getting-started/connect-a-client.md)
