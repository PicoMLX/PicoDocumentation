---
title: Scheduled Tasks API
sidebar_position: 9
description: List and cancel an account's scheduled tasks over HTTP. Tasks are created by the model's built-in scheduling tools, not by this API.
---

The Scheduled Tasks API lets a signed-in client read and cancel the scheduled tasks that belong to its account. Tasks post into the account's stored chats when they are due; see [Scheduled Tasks](../user-guide/scheduled-tasks.md) for the feature and [Conversations API](./conversations/conversations-api.md) for the chats they post into.

Scheduled tasks are **created by the model**, through the built-in `schedule_task` tool during a chat — there is no `POST` route to create one. This API exposes only listing and cancellation.

## Availability and authentication

These routes follow the same rules as the [Conversations API](./conversations/conversations-api.md):

- They work only when **Require Sign-In** is on. With accounts off, every route returns `501 Not Implemented`.
- They require a signed-in caller. A request with no account returns `401 Unauthorized`; there is no fallback to the built-in user.
- A caller sees only its own tasks and its own chats. Another account's task, or an unknown ID, returns `404`.
- If the scheduler is not running, the routes return `503` with the code `scheduled_tasks_unavailable`.

Send the account's API key as `Authorization: Bearer <api-key>` or `X-API-Key: <api-key>`.

## List scheduled tasks

```text
GET /v1/scheduled_tasks
```

Returns the caller's tasks, soonest due first. Pass `conversation_id` to limit the list to one chat; its value is a lowercase UUID v4, like every Conversations ID. A `conversation_id` that names another account's chat returns `404`.

```bash
curl http://127.0.0.1:7426/v1/scheduled_tasks \
  -H "Authorization: Bearer YOUR_API_KEY"
```

```bash
curl "http://127.0.0.1:7426/v1/scheduled_tasks?conversation_id=a29c9249-0332-460a-b49f-a96d51e50378" \
  -H "Authorization: Bearer YOUR_API_KEY"
```

The response is a list object whose `data` holds [scheduled task objects](#the-scheduled-task-object):

```json
{
  "object": "list",
  "data": [
    {
      "id": "task_0123456789ab",
      "object": "scheduled_task",
      "conversation_id": "a29c9249-0332-460a-b49f-a96d51e50378",
      "title": "Pizza timer",
      "kind": "message",
      "message": "Take the pizza out",
      "next_due_ms": 1800000060000,
      "repeat": null,
      "ends_at_ms": null,
      "time_zone": "Europe/Amsterdam",
      "run_count": 0,
      "last_run_at_ms": null,
      "created_at_ms": 1800000000000
    }
  ],
  "first_id": "task_0123456789ab",
  "last_id": "task_0123456789ab",
  "has_more": false
}
```

## Cancel a scheduled task

```text
DELETE /v1/scheduled_tasks/{task_id}
```

Cancels the task and any message it has waiting to post. Another account's task, or an unknown ID, returns `404` with the code `not_found`.

```bash
curl -X DELETE http://127.0.0.1:7426/v1/scheduled_tasks/task_0123456789ab \
  -H "Authorization: Bearer YOUR_API_KEY"
```

```json
{
  "id": "task_0123456789ab",
  "object": "scheduled_task.deleted",
  "deleted": true
}
```

## The scheduled task object

| Field | Type | Meaning |
| --- | --- | --- |
| `id` | string | The task ID, such as `task_0123456789ab`. |
| `object` | string | Always `scheduled_task`. |
| `conversation_id` | string | The chat the task posts into (a lowercase UUID v4). |
| `title` | string | A short name for the task. |
| `kind` | string | `message` for a fixed text, or `run` for instructions a model follows. |
| `message` | string | The text that posts. Present on `message` tasks. |
| `instructions` | string | The instructions a run follows. Present on `run` tasks instead of `message`. |
| `next_due_ms` | integer or null | When the task next posts, in Unix milliseconds. `null` while the task's last message is waiting for its chat. |
| `repeat` | object or null | The repeat rule, or `null` for a one-time task. See below. |
| `ends_at_ms` | integer or null | When a repeating task stops, in Unix milliseconds, or `null`. |
| `time_zone` | string | The IANA time zone the task's local times are read in, such as `Europe/Amsterdam`. |
| `run_count` | integer | How many times the task has posted so far. |
| `last_run_at_ms` | integer or null | When the task last posted, in Unix milliseconds, or `null`. |
| `last_answer` | string or null | A run task's most recent answer. Present on `run` tasks. |
| `created_at_ms` | integer | When the task was created, in Unix milliseconds. |

A `repeat` object takes one of two shapes:

- **Every N units:** `{"every": 2, "unit": "hours"}`. The unit is `minutes`, `hours`, `days`, or `weeks`.
- **Daily at a time:** `{"daily_at": "08:00", "weekdays": ["mon", "tue"]}`. An empty `weekdays` array means every day.

## How a due task appears in a chat

When a task comes due, Pico writes one assistant item at the end of the owner's current branch in the chat. The item carries a `scheduled_task` object so a client can badge it:

```json
{
  "id": "…",
  "role": "assistant",
  "message_type": "text",
  "parent_id": "<the branch's last item>",
  "content": [{ "type": "output_text", "text": "Take the pizza out", "annotations": [] }],
  "scheduled_task": {
    "task_id": "task_0123456789ab",
    "title": "Pizza timer",
    "kind": "message",
    "due_at_ms": 1800000060000,
    "is_late": false,
    "is_failure": false
  }
}
```

The same `conversation.changed` notice that the [Conversations API](./conversations/conversations-api.md) sends over `GET /v1/conversation_events` fires when a task posts, so open windows reload and show the new item. `is_late` is `true` when the message posted more than two minutes after it was due; `is_failure` is `true` for a run that could not produce an answer.

## See also

- [Scheduled Tasks](../user-guide/scheduled-tasks.md) — using the feature from Web Chat.
- [Conversations API](./conversations/conversations-api.md) — the stored chats tasks post into.
- [Endpoint Summary](./endpoint-summary.md)
