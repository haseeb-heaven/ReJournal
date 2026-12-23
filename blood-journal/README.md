# blood-journal

A full E-Journal editor GUI port in [Blood](https://github.com/anomalyco/blood), using Blood's first-party native GUI package `pkg/ui` (`ui.run` + `WindowHost`).

This is the Blood version of the e-journal app on the `blood-ejournal` branch. It is a real native GUI (not a console demo), built and run with the Blood toolchain.

## Screenshot (Blood GUI)

![E-Journal running in Blood](screenshots/blood-journal.png)

## Ported editor features

- Two-pane journal layout (entry list + editor)
- Entry list with selected entry state
- Search across title, body, and tags (case-insensitive)
- Tag filter + clear filters
- New entry
- Open/select entry
- Edit title, body, and tags
- Dirty/unsaved-change status
- Save
- Save as new
- Duplicate entry
- Revert changes
- Delete with confirmation
- Word count
- Created/updated timestamps
- Settings view (theme/storage/editor info)

## Storage note

This Blood GUI port keeps entries in memory for the running session (session-local editor state). The original Rust e-journal on `develop` uses local SQLite persistence and backup import/export.

## Source

- `blood-journal/main.blood` — Blood GUI app (`namespace bj`, entry `bj.main`)
- `blood-journal/package.blood` — package manifest for a Blood workspace

## Build / check (Blood workspace)

This package depends on `ui` and `ui.tokens`, so check/build it inside a Blood workspace that includes `pkg/ui` (for example by placing `blood-journal/` as a workspace-member package in a Blood checkout).

From the Blood workspace:

```sh
blood check pkg/bj-gui
blood build --dev bj.main -o /tmp/blood-ejournal
/tmp/blood-ejournal
```

(Adjust the package path/name to where you place this package in your Blood workspace.)
