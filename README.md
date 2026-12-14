# 🧑‍💻 How we work with Git and GitHub

**New to Git? Start here.** Follow this section step by step and you'll be fine.

## The one rule

> **Nobody pushes directly to `main`.**
> Every change goes: **branch → commit → push → Pull Request → review → merge.**

`main` must always work. Branches are where you experiment safely.

```
main  ──●─────────────●──────────────●──────▶   (always working)
         \           /  \            /
          ●──●──●───●    ●──●───●───●            (your branches)
     feature/voice-stt   feature/robot-layer
```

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

### 3. Log in to GitHub from the terminal

The easiest way is the GitHub CLI:

```bash
# Ubuntu
sudo apt install gh
# macOS
brew install gh

gh auth login
```

Choose: **GitHub.com → HTTPS → Login with a web browser**, then follow the code it shows you.

### 4. Get access to the repo

Ask the repo owner to add you: **Settings → Collaborators → Add people**. Accept the email invite.

### 5. Clone the repo (download it)

```bash
git clone https://github.com/Abrik-Ai/go2-ai-agent.git
cd go2-ai-agent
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
git checkout -b feature/voice-stt
```

`-b` means "create a new branch and switch to it."

### Step 3: Do your work, then check what changed

```bash
git status        # which files changed?
git diff          # what exactly changed?
```

### Step 4: Save your work (commit)

```bash
git add go2_agent/voice/stt.py     # add specific files (preferred)
# or
git add .                          # add everything that changed (check git status first!)

git commit -m "feat(voice): add Whisper speech-to-text"
```

Commit often, in small steps. Each commit should do **one thing**.

### Step 5: Push your branch to GitHub

The first time you push a new branch:

```bash
git push -u origin feature/voice-stt
```

After that, just:

```bash
git push
```

### Step 6: Open a Pull Request (PR)

**Option A, terminal:**

```bash
gh pr create --base main --fill
```

**Option B, website:** go to the repo on GitHub. A yellow banner shows **"Compare & pull request"**. Click it, describe what you did, and click **Create pull request**.

### Step 7: Review and merge

- Someone else on the team reviews your PR. If they ask for changes, edit, commit, and `git push` again. The PR updates automatically.
- Once it's approved, click **"Squash and merge"** on GitHub.
- Click **"Delete branch"** on GitHub.

### Step 8: Clean up locally and start the next task

```bash
git checkout main
git pull origin main
git branch -d feature/voice-stt
```

Then go back to **Step 2** for the next task.

---

## Branch names

Format: `type/short-description`, lowercase, words joined with `-`.

| Prefix | Use it for | Example |
|--------|-----------|---------|
| `feature/` | New functionality | `feature/voice-stt` |
| `fix/` | Fixing a bug | `fix/turn-direction` |
| `docs/` | Documentation only | `docs/setup-guide` |
| `refactor/` | Restructuring code without changing behavior | `refactor/robot-layer` |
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
git checkout feature/voice-stt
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
- Commit secrets: API keys, passwords, `.env` files. Use `.env` (it's already ignored) and never `git add` it.
- Commit large files: model weights, videos, datasets. Link to them instead.
- Merge your own PR without anyone looking at it.

---

## License
