# Ozodbek · Dorm Expense Tracker

Work from your own clone during the lab. Each patch is a separate change to review and test. The commands below leave authorship, commits and pushes in your hands. Use the name and email associated with your own account. The patches were prepared against main at a5c9b09 and also checked with the SharerCubit helper changes from PR #5.

## Issue

Use your existing issue if it covers this work. Otherwise open https://github.com/sobirjonqadirov/dorm-expense-tracker/issues/new and assign it to yourself.

**Display each roommate’s share and the purchase total**

- [ ] Render split rows by member ID and handle an empty preview
- [ ] Show the purchase total and the number of sharers
- [ ] Explain which roommates receive leftover som
- [ ] Copy an itemized UZS breakdown to the clipboard

## Set up in PowerShell

Save Ozodbek_Lab.zip to Downloads. If you already have the repo, open PowerShell inside it and skip the clone commands. Otherwise run these once from your projects folder.

```powershell
git clone https://github.com/sobirjonqadirov/dorm-expense-tracker.git
Set-Location dorm-expense-tracker
```

Check your branch and identity.

```powershell
git status -sb
git config user.name
git config user.email
```

Start from a clean checkout. If Git lists files with changes, save your work first. When the repository is ready, run these lines in the same PowerShell session.

```powershell
$kit = Join-Path $env:TEMP "Ozodbek_DormLab"
Expand-Archive -LiteralPath "$env:USERPROFILE\Downloads\Ozodbek_Lab.zip" -DestinationPath $kit -Force
git switch main
git pull --ff-only
git switch -c feat/split-preview
flutter pub get
```

The patch files stay outside the project. If you already extracted the ZIP, set $kit to that folder instead. Run one block at a time. If a command fails, stop there. An existing branch or file may contain work someone already did. Check it before applying another patch. Each patch expects the previous changes for your branch.

## 1. Render split rows by member ID and handle an empty preview

Check two people called Ali have different keys, and an empty list prompts for a roommate.

```powershell
git apply --check --index "$kit\01.patch"
git apply --index "$kit\01.patch"
git --no-pager diff --cached
flutter test test/split_preview_screen_test.dart
```

After reviewing the staged Dart changes and seeing the tests pass, commit and push this change during the lab.

```powershell
git commit -m "Render split rows by member ID and handle an empty preview"
git push -u origin feat/split-preview
```

## 2. Show the purchase total and the number of sharers

Make sure the amounts 51 and 50 add up to 101, and the count is two.

```powershell
git apply --check --index "$kit\02.patch"
git apply --index "$kit\02.patch"
git --no-pager diff --cached
flutter test test/split_preview_screen_test.dart
```

After reviewing the staged Dart changes and seeing the tests pass, commit and push this change during the lab.

```powershell
git commit -m "Show the purchase total and the number of sharers"
git push -u origin feat/split-preview
```

## 3. Explain which roommates receive leftover som

For 100001 split three ways, verify that only Ali and Bek get one extra som. An even split should hide the note.

```powershell
git apply --check --index "$kit\03.patch"
git apply --index "$kit\03.patch"
git --no-pager diff --cached
flutter test test/split_summary_test.dart
```

After reviewing the staged Dart changes and seeing the tests pass, commit and push this change during the lab.

```powershell
git commit -m "Explain which roommates receive leftover som"
git push -u origin feat/split-preview
```

## 4. Copy an itemized UZS breakdown to the clipboard

Check the receipt keeps every amount, line break and total. Once integrated, tap Copy split and paste it into a notes app.

```powershell
git apply --check --index "$kit\04.patch"
git apply --index "$kit\04.patch"
git --no-pager diff --cached
flutter test test/split_summary_test.dart
```

After reviewing the staged Dart changes and seeing the tests pass, commit and push this change during the lab.

```powershell
git commit -m "Copy an itemized UZS breakdown to the clipboard"
git push -u origin feat/split-preview
```

## Verify and request review

```powershell
flutter analyze
flutter test
git status -sb
git log -4 --format="%h %an %ad %s" --date=local
```

Check your author, timestamps and messages. Open one PR into main and request review from Sobirjon.

https://github.com/sobirjonqadirov/dorm-expense-tracker/compare/main...feat/split-preview?expand=1

Use the issue title as the PR title. Start the description with Closes # followed by the real issue number, then describe your test results. Send Sobirjon the PR link. Keeping the individual commits visible helps the instructor see your work.

## How this fits the app

Your widget tests run in isolation. After all three feature PRs are merged, Samandar can connect the app entry point and both named routes using the separate integration patch. Until then, launching main can still show Flutter’s generated counter.
