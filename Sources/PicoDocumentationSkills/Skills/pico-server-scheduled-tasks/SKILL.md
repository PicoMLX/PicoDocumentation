---
name: pico-server-scheduled-tasks
description: "Schedule reminders and recurring model runs in saved Pico Web Chat conversations. Review approval requirements, timing, or the API for listing and canceling tasks."
keywords:
  - schedule_task
  - daily reminder
  - weekday briefing
  - scheduled_tasks
  - last_answer
  - scheduled run
---

# Schedule a task in chat

- Sign in to a saved Web Chat and select a tool-capable model. The admin controls **Scheduled Tasks** under **Settings → Tools → Server Tools**. The account's role must permit the scheduling action.
- For a fixed reminder, ask “Remind me in five minutes to stretch.” For a fresh answer, give self-contained instructions and a schedule. Each creation or edit needs approval. Keep Pico running for on-time delivery. A busy chat gets its post after the current turn and a quiet period.
- Runs use the server's **Default model** at execution time. Each run sees the instructions, the time, and its last successful answer if available. It can use only permitted tools that run without approval. A run can repeat every 15 minutes or less often. A repeating task ends after 30 days unless you give an end date.
- In Web Chat, open **… → Scheduled tasks** to review or cancel tasks in this chat. An authenticated API client can list tasks with `GET /v1/scheduled_tasks`, filter by `conversation_id`, and cancel one with `DELETE /v1/scheduled_tasks/{task_id}`.

[Schedule Tasks in Chat](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/webui/schedule-tasks-in-chat.md) · [Scheduled Tasks API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/scheduled-tasks-api.md)
