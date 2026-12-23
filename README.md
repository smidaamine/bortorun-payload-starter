# Payload starter for bortorun

[Payload](https://payloadcms.com) 3 with MongoDB: an admin panel at `/admin`, a
REST and GraphQL API under `/api`, two collections (`users`, `media`) and a
blank front page. It is Payload's own blank template with real package
versions, a lock file and no Dockerfile, so that it builds from the
repository as it is.

## On bortorun

**New service → Applications → Payload** makes two services: this app, built
from this repository, and a MongoDB database. It sets the two variables the
app reads and gives the app a public address.

| Variable | What it is |
|---|---|
| `DATABASE_URL` | where MongoDB is, password included |
| `PAYLOAD_SECRET` | signs sign-ins; generated |

Uploaded files are kept in the folder `media`, which is on a volume, so they
survive a redeploy. Once it is up, open the address followed by `/admin` and
create the first user.

## Making it yours

This repository is the starting point, not the place to work: copy it (**Use
this template** or a fork), connect your copy to your workspace, and point
the service at it under **Settings → Source**. Collections are in
`src/collections`, the configuration in `src/payload.config.ts`.

## Locally

```sh
cp .env.example .env    # then set DATABASE_URL to a MongoDB of yours
pnpm install
pnpm dev                # http://localhost:3000
```

## Licence

MIT, as Payload's template is. See `LICENSE.md`.
