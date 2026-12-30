---
title: Use local tools in PicoOne
sidebar_position: 4
---

Choose a local model that supports tool calls. Open **PicoOne → Settings… → Tools**. Changes apply to the next message in all local chats. You can leave PicoOne running. A network tool can send information outside your Mac. Turn off tools that should have no access to your data.

## Try the calculator

1. Check that **Use tools on This Mac** and **Calculator** are on. Remove attached files, deselect document libraries and dismiss **Using previous passages** if it appears. Document search disables tools for that question.
2. Return to your chat and send `Use the calculator tool to multiply 347 by 23.`
3. Wait for the answer. The built-in calculator can run without asking.

## Verify it worked

Open **Reply Info** below the answer and check that **calculate** shows **Completed**. Check the result `7981`. A model can answer on its own. A correct answer alone does not show that it used the calculator.

If the call failed or stopped, check the tool’s settings and connection. Check for any changes the tool already made before retrying. **Regenerate** starts a new answer and can request the same action again. **Declined** means you chose to skip the call.

## Check local permissions

1. In **Settings… → Tools**, click **Local Tool Permissions…**. Search for `calculate` or `current_time`. Both start on.
2. Check the label beside each tool. **Automatic** lets a model run it without a prompt. This can include reading files, searching the web or looking up a contact. macOS may still ask for access.
3. For **Ask each time**, check the proposed arguments. Choose **Allow Once** to run that action or **Decline** to skip it. If a connection or tool changes, review the new destination before you allow it.

For a connected chat, [check server permissions](./connect-picoone-to-pico-server.md) instead. The server owner controls access to server tools and other saved chats.

## Choose other tools

- **Web Search** can send a query to a search provider. Turn it off before sending private material.
- **Weather** can report current conditions. Forecasts require a copy of PicoOne signed with WeatherKit access.
- For files, click **Show in Finder** to see the tool folders. Review the path before approving a write or deletion. You can also [attach a file](./search-documents-in-picoone.md) to ask a question without enabling file tools.
- **MCP** connects to external tools using the Model Context Protocol. Configure a trusted HTTP server and turn on **Use enabled MCP servers with local tools**. Review each call, including reads.
- **Skills** lets you review the instructions available to a model. Enable **Skills** in **Tools** to use them.
- **Tasks** lists scheduled messages and local model runs. Choose **Cancel Task** to stop a schedule.
- Click **+** below the message field and choose **Generate Image…** to use a local Stable Diffusion 2.1 Base or SDXL Turbo folder. Select the matching model, describe the image and choose **Choose Model Folder and Generate…**. Drag the result to Finder before closing the panel.

## Schedule a local reply

1. In **Tasks**, turn on **Allow scheduling tasks**. Keep **Use tools on This Mac** on.
2. Send `In five minutes, run a task once to suggest a short writing exercise about the ocean.` Ask for a fixed message instead if you want a reminder with exact wording.
3. Review the time, repetition and instructions before you choose **Allow Once**. A model run uses memory and power when it starts.
4. Return to **This Mac** to see the answer in the original chat. If you quit PicoOne or switch to a server, pending local tasks resume when you return.

A run uses the most recent model in that chat. Keep the model installed. Write instructions that make sense on their own. The run has no chat history, document libraries or tools. A repeating run can see its own previous answer.

## Troubleshoot missing tool requests

Check the main switch and the individual tool. Confirm that you are using **This Mac** and that no document library is selected. Send a new message after changing the settings. If the model continues to answer without requesting a tool, choose another model that supports tool calls.
