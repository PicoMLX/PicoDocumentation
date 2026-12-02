---
title: Scheduled Tasks
sidebar_position: 5
description: Let a model set timers, reminders, and recurring run tasks that post back into a chat when they are due.
---

With **Scheduled Tasks** enabled, a tool-capable model can set a timer, a reminder, or a recurring task from inside a chat. When the task is due, Pico AI Server posts into that same chat — even if nobody has it open — and the conversation reloads to show the new message.

There are two kinds of task:

- **Message tasks** post a fixed piece of text, word for word. Use them for timers and reminders, such as "remind me in 20 minutes to take the pizza out."
- **Run tasks** follow a set of instructions in a fresh, unattended model turn and post the answer. Use them for recurring work, such as "every weekday at 8, tell me if I'll need an umbrella today." A run does not see the chat it posts into, so its instructions have to stand on their own, and it cannot use tools that require approval.

Scheduled Tasks is a **server tool**: it is managed in **Settings → Tools → Server Tools**, it works only through Pico's stored chats, and it needs **Require Sign-In** turned on. This page is for the person using Web Chat; the admin notes at the end cover enabling it and choosing the model that run tasks use.

## Before you start

- A version of Pico AI Server whose **Tools** settings include a **Server Tools** pane with a **Scheduled Tasks** switch.
- **Require Sign-In** turned on in the **Accounts** tab. Scheduled tasks post into stored chats, which exist only when accounts are on. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).
- A tool-capable model, selected in Web Chat.

## Set a reminder

1. Open Web Chat at `http://127.0.0.1:7426/` and sign in.
2. In a chat, ask for a reminder in plain language — for example, **Remind me in 20 minutes to take the pizza out.**
3. The model calls `schedule_task`. Because the task will act later with nobody watching, Pico always pauses for your approval, even if you have set the tool to run without asking. An approval card appears showing what the task will do: its kind, the schedule in words, when it ends, and the exact text it will post.
4. Choose **Approve**. The model confirms the exact time of the first post.

When the task comes due, its message posts into the chat with a clock badge and the task's title. If Pico couldn't post it on time — because the chat was busy with a reply, or the server was off — it posts as soon as it can and is marked as late.

### Repeat a task

Ask for a repeat in the same breath: **Every weekday at 8am, remind me to check the build**, or **Every 2 hours, remind me to drink water.** A repeating task stops after **30 days** unless you give it an end date. Message tasks can repeat as often as every minute; run tasks repeat at most every 15 minutes.

### Create a run task

Give the model instructions to carry out rather than text to repeat: **Every morning at 7, summarize today's top AI news.** When the task is due, Pico runs those instructions in a new turn on the server's default model and posts the answer. A run that fails, is stopped, or has no model to run on posts a short notice instead, and a repeating run can see its own previous answer.

## Manage a chat's tasks

Open the **"..."** menu in a chat and choose **Scheduled tasks** to see every task set in that chat, with its next run time, its repeat, when it ends, and — for a run task — its last answer. Choose **Cancel** on a task to stop it from posting again.

You can also manage tasks through the model: ask it to **list my scheduled tasks**, **change** one, or **cancel** one. The model uses `list_scheduled_tasks`, `edit_scheduled_task`, and `cancel_scheduled_task`. Editing a task also asks for approval; listing and canceling do not.

Each account can keep up to **20 scheduled tasks** at a time. A task is deleted automatically when its chat is deleted or when the account is removed.

## Try it now

With Scheduled Tasks enabled, sign-in on, and a tool-capable model selected, ask in Web Chat:

> Remind me in 2 minutes to stretch.

Approve the task when the card appears. Within about two minutes, a new assistant message — **Stretch** — appears in the chat with a clock badge, without you sending anything.

## Verify it worked

- The approval card named the task and showed its schedule before anything was saved.
- The reminder posted on its own into the chat, with the task's title, at roughly the time you asked for.
- **"..." → Scheduled tasks** lists the task (for a one-time reminder, it disappears from the list once it has posted).

## Troubleshooting

- **Symptom:** The model says scheduled tasks aren't available, or never offers to set one.
  **Cause:** Scheduled Tasks is off, **Require Sign-In** is off, or the chat isn't a stored (signed-in) chat.
  **Fix:** Turn on **Require Sign-In** in the **Accounts** tab and **Scheduled Tasks** in **Settings → Tools → Server Tools**, then use a signed-in Web Chat session.
- **Symptom:** A run task posts "There's no default model to run it on."
  **Cause:** The server has no default model set, so there is nothing to run the instructions on.
  **Fix:** Choose a **Default model** in **Settings → Inference**. See [Configure Settings](./getting-started/configure-settings.md).
- **Symptom:** A due message posted later than expected and is marked late.
  **Cause:** The chat was busy with a reply or waiting on an approval, or the server was not running when the task came due.
  **Fix:** None needed — Pico never drops a due message; it posts once the chat is free, marked late so you know it slipped.
- **Symptom:** The model can list tasks but can't create or change one.
  **Cause:** The account's role is limited to read-only tools, which allow only `list_scheduled_tasks`.
  **Fix:** An admin can widen the role in **Settings → Tools → Server Tools → Role permissions**. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).

## For admins

- **Enable the tool.** Scheduled Tasks is on by default. Find its switch in **Settings → Tools → Server Tools**. Your saved choice is kept across launches.
- **Runs use the server's default model.** A run task generates on the **Default model** from **Settings → Inference**, read at run time — not the chat's model. With no default model set, a run posts a failure notice instead of generating. A run gets built-in tools only and never the scheduling tools.
- **Role permissions.** The four scheduling tools behave like any other built-in tool in a role's policy. A **Read-only tools** role keeps `list_scheduled_tasks` only; a **Custom** policy can allow or deny each one. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).
- **Client developers** can list and cancel an account's tasks over HTTP. See the [Scheduled Tasks API](../reference/scheduled-tasks-api.md).

## Next steps

- [Enable Built-in Tools](./enable-built-in-tools.md)
- [Accounts and Tool Permissions](./accounts-and-tool-permissions.md)
- [Scheduled Tasks API](../reference/scheduled-tasks-api.md)
