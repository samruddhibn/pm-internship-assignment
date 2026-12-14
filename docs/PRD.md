# PRD: Local Live Music Discovery (MVP)

**Owner:** Samruddhi Naikawadi · **Status:** Draft v1 · **Epic:** #1

## 1. Problem and validation

**Problem statement.** Listeners who stream an artist daily often learn about that artist's local show only after it sells out, because event discovery lives in third-party ticket apps, social feeds and email lists.

**Evidence and assumptions** (to validate in beta)

| # | Assumption | How to validate |
|---|---|---|
| A1 | ~65% of concertgoers discover shows after sellout (given in prompt) | Beta survey + compare against ticket-partner sellout data |
| A2 | Top-artist listening is a strong proxy for ticket intent | Compare handoff CTR for top-20 artists vs. long-tail |
| A3 | Users will share city, or accept a manual city pick | Permission grant rate, manual-city rate |
| A4 | A shelf on Home won't cannibalise listening | Guardrail: streaming minutes A/B |
| A5 | Partner ticket handoff is enough for v1 (no checkout) | Handoff-to-return rate, qualitative feedback |

**Current workarounds:** following artists on Instagram, Bandsintown/Songkick alerts, Ticketmaster emails, asking friends, Google searches. All are manual and detached from what the user listens to.

## 2. Users

**Beachhead persona: Maya (28, urban, Spotify Premium)**
- Streams 10+ hrs/week, strong affinity to 5-10 independent or mid-size touring artists.
- Goes to 2-4 shows a year, usually with friends.
- **Pain:** "I found out my favorite band played here last month." Checks three apps, still misses things.
- **Success:** Hears about a show within days of the on-sale, buys before it sells out.

**Why this beachhead:** high listening intent, a clear metric (ticket handoff), and a smaller launch footprint (top metro cities, big touring markets) than all-listener rollout.

**Secondary (not designed for in MVP):** casual listeners, festival-goers, artists/promoters.

## 3. MVP scope and prioritisation

### RICE (1-5 scale for Impact/Confidence/Effort, Reach in % of eligible MAU)

| Feature | Reach | Impact | Confidence | Effort | RICE | Decision |
|---|---|---|---|---|---|---|
| Home shelf "Concerts near you" | 60 | 3 | 0.8 | 3 | 48 | **P0** |
| Artist page "On tour" block | 40 | 3 | 0.9 | 2 | 54 | **P0** |
| Event detail page + external ticket handoff | 50 | 3 | 0.9 | 2 | 67 | **P0** |
| Location permission + manual city fallback | 80 | 2 | 0.9 | 2 | 72 | **P0** |
| Empty / error / denied states | 80 | 2 | 0.9 | 1 | 144 | **P0** |
| "Interested" save (no alerts) | 30 | 2 | 0.6 | 2 | 18 | P1 (stretch) |
| Push / email alerts on new local shows | 50 | 3 | 0.7 | 4 | 26 | v2 |
| In-app ticket checkout | 50 | 3 | 0.5 | 5 | 15 | v2+ |
| Friend invites / "friends going" | 20 | 2 | 0.4 | 4 | 4 | v2+ |
| Calendar sync | 15 | 1 | 0.6 | 2 | 5 | v2+ |

*RICE = (Reach × Impact × Confidence) / Effort. Scores are estimates for prioritisation, not measured data.*

### P0 (Must-have)
1. Home shelf of upcoming shows in the user's city by artists they listen to or follow.
2. "On tour" block on Artist page, filtered to the user's city and nearby cities.
3. Event detail page: artist, venue, date, price range if available, ticket partner.
4. Outbound handoff to a partner ticket seller with source attribution.
5. Location handling: permission prompt, manual city picker, remembered choice.
6. Empty, loading, error and location-denied states.
7. Instrumentation for the funnel and guardrails (section 7).

### Out of scope (v2+)
In-app checkout, alerts and notifications, friends' activity, calendar sync, artist/promoter tools, festival lineups, non-music events, resale marketplace, international rollout beyond launch cities.

## 4. User stories

- As a listener, I want to see shows by artists I love in my city so I don't have to check multiple apps.
- As a listener on an artist page, I want to know if they're playing near me so I can act while I'm already interested.
- As a listener, I want to tap once to reach the ticket seller so I can buy before it sells out.
- As a listener who denies location, I want to pick my city manually so the feature still works.
- As a listener with no nearby shows, I want a useful empty state instead of a blank space.

## 5. User flow

```mermaid
flowchart TD
    A[Entry: Home feed or Artist page] --> B{City known?}
    B -- No --> C[Location prompt]
    C -- Allow --> D[Resolve city]
    C -- Deny / skip --> E[Manual city picker]
    E --> D
    B -- Yes --> D
    D --> F{Events found?}
    F -- Yes --> G[Shelf / On tour list]
    F -- No --> H[Empty state: nearby cities, follow artists, change city]
    G --> I[Event detail page]
    I --> J{Ticket link available?}
    J -- Yes --> K[Tap 'Get tickets' → partner site]
    J -- No --> L[Show 'Tickets not yet on sale / sold out' state]
    K --> M[Return to Spotify, continue listening]
    H --> N[Change city / dismiss]
```

