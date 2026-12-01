# JASON AI v1.0 implementation plan

## Audit baseline

- The canonical `main` branch now contains the extracted source tree plus the preserved `jason-ai-web-release-2.42.15` artifact.
- GitHub access is verified for `stjeromegei-hue` with `push=true` on `stjeromegei-hue/jason-ai`. Source publication and deployment fixes were pushed through lease-protected updates.
- Render My Workspace was confirmed and a new free Docker web service was created as `srv-dc7gefmk1f9s73ap55tg`, but the connector session later switched to Saint's workspace and now returns access denied for that service. No Render deployment is claimed ready.
- Supabase project `oxhwchgpozalpphjuzyx` is `INACTIVE`/paused. Its URL is known, but live tables, migrations, and publishable keys cannot be verified until it is restored.
- Vercel team `jason` has a `jason-ai` project linked to `stjeromegei-hue/jason-ai`. Deployment `jason-ai-blond.vercel.app` is READY from commit `8018d85` and serves the static responsive UI through `dist/ui`. The UI's relative `/api/*` calls still require the Render backend; this is not claimed as a fully operational AI deployment.

## Prioritized execution

1. **Canonical source layout and deployment gate**
   - Extract the release into the repository root. **Completed.**
   - Preserve the inspected root `Dockerfile` and deployment files.
   - Run build, tests, health, readiness, and post-deploy smoke checks only after a real service is connected. Docker builds now include `deploy/`, `.env.production.example`, and `DEPLOYMENT-PRODUCTION-21800.md`.

2. **Simple responsive chat surface**
   - Keep Ask as the default screen with one composer and compact quick actions.
   - Keep research, files, projects, agents, citations, confidence, and usage details available behind the same navigation.
   - Avoid exposing provider infrastructure on the home screen.

3. **Provider-independent gateway**
   - Keep provider keys server-side.
   - Keep paid providers disabled by default and require explicit paid-policy settings.
   - Preserve bounded retries, quota/cooldown scheduling, capability pools, and streaming.

4. **Evidence and personal knowledge**
   - Preserve explicit public-URL evidence fetching, source provenance, confidence/review gates, tenant isolation, file extraction, and knowledge retrieval.
   - Verify persistence against the restored database before claiming production readiness.

5. **Android client**
   - Build from the shared web output with Capacitor.
   - Require `JASON_API_BASE` as an explicit HTTPS build input.
   - Do not claim an APK until Android SDK, Gradle, signing policy, and a verified backend endpoint are available.

## Local verification completed

- Existing regression suite: 185 passed, 0 failed.
- Migration check passed for 15 migrations; phase-1 local smoke passed with paid providers disabled and INR 0 spending limit.
- UI source updated to the simple responsive home-screen direction.
- Android configuration no longer embeds the fake `YOUR-JASON-DOMAIN` value.

## Remaining authorization blockers

- GitHub publication is complete through commits `511e7c9`, `30dcbce`, `8018d85`, `dadc90b`, `0dceee2`, and `28c0592`.
- Vercel static UI deployment is verified; the backend is not available through Vercel's static output.
- Render must be reconnected to the account/workspace that exposes **My Workspace**. The currently connected account exposes only Saint's workspace, so the new Render service cannot be monitored or redeployed from this session.
- Supabase must be restored before live schema/configuration verification.
- Android build infrastructure and an approved HTTPS backend URL are required before APK generation.

