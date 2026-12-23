# rattle-journal

A console journal implemented in
[Rattle](https://github.com/anthropic/rattle) (added on the
`rattle-ejournal` branch).

Status: not ported yet.

Rattle is a research preview language: it needs its own toolchain (Bazel,
Lean/AnTT for contracts) and every function carries `requires`/`ensures`
contracts. No Rattle toolchain is available in this environment, so no
Rattle source was written and the Rattle version could not be built or
tested. The Rust `e-journal` code is unchanged on this branch.
