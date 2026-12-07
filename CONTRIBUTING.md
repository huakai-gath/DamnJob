# Contributing

Thanks for helping improve DamnJob.

## Before you start

- Read `README.md` and `docs/compliance.md`.
- This project is a noncommercial fork of GET JOBS. Do not add code or assets that require a different license.
- Do not commit cookies, API keys, resumes, databases, browser profiles, logs, or personal paths.

## Development

```bat
.\gradlew.bat test
.\gradlew.bat bootRun
```

Frontend:

```bat
cd front
npm install
npm run dev
npm run build:prod
```

## Pull requests

- Keep changes focused and explain the problem being solved.
- Include the platform (Boss / 猎聘 / 51job / 智联), OS, JDK, and Node versions used for testing.
- If you change frontend source, rebuild `src/main/resources/dist` and commit the generated files.
- If you change the database schema, update the SQLite template, entities, mappers, `page-config.json`, and documentation together.
- Do not remove or alter the upstream attribution in `LICENSE` or `NOTICE`.

## Report issues

Include reproduction steps and the last 100 lines of `target/logs/damnjob.log`. Remove cookies, API keys, phone numbers, and other personal data before posting.
