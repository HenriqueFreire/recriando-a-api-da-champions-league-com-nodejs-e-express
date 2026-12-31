# Recriando a API da Champions League com Node.js e Express

Desafio de projeto da formação **Node.js Fundamentals (DIO)** — Módulo 6 (*Criando APIs com Node.js*).

API REST completa em **Node.js + TypeScript + Express** com arquitetura em camadas (N-Layer) para gerenciar jogadores (CRUD completo) e clubes da Champions League (leitura de JSON via `fs/promises`).

## Tecnologias

- [Node.js](https://nodejs.org/) (`fs/promises`, `--env-file`)
- [TypeScript](https://www.typescriptlang.org/)
- [Express](https://expressjs.com/)
- [cors](https://github.com/expressjs/cors)
- [tsx](https://github.com/privatenumber/tsx) (execução em desenvolvimento)
- [tsup](https://tsup.egoist.dev/) (build para `dist/`)
- [@types/node](https://www.npmjs.com/package/@types/node), [@types/express](https://www.npmjs.com/package/@types/express), [@types/cors](https://www.npmjs.com/package/@types/cors)

## Arquitetura (N-Layer)

```text
Client (Web / Mobile / REST Client)
   │  (porta 3333 · request / response)
   ▼
server.ts (sobe o servidor) ──► app.ts (Express, json, /api, cors) ──► routes.ts
                                                                          ▼
Controllers (players-controller, clubs-controller)
   ▼
Services (regras de negócio, validações e status HTTP via utils/http-helper)
   ├── Players: GET /api/players · GET /api/players/:id · POST · PATCH · DELETE
   └── Clubs:   GET /api/clubs
   ▼
Repositories (acesso a dados)
   ├── Players: findAllPlayers · findPlayerById · insertPlayer · deleteOnePlayer · findAndModifyPlayer
   └── Clubs:   findAllClubs (leitura de src/data/clubs.json via fs/promises)

Models (contratos TypeScript transversais): PlayerModel · StatisticsModel · ClubModel · HttpResponse
```

## Endpoints

| Método | Rota | Descrição | Status Codes |
| --- | --- | --- | --- |
| `GET` | `/api/players` | Lista todos os jogadores | `200 OK`, `204 No Content` |
| `GET` | `/api/players/:id` | Busca um jogador por `id` | `200 OK`, `204 No Content` |
| `POST` | `/api/players` | Cadastra um novo jogador (`PlayerModel`) | `201 Created`, `400 Bad Request` |
| `PATCH` | `/api/players/:id` | Atualiza estatísticas (`StatisticsModel`) | `200 OK`, `400 Bad Request` |
| `DELETE` | `/api/players/:id` | Remove um jogador por `id` | `200 OK`, `400 Bad Request` |
| `GET` | `/api/clubs` | Lista os clubes lidos de `src/data/clubs.json` | `200 OK` |

### Exemplo de payload (`POST /api/players`)

```json
{
  "id": 99,
  "name": "Vinicius Jr",
  "club": "Real Madrid",
  "nationality": "Brazil",
  "position": "Forward",
  "statistics": {
    "Overall": 89,
    "Pace": 95,
    "Shooting": 82,
    "Passing": 78,
    "Dribbling": 90,
    "Defending": 29,
    "Physical": 68
  }
}
```

## Como executar

### Localmente

1. Copie `.env.example` para `.env`:
   ```bash
   cp .env.example .env
   ```
2. Instale as dependências:
   ```bash
   npm install
   ```
3. Execute em desenvolvimento:
   ```bash
   npm run start:dev
   ```
   Ou com reload automático:
   ```bash
   npm run start:watch
   ```
4. Build e execução em produção:
   ```bash
   npm run start:dist
   ```

### Com Docker

```bash
docker build -t api-champions-league .
docker run -p 3333:3333 api-champions-league
```

## Referências

- **Instrutor:** Felipe Aguiar — Tech Educator (DIO)
- **Carga horária:** 5 horas | **Nível:** Básico
- **Repositório base (DIO):** [digitalinnovationone/formacao-nodejs/tree/main/projeto-champions](https://github.com/digitalinnovationone/formacao-nodejs/tree/main/projeto-champions)
- **Status:** Concluído (`30/30` vídeo-aulas)
