# 🚀 Push Flutter EkoVaaku to GitHub

## Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `flutter-ekovaaku` (or your preferred name)
3. Description: "AI-powered communication assistant for WhatsApp and Email - Flutter"
4. Choose Public or Private
5. **DO NOT** initialize with README, .gitignore, or license (we already have them)
6. Click "Create repository"

## Step 2: Push from Terminal

After creating the repo, GitHub will show you commands. Use these:

```bash
cd /app/flutter_ekovaaku

# Add your GitHub repository as remote
git remote add origin https://github.com/YOUR_USERNAME/flutter-ekovaaku.git

# Rename branch to main (if you prefer)
git branch -M main

# Push to GitHub
git push -u origin main
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**

## Step 3: Authentication Options

### Option A: Using GitHub Personal Access Token (Recommended)

1. Go to GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token with `repo` scope
3. Copy the token
4. When prompted for password during push, use the token instead

### Option B: Using SSH

1. Generate SSH key:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. Add SSH key to GitHub:
   - Copy key: `cat ~/.ssh/id_ed25519.pub`
   - Go to GitHub Settings → SSH and GPG keys → New SSH key
   - Paste and save

3. Use SSH URL instead:
   ```bash
   git remote set-url origin git@github.com:YOUR_USERNAME/flutter-ekovaaku.git
   git push -u origin main
   ```

## Step 4: Verify

Visit your GitHub repository:
```
https://github.com/YOUR_USERNAME/flutter-ekovaaku
```

You should see all your Flutter files! 🎉

## Alternative: Download First, Then Push

If you prefer to download files first:

1. Download the ZIP from Emergent: `/app/flutter_ekovaaku.zip`
2. Extract on your local machine
3. Open terminal in the extracted folder:
   ```bash
   cd flutter_ekovaaku
   git init
   git add .
   git commit -m "Initial commit: Flutter EkoVaaku"
   git remote add origin https://github.com/YOUR_USERNAME/flutter-ekovaaku.git
   git branch -M main
   git push -u origin main
   ```

## Current Git Status

✅ Git repository initialized
✅ All files added and committed
✅ .gitignore configured (excludes build files, IDE files, secrets)
✅ Ready to push to GitHub

**Commit hash:** cec6d09
**Files tracked:** 15 files, 1401 lines of code

## Next Steps After Push

1. Clone on your development machine:
   ```bash
   git clone https://github.com/YOUR_USERNAME/flutter-ekovaaku.git
   cd flutter-ekovaaku
   flutter pub get
   ```

2. Configure API keys in `lib/config/constants.dart`

3. Setup Firebase (see main README.md)

4. Run the app:
   ```bash
   flutter run
   ```

## Need Help?

- **Git issues:** Check https://git-scm.com/doc
- **GitHub authentication:** https://docs.github.com/en/authentication
- **Flutter setup:** https://flutter.dev/docs/get-started/install
