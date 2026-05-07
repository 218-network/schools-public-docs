# Schools Public System Map

## Purpose

This graph shows how public school documentation is prepared from reviewed public-safe material while private school operations and student data remain outside the repository.

## Mermaid Diagram

```mermaid
flowchart LR
  privatePlanning["Private school planning and operations<br/>not public"]:::private
  studentData["Student, family, staff private data<br/>not public"]:::sealed
  review["Human school, privacy, safety, and publication review"]:::authority
  exclusion["Student-data exclusion gate"]:::workflow
  docs["Schools public docs"]:::public
  templates["Public overview and status templates"]:::public
  synthetic["Synthetic examples only"]:::public
  reports["Reviewed public report companions"]:::release
  blocked["Blocked private or unsupported material"]:::sealed

  privatePlanning --> review
  studentData -. never public .-> blocked
  review --> exclusion
  exclusion --> docs
  exclusion --> templates
  exclusion --> synthetic
  exclusion -. private data remains .-> blocked
  docs -. after review only .-> reports

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#f0f2f5,stroke:#5d6673,color:#20242a;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef workflow fill:#fff7ed,stroke:#c2410c,color:#431407;
```

## Interpretation Notes

- Student, family, and staff private data do not enter the public documentation path.
- Public docs are a scaffold, not proof of open schools or active services.
- Report companions require review before publication.

## Boundary Notes

- Exact sensitive locations, school private operations, donor data, volunteer private data, private Foundation operations, private training corpora, secrets, tokens, and sealed YOSO-YAi LLC IP are excluded.
- Synthetic examples must not be derived from real student or school records.

## Follow-Up Actions

- Add public report links only after review.
- Add school-specific public pages only when status and publication evidence exist.
