# Lifetime Imaging Landing Page

A modern, responsive landing page for Lifetime Imaging (FLIM) based on the Figma design.

## Quick Start

### Option 1: Python HTTP Server (Recommended)

If you have Python installed:

```bash
python server.py
```

The server will automatically open your browser to `http://localhost:8000`

### Option 2: Python Simple Server

```bash
python -m http.server 8000
```

Then open `http://localhost:8000` in your browser.

### Option 3: Node.js HTTP Server

If you have Node.js installed:

```bash
npx http-server -p 8000
```

Then open `http://localhost:8000` in your browser.

### Option 4: Direct File Opening

You can also simply open `index.html` directly in your browser, though some features may work better with a local server.

## Files Structure

- `index.html` - Main HTML structure
- `styles.css` - All styling and layout
- `script.js` - Interactive features (carousel, navigation)
- `server.py` - Simple Python HTTP server for local testing

## Features

- ✅ Responsive design matching Figma specifications
- ✅ Interactive carousel in "What do we do?" section
- ✅ Dropdown navigation menus
- ✅ Smooth scrolling
- ✅ Modern, clean UI with monochromatic color scheme
- ✅ All sections from the Figma design implemented

## Browser Support

Works on all modern browsers (Chrome, Firefox, Safari, Edge).

## GitHub Setup

This repository is initialized with Git. To upload to GitHub:

### Step 1: Create a GitHub Repository

1. Go to [GitHub](https://github.com) and sign in
2. Click the "+" icon in the top right → "New repository"
3. Name it (e.g., "FLIMage" or "lifetime-imaging")
4. **Don't** initialize with README, .gitignore, or license (we already have these)
5. Click "Create repository"

### Step 2: Connect Local Repository to GitHub

**Option A: Using the setup script (Windows PowerShell):**
```powershell
.\setup-github.ps1
```
Follow the prompts to enter your GitHub repository URL.

**Option B: Manual setup:**
```bash
# Add your GitHub repository as remote (replace with your actual URL)
git remote add origin https://github.com/yourusername/your-repo-name.git

# Or if using SSH:
git remote add origin git@github.com:yourusername/your-repo-name.git

# Push your code
git push -u origin master
# (or 'git push -u origin main' if your default branch is 'main')
```

### Step 3: Verify

```bash
git remote -v
```

You should see your GitHub repository URL listed.

## Notes

- The design uses placeholder images (gray boxes) that can be replaced with actual images
- All text content matches the Figma design structure
- The page is fully responsive and will adapt to different screen sizes
