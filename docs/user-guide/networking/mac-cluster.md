---
title: Mac Cluster
sidebar_position: 4
---

A Mac Cluster lets two Macs run a model together. You can send model and inference requests to either Mac. The **host** answers them. The **member** forwards them to the host and runs its share of the selected model.

If the host requires sign-in, use an API key issued by the **host**, even when you connect to the member.

## Turn on clustering

An administrator can [set up a Mac Cluster](./set-up-a-mac-cluster.md) in **Settings → Connected Macs → Mac Cluster**. Turn on **Enable Clustering** on both Macs, pair them, then choose the model on the host.

## How a cluster answers requests

- The member forwards `Authorization` and `X-API-Key` to the host. The host applies its own sign-in settings and accounts. The member handles browser origin and connection headers locally.
- Streamed responses stay streamed. A client can receive tokens through the member as the host generates them.
- The member keeps advertising itself over Bonjour. Dashboard and cluster model file requests stay on the Mac that receives them.
- You can run the cluster over HTTPS. Turn on **Use HTTPS** on each Mac and keep the same scheme on both, or forwarding stops. The member refuses requests while the host or the secure route is unavailable. See [Use HTTPS](./use-https.md).
- For image prompts, select a vision-capable model on the host. The host encodes each image once and both Macs run the model. Clients can check for image support in `GET /props` or `POST /api/show`. A cluster also accepts video when the selected model can read video; a model that reads only images or only text refuses a video by name. Audio attachments are not supported in cluster mode.

## Verify it worked

Replace `MEMBER_ADDRESS` with the member's hostname or IP address. Use its configured port if it differs from `7426`. Replace `HOST_API_KEY` with a key from the host, or omit the authorization header if the host doesn't require sign-in.

1. Check forwarding by listing the models through the member. Expect HTTP `200` and the host's model list.

   ```bash
   curl -i --fail-with-body "http://MEMBER_ADDRESS:7426/v1/models" \
     -H "Authorization: Bearer HOST_API_KEY"
   ```

2. On the host, confirm **Cluster ready**. Replace `MODEL_ID` with the exact ID of the model running on both Macs. Send a short text request through the member.

   ```bash
   curl -i --fail-with-body "http://MEMBER_ADDRESS:7426/v1/chat/completions" \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer HOST_API_KEY" \
     -d '{
       "model": "MODEL_ID",
       "messages": [{"role": "user", "content": "Reply with the word ready."}],
       "stream": false
     }'
   ```

3. Check for a complete assistant reply. The model list alone only checks forwarding. If the request fails, keep the `X-Pico-Request-Id` response header if present. Repeat the same test with the host's address and port to isolate a forwarding problem.

## Troubleshooting

Read the response body to see which server reported the error. The host can also return errors through the member.

| What you see | What to do |
| --- | --- |
| A key that worked before pairing is rejected | Check the host's sign-in settings and use a key from an account on the host. |
| `503` naming a host that the member couldn't find | Check that the host is running and that [Bonjour discovery](./bonjour-discovery.md) works between the Macs. |
| `502` naming a forwarding failure | The member found the host. Check that the member can reach the host's server address and port. |
| Models are listed but chat fails | [Check the selected model and request events](./troubleshoot-a-mac-cluster.md#finish-a-request) on the host. |

## Next steps

- [Troubleshoot a Mac Cluster](./troubleshoot-a-mac-cluster.md)
- [End the cluster](./set-up-a-mac-cluster.md#end-the-cluster) to serve each Mac's own models again.
- [Use HTTPS](./use-https.md)
- [Connect a Client](../getting-started/connect-a-client.md)
