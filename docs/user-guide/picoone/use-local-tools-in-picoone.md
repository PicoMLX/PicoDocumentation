---
title: Use local tools in PicoOne
sidebar_position: 4
---

Choose a local model that supports tool calls. Open **PicoOne → Settings… → Tools**. Changes apply to the next message in all local chats. You can leave PicoOne running. A network tool can send information outside your Mac. Use a separate chat for sensitive material and review the arguments before allowing each call.

## Try the calculator

1. Check that **Use tools on This Mac** and **Calculator** are on. Remove attached files, deselect document libraries and dismiss **Using previous passages** if it appears. Document search disables tools for that question.
2. Return to your chat and send `Use the calculator tool to multiply 347 by 23.`
3. Check the proposed calculation and click **Allow Once**. Choose **Decline** if the request differs from what you intended.

## Verify it worked

Watch **calculate** move from **Awaiting approval** to **Running**. Open **Reply Info** below the answer and check that **calculate** shows **Completed**. Check the result `7981`. A model can answer on its own. A correct answer alone does not show that it used the calculator.

If the call failed or stopped, check the tool’s settings and connection. Check for any changes the tool already made before retrying. **Regenerate** starts a new answer and can request the same action again. **Declined** means you chose to skip the call.

## Choose other tools

- **Web Search** lets a model propose searches. Check the query before allowing it.
- **MCP** connects to external tools using the Model Context Protocol. Configure a trusted server and enable it for local tools.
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
