# 🧑‍💻 How we work with Git and GitHub

**New to Git? Start here.** Follow this guide step by step and you'll be fine.

## The one rule

> **Nobody pushes directly to `main`.**
> Every change goes: **issue → branch → commit → push → Pull Request → review → merge.**

`main` must always compile and run. Branches are where you experiment safely.

```
main  ──●─────────────●──────────────●──────▶   (always working)
         \           /  \            /
          ●──●──●───●    ●──●───●───●            (your branches)
   feature/player-module   feature/datastore
```

---

## 📌 Course rules (read these first)

These come from the CMPE313 project rules. Breaking them can cost grades.

- **`@author Your Name` in every class you write.** Your individual grade is based on the classes with your name. No tag means your individual part is 0.
- **Work only on your own module.** Anyone may be asked to explain their code. If you can't explain your own module, your individual part is 0. Don't write a teammate's module for them.
- **Shared files have one owner.** DataStore, the main window and the shared interface are changed only by their owner, and only after telling the team. If they change mid-project, everyone's code breaks.
- **Only Java and JavaFX.** No other libraries, no database, no Maven/Gradle.
- **Use any editor you like.** The instructors only check that the program runs, so we deliver a runnable JAR (`dist/FootballTournament.jar`).
- **Use JDK 21.** The lab computers and the build use Java 21, so don't use newer language features.
- **Keep this repo private until grades are published.** If another team copies our code, both teams get 0.

---

## Step 0: One-time setup (do this once per computer)

### 1. Install Git

```bash
# Ubuntu / Debian
sudo apt update && sudo apt install git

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

### 5. Install JDK 21

```bash
# Ubuntu / Debian
sudo apt install openjdk-21-jdk

