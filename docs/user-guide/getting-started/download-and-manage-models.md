---
title: Download and Manage Models
sidebar_position: 3
---

Use this page to pick a language model, download it, and confirm Pico AI Server can serve it. Pico AI Server ships with a built-in catalog, so you choose a model from the app rather than downloading files by hand. The job is simple: open the `Models` screen, download a model that fits your Mac, and prove it appears at the API.

The `Models` screen appears in two places: during the first-run onboarding flow, and any time afterward in the native app settings. Both show the same screen, so the steps below apply either way.

## Pick a model

1. Open the native app settings and select `Models` (during setup, `Browse All Models…` on the model step opens the same screen).
2. Choose a tab at the top of the screen:
   - `Recommended` — the default tab. It lists curated models whose current build fits this Mac. The newest curated build in a family is marked `Latest · Recommended`.
   - `All Models` — the full catalog.
   - `On This Mac` — models already downloaded or partially downloaded. On iPhone and iPad this tab is named `On This Device`.
3. Read the line under the tabs to see how much room you have.
   It shows this Mac's total RAM and the free disk space, so you can judge what a model needs before you download it. When a [Mac Cluster](../networking/set-up-a-mac-cluster.md) is connected, it also shows the cluster's combined memory (`N GB Mac cluster`), which the browser uses to judge models that can split across both Macs.
4. Download a suggested model from `Recommended`.
   Each family shows a `Suggested download` matched to your Mac. Select it and click `Download`.

The `Recommended` tab only offers a model when the catalog carries a curated recommendation for it and a current build fits this Mac. If nothing recommended fits, use `All Models` and let the guided chooser suggest a smaller format.

## Choose a specific variant

Use this when you want a particular release, size, or quantization instead of the suggested download.

1. Open `All Models` and find the family you want.
   Use `Search models or tags` to narrow the list, or click `Filters` to filter by capability, publisher region, and more.
2. Click `Choose variant…` on the family.
3. Pick the options you want on the variant page:
   - `Release` — the model release. Superseded releases are marked `(older)`.
   - `Model size` — the parameter size, when a family offers more than one.
   - `Download format` — the quantization or file format for that size.
4. Check the compatibility note before downloading:
   - A build that fits shows `N GB recommended unified memory`.
   - A build larger than this Mac's memory shows `You can still download this model. Weight streaming can reduce memory use on supported engines.` You can still download it — see [Download a model larger than memory](#download-a-model-larger-than-memory).
   - A build that can split across a connected Mac Cluster shows `Each Mac needs a full copy on disk. Pico checks memory when the model loads.`
   - A build that does not fit the free disk shows `Insufficient disk space`, and `Download` stays disabled until you free space.
5. Click `Download`.
   Your search and selection are preserved if you go back to the list and return.

To read more about a model before downloading, click `Model card`. It shows the model's published card in Pico, and `Open in browser` opens it on the configured hub.

## Download a model larger than memory

A model whose weights exceed this Mac's memory is no longer blocked. Pico shows a warning and keeps `Download` (and `Resume`, `Retry`, and `Update`) available; only a disk-space shortage disables them. In the model list, such a build is labeled `May exceed memory on this device`, and a build that can run across a connected Mac Cluster is labeled `May fit on your Mac cluster`.

Each Mac still needs enough free disk for the full download, and the engine checks memory again when the model loads, so a build you download may still decline to load if it cannot fit at runtime.

### Stream experts for very large models

A few large mixture-of-experts builds can stream their routed experts from disk instead of holding every weight in memory. This lets a model run on a Mac that could not hold it in full. Streaming is supported on these builds only:

- `DeepSeek V4.1 Flash oQ2e` — in the `DeepSeek` family, shown as `DeepSeek → Flash 1214 oQ2e`.
- `Qwen 4 35B A3B 4-bit` — the `4bit` build in the `Qwen 4` family.
- `Inkling 2 Mini oQ3e` — the `oQ3e` build in the `Inkling 2` family.

To set it up, open the build on `All Models`, click `Choose variant…`, and use the `Experimental` section. Download and load the model as usual afterward.

