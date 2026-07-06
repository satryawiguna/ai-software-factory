# ASF Artifact Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview: Submit for review

    InReview --> RevisionRequired: Issues found
    InReview --> Approved: Passes quality gate

    RevisionRequired --> Draft: Address revisions

    Approved --> Baseline: Final sign-off

    Baseline --> RevisionRequired: Change required
    Baseline --> Deprecated: Superseded by new artifact

    Deprecated --> Archived: Retention period expired

    Approved --> [*]
    Baseline --> [*]
    Archived --> [*]

    note right of InReview
        Quality gate executes here
        Findings → Score → Decision
    end note

    note right of Baseline
        Available for downstream consumption
        Only Baseline artifacts may be used as inputs
    end note
```
