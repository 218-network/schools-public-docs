# Report Flow Map

## Purpose

This graph shows how future school public updates may become report companions without exposing student data or private operations.

## Mermaid Diagram

```mermaid
flowchart LR
  draft["Draft public school update"]:::workflow
  studentGate["Student-data exclusion"]:::authority
  locationGate["Exact-location and operations review"]:::authority
  statusGate["Status and claim review"]:::authority
  report["Public report companion"]:::public
  roadmap["Public roadmap/status link"]:::public
  blocked["Blocked or private"]:::sealed

  draft --> studentGate
  studentGate --> locationGate
  studentGate -. data remains .-> blocked
  locationGate --> statusGate
  locationGate -. sensitive detail remains .-> blocked
  statusGate --> report
  statusGate -. unsupported claim .-> blocked
  report --> roadmap

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef workflow fill:#fff7ed,stroke:#c2410c,color:#431407;
```

## Interpretation Notes

- Report companions are downstream of review gates.
- Unsupported open-school or active-service claims are blocked.
- Public roadmap links should preserve planned, scaffolded, released, paused, deprecated, or private status.

## Boundary Notes

- No student data, exact sensitive locations, school private operations, donor data, volunteer private data, private Foundation operations, private training corpora, secrets, tokens, or sealed YOSO-YAi LLC IP may pass into reports.

## Follow-Up Actions

- Use `foundation-public-reports` templates when reviewed reports are created.
- Add correction and takedown paths before release.
