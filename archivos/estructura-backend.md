backend/
├── cmd/
│   └── app/
│       ├── main.go
│       └── wire.go           # Dependency injection
├── internal/
│   ├── domain/               # Entities and business rules
│   │   ├── user/
│   │   │   ├── entity.go
│   │   │   ├── repository.go # Interface
│   │   │   └── service.go
│   │   ├── learning/
│   │   │   ├── entity.go
│   │   │   ├── value_object.go
│   │   │   └── ...
│   │   └── payment/
│   │       └── ...
│   ├── application/          # Use cases
│   │   ├── user/
│   │   │   ├── create_user.go
│   │   │   ├── authenticate.go
│   │   │   └── ...
│   │   ├── learning/
│   │   │   ├── get_progress.go
│   │   │   ├── unlock_level.go
│   │   │   └── ...
│   │   └── payment/
│   │       └── ...
│   ├── infrastructure/       # External implementations
│   │   ├── persistence/
│   │   │   ├── postgres/
│   │   │   │   ├── user_repository.go
│   │   │   │   ├── learning_repository.go
│   │   │   │   └── migrations/
│   │   │   └── redis/        # Cache layer
│   │   ├── api/
│   │   │   ├── handlers/
│   │   │   │   ├── user_handler.go
│   │   │   │   ├── learning_handler.go
│   │   │   │   └── ...
│   │   │   ├── middleware/
│   │   │   │   ├── auth.go
│   │   │   │   ├── rate_limit.go
│   │   │   │   └── ...
│   │   │   └── router.go
│   │   └── external/
│   │       ├── stripe/
│   │       ├── openai/
│   │       └── email/
│   └── interfaces/           # Adapters
│       ├── http/
│       └── grpc/
├── pkg/                      # Shared packages
│   ├── config/
│   ├── logger/
│   ├── validator/
│   └── jwt/
├── api/
│   └── swagger.yaml          # OpenAPI documentation
├── deployments/
│   ├── docker/
│   │   ├── Dockerfile
│   │   └── docker-compose.yml
│   └── kubernetes/
│       └── manifests/
├── scripts/
│   ├── migrate.sh
│   ├── seed.sh
│   └── test.sh
└── Makefile