# Module boundaries

Create modules only when their assigned task implements behavior: `auth`, `tournaments`, `registrations`, `competitions`, `scheduling`, `referees`, `matches`, `sync`, `results`, `dashboard`, `audit`.

Routes compose through application interfaces. A module must not import another module's internal repository or mutate its ORM objects. Pure scoring belongs in the sibling `scoring` package when T-17 starts, with no database, HTTP or hidden clock dependency.

This skeleton has no authentication, scoring, sync, database schema or tournament feature yet. Business DTO/event contracts are defined by T-08, not invented here.