# Windows / macOS: download JDK 21 from https://adoptium.net
```

Check with `javac -version`: it should print `javac 21...`.

### 6. Download JavaFX into the project (once)

You do **not** install JavaFX yourself. This command downloads the right version for your system into `lib/javafx/`:

```bash
./build.sh setup        # Linux / macOS
build setup             # Windows (Command Prompt, in the repo folder)
```

`lib/javafx/` is in `.gitignore`: everyone downloads their own copy, because it's different for each operating system.

### 7. Open the project in any editor

The project's `.classpath` already points to `lib/javafx/`, so there's nothing to configure.

- **VS Code:** install the **Extension Pack for Java**, open the repo folder.
- **Eclipse:** **File → Import → General → Existing Projects into Workspace** → select the repo folder. Choose **Don't Create** if asked about `module-info.java`.
- **IntelliJ:** open the folder; if it doesn't find JavaFX, add `lib/javafx/*.jar` as a library.

Run **`src/view/Launcher.java`** (not `MainApp`). You should see the window with the Welcome tab. No VM arguments needed.

> ⚠️ Never commit `.vscode/`, `.idea/`, `bin/`, `build/`, `dist/` or `lib/javafx/`. They're in `.gitignore`.

---

## The daily workflow (every task, every time)

### Step 1: Pick your issue

Go to **Issues** on GitHub and pick one that is **assigned to you**. Each issue is one task. If something isn't an issue yet, create one first.

### Step 2: Start from an up-to-date `main`

```bash
git checkout main
git pull origin main
```

### Step 3: Create your branch

```bash
git checkout -b feature/player-module
```

`-b` means "create a new branch and switch to it."

### Step 4: Do your work, then check what changed

```bash
git status        # which files changed?
git diff          # what exactly changed?
```

### Step 5: Save your work (commit)

```bash
git add src/model/Player.java     # add specific files (preferred; example path)
# or
git add .                         # add everything that changed (check git status first!)
git commit -m "feat(player): add Player hierarchy"
```

Commit often, in small steps. Each commit should do **one thing**.

> ⚠️ Before `git add .`, check that `git status` shows no `bin/`, `.class`, or `.vscode/` files.

### Step 6: Push your branch to GitHub

The first time you push a new branch:

```bash
git push -u origin feature/player-module
```

After that, just:

```bash
git push
```

### Step 7: Open a Pull Request (PR)

Go to the repo on GitHub. A yellow banner shows **"Compare & pull request"**. Click it and describe what you did. Write **`Closes #<issue number>`** in the description so the issue closes automatically on merge. Then click **Create pull request**.

### Step 8: Review and merge

- Someone else on the team reviews your PR. If they ask for changes, edit, commit, and `git push` again. The PR updates automatically.
- Once it's approved, click **"Squash and merge"** on GitHub.

Then go back to **Step 1** for the next task.

---

## ✅ PR checklist

Before asking for a review, check:

- [ ] The project compiles and runs
- [ ] `@author Your Name` is in every new class
- [ ] No `javafx` imports in the `model` package (MVC rule)
- [ ] Wrong input shows an Alert and does not crash the program
- [ ] If this PR covers a requirement (R1–R11), the requirement map in `README.md` is updated
- [ ] The PR description says `Closes #<issue number>`

---

## Branch names

Format: `type/short-description`, lowercase, words joined with `-`.

| Prefix | Use it for | Example |
|--------|-----------|---------|
| `feature/` | New functionality | `feature/player-module` |
| `fix/` | Fixing a bug | `fix/csv-load-crash` |
| `docs/` | Documentation only | `docs/readme-structure` |
| `refactor/` | Restructuring code without changing behavior | `refactor/datastore` |
| `chore/` | Setup and config | `chore/gitignore` |

**One branch = one task.** Don't mix Player work and Match work in the same branch.

## Commit messages

Format: `type(module): what you did`, in the present tense.

```
feat(player): add Goalkeeper and Outfielder ratings
feat(match): add knockout penalty rule
fix(datastore): handle missing CSV file on startup
docs(readme): add requirement map for R3
refactor(view): split PlayerTab form into its own method
chore: add .gitignore
```

❌ Bad: `update`, `fixed stuff`, `asdf`, `final version 2`

---

## Keeping your branch up to date

If `main` changed while you were working on your branch:

```bash
git checkout main
git pull origin main
git checkout feature/player-module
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

VS Code shows conflicts with buttons ("Accept Current / Incoming / Both"), which makes this easier. If the conflict is in a shared file (DataStore, main window), ask its owner before deciding.

---

## Cheat sheet

| I want to… | Command |
|---|---|
| See what changed | `git status` |
| See the exact changes | `git diff` |
| See all branches | `git branch -a` |
| Switch branch | `git checkout branch-name` |
| Create a new branch | `git checkout -b feature/name` |
| Get the latest `main` | `git checkout main && git pull` |
| See commit history | `git log --oneline --graph` |
| Undo changes to a file (not committed yet) | `git restore <file>` |
| Unstage a file (undo `git add`) | `git restore --staged <file>` |
| Fix the last commit message (not pushed yet) | `git commit --amend -m "new message"` |
| Temporarily put away unfinished work | `git stash` (bring it back: `git stash pop`) |

## ⛔ Never do this

- `git push origin main`: always use a branch + PR.
- `git push --force` on a shared branch: it erases other people's work.
- Commit build output or local files: `bin/`, `build/`, `dist/`, `lib/javafx/`, `*.class`, `.vscode/`, `.idea/`. They're in `.gitignore`.
- Merge your own PR without anyone looking at it.
- Make the repo public before grades are published.

---

## 📅 Before submitting

1. All modules merged into `main`.
2. Fresh `git clone` → `./build.sh jar` (or `build jar` on Windows). This creates `dist/` with `FootballTournament.jar`, `data/` and `run.bat`.
3. Copy `dist/` to a **different computer** (ideally Windows, without JavaFX installed) and double-click `run.bat`. It must open with the sample data. Fix anything that breaks.
4. `README.md` complete: team table, how to run, requirement map R1–R11, UML diagram.
5. Make the Moodle ZIP (`TeamXX_FootballTournament.zip`) from that clean clone: the project folder with `src`, plus `dist/`, the UML diagram, sample data and README.
