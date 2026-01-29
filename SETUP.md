# Setup Guide - Pushing to GitHub

Follow these steps to push this project to GitHub and make it available for others.

## Prerequisites

- Git installed
- GitHub account (repo already created at https://github.com/mudassertufail/ai-intent-capture)

## Step 1: Initialize Git (if not already done)

```bash
cd "/Users/mudasser/Projects/Marvric/AI Intent Capture"
git init
```

## Step 2: Add all files

```bash
git add .
```

This will add:

- `.cursor/` - Rules and skills
- `.intent/` - Manifest and structure
- `intent-capture` - CLI script
- `package.json` - npm config
- `README.md` - Main documentation
- `CLI-README.md` - CLI documentation
- `.gitignore` - Git ignore rules

## Step 3: Commit

```bash
git commit -m "Initial commit: Project knowledge capture system with CLI"
```

## Step 4: Add remote and push

```bash
git remote add origin https://github.com/mudassertufail/ai-intent-capture.git
git branch -M main
git push -u origin main
```

## Step 5: Verify

Visit https://github.com/mudassertufail/ai-intent-capture to confirm all files are there.

## Step 6: Test the CLI

In a **different** project directory, test that the CLI works:

```bash
# Download the CLI
curl -o intent-capture https://raw.githubusercontent.com/mudassertufail/intent-capture/main/intent-capture
chmod +x intent-capture

# Test init (will clone from your repo)
./intent-capture init
```

You should see:

- `.cursor/` folder created
- `.intent/` folder created
- Success message

## Next Steps

1. **Mark as template** (optional): In GitHub repo settings, enable "Template repository" so others can use "Use this template"

2. **Add topics** (optional): Add topics like `cursor`, `ai`, `project-management`, `knowledge-capture` to help discoverability

3. **Create releases** (optional): Tag versions when you make improvements:

   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```

4. **Share**: Tell others they can use:
   ```bash
   curl -o intent-capture https://raw.githubusercontent.com/mudassertufail/intent-capture/main/intent-capture
   chmod +x intent-capture
   ./intent-capture init
   ```

## Troubleshooting

**"Repository not found"**

- Check the repo URL is correct
- Ensure you have push access

**"Permission denied"**

- Use SSH instead: `git remote set-url origin git@github.com:mudassertufail/intent-capture.git`
- Or use GitHub CLI: `gh repo set-default mudassertufail/intent-capture`

**CLI download fails**

- Wait a few minutes after pushing (GitHub CDN cache)
- Or clone the repo and use `./intent-capture` directly
