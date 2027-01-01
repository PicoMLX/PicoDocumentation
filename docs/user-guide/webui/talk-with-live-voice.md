---
title: Talk with Live Voice
sidebar_position: 9
description: Hold a spoken, full-duplex voice conversation with a local model in Web Chat, and connect your own client over the GPT-Live audio WebSocket protocol.
---

Live Voice lets you speak with a local model and hear it reply, running entirely on the server Mac. The call uses its own context: it does not save audio or captions to chat history, read the text conversation, or run tools.

## Before you start

1. In Pico AI Server, install **MiniCPM-o 5.5** and select the local MLX engine for it. Start with the 4-bit build.
2. Open **Settings → Server → Live Voice**. If prompted, download the two speech files (up to 757 MB). Pico verifies them against the same hashes as PicoOne. A browser request never downloads weights.

To speak from another device rather than the server Mac, first [turn on HTTPS](../networking/use-https.md). Browsers allow microphone capture only in a secure context, so a microphone works on `localhost` over plain HTTP but needs a trusted HTTPS address over the LAN.

## Start a call

1. Open Web Chat at `http://localhost:7426` on the server Mac, or at the trusted HTTPS address from another device. Use your configured port if you changed it.
2. Select the MiniCPM-o 5.5 model in the composer.
3. Press the waveform button beside **Send** and allow microphone access.
4. Speak. To cut a reply short, talk over it or choose **Interrupt**. **Mute** keeps the conversation clock running while it stops sending your audio. **End call** releases the microphone and the session.

The server receives microphone audio continuously during the call, including while it plays a reply. If your speaker audio triggers unwanted interruptions, test with headphones so the browser's echo cancellation has less to remove.

Live sessions run on a single Mac. Connect directly to the Mac running the model; [Mac Cluster](../networking/mac-cluster.md) forwarding does not carry voice.

## Verify it worked

Start a call, say a short phrase, and confirm you hear a spoken reply and see a live caption. Choose **End call** and confirm the microphone indicator in the browser turns off. Reopen the text conversation and confirm the spoken exchange was not added to chat history.

## Understand the timing

Expect a short, variable delay before you hear a reply:

- The browser sends 20 ms audio packets, and the model processes each second of audio in order, including silence. Its first decision needs about one second of audio.
- A sustained speech onset can stop playback in the browser after roughly 160 ms of detected speech. The server then drops late output and applies the interruption at its next step.
- Inference, speech synthesis, the model's turn decisions, network, and playback all affect exactly when the reply arrives.

## Client protocol

Pico implements an audio subset of the [GPT-Live WebSocket protocol](https://developers.openai.com/api/docs/guides/voice-websockets?api=live). It uses no OpenAI service and no OpenAI API key.

- Connect to `wss://HOST:PORT/v1/live/sessions`. Plain `ws` is available only over direct loopback using a loopback host. A native client sends `Authorization: Bearer PICO_KEY` when accounts are enabled.
- A browser client first makes a same-origin authenticated `POST /v1/live/tickets`. The response body is a single-use ticket valid for 20 seconds. Offer the WebSocket subprotocols `pico-live` and `ticket.<value>`; the server selects `pico-live`. Any request with an `Origin` header must use this ticket flow, and no credentials go in query strings.
- Check for `modalities.live_voice` on `GET /props?model=...` and use the same model identifier as text chat. The capability indicates a supported engine and architecture; the speech files must also be available when the call begins.

Send one JSON event per WebSocket text message. Send the start event first, then wait for `session.started` before sending audio.

```json
{"type":"session.start","session":{"model":"ahoybrotherbear/MiniCPM-o-5_5-MLX-4bit","audio":{"format":{"type":"audio/pcm","rate":24000}}}}
```

| Event | Handling |
| --- | --- |
| `session.input_audio.append` | Client sends base64 mono signed PCM16 little-endian at 24 kHz in `audio`. Send up to one second per message, at playback speed. |
| `session.input_audio.mute` / `session.input_audio.unmute` | Keep sending silence while muted. The server acknowledges with `session.input_audio.muted` or `session.input_audio.unmuted`. |
| `session.output_audio.delta` | Queue `delta` for playback in the same format. |
| `session.output_transcript.delta` | Append `delta` to the assistant caption. Reset on `pico_turn_started`. |
| `pico.interrupt` | Pico extension. Stop local playback immediately, increment the local generation number (starting at zero), and ignore output with an older `pico_epoch`. Keep capturing. |
| `session.close` | Stop the microphone, wait for `session.closed`, then disconnect. |
| `error` | Show `error.message`, release audio resources, and end the call. |

This profile uses the model's default speech decoder. Voice selection, input transcription, session updates, WebRTC, and camera streaming are outside it.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Use HTTPS](../networking/use-https.md)
- [Download and Manage Models](../getting-started/download-and-manage-models.md)
