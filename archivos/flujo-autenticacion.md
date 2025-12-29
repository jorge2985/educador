1. Usuario ingresa credenciales → Flutter App
2. App envía POST /api/v1/auth/login → Go Backend
3. Backend valida en DB → genera JWT (24h free, 30d premium)
4. JWT se almacena en SecureStorage (Flutter)
5. Cada request incluye Authorization: Bearer <token>
6. Middleware valida token y roles
7. Para refresh: POST /api/v1/auth/refresh con refresh token