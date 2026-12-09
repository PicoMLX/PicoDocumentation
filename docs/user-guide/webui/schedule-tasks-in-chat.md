---
title: Schedule Tasks in Chat
sidebar_position: 4
description: Ask Pico to post a reminder or run instructions later in a chat, review the chat's scheduled tasks, and cancel them.
---

Pico AI Server can post into a chat later, once or on a repeating schedule. You
set this up by asking the model in chat; Pico turns the request into a
**scheduled task** and pauses for your approval before it is created. When the
task is due, its message appears in the same chat.

There are two kinds of task:

- A **message task** posts a fixed piece of text you wrote — a timer or
  reminder, such as "remind me in 20 minutes to take the pizza out."
- A **run task** follows instructions in a fresh model turn when it is due and
  posts the answer, such as "every weekday at 8, tell me if I need an umbrella."
  A run does not see the chat it posts into, so its instructions must stand on
  their own, and it cannot use tools that need approval.

## Before you start

Scheduled tasks live in saved chats, so they need accounts:

- The admin has turned on **Require Sign-In** in **Settings → Accounts**, and
  you are signed in. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).
- **Scheduled Tasks** is enabled in **Settings → Tools → Server Tools**. It is
  on by default. The role you sign in as must be allowed to call the scheduling
  tools; see [Limit tools by role](../accounts-and-tool-permissions.md#limit-tools-by-role).
- The chat uses a tool-capable model, so it can call the scheduling tools.
- For a **run task**, a **Default model** is set in **Settings → Inference**.
  Runs execute on the server's default model at the time they are due, not the
  chat's selected model. Without one, the run posts "There's no default model to
  run it on."

## Set a reminder

1. Open the [Web Chat](./use-the-webui.md) and sign in.
2. In a chat, ask for the reminder in plain language, for example:

   > Remind me in 1 minute to stretch.

3. The model proposes a `schedule_task` call, and Web Chat shows an **approval
   card**. Making or changing a task always asks for approval, even if you chose
   **Always allow** for the tool.
4. Read the card. It states the kind of task, the schedule in words, when a
   repeating task ends, and the exact text to post. Choose to allow the call.
5. Pico creates the task and the model confirms the exact next run time.

Keep Pico AI Server running. When the reminder is due, Pico posts it at the end of the chat's current branch with a clock badge and the task's title. If a turn is in progress, Pico waits until the chat has been quiet for two minutes. A task that starts more than two minutes after its due time is marked late.

## Schedule a run

Ask for work the model should do later instead of fixed text:

> Every weekday at 8am, check the top Hacker News story and summarize it.

Approve the `schedule_task` call the same way. Because a run starts a fresh turn
that cannot see the chat, write instructions that stand alone. When the run is
due, Pico generates the answer on the server's default model and posts it into
the chat. A repeating run receives its previous successful answer, which lets it report changes. Each run has a 10-minute time limit. If it fails, Pico posts a notice in the chat.

## Review and cancel a chat's tasks

Open the Scheduled panel to see what is scheduled for the current chat:

1. In the chat, open the **"…"** menu and choose **Scheduled tasks**.
2. The panel lists the chat's tasks with the next run time, the repeat, when it
   ends, and — for a run — its last answer.
3. Choose **Cancel** on a task to stop it from posting again.

You can also ask the model to list, change, or cancel tasks in words
("list my scheduled tasks", "cancel the pizza timer"). Changing a task asks for
approval and shows the old and new values; canceling does not.

## Limits

- Each account can have at most **20** scheduled tasks. Cancel one before adding
  another past the limit.
- A message task can repeat as often as every minute; a run task repeats at most
  every 15 minutes. A repeat can be at most a year apart.
- A repeating task stops after **30 days** unless you give it an end date.

## Verify it worked

1. Ask for a reminder one minute out and approve it.
2. Open **"…" → Scheduled tasks** and confirm the task is listed with its next
   run time about a minute away.
3. Leave the chat idle. Once the reminder is due and the chat is quiet, check for the post with its clock badge and title.

A client that reads the API directly can confirm the same task over
[`GET /v1/scheduled_tasks`](../../reference/scheduled-tasks-api.md).

## Troubleshooting

- **Symptom:** The model answers that scheduled tasks are not available, or
  never offers to schedule anything.
  **Cause:** **Scheduled Tasks** is off in **Settings → Tools → Server Tools**,
  your role can't call the scheduling tools, or the chat isn't saved.
  **Fix:** Turn on **Scheduled Tasks**, confirm **Require Sign-In** is on and you
  are signed in, and use the built-in Web Chat so the chat is stored.
- **Symptom:** The model says a task has nowhere to post.
  **Cause:** The request isn't tied to a saved chat.
  **Fix:** Schedule from the built-in Web Chat, where chats are saved under your
  account, not from a stateless API request.
- **Symptom:** A run task posts "There's no default model to run it on."
  **Cause:** No **Default model** is set in **Settings → Inference**.
  **Fix:** Choose a default model, then let the run fire again.
- **Symptom:** A new task is refused with "the most allowed."
  **Cause:** You already have 20 scheduled tasks.
  **Fix:** Cancel a task you no longer need, then add the new one.

## Next steps

- [Use the WebUI](./use-the-webui.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Scheduled Tasks API](../../reference/scheduled-tasks-api.md)
