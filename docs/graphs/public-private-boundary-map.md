# Public / Private Boundary Map

## Purpose

This graph separates public school documentation from private, protected, and release-only material.

## Mermaid Diagram

```mermaid
flowchart TB
  subgraph public["Public In This Repository"]
    overview["Public overview standards"]:::public
    status["Status language"]:::public
    templates["Review-required templates"]:::public
    synthetic["Synthetic example"]:::public
    graphs["Public-safe Mermaid graphs"]:::public
  end

  subgraph private["Private / Not Public"]
    operations["School private operations"]:::private
    schedules["Private schedules, routes, and facility details"]:::private
    foundationOps["Private Foundation operations"]:::private
  end

  subgraph protected["Protected / Blocked"]
    students["Student and family data"]:::sealed
    donors["Donor data and volunteer private data"]:::sealed
    sealedip["Sealed YOSO-YAi LLC IP"]:::sealed
    secrets["Secrets, tokens, credentials, private endpoints"]:::sealed
  end

  subgraph release["Release Only After Review"]
    reports["Public report companions"]:::release
    hf["`planned` school datasets, models, and Spaces"]:::release
  end

  private -. reviewed public summary only .-> public
  protected -. no public excerpt .-> public
  public -. reviewed status only .-> release

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#f0f2f5,stroke:#5d6673,color:#20242a;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
```

## Interpretation Notes

- Public material is limited to standards, templates, synthetic examples, and reviewed public overviews.
- Protected student and family data do not have a public path.
- Hugging Face artifacts remain planned until reviewed public evidence exists.

## Boundary Notes

- Student data, school private operations, exact sensitive locations, donor data, volunteer private data, private training corpora, secrets, tokens, and sealed YOSO-YAi LLC IP are not public.
- Public docs must not imply schools are open or services are active without reviewed evidence.

## Follow-Up Actions

- Add path-level release records if reviewed school public pages are approved.
- Keep examples synthetic unless source and review records are public.
