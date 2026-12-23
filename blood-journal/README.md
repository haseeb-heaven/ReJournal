# blood-journal

A two-pane journal GUI implemented in [Blood](https://github.com/anomalyco/blood), using the
first-party native GUI package `ui` (pkg/ui) from the Blood repo.

Left pane: sample entries (Coffee with coding, Night owl, Reading). Right pane: the
selected entry's title and body. Selecting an entry updates the right pane.

The package depends on `ui` and `ui.tokens`, so check it inside a Blood workspace that
includes `pkg/ui` (for example, place these files in a workspace-member directory such
as `pkg/bj-gui/` in a Blood checkout). From there:

    blood check
