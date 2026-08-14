# Getting started

For someone who has not used GitHub before. If you have, skip to step 4.

## What this is

The AP government runs citizen grievances over WhatsApp today. You message a number when
something is broken, a ward secretary picks it up, the CM's office watches the numbers.

Naadi replaces that with two proper apps, and keeps a permanent public record of who
reported what, who fixed it, and who ignored it.

You are building both:

1. **Citizen app** - Flutter, mobile. Report a problem, track it, confirm the fix.
2. **Officials portal** - Flutter Web. Officials clear their queue. Public ward pages anyone can read.

## 1. Look at it before you do anything else

Download this repo as a zip (green `Code` button on GitHub, `Download ZIP`), unzip it, then
double-click:

- `index.html` - the pitch. 10 slides, arrow keys to move.
- `product/mockups/index.html` - all 12 screens you are going to build.

That is the spec. You are building what you see in those mockups.

## 2. Get a GitHub account

If you do not have one: <https://github.com/signup>. Free, takes two minutes.

**Then send Chaitanya your GitHub username.** He cannot add you to the repo without it, and
until he does you cannot push anything.

## 3. Install what you need

- **Git** - <https://git-scm.com/downloads>
- **Flutter** - <https://docs.flutter.dev/get-started/install>
- **VS Code** or **Android Studio**, whichever you prefer

Check Flutter is working:

```bash
flutter doctor
```

Fix anything it complains about before continuing. It is usually right.

## 4. Get the code

```bash
git clone https://github.com/csamprajan/naadi.git
cd naadi
```

If it asks for a password, use a personal access token, not your GitHub password. GitHub
removed password auth years ago. Instructions:
<https://docs.github.com/en/authentication/keeping-your-account-secure/managing-your-personal-access-tokens>

Easier alternative: install the GitHub CLI (`gh`), run `gh auth login`, and it handles all of
this for you.

## 5. Make a branch before you write any code

Never commit straight to `develop`. Always work on your own branch.

```bash
git checkout develop
git pull
git checkout -b feature/citizen-report-screen
```

Name it `feature/` plus what you are doing. Some examples:

- `feature/citizen-report-screen`
- `feature/my-reports-list`
- `fix/wrong-date-format`

## 6. Save your work

Do this often. Every time something works, commit it.

```bash
git add .
git commit -m "add report screen layout"
git push -u origin feature/citizen-report-screen
```

After the first push, `git push` on its own is enough.

Write commit messages that say what changed. `add report screen layout` is good.
`update` and `stuff` are not.

## 7. Get it reviewed

When the branch is worth looking at, open a pull request into `develop`:

```bash
gh pr create --base develop
```

Or go to the repo on github.com and it will offer you a button.

## 8. Start here

```bash
cd engg/frontend/citizen-app
flutter create .
flutter run
```

Then read `engg/README.md` and `engg/frontend/citizen-app/README.md`. Build the report screen
first. One screen at a time, working, before moving on.

## When it goes wrong

**Committed to the wrong branch.** Nothing is lost.

```bash
git branch feature/my-new-branch   # save your work to a new branch
git reset --hard origin/develop    # put the current branch back
git checkout feature/my-new-branch # carry on
```

**Push rejected, says it is behind.** Someone changed things. Get their changes first:

```bash
git pull --rebase
git push
```

**Merge conflict.** Git marks the clash inside the file with `<<<<<<<` and `>>>>>>>`. Open it,
pick the version you want, delete the markers, then `git add` and continue. VS Code has a
decent visual tool for this.

**Broke something badly and want to start over.** Your branch is not precious.

```bash
git checkout develop
git checkout -b feature/try-again
```

**Genuinely stuck.** Ask. Do not spend three days on a git problem, it is not the point of
the exercise.

## Reading, when you want more

- `engg/README.md` - what to build, and what to leave for later
- `product/steering/design/` - the full spec
- `product/steering/vision.md` - why any of this exists
