# Setup Guide: Quarto + WebR on Windows

## Prerequisites

You already have: VS Code, Git, GitHub Desktop, cmder terminal.

---

## Step 1: Install Quarto CLI

1. Go to: https://quarto.org/docs/get-started/
2. Download the **Windows installer** (.msi)
3. Run the installer (defaults are fine)
4. Verify in cmder:
   ```bash
   quarto --version
   ```
   Should print something like `1.6.x`

---

## Step 2: Install VS Code Quarto Extension

1. Open VS Code
2. Go to Extensions (Ctrl+Shift+X)
3. Search: **"Quarto"**
4. Install the one by **Quarto** (official, millions of downloads)
5. This gives you: `.qmd` syntax highlighting, preview button, autocomplete

---

## Step 3: Create the Project

In cmder, navigate to where you keep projects:

```bash
cd ~/Documents   # or wherever your projects live

# Create project folder
mkdir r-biomed-tutorial
cd r-biomed-tutorial

# Initialize Quarto website project
quarto create project website .
```

This creates:
```
r-biomed-tutorial/
├── _quarto.yml     ← site configuration
├── index.qmd       ← home page
├── about.qmd       ← about page (auto-generated, delete later)
└── styles.css      ← custom styles (empty)
```

---

## Step 4: Test the Default Site

```bash
quarto preview
```

This opens your browser at `http://localhost:XXXX` with a live-reloading preview.
You should see a basic website with "Project Name" as the title.

**This is the default theme** — clean, Bootstrap-based, left sidebar nav.

Press Ctrl+C in the terminal to stop the preview.

---

## Step 5: Install the WebR Extension

Still in your project folder:

```bash
quarto add coatless/quarto-webr
```

When prompted "Do you trust the author?" → type `y`

This adds `_extensions/coatless/quarto-webr/` to your project.

---

## Step 6: Configure WebR in _quarto.yml

Open `_quarto.yml` and replace its contents with:

```yaml
project:
  type: website

website:
  title: "R for Biomedical Research"
  navbar:
    left:
      - href: index.qmd
        text: Home
      - href: demo.qmd
        text: Demo Lesson

format:
  html:
    theme: cosmo
    toc: true

filters:
  - webr

webr:
  show-startup-message: false
```

---

## Step 7: Create Your First Live R Lesson

Create a new file called `demo.qmd` in the project root:

```markdown
---
title: "Demo: Your First R Code"
engine: knitr
---

## Welcome!

This page has **live R code cells**. You can edit the code and click
**Run Code** to see the output — right here in your browser. No
installation needed.

## Variables in R

In R, we assign values to variables using `<-` (the arrow operator):

```{webr-r}
# Create some patient variables
age <- 65
weight_kg <- 72.5
diagnosis <- "hypertension"

# Print them
cat("Patient age:", age, "\n")
cat("Weight:", weight_kg, "kg\n")
cat("Diagnosis:", diagnosis, "\n")
```

### Try it yourself!

Change the values above and re-run. Then try this:

```{webr-r}
# Calculate BMI
height_m <- 1.70
weight_kg <- 72.5

bmi <- weight_kg / (height_m ^ 2)
cat("BMI:", round(bmi, 1))
```

## Vectors: Multiple Values

A vector holds multiple values of the same type:

```{webr-r}
# Blood pressure readings for 8 patients
sbp <- c(120, 135, 142, 118, 155, 130, 148, 125)

# Basic statistics
cat("Mean SBP:", mean(sbp), "\n")
cat("SD:", round(sd(sbp), 1), "\n")
cat("Range:", min(sbp), "-", max(sbp), "\n")
```

### Exercise

Find which patients have SBP above 140 (hypertensive):

```{webr-r}
sbp <- c(120, 135, 142, 118, 155, 130, 148, 125)

# Which values are > 140?
high_bp <- sbp[sbp > 140]
cat("Hypertensive readings:", high_bp, "\n")
cat("Count:", length(high_bp), "out of", length(sbp))
```

## Data Frames: Patient Tables

A data frame is like a spreadsheet — rows are patients, columns are
variables:

```{webr-r}
patients <- data.frame(
  id   = 1:6,
  age  = c(65, 52, 78, 45, 70, 61),
  sex  = c("F", "M", "F", "M", "F", "M"),
  sbp  = c(142, 128, 155, 118, 138, 145),
  drug = c("A", "B", "A", "B", "A", "B")
)

# View the data
print(patients)
```

```{webr-r}
# Quick summary
summary(patients)
```

```{webr-r}
# Filter: female patients with SBP > 140
subset(patients, sex == "F" & sbp > 140)
```
```

---

## Step 8: Preview

```bash
quarto preview
```

Navigate to the Demo page. You should see:
- Teaching text with clean formatting
- **Editable code cells** with a "Run Code" button
- First load takes ~10 seconds (WebR downloading R runtime)
- After that, code runs instantly

---

## Step 9: Initialize Git

```bash
git init
```

Create a `.gitignore` file:
```
/_site/
/.quarto/
node_modules/
```

Make your first commit via GitHub Desktop.

---

## Step 10: Deploy to GitHub Pages (when ready)

In `_quarto.yml`, add under `project:`:
```yaml
project:
  type: website
  output-dir: docs
```

Then:
```bash
quarto render
```

This builds the site into `docs/`. Push to GitHub, then:
1. Go to your repo → Settings → Pages
2. Source: Deploy from a branch
3. Branch: main, folder: /docs
4. Save

Your site is live at `https://yourusername.github.io/r-biomed-tutorial/`

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `quarto: command not found` | Restart terminal after installing Quarto |
| WebR cells don't appear | Check `filters: - webr` is in `_quarto.yml` |
| WebR very slow to load | Normal on first visit (~20MB download, cached after) |
| Code cell shows error | Make sure code chunk uses `{webr-r}` not `{r}` |
| Preview won't start | Check no other process is using the port |

---

## Next Steps After Setup

1. ✅ Verify the demo page works with live R cells
2. Create the simulated clinical dataset (I can provide the R code)
3. Start building Module 1 lessons
4. Test which R packages work in WebR (ggplot2, survival)
