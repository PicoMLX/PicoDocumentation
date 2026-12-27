---
title: Use local tools in PicoOne
sidebar_position: 4
---

Choose a local model that supports tool calls. Click the wrench below **Message** to open **Tools and Images**. A network tool can send information outside your Mac. Use a separate chat for sensitive material and review the arguments before allowing each call.

## Try the calculator

1. In **Tools**, turn on **Use tools in this chat** and **Calculator**. Leave document libraries unselected. Document search disables tools for that question.
2. Click **Done** and send `Use the calculator tool to multiply 347 by 23.`
3. Check the proposed calculation and click **Allow Once**. Choose **Decline** if the request differs from what you intended.

## Verify it worked

Look for a calculation request followed by the result `7981`. A model can answer on its own. A correct answer alone does not show that it used the calculator.

## Choose other tools

- **Web Search** lets a model propose searches. Check the query before allowing it.
- **MCP** connects to external tools using the Model Context Protocol. Configure a trusted server and enable it for local tools.
- **Skills** lets you review the instructions available to a model. Enable **Skills** in **Tools** to use them.
- **Tasks** lists scheduled messages and local model runs. Choose **Cancel Task** to stop a schedule.
- **Images** uses a local Stable Diffusion 2.1 Base or SDXL Turbo folder. Select the matching model, describe the image and choose **Choose Model Folder and Generate…**. Drag the result to Finder before closing the panel.

## Schedule a local reply

1. In **Tasks**, turn on **Allow scheduling tasks**. Keep **Use tools in this chat** on.
2. Send `In five minutes, run a task once to suggest a short writing exercise about the ocean.` Ask for a fixed message instead if you want a reminder with exact wording.
3. Review the time, repetition and instructions before you choose **Allow Once**. A model run uses memory and power when it starts.
4. Return to **This Mac** to see the answer in the original chat. If you quit PicoOne or switch to a server, pending local tasks resume when you return.

A run uses the most recent model in that chat. Keep the model installed. Write instructions that make sense on their own. The run has no chat history, document libraries or tools. A repeating run can see its own previous answer.

## Troubleshoot missing tool requests

Opening another chat turns off tools. Switch them on again, check the individual tool and confirm that no document library is selected. If the model continues to answer without requesting a tool, choose another model that supports tool calls.
