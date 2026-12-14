**Parent epic:** #1 · **Discipline:** backend · **Priority:** P0 · **Story points:** 8 · **Milestone:** 2

## User story
As a listener, I want shows ranked by artists I listen to so that the first ones I see are the ones I care about.

## Acceptance criteria
- [ ] Ingest events from partner feed(s) with artist, venue, datetime, status, ticket URL, price range
- [ ] Map events to Spotify artist IDs; dedupe on artist + venue + date
- [ ] `GET /local-events?city=&limit=` returns events ranked by affinity then date
- [ ] Affinity uses top artists (90 days) + followed artists
- [ ] `GET /artists/{id}/events?city=` returns city events then nearby (≤100 km)
- [ ] Cancelled and past events excluded
- [ ] p95 latency < 300 ms; feature flag supported
- [ ] Unit and integration tests for ranking and dedupe
