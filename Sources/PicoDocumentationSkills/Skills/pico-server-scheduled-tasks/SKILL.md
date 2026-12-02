---
name: pico-server-scheduled-tasks
description: "Let a model set timers, reminders, and recurring run tasks in a Pico AI Server chat, and list or cancel them over HTTP. Covers the Server Tools switch, approvals, and the /v1/scheduled_tasks routes."
keywords:
  - scheduled task
  - reminder
  - timer
  - recurring run task
  - schedule_task
  - /v1/scheduled_tasks
  - default model for runs
  - scheduled_tasks_unavailable
---

# Schedule tasks in a chat

- A tool-capable model can set a **message task** (fixed text, posted as written, for timers and reminders) or a **run task** (instructions it follows in a fresh, unattended turn, posting the answer). When due, Pico posts into that chat and the conversation reloads, even with no window open.
- Enable it in **Settings → Tools → Server Tools → Scheduled Tasks** (on by default). It works only through stored chats, so **Require Sign-In** must be on. A run task generates on the server's **Default model** (Settings → Inference) read at run time; with no default model, the run posts a failure notice.
- Setting or changing a task **always asks for approval**, even where the tool is pre-approved, because the task acts later unattended. The approval card shows the kind, the schedule in words, when it ends, and the exact text. Listing and canceling do not ask.
- Limits: up to 20 tasks per account; a repeat ends after 30 days unless an end date is set; message tasks repeat as often as every minute, run tasks at most every 15 minutes. A due message is never dropped — if the chat is busy or the server was off, it posts late and is marked late. A task is deleted with its chat or account.
- Role permissions treat the four tools (`schedule_task`, `list_scheduled_tasks`, `edit_scheduled_task`, `cancel_scheduled_task`) like any built-in. A **Read-only tools** role keeps `list_scheduled_tasks` only.
- Over HTTP, a signed-in client reads its tasks with `GET /v1/scheduled_tasks` (optional `conversation_id`) and cancels one with `DELETE /v1/scheduled_tasks/{task_id}`. There is no create route — tasks are made by the model's tools. The routes answer `501` with accounts off, `401` without an account, `404` for another account's or an unknown ID, and `503 scheduled_tasks_unavailable` when the scheduler isn't running.

[Scheduled Tasks](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/scheduled-tasks.md) · [Scheduled Tasks API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/scheduled-tasks-api.md)
