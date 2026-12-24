---
title: Use the Pico CLI
sidebar_position: 5
description: Start Pico AI Server, chat with a model in Terminal, send text or an image through a pipe, and get JSON from the pico command.
---

Use the `pico` command to chat in Terminal or send a prompt from a script. [Finish setup](./install-and-run-pico-ai-server.md) in the Mac app first. The examples use zsh and the default address, `http://127.0.0.1:7426`.

## Start Pico from Terminal

1. Put the bundled command first in your shell's search path. Adjust the path if you installed the app elsewhere.

   ```bash
   export PATH="/Applications/Pico AI Server.app/Contents/MacOS:$PATH"
   command -v pico
   ```

   Check that the path ends in `Pico AI Server.app/Contents/MacOS/pico`. macOS also ships a text editor at `/usr/bin/pico`. To keep using the server command in new Terminal windows, add the `export` line to `.zshrc` in your home folder.

2. Start the local server with its saved settings.

   ```bash
   pico serve
   pico server status
   ```

   Look for `PicoServer is listening at http://127.0.0.1:7426/`. If you changed the port in **Settings → Advanced → Network**, add `--port` and that port number to each command.

   `pico serve` is short for `pico server start`. It leaves a running server alone. The status check uses `HEAD /` and works even when sign-in is required.

3. If sign-in is required, ask the administrator for your API key from **Settings → Server → People**. This command reads the key without displaying it or putting it in your shell history.

   ```bash
   read -rs 'PICO_API_KEY?Pico API key: ' && export PICO_API_KEY && echo
   ```

   The CLI sends this key to the selected server. Run `unset PICO_API_KEY` when you're done or before you switch servers.

4. List available models.

   ```bash
   pico list
   ```

   If the list is empty, run `pico library` on the server Mac to open **Settings → Models**. [Download a chat model](./download-and-manage-models.md), then run `pico list` again.

## Verify it worked

1. Run the following command, then paste a chat model ID from `pico list` and press Return. The remaining examples use this shell variable.

   ```bash
   read -r 'MODEL?Model ID: '
   ```

2. Send one prompt.

   ```bash
   pico run "$MODEL" "Name one moon of Mars."
   ```

   Look for a reply in Terminal. After the answer, the shell prompt returns. The first request can take longer while Pico loads the model.

## Keep a conversation going

Run `pico run "$MODEL"` without a prompt in Terminal. Each new message includes earlier turns from this session. For a multiline message, enclose the text in triple quotes.

```text
"""Write a two-line poem.
End each line with the same word."""
```

Use these commands at the chat prompt.

| Command | Effect |
| --- | --- |
| `/help` | Show chat commands |
| `/list` and `/load MODEL` | List available models or switch to the specified model ID |
| `/show info` | Inspect the current model |
| `/set system Answer in Spanish.` | Set a system instruction for this session |
| `/set parameter temperature 0.2` | Change a generation setting for this session |
| `/clear` | Clear the conversation history |
| `/bye` | Return to the shell |

Use `--interactive` or `-i` to read a conversation from a pipe, one turn per line. A single prompt uses the [Generate API](../../reference/chat/generate-api.md). Interactive turns use the [Chat API](../../reference/chat/chat-api.md). Both run without tools.

## Send input from a script

Pipe text into `pico run` to send it as one prompt. By default, the answer streams to standard output and any reasoning goes to standard error. For a single prompt, add `--json` to get one complete JSON object. The `response` field holds the answer, which can still be prose.

```bash
printf '%s\n' 'Translate “Good morning” to French.' | pico run "$MODEL" --json
```

For a vision model, replace `photo.jpg` with an image you can read. The shell opens the file and `--image -` reads its bytes from standard input. Supply the prompt on the command line. This works with the sandboxed command inside the app.

```bash
pico run "$MODEL" "Describe this photo." --image - < photo.jpg
```

Use `pico run --help` to see all options. Put `--` before a prompt that starts with a dash.

| Option | Effect |
| --- | --- |
| `--system "Answer in French."` | Supply a system instruction |
| `--num-ctx 4096` and `--num-predict 128` | Set the context window and the maximum reply length in tokens |
| `--temperature 0.2` and `--seed 42` | Set the sampling temperature (0–2) and a nonnegative random seed |
| `--top-k 40`, `--top-p 0.9`, `--min-p 0.05` | Filter token choices by rank or probability |
| `--think` or `--think=false` | Request reasoning on or off for models that support it |
| `--hidethinking` | Hide reasoning in text output |
| `--no-stream` | Wait for the whole answer before printing it |
| `--verbose` | Write generation statistics to standard error |

The CLI exits with `0` on success, `1` for a runtime failure, and `2` for invalid arguments. When streaming, check the exit status even if you received some text. A connection can fail before the answer finishes.

## Inspect and unload models

These examples use the model ID you saved in `MODEL`. On a paired Mac Cluster, loading or unloading a cluster model can change the selection on both Macs. The saved default stays the same.

| Command | Effect |
| --- | --- |
| `pico list` or `pico ls` | List available models |
| `pico show "$MODEL"` | Show model details. Add `--parameters` for generation parameters |
| `pico load "$MODEL"` | Prepare the model before sending a request |
| `pico ps` | List models held in memory by the local MLX scheduler |
| `pico stop "$MODEL"` or `pico unload "$MODEL"` | Release a local MLX model from memory and keep its files on disk |
| `pico version` or `pico --version` | Show the server version |
| `pico launch` | Open Web Chat in your browser |

Use `--json` with `list`, `ps`, `show`, `load`, `stop`, or `version` to read the server response in a script. For `show`, choose either `--json` or `--parameters`. See [Models API](../../reference/models/models-api.md) for field names and how other engines handle loading.

To stop the server itself, use the Mac app or menu bar. Downloads and removal happen in the app on the server Mac. Use `pico library` there for the tasks you might know as `ollama pull` and `ollama rm`.

## Connect to another server

Use `--host` for one command or set `PICO_HOST` for this shell. The flag takes precedence. Supply a host name or a base URL without a path, credentials, or query string. The `--port` option overrides the port for one command and leaves the server's saved settings unchanged.

Before sending prompts or an API key, check the address. Plain HTTP sends both unencrypted. Use a trusted network. Replace `server.local` with the host Mac's [name or IP address](./connect-a-client.md).

```bash
pico --host http://server.local:7426 server status
```

Start the server on the host Mac. The CLI can check another Mac's status but can't start its app remotely.

## Troubleshoot a command

- **A text editor opens.** Exit the editor and repeat the `PATH` step. Check `command -v pico` before trying again.
- **The server doesn't respond.** Check the port under **Settings → Advanced → Network**. For a local server on port `8080`, run `pico serve --port 8080` and `pico list --port 8080`.
- **Status succeeds but the model list returns 401.** Set `PICO_API_KEY` for this account, then retry `pico list`.
- **A model returns 404.** Copy the full ID from `pico list`, including the repository name. Models that another engine provides directly can run without a local catalog entry for `pico show` or `pico stop`.
- **A model is missing from `pico ps`.** Check `pico list` for availability. Models that another engine opens on demand can be available without appearing in the local MLX list.
- **Unloading returns 409.** Wait for the active request to finish, then retry `pico stop "$MODEL"`.
- **Unloading returns 501.** Another engine manages the model. Pico leaves it registered. Use the engine’s own controls to release it if available.

From a PicoServer source checkout with the Swift 6 toolchain installed, use `./scripts/pico` in place of `pico`. Run `./scripts/pico --help` to check which commands the checkout provides.
