# ⚽ Football Tournament Manager

JavaFX desktop app for managing a football tournament. CMPE313 term project, Fall 2026/27, Cyprus International University.

> 🚧 Work in progress. Sections marked TODO will be filled in as we build.

## Team

| Student ID | Name | Module |
|---|---|---|
| ... | ... | TBD |
| ... | ... | TBD |
| ... | ... | TBD |
| ... | ... | TBD |

## Features
TODO

## How to run
Requirements: Java + JavaFX SDK (same versions as the lab computers). TODO: exact versions.

1. Eclipse → File → Import → Existing Projects into Workspace
2. Add VM arguments: `--module-path <path-to-javafx>/lib --add-modules javafx.controls`
3. Run `Main.java`

## Project structure
TODO: decided in issue #1

## Requirement map

<<<<<<< HEAD
| Req | Where |
=======
# macOS
xcode-select --install

# Windows: download from https://git-scm.com/download/win
```

Check it works:

```bash
git --version
```

### 2. Tell Git who you are

Use the **same email as your GitHub account**:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global pull.rebase false
```

### 3. Get access to the repo

Ask the repo owner to add you: **Settings → Collaborators → Add people**. Accept the email invite.

### 4. Clone the repo (download it)

```bash
git clone https://github.com/Abrik-Ai/football-tournament.git
cd football-tournament
```

You only clone once. After that you just `pull` updates.

---

## The daily workflow (every task, every time)

### Step 1: Start from an up-to-date `main`

```bash
git checkout main
git pull origin main
```

### Step 2: Create your branch

```bash
git checkout -b feature/score-system
```

`-b` means "create a new branch and switch to it."

### Step 3: Do your work, then check what changed

```bash
git status        # which files changed?
git diff          # what exactly changed?
```

### Step 4: Save your work (commit)

```bash
git add football-tournament/score/score.java     # add specific files (preferred)
# or
git add .                          # add everything that changed (check git status first!)
git commit -m "feat(score): add score steps"
```

Commit often, in small steps. Each commit should do **one thing**.

### Step 5: Push your branch to GitHub

The first time you push a new branch:

```bash
git push -u origin feature/score-system
```

After that, just:

```bash
git push
```

### Step 6: Open a Pull Request (PR)

go to the repo on GitHub. A yellow banner shows **"Compare & pull request"**. Click it, describe what you did, and click **Create pull request**.

### Step 7: Review and merge

- Someone else on the team reviews your PR. If they ask for changes, edit, commit, and `git push` again. The PR updates automatically.
- Once it's approved, click **"Squash and merge"** on GitHub.

Then go back to **Step 2** for the next task.

---

## Branch names

Format: `type/short-description`, lowercase, words joined with `-`.

| Prefix | Use it for | Example |
|--------|-----------|---------|
| `feature/` | New functionality | `feature/score` |
| `fix/` | Fixing a bug | `fix/turn-direction` |
| `docs/` | Documentation only | `docs/setup-guide` |
| `refactor/` | Restructuring code without changing behavior | `refactor/score` |
| `test/` | Adding or fixing tests | `test/safety-limits` |
| `chore/` | Setup, configs, dependencies | `chore/add-requirements` |

**One branch = one task.** Don't mix voice work and vision work in the same branch.

## Commit messages

Format: `type(module): what you did`, in the present tense.

```
feat(voice): add Whisper speech-to-text
fix(robot): clamp turn speed to safety limit
docs(readme): add simulator setup steps
refactor(vision): split detector and tracker
test(robot): add tests for safety clamps
chore: add .gitignore
```

❌ Bad: `update`, `fixed stuff`, `asdf`, `final version 2`

---

## Keeping your branch up to date

If `main` changed while you were working on your branch:

```bash
git checkout main
git pull origin main
git checkout feature/score-system
git merge main
```

Do this **before opening a PR**, and whenever your branch is more than a day or two old.

## Merge conflicts (don't panic)

A conflict means you and someone else changed the same lines. Git marks them in the file like this:

```
<<<<<<< HEAD
your version
=======
their version
>>>>>>> main
```

To fix it:

1. Open the file and decide what the final code should be.
2. Delete the `<<<<<<<`, `=======`, and `>>>>>>>` lines.
3. Save the file, then:

```bash
git add <file>
git commit -m "merge: resolve conflict with main"
git push
```

VS Code shows conflicts with buttons ("Accept Current / Incoming / Both"), which makes this easier.

---

## Cheat sheet

| I want to… | Command |
>>>>>>> a8d1e954ec98dad6edb3b2321d05eedbe84d69c7
|---|---|
| R1 Encapsulation | TODO |
| R2 Inheritance & abstraction | TODO |
| R3 Polymorphism | TODO |
| R4 Interface | TODO |
| R5 Collections & generics | TODO |
| R6 Exceptions | TODO |
| R7 File I/O | TODO |
| R8 JavaFX GUI | TODO |
| R9 MVC | TODO |
| R10 Singleton & Observer | TODO |
| R11 UML | TODO |

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md).
