# JASON AI v1.0 implementation plan

## Audit baseline

- The canonical `main` branch currently contains one uploaded file, `jason-ai-web-release-2.42.15`, rather than an extracted source tree.
- The uploaded tar contains the release source, tests, migrations, Capacitor Android wrapper, and a root Dockerfile.
- GitHub access is now verified for `stjeromegei-hue` with `push=true` on `stjeromegei-hue/jason-ai`; the extracted source is ready for a lease-protected publish commit.
- Render currently exposes no services in the connected workspace; the supplied service id returns 404.
- Supabase project `oxhwchgpozalpphjuzyx` is `INACTIVE`/paused. Its URL is known, but live tables, migrations, and publishable keys cannot be verified until it is restored.
- Vercel team `jason` has a `jason-ai` project linked to `stjeromegei-hue/jason-ai`. Production deployment `jason-ai-blond.vercel.app` is READY from commit `8018d85` and serves the static responsive UI through `dist/ui`. The UI's relative `/api/*` calls still require the backend service below; this is not claimed as a fully operational AI deployment.

## Prioritized execution

1. **Canonical source layout and deployment gate**
   - Extract the release into the repository root.
   - Preserve the inspected root `Dockerfile` and deployment files.
   - Run build, tests, health, readiness, and post-deploy smoke checks only after a real service is connected.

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

- Existing regression suite: 186 passed, 0 failed after aligning the stale release smoke assertion to 2.42.15.
- UI source updated to the simple responsive home-screen direction.
- Android configuration no longer embeds the fake `YOUR-JASON-DOMAIN` value.

## Remaining authorization blockers

- The GitHub connection is verified and can publish the extracted tree with a lease-protected update to `main`.
- Vercel relinking is complete. A new deployment should wait until the canonical repository contains the extracted source tree; deploying the current single-archive root would reproduce the 404.
- Render access exposes one workspace, `My Workspace`, but Render requires the user to confirm the workspace before service inspection or creation. The existing supplied service id still needs that workspace context.
- Supabase must be restored before live schema/configuration verification.
- Android build infrastructure and an approved HTTPS backend URL are required before APK generation.
