# Student Data Exclusion Map

## Purpose

This graph identifies data categories that are blocked from public school documentation.

## Mermaid Diagram

```mermaid
flowchart TB
  candidate["Candidate school public content"]:::workflow
  student["Student records"]:::sealed
  family["Family records"]:::sealed
  staff["Staff private data"]:::sealed
  ops["School private operations"]:::private
  location["Exact sensitive locations"]:::sealed
  public["Public-safe overview<br/>status-labeled"]:::public
  blocked["Blocked from public repo"]:::sealed

  candidate --> student
  candidate --> family
  candidate --> staff
  candidate --> ops
  candidate --> location
  candidate --> public
  student --> blocked
  family --> blocked
  staff --> blocked
  ops --> blocked
  location --> blocked

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#f0f2f5,stroke:#5d6673,color:#20242a;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
  classDef workflow fill:#fff7ed,stroke:#c2410c,color:#431407;
```

## Interpretation Notes

- Student, family, staff private, operational, and exact-location categories are blockers.
- Public-safe overviews must be independently publishable without private context.
- Status labels prevent planned school content from being read as active operations.

## Boundary Notes

- Donor data, volunteer private data, customer data, private Foundation operations, private training corpora, secrets, tokens, and sealed YOSO-YAi LLC IP are also blocked even when not shown as separate nodes.

## Follow-Up Actions

- Review every school public page against this map before publication.
- Add public evidence links only when reviewed artifacts exist.
