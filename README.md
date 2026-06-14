# TaskFlow CI/CD Assignment Solution

TaskFlow is a lightweight static task-management application for the DevOps Fundamentals Assignment 04 CI/CD Pipeline Integration task.

## Pages

- `index.html` — Home / Dashboard
- `add-task.html` — Add Task
- `task-list.html` — Task List
- `task-detail.html` — Task Detail
- `about.html` — About / Help

## Required Setup

1. Create a fresh GitHub repository named `taskflow-cicd`.
2. Create a `develop` branch from `main`.
3. Add the original `Assignment_04_Spring2026.docx` file to the repository root.
4. Add GitHub repository secrets:
   - `DOCKERHUB_USERNAME`
   - `DOCKERHUB_TOKEN`
5. Create GitHub Environment:
   - Name: `development`
   - Environment secret: `RENDER_DEPLOY_HOOK_URL`
6. Protect the `develop` branch:
   - Require pull request review
   - Require CI status check to pass before merge

## Local Test

```bash
docker build -t taskflow-cicd .
docker run -p 10000:10000 taskflow-cicd
```

Then open:

```text
http://localhost:10000
```

## Team Member Branch Format

```bash
git checkout develop
git pull origin develop
git checkout -b feature/<github-username>/<page-name>
git add .
git commit -m "Add <page-name> page"
git push -u origin feature/<github-username>/<page-name>
```

Then open a Pull Request to `develop`.

## CI/CD Flow

Feature branch → Pull Request to `develop` → CI builds and pushes Docker image → PR approved and merged → push on `develop` → CD triggers Render deploy hook.
