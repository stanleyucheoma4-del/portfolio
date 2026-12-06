# How to finish and publish this portfolio

## 1. Personalise (5 minutes)
Open `portfolio.html` and `index.html` in VS Code. Use Ctrl+H (Mac: Cmd+Option+F) to replace:
- `stanleyucheoma4-del` → your GitHub username
- `YOUR-EMAIL@example.com` and `YOUR-LINKEDIN`
- Edit the About me text so it's in your own words

Do the same in `README.md`.

## 2. Optional: Canva cover graphics
1. In Canva: Create a design → Custom size 1600 × 900 px (16:9).
2. Search templates for "data analytics presentation cover" or "tech blog banner".
3. Edit the title (e.g. "Loan Default Analysis"), add a chart graphic from Elements.
4. Share → Download → PNG.
5. Rename to `loan-default.png` and put it in `assets/covers/`.
6. In `index.html`, change `assets/covers/loan-default.svg` to `assets/covers/loan-default.png`.

## 3. Create the GitHub repository
1. Sign in at https://github.com → green **New** button.
2. Repository name: `portfolio` (or `stanleyucheoma4-del.github.io` so the site sits at the root address).
3. Choose **Public**. Do NOT tick "Add a README" (you already have one). Click **Create repository**.

## 4. Upload the files

### Option A: web browser (easiest)
1. On the empty repo page click **uploading an existing file**.
2. Open this folder on your computer, select EVERYTHING inside it (index.html, README.md, assets, loan-default-analysis) and drag it into the browser.
   - Drag the contents, not the outer folder, so `index.html` sits at the top level of the repo.
3. Commit message: `Publish data analytics portfolio` → **Commit changes**.

### Option B: Git on the command line
```bash
cd path/to/portfolio
git init
git add .
git commit -m "Publish data analytics portfolio"
git branch -M main
git remote add origin https://github.com/stanleyucheoma4-del/portfolio.git
git push -u origin main
```
When asked for a password, paste a Personal Access Token
(GitHub → Settings → Developer settings → Personal access tokens), not your account password.

Later changes:
```bash
git add .
git commit -m "Describe what you changed"
git push
```

## 5. Turn on GitHub Pages
1. Repo → **Settings** → **Pages**.
2. Build and deployment → Source: **Deploy from a branch**.
3. Branch: **main**, folder: **/ (root)** → **Save**.
4. Wait 1–2 minutes and refresh. Your site appears at
   `https://stanleyucheoma4-del.github.io/portfolio/`

## 6. Test before submitting
- Click **View project** → the loan project opens.
- On the project page, **Back to Main Portfolio** returns to the homepage.
- Click every download button (CSV, notebook).
- Open the site on your phone.
- Note: GitHub file names are case-sensitive. `Images/` and `images/` are different.

## 7. Before submitting
- Replace `stanleyucheoma4-del` (GitHub, 2 places) and `YOUR-LINKEDIN` in BOTH `portfolio.html` and `index.html`.
- Open `retailconnect-sql/database/RetailConnect.db` in DB Browser for SQLite and run a few queries yourself, so you can explain them.
- If your tutor wants screenshots taken in DB Browser, capture them with the same file names in `retailconnect-sql/screenshots/` and they will replace the current images automatically.
