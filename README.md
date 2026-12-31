# Recriando a API da Champions League com Node.js e Express

Desafio de projeto da formação **Node.js Fundamentals (DIO)** — Módulo 6 (*Criando APIs com Node.js*).

API REST em **Node.js + TypeScript + Express** com arquitetura em camadas (N-Layer: `routes`, `controllers`, `services`, `repositories`, `models`, `utils`) para gerenciar jogadores e clubes da Champions League.

## Domínio e problema de negócio

- **Domínio:** jogadores da Champions League e suas estatísticas (padrão FIFA/jogos de futebol).
- **Objetivo:** fornecer uma API REST sempre atualizável com **CRUD completo** (*Create, Read, Update, Delete*) de jogadores, além da listagem de clubes.
- **Atributos do jogador:** `id`, `name`, `club`, `nationality`, `position` (em inglês) e `statistics`.

## Pré-requisitos

- **Lógica de programação**
- **JavaScript** (variáveis, condicionais, laços, funções, funções assíncronas)
- **Node.js, NPM e TypeScript**
- Recomendado ter feito o projeto de API com o módulo nativo `http` (base de camadas e arquitetura)

## Arquitetura planejada (N-Layer)

```text
Client (Web / Mobile / REST Client)
   │  (porta 3333 · request / response)
   ▼
server.ts (sobe o servidor) ──► app.ts (configuração Express) ──► routes.ts
                                                                     ▼
Controllers (players-controller, clubs-controller)
   ▼
Services (regras de negócio e validações)
   ├── Players: GET /api/players · GET /api/players/:id · POST · PATCH · DELETE
   └── Clubs:   GET /api/clubs
   ▼
Repositories (acesso a dados)
   ├── Players: getListPlayers · getPlayerById · insertPlayer · deletePlayerById · updatePlayerById
   └── Clubs:   getListClubs
   ▼
Data (JSON local — facilmente substituível por banco relacional)

Models (contratos TypeScript transversais): PlayerModel · ClubModel
```

## Referências

- **Instrutor:** Felipe Aguiar — Tech Educator (DIO)
- **Carga horária:** 5 horas | **Nível:** Básico
- **Repositório base (DIO):** [digitalinnovationone/formacao-nodejs/tree/main/projeto-champions](https://github.com/digitalinnovationone/formacao-nodejs/tree/main/projeto-champions)
- **Status:** Em andamento (`26/30` vídeo-aulas)

## Roteiro de aulas

| # | Aula | Duração |
| ---: | --- | ---: |
| 1 | Introdução | `04:33` |
| 2 | Pré-Requisitos | `02:37` |
| 3 | Entendendo o problema | `03:38` |
| 4 | Arquitetura - Camada controllers e services | `15:54` |
| 5 | Arquitetura - Camada Repositories | `04:53` |
| 6 | Arquitetura - Camada Models | `04:53` |
| 7 | Arquitetura - Camada Data | `03:24` |
| 8 | Setup do projeto | `09:26` |
| 9 | Utilizando o Express | `08:54` |
| 10 | Configurações do Express | `09:57` |
| 11 | Separando a Server da APP | `05:32` |
| 12 | Criando a Camada de Controller | `03:15` |
| 13 | Criando a camada de Routes | `06:35` |
| 14 | Criando a Camada de Service | `04:34` |
| 15 | Criando Camada de utils | `08:00` |
| 16 | Delegando Responsabilidades de Regras de Negócio para a Service | `07:00` |
| 17 | Criando a Camada de Repositories | `09:44` |
| 18 | Criando a Camada de Models | `05:45` |
| 19 | Get list all players | `08:42` |
| 20 | Get player by id | `15:38` |
| 21 | Cadastrando um Jogador | `09:28` |
| 22 | Ajustando o Cadastro | `21:31` |
| 23 | Implementando delete route e controller | `04:33` |
| 24 | Implementando delete service e repository | `06:14` |
| 25 | Implementando update route e controller | `07:45` |
| 26 | Update implementando service e repository | `14:39` |
| 27 | Como encontrar erros mais fáceis | `05:03` |
| 28 | Criando recurso de clubs | `13:29` |
| 29 | Lendo arquivo json | `10:39` |
| 30 | Implementando cors | `08:47` |
| 31 | Entendendo o Desafio (texto) | — |
