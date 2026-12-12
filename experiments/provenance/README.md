# Provenance

Repository-local evidence that Experiments 001–010 were executed from a
specific host environment, plus later dated compatibility runs that do not
rewrite those historical records.

This is not a new schema or standard. Prefer concise YAML manifests over raw
logs. Never commit tokens, JWTs, private keys, provider Material, or private
broker endpoints.

## Layout

```text
experiments/provenance/
  README.md
  coder-<UTC-date>/
    environment.md
    001.yaml … 010.yaml   # historical 2026-11-08 v0.4.1 run
  coder-2026-12-12/
    environment.md
    011.yaml              # additional PADE v0.4.3 compatibility run
```

## Evidence kinds

1. **Canonical experiment status** — each experiment README (`Complete` /
   `In progress` / finding).
2. **GitHub CI evidence** — deterministic workflows on `ubuntu-latest`.
3. **Coder-hosted provenance** — additional execution from the GCE-backed
   Coder outer host, without changing experiment meaning.

Coder is the outer host used to run standard Dev Containers. Coder-specific
lifecycle machinery is not part of the Dev Container integration contract.
