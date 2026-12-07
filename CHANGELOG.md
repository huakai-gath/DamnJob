# Changelog

## 2.0.1-fork.1 (2026-12-07)

First public DamnJob release, based on GET JOBS v2.0.1 (upstream main at `634ae38`).

### Added

- `NOTICE` with upstream attribution and the required notice.
- Rewritten README and `docs/` covering install, configuration, architecture, troubleshooting, development, and compliance.
- Windows launcher `start.bat` that does not require a bundled JDK.
- First-run database creation from `db/getjobs.db.template`.
- Sanitized database template with no cookies, delivery records, blacklist entries, API keys, or personal configuration.

### Changed

- Rebranded the application UI, banner, Gradle project name, and frontend metadata to DamnJob.
- Version changed to `2.0.1-fork.1`.
- `src/main/resources/dist` is committed so a clone can start without building the frontend.
- Updated `.gitignore` for browser profiles, local databases, build output, and secrets.

### Preserved from the local working copy

- Aliyun Maven mirror in `build.gradle.kts`.
- Aliyun plugin mirror and foojay toolchain resolver in `settings.gradle`.
- IPv4-first JVM settings and removed hardcoded proxy in `gradle.properties`.
- Edge-first startup page and static resource detection in `StartupRunner.java`.
- OpenAI Responses API detection and fallback in `AiService.java`.
- Edge-first browser channel, per-channel profiles, single-thread scheduling, and login cookie detection in `PlaywrightManager.java`.
- JDK 21 fallback in `start-local.ps1`.

### Removed

- Upstream `CLA.md`, PR template, commit hooks, and documentation site files that are specific to the upstream project.
- Upstream personal payment QR codes, official account QR code, third-party screenshot, and personal donation references.
- `src/main/resources/settings.xml` containing a machine-specific Maven path.
