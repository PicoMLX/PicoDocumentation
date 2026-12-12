---
name: pico-server-cli
description: "Use the pico command in Terminal to start Pico AI Server, chat interactively, pipe prompts or images, get JSON output, and load or unload models."
keywords:
  - command line
  - Ollama CLI
  - pico serve
  - pico server start
  - pico run
  - pico list
  - pico ps
  - pico stop
  - PICO_HOST
  - PICO_API_KEY
---

# Use the Pico CLI

- After app setup, run `export PATH="/Applications/Pico AI Server.app/Contents/MacOS:$PATH"` in Terminal. Check `command -v pico`. The app includes the CLI and `/usr/bin/pico` opens a text editor. In a source checkout, use `./scripts/pico`.
- `pico serve` or `pico server start` starts the local app's server. `pico server status` checks reachability without a key. The default is `http://127.0.0.1:7426`. Set `PICO_HOST` or pass `--host` to connect elsewhere. `--port` overrides the port to contact. Confirm the destination before sending a key, especially over plain HTTP.
- With **Require Sign-In** on, supply the account's API key through `PICO_API_KEY`. Never ask the user to paste it into chat. Verify access with `pico list` or `pico ls`. Use a returned model ID in place of `MODEL`.
- Use `pico run MODEL "Hello"` for one answer or `pico run MODEL` in Terminal for a conversation. Use `/help` for commands, `/clear` to clear history, and `/bye` to exit. Both modes run without tools.
- Pipe text with `printf '%s\n' 'Say hello' | pico run MODEL --json` for a single response object. Read its `response` field. For a vision model, use `pico run MODEL "Describe this" --image - < photo.jpg`. The shell opens the image for the sandboxed command.
- `pico show MODEL` inspects a model, `pico load MODEL` prepares it, and `pico ps` lists local MLX models in memory. `pico stop MODEL` unloads a local MLX model and keeps its files. If another engine manages the model, a 501 response means Pico can’t unload it. For downloads and removal, `pico library` opens Models settings on the server Mac. `pico launch` opens Web Chat.

[Use the Pico CLI](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/use-the-pico-cli.md)
