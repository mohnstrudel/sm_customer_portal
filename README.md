# SM Customer Portal

A standalone, customer-facing order-tracking portal for the collectibles brand **Handsome Cake**.
Customers log in with a magic link, watch their order travel through an animated warehouse
journey, chat with an AI concierge, and email support. Staff map StoreMate warehouses to
customer-facing tracking steps and preview exactly what customers see.

The portal is a thin **BFF** in front of the existing **StoreMate** app: order, product and
warehouse data come from StoreMate's API (server-side only — the API token never reaches the
browser). The portal owns auth, the warehouse→step mapping, chat and support data.

## Stack

- **Rails 8** (Ruby 4.0 via mise/rvm) · PostgreSQL · Redis
- **Inertia.js + React 19 + Vite + Tailwind v4** (pnpm)
- **Sidekiq** (jobs + sidekiq-cron) · **RSpec** + Cuprite
- **Claude** (`anthropic` gem) for the support concierge
- Bilingual **DE / EN** (Rails i18n + in-app language switcher)

## Running locally

Prerequisites: Ruby 4.0, Node 24, PostgreSQL and Redis running.

```bash
bin/setup          # install gems + JS deps, create & migrate DB, seed
bin/dev            # web (:3000) + Vite + Sidekiq worker
```

Open http://localhost:3000.

### Test logins (fake mode)

The portal runs with **no external dependency** by default
(`STOREMATE_API_MODE=fake`) — `StoreMate::FakeClient` serves seed data.

**Customer** — at `/login`, enter an order number + email from the seed set
(`app/models/store_mate/fake_client.rb`):

| Email | Order numbers |
| --- | --- |
| `kunde@example.com` | `SM-1001`, `SM-1002` |
| `test@handsomecake.com` | `SM-2001` |

The magic link is printed in the `bin/dev` log as `[magic_link] http://localhost:3000/auth/…`
(and opened via letter_opener if the Sidekiq worker is running).

**Admin** — at `/admin/login`: `admin@handsomecake.com` / `chocolate` (from `db/seeds.rb`).

### Environment

`.env` (dotenv) keys:

| Var | Default | Purpose |
| --- | --- | --- |
| `STOREMATE_API_MODE` | `fake` | `fake` (seed data) or `live` (real StoreMate API) |
| `STOREMATE_API_URL` | — | StoreMate base URL (live mode) |
| `STOREMATE_API_TOKEN` | — | Bearer token for the StoreMate API (live mode) |
| `ANTHROPIC_API_KEY` | — | Enables the real support bot (otherwise a graceful stub) |
| `SUPPORT_BOT_MODEL` | `claude-haiku-4-5` | Claude model for the concierge |
| `SUPPORT_EMAIL` | `support@handsomecake.com` | Where the email form delivers |
| `REDIS_URL` | `redis://localhost:6379/1` | Sidekiq / cache |

Switch to the real StoreMate API by setting `STOREMATE_API_MODE=live` plus the URL + token.
(StoreMate must expose: orders-by-email, order detail incl. current warehouse, warehouse list,
product info, and a portal token.)

## How it fits together

- **Auth** — magic link (order# + email → 15-min single-use token → 6-month sliding, revocable
  server-side session). Admin uses a separate password session.
- **StoreMate boundary** — `StoreMate.client` (read-through Redis cache over `FakeClient` /
  `HttpClient`), returning `Order` / `Warehouse` / `Product` value objects.
- **Tracking** — admins map N StoreMate warehouses → 1 customer-facing `WarehouseStep`
  (bilingual title/description/ETA, `visual`, position). `Tracking::Resolver` turns an order's
  current warehouse into a done/active/upcoming journey (with an unmapped fallback).
- **Support bot** — `Support::Bot` calls Claude with the voice from `config/support_bot/tone.md`
  and the signed-in customer's orders injected into the prompt (scoped; speaks in the same
  customer-facing step language as the UI).

## Commands

```bash
bin/rspec                         # full test suite
bin/rails db:seed                 # (re)seed admin + steps + warehouse mapping
pnpm build                        # production frontend build
pnpm lint                         # oxlint
```

## Tests

RSpec model + request specs cover auth, the StoreMate client + cache, the warehouse→step
resolver, the admin mapping, the order journey serializer, the chat/bot, and email support.
Cuprite system specs cover the genuinely browser-risky flows (animated tracker, chat
typewriter, archived-chat read-only, language switch).