**DeepSeek V4.1 Flash** offers a `Weight streaming` menu:

- `Automatic` — keeps the weights resident when they fit, and streams experts only when the model exceeds available memory. This is the default.
- `Always stream` — streams experts from disk even when the model would fit in memory.
- `Never stream` — requires the fully resident model to fit.

A streaming DeepSeek model serves text on a single device with speculative decoding off, and it can serve up to two compatible requests at once; a request with custom prefill settings runs on its own.

**Qwen 4 35B A3B 4-bit** and **Inkling 2 Mini oQ3e** are opt-in. Each shows a single `Stream expert weights from SSD` switch that starts off. Turn it on to read the experts (and, for Qwen 4, its n-gram tables) from local storage. While streaming, each serves local text **one request at a time**, and vision, speculative decoding, and Mac Cluster are unavailable. Inkling 2 Mini keeps a 4 GiB expert cache.

Before you download, the `Experimental` section estimates the build's `Download size`, `Resident memory`, and `Streaming memory`. While a model is streaming, Pico shows `Streaming weights` (and `Will stream weights from SSD` when DeepSeek's `Automatic` chooses to stream). Streaming keeps the model files on disk. Changing the setting while the model is idle reloads it before its next request.

## Resume or remove a download

1. Open `On This Mac` (or `On This Device`).
   A build that stopped partway shows `Partially downloaded`.
2. Click the build to open its variant page, then click `Resume` to finish a partial download, or `Retry` on a build that shows `Failed`.
   Use `Cancel` to halt a queued or in-progress download; partial files are kept so `Resume` can continue.
3. To delete a build, open its variant page and click `Remove download…`.

A model you linked from LM Studio appears here marked `Linked from LM Studio`. These are read-only: Pico AI Server can serve them, but you manage the files in LM Studio, so there is no `Remove download…` for them.

## Add a model Pico does not list

1. Click `Add a Model` (the `+` button) at the top of the screen.
2. Choose how to add it:
   - `Add Model from Disk…` — point Pico at a local model folder. This can be an MLX model folder, or a folder with a GGUF model — a single file, or a complete set of shards when the model is split — alongside its `config.json`, `tokenizer.json`, `tokenizer_config.json`, and chat template. Pico runs an imported GGUF model through its companion engine.
   - `Add Model from URL…` — paste a model repository URL.

## Verify it worked

After a download finishes, the model appears under `On This Mac` and is served at the API. Confirm it with:

```bash
curl -fsS http://127.0.0.1:7426/v1/models
```

With **Require Sign-In** on, send your API key as shown in [Connect a Client](./connect-a-client.md).

The downloaded model's ID should appear in the JSON response. If it does, any connected client can select it.

## Troubleshooting

- **Symptom:** A build shows `May exceed memory on this device` or `May fit on your Mac cluster`.
  **Cause:** The build is larger than this Mac's memory. This is a warning, not a block — `Download` stays available.
  **Fix:** Download it anyway (the engine checks memory again at load time), stream experts where the build supports it, or use `Choose variant…` to pick a smaller size or a more compressed `Download format`.
- **Symptom:** `Download` is disabled and the build shows `Insufficient disk space`.
  **Cause:** There is not enough free disk for the full download.
  **Fix:** Free up disk space, move the library to a larger drive, or pick a smaller `Download format`.
- **Symptom:** The `Recommended` tab is empty.
  **Cause:** No curated build currently fits this Mac.
  **Fix:** Switch to `All Models` and download a suggested or smaller variant instead.
- **Symptom:** A download stops before it finishes.
  **Cause:** The transfer was interrupted.
  **Fix:** Open `On This Mac`, find the `Partially downloaded` build, open its variant page, and click `Resume`.
- **Symptom:** `curl /v1/models` does not list the model you downloaded.
  **Cause:** The download is still in progress, or the server has not refreshed.
  **Fix:** Wait for the download to finish in `On This Mac`, then run the command again.

## Next steps

- [Connect a Client](./connect-a-client.md)
- [Configure Settings](./configure-settings.md)
- [Models API](../../reference/models/models-api.md)
