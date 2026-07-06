# ASF Meta Model — Concept Relationships

```mermaid
flowchart TB
    subgraph Core["Core Concepts"]
        Project[Project]
        Artifact[Artifact]
        Role[Role]
        Workflow[Workflow]
        EngObj[Engineering Object]
        QualityGate[Quality Gate]
        Spec[Specification]
        Template[Template]
        Knowledge[Knowledge]
        Decision[Decision]
    end

    Project -->|"owns"| Artifact
    Project -->|"owns"| Role
    Project -->|"owns"| Workflow
    Project -->|"owns"| Knowledge
    Project -->|"owns"| Decision

    Role -->|"produces"| Artifact
    Role -->|"consumes"| Artifact
    Workflow -->|"governs"| Role

    Artifact -->|"conforms to"| Spec
    Artifact -->|"reviewed by"| QualityGate
    Artifact -->|"presented by"| Template
    Artifact -->|"built from"| EngObj
    Artifact -->|"generates"| Knowledge

    Spec -->|"defines"| Template
    Spec -->|"structures"| EngObj

    QualityGate -->|"validates"| Artifact
    QualityGate -->|"feeds into"| Workflow
```
