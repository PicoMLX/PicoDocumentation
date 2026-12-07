---
title: Scheduled Tasks API
sidebar_position: 7
description: List and cancel a signed-in account's scheduled tasks over HTTP. Tasks are created by the model in chat, not by this API.
---

## Summary

Scheduled tasks post into a chat later, once or on a repeating schedule. This
API lets a client **list** and **cancel** the signed-in account's tasks. Tasks
are **created and edited by the model** during a chat, through the
`schedule_task` and `edit_scheduled_task` tools, each of which pauses for the
user's approval — there is no endpoint that creates a task. For the chat-side
workflow, see [Schedule Tasks in Chat](../user-guide/webui/schedule-tasks-in-chat.md).

Scheduled tasks require accounts. When **Require Sign-In** is off, these routes
return `501 Not Implemented`. Every request must carry a valid API key.

## Endpoints

- `GET /v1/scheduled_tasks` — list the caller's tasks, soonest due first.
- `DELETE /v1/scheduled_tasks/{task_id}` — cancel one task.

## List tasks

```bash
curl http://127.0.0.1:7426/v1/scheduled_tasks \
  -H "Authorization: Bearer YOUR_API_KEY"
```

### Query parameters

| Parameter | Type | Notes |
| --- | --- | --- |
| `conversation_id` | string | Optional. A lowercase UUID v4 that limits the list to one chat. A chat that belongs to another account, or does not exist, returns `404`. |

### Response

The list uses OpenAI's envelope. It comes back whole, so `has_more` is always
`false`.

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

### Task object

| Field | Type | Meaning |
| --- | --- | --- |
| `id` | string | The task ID, such as `task_0123456789ab`. Pass it to `DELETE` to cancel. |
| `object` | string | Always `scheduled_task`. |
| `conversation_id` | string | The chat the task posts into. |
| `title` | string | A short name for the task. |
| `kind` | string | `message` for a fixed-text reminder, or `run` for a scheduled model turn. |
| `message` | string | The text to post. Present on `message` tasks. |
| `instructions` | string | What a run should do. Present on `run` tasks in place of `message`. |
| `next_due_ms` | integer or null | When the task next posts, in Unix milliseconds. `null` while the last message is waiting to post into a busy chat. |
| `repeat` | object or null | `null` for a one-time task. A repeat is either `{ "every": <n>, "unit": "minutes"\|"hours"\|"days"\|"weeks" }` or `{ "daily_at": "HH:MM", "weekdays": ["mon", …] }` (empty `weekdays` means every day). |
| `ends_at_ms` | integer or null | When a repeating task stops, in Unix milliseconds, or `null`. |
| `time_zone` | string | The IANA time zone the schedule is read in, such as `Europe/Amsterdam`. |
| `run_count` | integer | How many times the task has posted. |
| `last_run_at_ms` | integer or null | When the task last posted, in Unix milliseconds, or `null`. |
| `last_answer` | string or null | A `run` task's most recent answer. Present on `run` tasks only. |
| `created_at_ms` | integer | When the task was created, in Unix milliseconds. |

### List one chat's tasks

```bash
curl "http://127.0.0.1:7426/v1/scheduled_tasks?conversation_id=a29c9249-0332-460a-b49f-a96d51e50378" \
  -H "Authorization: Bearer YOUR_API_KEY"
```

## Cancel a task

```bash
curl -X DELETE http://127.0.0.1:7426/v1/scheduled_tasks/task_0123456789ab \
  -H "Authorization: Bearer YOUR_API_KEY"
```

A successful cancel returns the deleted object:

```json
{
  "id": "task_0123456789ab",
  "object": "scheduled_task.deleted"
}
```

A task ID that does not exist, or that belongs to another account, returns
`404`.

## Errors

| Status | Meaning |
| --- | --- |
| `401` | Missing or invalid API key. |
| `404` | The `conversation_id`, or the task being canceled, does not exist or belongs to another account. |
| `501` | **Require Sign-In** is off, so scheduled tasks are unavailable. |
| `503` | The task scheduler is not running on the server. |

## Notes

- There is no create or update endpoint. A client that wants to schedule a task
  drives the model to call `schedule_task` through the [Pico tools over MCP](./openresponses-api.md#pico-tools-over-mcp)
  opt-in, and approves the resulting `mcp_approval_request`. Under
  `require_approval: "never"`, `schedule_task` and `edit_scheduled_task` are not
  offered at all, because creating or changing a task always requires approval.
- Times are Unix milliseconds. Convert with the task's `time_zone` when you show
  them to a person.

## Next steps

- [Schedule Tasks in Chat](../user-guide/webui/schedule-tasks-in-chat.md)
- [OpenResponses API](./openresponses-api.md)
- [Conversations API](./conversations/conversations-api.md)
