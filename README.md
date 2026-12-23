# Website

This website is built using [Docusaurus](https://docusaurus.io/), a modern static website generator.

## Installation

```bash
yarn
```

## Local Development

```bash
yarn start
```

This command starts a local development server and opens up a browser window. Most changes are reflected live without having to restart the server.

## Build

```bash
yarn build
```

This command generates static content into the `build` directory and can be served using any static contents hosting service.

## Deployment

Using SSH:

```bash
USE_SSH=true yarn deploy
```

Not using SSH:

```bash
GIT_USER=<Your GitHub username> yarn deploy
```

If you are using GitHub pages for hosting, this command is a convenient way to build the website and push to the `gh-pages` branch.

## PicoCore skill package

Add this repository as a SwiftPM dependency and link the `PicoDocumentationSkills` product. The Swift module exposes the packaged skills directory.

```swift
import PicoDocumentationSkills

let documentationSkills = PicoDocumentationSkills.directoryURL
let manual = PicoDocumentationSkills.manualURL
```

`manualURL` is the bundled `docs/` directory. Pico Server searches its Markdown pages directly, so a page change reaches the app when the app's PicoDocumentation pin moves. Give every page a single-line `title` in its front matter.

To preview the package in a host that imports PicoCore, pass its directory to `SkillManager(extraSkillDirectories:)`. For default distribution, load the directory alongside PicoCore's bundled skills so users can still override them.

Each topic is a sibling directory with its own `SKILL.md` under `Sources/PicoDocumentationSkills/Skills`. Keep its `name` unique and its `description` and `keywords` specific to the requests it answers. PicoCore uses those fields to rank topics for `search_tools`. Loading a result by name reads that topic's instructions. The documentation under `docs/` is the source for those instructions. When a product behavior changes, update its manual page and the corresponding topic.

When the installed skill catalog fits the prompt budget, PicoCore lists every topic. When the catalog exceeds the budget and automatic selection is available, PicoCore ranks the initial list and lets `search_tools` find omitted topics. Both paths use the same topic names with `load_skill`.

Run `swift test` to verify the packaged topic layout and manual pages.