### Low-fidelity wireframes

Designed in Figma (bold, Gen Z visual style). Source file: [Figma wireframes](https://www.figma.com/design/ny7nKuGrC1poJKs9StPfBw)

| W1 Home shelf | W2 Artist page · On tour | W3 Event detail |
|---|---|---|
| ![W1 Home shelf](../wireframes/w1-home-shelf.png) | ![W2 Artist On tour](../wireframes/w2-artist-on-tour.png) | ![W3 Event detail](../wireframes/w3-event-detail.png) |

| W4 Location prompt + manual picker | W5 Empty state | W6 Edge states |
|---|---|---|
| ![W4 Location prompt](../wireframes/w4-location-prompt.png) | ![W5 Empty state](../wireframes/w5-empty-state.png) | ![W6 Edge states](../wireframes/w6-edge-states.png) |

**Edge-state coverage:** location denied or skipped (W4), no shows in city or thin listening history (W5), sold out, not on sale yet, broken ticket link, offline/loading (W6).

## 6. Functional requirements

| ID | Requirement | Priority |
|---|---|---|
| FR1 | Show up to 10 events on Home shelf, ranked by affinity then date | P0 |
| FR2 | Affinity = top listened artists (last 90 days) + followed artists | P0 |
| FR3 | Artist page shows upcoming events in user's city, then within 100 km radius | P0 |
| FR4 | Event page shows artist, venue, date/time, price range (if provided), partner name | P0 |
| FR5 | "Get tickets" opens the partner URL in an external browser with attribution params | P0 |
| FR6 | Ask for coarse location with a plain-language rationale; support manual city | P0 |
| FR7 | Store chosen city per user, editable in settings | P0 |
| FR8 | User can hide the shelf; hide persists | P0 |
| FR9 | Hide past events and cancelled events automatically | P0 |
| FR10 | All screens support loading, empty and error states | P0 |

## 7. Success metrics and guardrails

**North Star:** *Qualified ticket handoffs per weekly active eligible listener.* A qualified handoff is a tap on "Get tickets" for an upcoming event in the user's city by an artist in their affinity set. This captures discovery, relevance and intent in one number.

**Supporting funnel metrics**
1. Impression → event view CTR.
2. Event view → ticket handoff rate.
3. Location resolved rate (granted or manual city).

**Guardrails** (launch blockers if breached)
1. Streaming minutes per user: no more than 1% decline vs. control.
2. Home session-start and first-stream rate: no decline beyond noise.
3. Shelf hide rate: below 10% of exposed users.
4. Location permission opt-out / revoke rate: monitor; alert if rising week over week.
5. Broken or invalid ticket link rate: below 1%.

**Targets are placeholders to calibrate during beta.**

## 8. Edge cases

| Case | Behaviour |
|---|---|
| Location denied | Show manual city picker; never block the feature |
| No events in city | Empty state with nearby cities, "Follow artists who tour here" |
| User has little listening history | Fall back to popular local shows and followed artists; label as "Popular near you" |
| Event sold out | Show "Sold out" and link to partner waitlist/resale if provided |
| Tickets not on sale yet | Show on-sale date; no handoff button |
| Event cancelled or postponed | Remove from shelf; show status on direct links |
| Partner link broken or times out | Error state with retry; log event |
| Multiple venues same night | Group by date; sort by affinity |
| User travelling | Allow temporary city switch; don't overwrite home city |
| Offline | Show cached shelf with "Updated X ago" or an offline state |
| Duplicate events from multiple feeds | Dedupe on artist + venue + date |

## 9. Launch and rollout plan

| Phase | Audience | Gate |
|---|---|---|
| Internal dogfood | Employees | No P0 bugs |
| Closed beta | 5% of eligible users in 3 launch cities | Guardrails green for 2 weeks |
| Expand | 25% then 50% in 3 cities | Handoff rate above target, guardrails green |
| GA (launch cities) | 100% | Go decision from PM, Eng, Design, Data |

**Rollback:** feature flag kills shelf and On tour block instantly.

## 10. Instrumentation events

| Event | Trigger | Key properties |
|---|---|---|
| `local_shelf_impression` | Shelf visible ≥50% for 1s | city, num_events, source |
| `local_shelf_event_click` | Tap event card | event_id, artist_id, position, affinity_reason |
| `artist_ontour_impression` | On tour block seen | artist_id, num_events |
| `event_detail_view` | Event page opened | event_id, source (home/artist) |
| `ticket_handoff_click` | Tap "Get tickets" | event_id, partner, price_range, source |
| `location_prompt_shown` / `location_permission_result` | Prompt flow | result (granted/denied/dismissed) |
| `manual_city_selected` | City chosen | city, previous_city |
| `local_shelf_hidden` | User hides shelf | city |
| `local_empty_state_view` | Empty state shown | reason (no_events/no_history) |
| `ticket_link_error` | Link fails/invalid | event_id, partner, error |

## 11. Open questions
- Which ticket partners and affiliate terms for v1?
- Event data source: partner API, aggregator, or both?
- Privacy review for coarse location use?
- Launch cities?
