# System Architecture

This document describes the application architecture design for the project, which is built on **Feature-First Clean Architecture** principles.

## Architectural Layers

The project structure is organized by feature modules under the `lib/features/` folder. Each feature module is self-contained and split into three Clean Architecture layers: **Presentation**, **Domain**, and **Data**.

```mermaid
flowchart TD
    %% Core Nodes
    subgraph Presentation_Layer ["Presentation Layer"]
        Widgets["Widgets\n(UI Components)"]
        Screens["Screens\n(Pages)"]
        Bloc["Bloc / Cubit\n(State Management)"]
    end

    subgraph Domain_Layer ["Domain Layer (Independent)"]
        UseCases["Use Cases\n(Business Logic)"]
        Entities["Entities\n(Business Models)"]
        RepoInterfaces["Repository Interfaces\n(Contracts)"]
    end

    subgraph Data_Layer ["Data Layer"]
        RepoImpls["Repository Implementations"]
        Models["Data Models\n(JSON Serialization)"]
        DataSources["Data Sources\n(Local / Remote APIs)"]
    end

    subgraph Shared_Core ["Shared Core"]
        CoreRouting["Core Routing\n(GoRouter)"]
        CoreDI["Dependency Injection\n(GetIt)"]
        CoreNetwork["Network Client\n(Dio)"]
    end

    %% Dependencies
    Widgets --> Screens
    Screens --> Bloc
    Bloc --> UseCases
    UseCases --> Entities
    UseCases --> RepoInterfaces

    RepoImpls --> RepoInterfaces
    RepoImpls --> Models
    RepoImpls --> DataSources
    Models --> Entities

    %% Core usage
    Screens -.-> CoreRouting
    RepoImpls -.-> CoreNetwork
    Bloc -.-> CoreDI
    RepoImpls -.-> CoreDI

    %% Style styling
    classDef presentation fill:#e1f5fe,stroke:#0288d1,stroke-width:2px,color:#01579b;
    classDef domain fill:#efebe9,stroke:#5d4037,stroke-width:2px,color:#3e2723;
    classDef data fill:#e8f5e9,stroke:#388e3c,stroke-width:2px,color:#1b5e20;
    classDef core fill:#fff3e0,stroke:#f57c00,stroke-width:2px,color:#e65100;

    class Widgets,Screens,Bloc presentation;
    class UseCases,Entities,RepoInterfaces domain;
    class RepoImpls,Models,DataSources data;
    class CoreRouting,CoreDI,CoreNetwork core;
```

---

## Dependency Rule

The **Dependency Rule** is the core principle of Clean Architecture:
* **Inner layers do not know anything about outer layers.** 
* The **Domain** layer is completely independent of external libraries, UI, databases, and frameworks.
* The **Presentation** layer depends on **Domain** to execute use cases and display state.
* The **Data** layer implements the interfaces defined in the **Domain** layer, translating network and local storage data into domain entities.

### Core Modules

* **`core/routing`**: Configures all navigation declarations using `go_router`.
* **`core/di`**: Registers service lifecycles (singletons, factories) using `get_it` and `injectable`.
* **`core/network`**: Provides a standard HTTP client powered by `dio` with unified request interception, logging, and error handling.
* **`core/errors`**: Defines global exceptions and failures (e.g., `ServerFailure`, `CacheFailure`).
* **`core/constants`**: Houses global UI styling values, routing names, and endpoint configuration.
