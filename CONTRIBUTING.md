# Contributing

## Status

Status: `scaffolded` / public-safe contribution rules.

## Contribution Scope

Accepted contributions are limited to public-safe documentation, templates, synthetic examples, validation checks, and Mermaid graphs.

Do not contribute student data, family data, individualized records, private school operations, exact sensitive locations, private schedules, donor data, volunteer private data, customer data, private training corpora, secrets, tokens, or sealed YOSO-YAi LLC IP.

## Review Gate

Before publication or merge, a change must confirm:

- student data and school private operations are excluded;
- no exact sensitive locations, facility details, private schedules, or private partner notes are included;
- every school, resource index, dataset, model, Space, report, or service claim is status-labeled;
- no school is described as open or active without reviewed public evidence;
- validation passes.

## Local Validation

```bash
scripts/validate-schools-public-docs.sh
```
