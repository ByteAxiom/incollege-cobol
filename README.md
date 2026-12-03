# InCollege

![InCollege terminal preview](docs/terminal-preview.svg)

InCollege is a COBOL terminal application that models a small professional network. Users can create accounts, build profiles, find classmates, manage connection requests, post and browse jobs, apply for opportunities, and send messages to their connections.

## Project context

This is a cleaned-up archival version of a college Software Engineering course project. It is presented as a portfolio artifact rather than active production software.
(Spring 2026)

The project was later refined with interactive, demo, and automated-test modes. Original contributor credits remain in the source and course materials.

## What it includes

- Account creation and login
- Profiles with education and experience entries
- Name search and connection requests
- Connection management and network viewing
- Job and internship posting, browsing, and applications
- Direct messages between connected users
- Persistent line-based data files
- Interactive-only visual feedback with safe plain-text test output

## Run it with Docker

From the project root, build the included GNU COBOL container:

```bash
docker build -t incollege docker
docker run --rm -it -v "${PWD}:/app" -w /app incollege bash
```

Inside the container, compile the program:

```bash
cobc -x -free -I src -o incollege src/incollege.cob
```

## Choose a mode

### Interactive mode

Start with an empty app and use the keyboard normally:

```bash
./incollege interactive
```

Create accounts, log in, and explore the full application. The data you create is saved in `data/`.

### Demo mode

Load a small demo dataset after a confirmation prompt:

```bash
./incollege demo
```

Demo account:

```text
Username: user1
Password: pass1!
```

Demo mode resets the app data, so use it only when you are okay replacing the current local data.

### Script mode

Run without an argument to use the file-driven course workflow:

```bash
./incollege
```

This mode reads `test/InCollege-Input.txt` and writes a matching transcript to `out/InCollege-Output.txt`.

## Tests

The message and persistence suite is the current verified automated test:

```bash
./scripts/run_test9.sh
```

The runner seeds its own data, checks inbox behavior and persistence, and restores the previous workspace state when it finishes.

## Notes

- `CANCEL` returns from account creation, profile editing, job posting, messaging, and search flows without saving partial work
- `BACK` returns from the login flow
- Profile education and experience entries support `DONE` and `CLEAR`
- The app uses simple line-based persistence for the course project, not production authentication or storage

## Project structure

```text
src/        COBOL program and feature modules
data/       Local application data
scripts/    Automated test runners
test/       Input, seed, assertion, and expected-output files
docker/     GNU COBOL container setup
docs/       README preview asset
```
