# Spotify: Local Live Music Discovery (MVP)

> PM internship take-home · Author: Samruddhi "Stavy" Naikawadi

## 60-second summary

| | |
|---|---|
| **Problem** | Listeners stream artists daily but find out about nearby shows after they sell out. Discovery is scattered across ticketing apps and social feeds. |
| **Target persona** | **Maya**, 24-32, urban, streams 10+ hrs/week, follows independent and touring artists, wants to attend 2-4 shows a year but keeps missing them. |
| **MVP solution** | A **"Concerts near you"** shelf on Home and an **"On tour"** block on Artist pages. Both show shows in the listener's city by artists they actually listen to. Each leads to an event page with a one-tap handoff to a partner ticket seller. No in-app checkout. |
| **North Star** | **Qualified ticket handoffs per weekly active eligible listener** (outbound ticket clicks on events in the user's city by an artist they listen to). |
| **Guardrails** | Streaming minutes per user, Home session-start rate, module hide rate, location opt-out rate |

## Navigate

- 📄 [Full PRD](docs/PRD.md)
- 🖼️ [Wireframes (PNG exports)](wireframes/) · [Figma source](https://www.figma.com/design/ny7nKuGrC1poJKs9StPfBw)
- 🗂️ [Backlog source files](backlog/) (issue bodies used to seed GitHub)
- 🐞 Issues board: `https://github.com/samruddhibn/pm-internship-assignment/issues`
- 🏁 Milestones: `https://github.com/samruddhibn/pm-internship-assignment/milestones`
- 🎯 Epic: `https://github.com/samruddhibn/pm-internship-assignment/issues/1`

## Wireframes preview

| Home shelf | Artist · On tour | Event detail |
|---|---|---|
| <img src="wireframes/w1-home-shelf.png" width="240"> | <img src="wireframes/w2-artist-on-tour.png" width="240"> | <img src="wireframes/w3-event-detail.png" width="240"> |

| Location prompt | Empty state | Edge states |
|---|---|---|
| <img src="wireframes/w4-location-prompt.png" width="240"> | <img src="wireframes/w5-empty-state.png" width="240"> | <img src="wireframes/w6-edge-states.png" width="240"> |

## Repo layout

```
README.md
docs/PRD.md
wireframes/
backlog/
.github/ISSUE_TEMPLATE/{epic.md,task.md}
scripts/seed_github.sh
```

> Note: the 65% sell-out discovery statistic comes from the case prompt and is treated as an assumption to validate, not a verified figure.
