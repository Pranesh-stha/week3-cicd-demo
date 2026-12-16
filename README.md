# week3-cicd-demo

Week 3 assignment: CI/CD with GitHub Actions and Jenkins.

| File | Purpose |
|---|---|
| `app.sh` | Prints the app version, hostname, date and 3 system info items (kernel, CPU cores, memory) |
| `test.sh` | Runs `app.sh`, checks its exit code and output, prints PASS/FAIL |
| `.github/workflows/ci.yml` | CI: build-and-test job + Python 3.10/3.11/3.12 matrix, on push, PR to main, and manual run |
| `.github/workflows/cd.yml` | CD: test -> deploy (needs: test), main only, manual run with environment choice, staging approval gate |
| `Jenkinsfile` | Jenkins declarative pipeline: Checkout, Build, Test, Archive |

## Run locally

    ./app.sh
    ./test.sh
- feature/v2: work in progress
