# 🚀 JASMINE'S QUICK UPLOAD GUIDE

**Upload to: jasminesobhy-eng/QAQC-TESTING-JASMINE**

---

## ⚡ SUPER SIMPLE METHOD (3 Steps)

### Step 1: Get Your Personal Access Token (One-Time Setup)

1. **Go to:** https://github.com/settings/tokens
2. **Click:** "Generate new token (classic)"
3. **Fill in:**
   - Name: `QA Testing Upload`
   - Expiration: `90 days` (or No expiration)
   - Scopes: ✅ Check **repo** (gives full control of repositories)
4. **Click:** "Generate token"
5. **COPY THE TOKEN** - Save it somewhere! You'll need it below

⚠️ **Important:** This token replaces your password. Keep it safe!

---

### Step 2: Run the Upload Script

#### **For Windows:**

1. Extract `qa-testing-system-github.zip`
2. Open the `github-package` folder
3. **Double-click:** `upload-jasmine.bat`
4. When asked for credentials:
   - Username: `jasminesobhy-eng`
   - Password: **Paste your token from Step 1**

#### **For Mac/Linux:**

1. Extract the zip file
2. Open Terminal
3. Navigate: `cd ~/Downloads/github-package`
4. Run: `bash upload-jasmine.sh`
5. When asked for credentials:
   - Username: `jasminesobhy-eng`
   - Password: **Paste your token**

---

### Step 3: Enable GitHub Pages

The script will open this page automatically, or go to:

**https://github.com/jasminesobhy-eng/QAQC-TESTING-JASMINE/settings/pages**

1. Under "Build and deployment":
   - Source: **Deploy from a branch**
   - Branch: **main**
   - Folder: **/ (root)**
2. Click **"Save"**
3. Wait 2-3 minutes

---

## 🎉 DONE!

### Your repository:
**https://github.com/jasminesobhy-eng/QAQC-TESTING-JASMINE**

### Your live site (after Step 3):
**https://jasminesobhy-eng.github.io/QAQC-TESTING-JASMINE**

---

## 📝 WHAT THE SCRIPT DOES

The custom script (`upload-jasmine.bat` or `upload-jasmine.sh`) will:

1. ✅ Check if Git is installed
2. ✅ Initialize Git repository
3. ✅ Add all your files
4. ✅ Create initial commit
5. ✅ Set branch to `main`
6. ✅ Connect to your repository: `jasminesobhy-eng/QAQC-TESTING-JASMINE`
7. ✅ Push everything to GitHub
8. ✅ Open GitHub Pages settings

**You just need to:**
- Enter your username: `jasminesobhy-eng`
- Paste your token (from Step 1)
- Enable GitHub Pages (Step 3)

---

## 🔄 UPDATING LATER

After the first upload, if you make changes:

1. Run the same script again: `upload-jasmine.bat` or `upload-jasmine.sh`
2. Script will ask: "Update existing repository?"
3. Type `y` and press Enter
4. Enter credentials again
5. Done! Changes uploaded!

---

## 🆘 TROUBLESHOOTING

### "Git is not installed"
**Download:** https://git-scm.com/download/win (Windows)
**Install it, then run the script again**

### "Authentication failed"
**Make sure you're using the TOKEN, not your password!**
- Username: `jasminesobhy-eng`
- Password: Your Personal Access Token from Step 1

### "Repository does not exist"
**The repository must exist on GitHub first**
1. Go to: https://github.com/jasminesobhy-eng/QAQC-TESTING-JASMINE
2. If it doesn't exist, create it at: https://github.com/new
3. Name: `QAQC-TESTING-JASMINE`
4. Leave everything else empty
5. Click "Create repository"
6. Run the script again

### "Push failed"
**Check your token has `repo` permissions**
1. Go to: https://github.com/settings/tokens
2. Find your token
3. Make sure `repo` is checked
4. If not, create a new token with `repo` permission

---

## 📋 QUICK CHECKLIST

- [ ] Download `qa-testing-system-github.zip`
- [ ] Extract the files
- [ ] Get Personal Access Token (Step 1)
- [ ] Run `upload-jasmine.bat` (Windows) or `upload-jasmine.sh` (Mac/Linux)
- [ ] Enter username: `jasminesobhy-eng`
- [ ] Paste token when asked for password
- [ ] Wait for upload to complete
- [ ] Enable GitHub Pages (Step 3)
- [ ] Wait 2-3 minutes
- [ ] Visit your live site!

---

## 🌟 YOUR FINAL URLS

After everything is complete:

**Repository (code):**
```
https://github.com/jasminesobhy-eng/QAQC-TESTING-JASMINE
```

**Live Application:**
```
https://jasminesobhy-eng.github.io/QAQC-TESTING-JASMINE
```

**Login Credentials:**
```
Email: sarah.j@qatest.com
Password: password123
```

---

## ✅ VERIFICATION

Test your site by:

1. Visit: `https://jasminesobhy-eng.github.io/QAQC-TESTING-JASMINE`
2. Should see login page
3. Login with demo credentials
4. Create a test project
5. Everything works!

---

## 🎯 SUMMARY

1. **Get token** (one-time): https://github.com/settings/tokens
2. **Run script**: `upload-jasmine.bat` or `upload-jasmine.sh`
3. **Enable Pages**: In repository settings
4. **Done!** Your QA system is live!

---

**THAT'S IT! SUPER EASY!** 🚀

The script is configured specifically for your repository:
- `jasminesobhy-eng/QAQC-TESTING-JASMINE`

Just run it and follow the prompts!

---

## 💡 SECURITY NOTE

**Never share:**
- ❌ Your GitHub password
- ❌ Your Personal Access Token
- ❌ Your account credentials

**The scripts I created:**
- ✅ Run on YOUR computer only
- ✅ YOU enter the credentials
- ✅ I never see your credentials
- ✅ Token stays with you

**This is the safe way!** 🔒

---

*Created specifically for Jasmine Sobhy*
*Repository: jasminesobhy-eng/QAQC-TESTING-JASMINE*

---

**Questions? Check the AUTOMATED_UPLOAD.md file for more details!**
