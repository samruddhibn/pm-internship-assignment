#!/usr/bin/env bash
# Run from repo root, after: gh auth login, and pushing this repo to a NEW empty GitHub repo.
# Creates labels, 3 milestones, 1 epic and 7 tasks. Issue numbers assume a fresh repo (epic = #1).
set -euo pipefail
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
sed -i "s#__REPO__#$REPO#g" backlog/01-epic.md
sed -i "s#<your-username>/<repo>#$REPO#g" README.md

for l in "epic:5319e7" "design:fbca04" "backend:0e8a16" "frontend:1d76db" "analytics:d93f0b" "qa:bfd4f2" "P0:b60205"; do
  gh label create "${l%%:*}" --color "${l##*:}" --force
done

ms() { gh api "repos/$REPO/milestones" -f title="$1" -f due_on="$2" -f description="$3" -q .number; }
M1=$(ms "Milestone 1: Discovery & Design" "2026-12-27T00:00:00Z" $'Deliverables: PRD final, wireframes W1-W6, user flow, event data partner shortlist.\nGo/No-Go: PRD approved by PM/Eng/Design; wireframes reviewed; data source and privacy path confirmed.')
M2=$(ms "Milestone 2: MVP Core Build" "2027-01-24T00:00:00Z" $'Deliverables: events API + ranking, location service, Home shelf, Artist block, event page, handoff, instrumentation.\nGo/No-Go: all P0 features behind flag in staging; events verified in dashboard; no P0 bugs.')
M3=$(ms "Milestone 3: QA & Beta Launch" "2027-02-14T00:00:00Z" $'Deliverables: test report, kill-switch tested, 5% beta in launch cities, beta results.\nGo/No-Go: guardrails green for 2 weeks; link error rate <1%; handoff rate meets target.')

mkissue() { gh issue create --title "$1" --body-file "$2" --label "$3" --milestone "$4"; }
mkissue "[EPIC] Local Live Music Discovery MVP" backlog/01-epic.md "epic,P0" "Milestone 1: Discovery & Design"
mkissue "[DESIGN] Wireframes, flows and edge states" backlog/02-design.md "design,P0" "Milestone 1: Discovery & Design"
mkissue "[BACKEND] Events ingestion and affinity-based ranking API" backlog/03-backend-events.md "backend,P0" "Milestone 2: MVP Core Build"
mkissue "[BACKEND] Location and city resolution service" backlog/04-backend-location.md "backend,P0" "Milestone 2: MVP Core Build"
mkissue "[FRONTEND] Home shelf and Artist-page On tour block" backlog/05-frontend-surfaces.md "frontend,P0" "Milestone 2: MVP Core Build"
mkissue "[FRONTEND] Event detail, ticket handoff and states" backlog/06-frontend-event.md "frontend,P0" "Milestone 2: MVP Core Build"
mkissue "[ANALYTICS] Funnel and guardrail instrumentation" backlog/07-analytics.md "analytics,P0" "Milestone 2: MVP Core Build"
mkissue "[QA] QA and beta launch readiness" backlog/08-qa-beta.md "qa,P0" "Milestone 3: QA & Beta Launch"
echo "Done. Now run: git add -A && git commit -m \"Link repo URLs\" && git push"
