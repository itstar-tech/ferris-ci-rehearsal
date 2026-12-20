# FerrisBuild CI Rehearsal

Disposable public Bazel repository used to rehearse FerrisBuild GitHub OIDC,
Build Event Service (BES), Commit Statuses, dependency graph snapshots, and
live build graph overlays before publishing a release.

## Targets

- `//:leaf` -> `//:mid` -> `//:app`: minimal 3-node DAG for graph overlay checks.
- `//:app_test`: shell test verifying `//:app` output.
- `//:slow_step` (`manual`, `no-cache`): 25s step for observing `pending`
  Commit Statuses and live anonymous polling while a build is `in_progress`.
- `//:expected_fail` (`manual`): intentional failure invoked with
  `--build_metadata=FERRIS_PROBE=expect_failures`.
- `//:real_fail` (`manual`): intentional failure triggered via workflow input or
  branch marker to verify failure status reporting and matrix isolation.

Fork PR rehearsal check (read-only token, no OIDC).
