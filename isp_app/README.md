# NetLink ISP App 📡

A full-featured ISP management Android app built with Flutter.

## Features
- 📊 Dashboard with live stats
- 🚀 Speed test with animated speedometer  
- 📈 Data usage breakdown by app
- 💳 Bill payment (eSewa, Khalti, Visa, Bank)
- 📋 Plan comparison & upgrade
- 🛠️ Support tickets & live chat
- 📱 Device management & WiFi settings
- 🔒 Biometric login

---

## 🚀 Build APK via GitHub Actions (No PC setup needed)

### Step 1 — Create a GitHub account
Go to https://github.com and sign up (free).

### Step 2 — Create a new repository
1. Click the **+** button (top right) → **New repository**
2. Name it: `netlink-isp-app`
3. Set to **Public** (required for free Actions minutes)
4. Click **Create repository**

### Step 3 — Upload project files
**Option A — GitHub web interface (easiest):**
1. On your new repo page, click **Add file → Upload files**
2. Drag and drop ALL the project files/folders
3. Make sure `.github/workflows/build-apk.yml` is included
4. Click **Commit changes**

**Option B — Git command line:**
```bash
cd isp_app
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/netlink-isp-app.git
git push -u origin main
```

### Step 4 — Watch the build
1. Go to your repo on GitHub
2. Click the **Actions** tab
3. You'll see **"Build APK"** workflow running (takes ~5-8 minutes)
4. Green checkmark ✅ = success!

### Step 5 — Download your APK
**From Releases (easiest to install on phone):**
1. Go to repo page → click **Releases** (right sidebar)
2. Download `app-arm64-v8a-release.apk` ← best for modern phones

**From Artifacts:**
1. Actions tab → click the latest workflow run
2. Scroll down to **Artifacts** section
3. Download **NetLink-ISP-APK**

### Step 6 — Install on your Android phone
1. Transfer APK to your phone (WhatsApp yourself, Google Drive, USB)
2. On your phone: **Settings → Security → Install unknown apps** → Enable for your browser/files app
3. Open the APK file → tap **Install**
4. Open **NetLink ISP** app
5. Login: Account `NL-48291` / Password `1234`

---

## 🔌 Connect to your real ISP

Edit `lib/services/isp_service.dart` and replace the simulated methods
with real HTTP calls to your ISP's API:

```dart
const String BASE_URL = 'https://api.YOUR-ISP.com/v1';

Future<Map<String, dynamic>> getUsage(String token) async {
  final res = await http.get(
    Uri.parse('$BASE_URL/account/usage'),
    headers: {'Authorization': 'Bearer $token'},
  );
  return jsonDecode(res.body);
}
```

Contact your ISP's technical team to get:
- API base URL
- Authentication method (token, username/password)
- Available endpoints (usage, billing, devices)

---

## Tech Stack
- Flutter 3.22 (Dart)
- Provider (state management)
- shared_preferences (local storage)
- HTTP package (API calls)
- local_auth (biometric)
