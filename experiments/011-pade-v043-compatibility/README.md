# Experiment 011 — PADE v0.4.3 Dev Container compatibility

**Status:** Complete for the 2026-12-12 Coder-host run — released PADE v0.4.3 validated/planned the Experiment 005 fixture and preserved process-scoped Material isolation inside the existing standard Dev Container. Historical Experiments 001–010 pins are unchanged. GitHub CI for this experiment is added in this change and is separate from that host run.

## Question

Can the **released PADE v0.4.3 CLI** still validate, plan, and isolate process-scoped Material inside the existing standard Dev Container, without retargeting historical Experiments 001–010?

## Historical integrity

Experiments 001–010 retain their original PADE pins. In particular:

- Experiments 005–008 continue to build PADE from `05fb036` (v0.4.1);
- Coder provenance under [`../provenance/coder-2026-11-08/`](../provenance/coder-2026-11-08/) remains the 2026-11-08 v0.4.1 execution record.

This experiment is new, dated interoperability evidence. It does not rewrite those results.

## Method

1. Checksum-install the published `pade-v0.4.3-linux-amd64.tar.gz` archive.
2. Start the repository's existing standard Dev Container (`.devcontainer/devcontainer.json`).
3. Inside that container, with the released `v0.4.3` binary:
   - confirm version and source commit `da6ffc9`;
   - `pade validate` and `pade --json plan` the Experiment 005 fixture;
   - rerun the Experiment 005 material-isolation assertions with `PADE_BIN` pointing at the released Consumer.

The Feature contract is unchanged. This experiment does not republish the Feature or change broker policy.

## Observed result (2026-12-12)

On the GCE-backed Coder host, with Docker 20.10.24, Dev Containers CLI 0.90.0, and checksum-verified released `pade` v0.4.3 (`da6ffc9`):

- the existing `ubuntu:24.04` Dev Container started unchanged;
- `pade validate` and `pade --json plan` succeeded for the Experiment 005 fixture;
- ordinary shell Material was absent;
- PADE child Material was present only for the selected capability;
- post-exec Material was absent;
- exact child stdout Material was redacted.

## Replay

```bash
bash experiments/011-pade-v043-compatibility/scripts/install-released-pade.sh
devcontainer up --workspace-folder "$PWD"
devcontainer exec --workspace-folder "$PWD" \
  bash experiments/011-pade-v043-compatibility/scripts/verify-compatibility.sh
```

## Claim boundary

Success shows that released PADE v0.4.3 remains compatible with the Dev Container process-scoped Material boundary already proven for v0.4.1.

It does not prove live broker authorization, Cursor Cloud identity, OCI Feature republication, or that GitHub Actions has GCE workload identity.
