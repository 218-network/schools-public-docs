# Architecture

## Status

Status: `published` / `scaffolded`.

## Purpose

This architecture defines how future Foundation school public information can be documented without publishing student data, private school operations, exact sensitive locations, or unsupported open-school claims.

## Layers

| Layer | Path | Role | Boundary |
| --- | --- | --- | --- |
| Public standards | `docs/` | Define overview, status, student-data exclusion, publication review, and boundary rules. | Public-safe only. |
| Templates | `templates/` | Prepare public overview, status update, and review checklist documents. | Draft / review-required. |
| Synthetic examples | `examples/` | Demonstrate public shape with invented school overview content. | Synthetic / not released. |
| Graphs | `docs/graphs/` | Explain system, boundary, report flow, and student-data exclusion. | No exact sensitive locations or private operations. |
| Validation | `scripts/` | Check files, graph sections, status language, and boundary exclusions. | Local quality gate only. |

## Publication Flow

1. Private school planning, student records, staff records, and operational details stay outside this repository.
2. Human review determines whether a public overview, status update, or report companion can be drafted.
3. Student-data exclusion and exact-location review occur before publication.
4. Public content stays status-labeled.
5. Any dataset, model, or Space remains planned until reviewed public artifacts and evidence exist.

## Authority

Human Foundation governance, school program, privacy, safety, and publication review authority remains upstream of this repository. Codex may draft structure and validation but is not publication authority.

## Non-Claims

The architecture does not establish an open school, active service, enrolled student body, resource index, released dataset, released model, live Space, deployment, or outcome.
