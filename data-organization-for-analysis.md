# Data Organization for Analysis Using the GitHub IDE

**Audience:** Graduate students in public health research with limited computational experience  
**Goal:** Become comfortable organizing research files in folders and managing them with the GitHub web IDE (no command-line required)

---

## Table of Contents

1. [Why Data Organization Matters](#1-why-data-organization-matters)
2. [Folder Structures](#2-folder-structures)
   - 2.1 [Key Concepts and Definitions](#21-key-concepts-and-definitions)
   - 2.2 [Recommended Folder Structure for a Research Project](#22-recommended-folder-structure-for-a-research-project)
   - 2.3 [Exercises: Folder Structures](#23-exercises-folder-structures)
3. [GitHub Repositories](#3-github-repositories)
   - 3.1 [Key Concepts and Definitions](#31-key-concepts-and-definitions)
   - 3.2 [Creating and Navigating a Repository in the GitHub IDE](#32-creating-and-navigating-a-repository-in-the-github-ide)
   - 3.3 [Exercises: GitHub Repositories](#33-exercises-github-repositories)
4. [GitHub Versioning, Forks, Pull Requests, Reviews, and Merging](#4-github-versioning-forks-pull-requests-reviews-and-merging)
   - 4.1 [Key Concepts and Definitions](#41-key-concepts-and-definitions)
   - 4.2 [A Typical Collaborative Workflow](#42-a-typical-collaborative-workflow)
   - 4.3 [Exercises: Versioning and Collaboration](#43-exercises-versioning-and-collaboration)
5. [Putting It All Together: A Public Health Scenario](#5-putting-it-all-together-a-public-health-scenario)
6. [Quick-Reference Glossary](#6-quick-reference-glossary)

---

## 1. Why Data Organization Matters

Public health research projects accumulate many kinds of files over time: survey instruments, raw data extracts, cleaned datasets, analysis scripts, reports, and correspondence. Without a deliberate system, it becomes easy to:

- Overwrite a clean dataset with a raw one by accident.
- Lose track of which version of an analysis was used for a submission.
- Make it impossible for a collaborator (or your future self) to reproduce a finding.

A well-organized folder structure combined with version control through GitHub addresses all three problems. It creates a single, shared, auditable record of every file and every change — the foundation of reproducible research.

---

## 2. Folder Structures

### 2.1 Key Concepts and Definitions

| Term | Definition |
|------|------------|
| **File** | A named unit of stored information — a spreadsheet, a document, an image, a script, etc. |
| **Folder / Directory** | A container that holds files and other folders. Folders create a hierarchy that groups related files together. |
| **Subfolder** | A folder nested inside another folder. Subfolders create additional levels of organization. |
| **File path** | The address of a file within a folder hierarchy, e.g., `project/data/raw/survey_2024.csv`. Slashes separate each level. |
| **Root folder** | The top-level folder of a project. All other folders and files live inside it. |
| **README file** | A plain-text (usually Markdown) file placed in a folder to explain its purpose and contents. By convention, GitHub displays it automatically. |
| **Naming convention** | A consistent rule for naming files and folders so that anyone on the team can find what they need. Best practices: use lowercase letters, hyphens or underscores instead of spaces, and include dates in `YYYY-MM-DD` format when relevant. |

> **Why no spaces in file names?** Many analysis tools and URLs treat a space as a special character, which can cause errors. `survey data 2024.csv` is safer written as `survey_data_2024.csv`.

---

### 2.2 Recommended Folder Structure for a Research Project

The structure below is widely used in data-intensive public health research. Adapt it to your project's needs.

```
my-study/                        ← root folder (the repository)
│
├── README.md                    ← project overview: purpose, team, how to navigate
│
├── data/
│   ├── raw/                     ← original, unmodified data — never edit these files
│   │   └── survey_2024-03-01.csv
│   ├── processed/               ← cleaned, recoded, or merged datasets
│   │   └── survey_clean.csv
│   └── README.md                ← describes each data source and any use restrictions
│
├── docs/
│   ├── protocol/                ← IRB protocol, study design documents
│   ├── instruments/             ← survey questionnaires, data dictionaries
│   └── reports/                 ← draft and final reports, presentations
│
├── analysis/
│   ├── scripts/                 ← R, Python, or Stata scripts
│   └── outputs/                 ← tables, figures produced by scripts
│
└── admin/
    └── correspondence/          ← IRB correspondence, funder letters
```

**Key rules:**

1. **Never modify raw data.** The `data/raw/` folder is read-only after files are deposited. All cleaning happens in scripts that read from `raw/` and write to `processed/`.
2. **One folder, one purpose.** Each folder should have a clear, single responsibility.
3. **Document as you go.** Keep a `README.md` in each major folder describing what is inside.
4. **Use consistent, descriptive file names.** Prefer `logistic_regression_age_sex.R` over `analysis_v3_FINAL.R`.

---

### 2.3 Exercises: Folder Structures

**Exercise 2.1 — Critique a Folder Structure**

A colleague shares the following folder layout for their dissertation project:

```
Dissertation/
├── data.xlsx
├── data_new.xlsx
├── data_FINAL.xlsx
├── analysis.R
├── analysis2.R
├── My Report Draft.docx
└── My Report Draft FINAL REVISED.docx
```

1. Identify at least four problems with this structure.
2. Redesign the folder structure using the principles from Section 2.2.
3. Write a one-paragraph `README.md` for the root folder explaining the purpose of the project (you may invent a topic).

---

**Exercise 2.2 — Design a Folder Structure**

You are beginning a mixed-methods study of influenza vaccine uptake among agricultural workers in three counties. Your project will involve:

- A baseline paper survey administered in the field
- A follow-up phone survey six months later
- Semi-structured interview transcripts (Word documents)
- GIS shapefiles for the three counties
- Analysis scripts in R
- A final report to the health department

Design a folder structure for this project. For each folder, write one sentence explaining its purpose. There is no single correct answer, but your structure should satisfy the four key rules above.

---

**Exercise 2.3 — File Naming**

Rename the following files to follow best practices. For each, explain what was wrong with the original name.

| Original name | Your improved name | What was wrong |
|---|---|---|
| `Survey Results March.xlsx` | | |
| `final analysis FINAL v2.R` | | |
| `Map (copy).shp` | | |
| `IRB Approval Letter.pdf` | | |

---

## 3. GitHub Repositories

### 3.1 Key Concepts and Definitions

| Term | Definition |
|------|------------|
| **Git** | A version-control system that tracks every change made to files over time. Think of it as "track changes" for an entire folder, not just one document. |
| **GitHub** | A website and cloud service that hosts Git repositories and adds collaboration features: issue tracking, code review, project boards, and more. |
| **Repository (repo)** | A special folder whose entire history of changes is tracked by Git. On GitHub, a repository is the top-level home of a project. |
| **GitHub IDE** | GitHub's built-in web editor (also accessible by pressing the `.` key on any repository page). It lets you create, edit, upload, and organize files directly in your browser — no software installation needed. |
| **Commit** | A saved snapshot of changes. Every commit has a message that describes what changed and why. Commits are the building blocks of version history. |
| **Branch** | A parallel copy of the repository where you can make changes without affecting the main version. Think of it as a safe workspace for a new idea or draft. |
| **Main branch** | The primary branch of a repository, conventionally named `main`. It typically holds the most current, reviewed version of the project. |
| **Clone** | A complete local copy of a repository, including its full history. (Advanced users work with clones on their own computers; the GitHub IDE works directly in the browser without cloning.) |
| **Public vs. Private repository** | A public repository is visible to anyone on the internet. A private repository is visible only to collaborators you invite. |
| **Collaborator** | A GitHub user who has been granted permission to contribute to a repository. |
| **Organization** | A GitHub account shared by a team or institution, used to group repositories and manage team permissions. |

---

### 3.2 Creating and Navigating a Repository in the GitHub IDE

#### Creating a new repository

1. Sign in to [github.com](https://github.com).
2. Click the **+** icon in the top-right corner and choose **New repository**.
3. Fill in:
   - **Repository name** — use the same naming conventions as for folders (lowercase, hyphens, no spaces), e.g., `flu-vaccine-uptake-2024`.
   - **Description** — one sentence explaining the project.
   - **Visibility** — choose *Private* during active research; switch to *Public* when publishing.
   - Check **Add a README file** so the repository starts with content.
4. Click **Create repository**.

#### Opening the GitHub IDE

From any repository page, press the **period key (`.`)** on your keyboard. The page transforms into a full browser-based editor (Visual Studio Code for the Web) where you can:

- Browse and click on files in the left sidebar.
- Create new files and folders.
- Edit text files (Markdown, CSV, R scripts, etc.).
- Upload files by dragging them into the file tree.
- Commit (save) changes with a message.

Alternatively, replace `github.com` in the URL with `github.dev` (e.g., `https://github.dev/your-org/your-repo`).

#### Creating folders in the GitHub IDE

GitHub does not allow empty folders — a folder must contain at least one file. The easiest approach is to create a placeholder `README.md` inside each new folder:

1. In the IDE, click the **New File** icon in the Explorer panel.
2. Type the full path including the folder name, e.g., `data/raw/README.md`.
3. GitHub automatically creates the `data/raw/` folder when you save.
4. Add a brief description inside the file, then commit.

#### Committing (saving) changes

After editing or creating files:

1. Click the **Source Control** icon (the branching icon on the left sidebar).
2. Review the list of changed files.
3. Type a commit message in the text box — describe *what* changed and *why* (e.g., `Add raw data folder with README`).
4. Click **Commit & Push** (or **Commit** then **Sync**).

> **Tip:** Write commit messages in the imperative mood, as if giving an instruction: "Add survey instrument" rather than "Added survey instrument" or "changes."

---

### 3.3 Exercises: GitHub Repositories

**Exercise 3.1 — Create Your First Repository**

1. Create a new **private** GitHub repository named `ph-data-practice` with a README.
2. Open the repository in the GitHub IDE (press `.`).
3. Create the folder structure you designed in Exercise 2.2 by adding `README.md` placeholder files to each folder.
4. In the root `README.md`, write a project overview including: study title, your name, date started, and a brief description.
5. Commit each logical group of changes with a descriptive message. Aim for at least three separate commits.

*Reflection:* Look at the commit history (on GitHub.com, go to **Repository → Commits**). Can you tell what happened at each step just from the commit messages?

---

**Exercise 3.2 — Upload and Organize Files**

Using the repository from Exercise 3.1:

**Important data safety note:** For this exercise, use **synthetic, invented, or properly de-identified training data only**. **Do not upload PHI, regulated human-subjects data, or other sensitive data to GitHub repositories, including private repositories, unless you have explicit institutional approval (for example, IRB approval and/or a data use agreement).**

1. Download the sample file provided by your instructor (or create a small CSV file with five rows and three columns of invented data). Use only invented/synthetic or properly de-identified training data for this exercise.
2. In the GitHub IDE, upload the file to `data/raw/`.
3. Commit with the message `Add raw sample data file`.
4. Now imagine the file was accidentally placed in the wrong folder. Use the IDE to move it to `data/processed/` by creating a new file at the correct path, pasting the content, committing, and then deleting the original.
5. Commit the deletion with the message `Move sample data to processed folder`.

*Reflection:* What does the commit history reveal about this "mistake and correction"? How is this different from simply overwriting a file?

---

**Exercise 3.3 — Repository Settings and Collaboration**

1. In your `ph-data-practice` repository, go to **Settings → Collaborators**.
2. Invite a classmate as a collaborator.
3. Ask your classmate to open the repository in the IDE and add a file called `docs/README.md` with one sentence describing what kind of documents will be stored there.
4. Look at the commit history. Whose name appears next to each commit? What does this tell you about accountability in a shared project?

---

## 4. GitHub Versioning, Forks, Pull Requests, Reviews, and Merging

### 4.1 Key Concepts and Definitions

| Term | Definition |
|------|------------|
| **Version control** | The practice of tracking and managing changes to files over time so that any previous state can be recovered. |
| **Commit history** | The full record of every commit ever made to a repository, including who made it, when, and the message they wrote. |
| **Diff** | A display of the exact lines added (shown in green) and removed (shown in red) between two versions of a file. |
| **Branch** | An independent line of development. The default is `main`. Creating a new branch lets you experiment without touching the stable version. |
| **Fork** | A personal copy of someone else's repository, stored in your own GitHub account. Forking is used when you do not have write permission to the original repository but want to propose changes. |
| **Pull request (PR)** | A formal proposal to merge changes from one branch (or fork) into another. The name comes from asking the repository owner to "pull" your changes in. A PR provides a space for discussion and review before any changes are accepted. |
| **Review** | Feedback left by a collaborator on a pull request. Reviewers can approve the changes, request modifications, or leave comments on specific lines. |
| **Merge** | The act of integrating changes from one branch into another, completing a pull request. After merging, the changes become part of the target branch (usually `main`). |
| **Merge conflict** | A situation where two branches have changed the same part of the same file in incompatible ways. Git cannot merge automatically and asks a human to decide which version to keep. |
| **Revert** | Undoing a previous commit by creating a new commit that reverses its changes. This preserves the full history rather than erasing it. |

---

### 4.2 A Typical Collaborative Workflow

Below is the step-by-step workflow that a public health research team might follow when one member wants to update a shared analysis file.

```
┌─────────────────────────────────────────────────────────────────┐
│                      Collaborative Workflow                      │
│                                                                 │
│  1. Create a branch       →  safe workspace for your changes    │
│  2. Make & commit changes →  edit files, save with messages     │
│  3. Open a pull request   →  propose merging into main          │
│  4. Team reviews the PR   →  comment, suggest, approve          │
│  5. Address feedback      →  make more commits on the branch    │
│  6. Merge the PR          →  changes enter main                 │
│  7. Delete the branch     →  keep the repository tidy           │
└─────────────────────────────────────────────────────────────────┘
```

#### Step 1 — Create a Branch

On GitHub.com, open your repository and click the branch dropdown (currently showing `main`). Type a new branch name such as `update-data-dictionary` and press Enter. All changes you make will now live on this branch.

In the GitHub IDE, click the branch name in the bottom-left status bar to create or switch branches.

> **Naming branches:** Use short, descriptive names in lowercase with hyphens: `add-county-shapefiles`, `fix-age-variable-coding`, `draft-methods-section`.

#### Step 2 — Make and Commit Changes

Open the GitHub IDE on your new branch and edit files. Follow the same commit practices from Section 3.2.

#### Step 3 — Open a Pull Request

1. On GitHub.com, you will see a banner offering to compare and open a pull request for your recently pushed branch. Click it.
2. Alternatively, go to the **Pull requests** tab and click **New pull request**.
3. Set the **base** branch (where changes will go — usually `main`) and the **compare** branch (your feature branch).
4. Write a clear **title** and **description**:
   - What did you change?
   - Why did you change it?
   - Is there anything reviewers should pay special attention to?
5. Assign **reviewers** from your team.
6. Click **Create pull request**.

#### Step 4 — Review a Pull Request

As a reviewer:

1. Open the pull request and click the **Files changed** tab.
2. Read through the diff (green = added lines, red = removed lines).
3. Click the **+** icon next to any line to leave an inline comment.
4. Use **Review changes** to write an overall summary and choose:
   - **Comment** — general feedback, no decision yet.
   - **Approve** — you are satisfied with the changes.
   - **Request changes** — the author must address your concerns before merging.

#### Step 5 — Address Feedback

The author makes additional commits on the same branch in response to reviewer comments. Each new commit automatically appears in the pull request thread, creating a transparent record of the conversation.

#### Step 6 — Merge the Pull Request

Once the required reviewers have approved:

1. Click **Merge pull request**.
2. Choose **Create a merge commit** (the default) to preserve the full history of the branch.
3. Click **Confirm merge**.

The changes are now part of `main`.

#### Step 7 — Delete the Branch

GitHub offers a **Delete branch** button immediately after merging. Deleting merged branches keeps the repository tidy. The history is not lost — it is preserved in the commit log.

---

#### Working with Forks

Forking is used when you want to contribute to a repository you do not own (e.g., a shared resource maintained by a different research group, or an open-source data-cleaning tool).

1. On the repository page, click **Fork** (top-right corner).
2. GitHub creates a full copy in your account.
3. Open your fork in the IDE and make changes.
4. Open a pull request **from your fork back to the original repository**. GitHub handles cross-repository pull requests automatically.

> **Forks vs. branches:** Use a *branch* when you are a collaborator with write access. Use a *fork* when you are contributing to a repository you do not own.

---

### 4.3 Exercises: Versioning and Collaboration

**Exercise 4.1 — Version History as an Audit Trail**

1. Open any repository you have been editing and navigate to **Repository → Commits** on GitHub.com.
2. Click on any commit. You will see the diff — every line added or removed in that snapshot.
3. Answer the following questions in a short paragraph:
   - What information does each commit record automatically (without you typing it)?
   - How could a commit history serve as an audit trail for a regulatory agency reviewing your data management practices?
   - What would you have lost if you had simply saved over the file without version control?

---

**Exercise 4.2 — Branch, Edit, and Pull Request**

Working in your `ph-data-practice` repository:

1. Create a new branch called `add-data-dictionary`.
2. On that branch, create the file `data/processed/data_dictionary.md` with a table defining at least five variables from your imaginary dataset (variable name, type, description, units if applicable).
3. Commit the new file with a descriptive message.
4. Open a pull request to merge `add-data-dictionary` into `main`.
5. Write a PR description that explains what the data dictionary contains and why it is needed.
6. Assign your classmate as a reviewer.

---

**Exercise 4.3 — Conduct a Review**

As the reviewer for your classmate's pull request from Exercise 4.2:

1. Open the **Files changed** tab.
2. Leave at least two inline comments: one asking a clarifying question and one suggesting a specific improvement.
3. Submit your review with **Request changes**.
4. Switch roles: address your own reviewer's comments by making an additional commit on the branch.
5. Ask your reviewer to re-examine and **Approve** the pull request.
6. Merge the pull request and delete the branch.

*Reflection:* How does this workflow differ from emailing a Word document back and forth with "tracked changes"? What advantages does it offer for a multi-site research team?

---

**Exercise 4.4 — Fork and Contribute**

Your instructor has set up a shared class repository called `class-resources` (URL provided separately).

1. **Fork** the repository to your GitHub account.
2. In your fork, navigate to `resources/student-introductions/`.
3. Create a new file named `[your-github-username].md` and write 2–3 sentences introducing yourself and your research interests.
4. Commit the file.
5. Open a pull request from your fork to the original `class-resources` repository.
6. Write a clear PR title and description.

*The instructor will review and merge your pull request, giving you the experience of the full open-source contribution workflow.*

---

**Exercise 4.5 — Recovering from a Mistake**

This exercise demonstrates how version control protects you from accidental data loss.

1. In your `ph-data-practice` repository on the `main` branch, open `data/README.md` in the GitHub IDE.
2. Delete all the text and replace it with "Oops — wrong file."
3. Commit with the message `Accidental deletion`.
4. Now recover the previous version:
   - On GitHub.com, go to the **Commits** history for `data/README.md` (click the file, then click **History**).
   - Open the commit just before your accidental deletion.
   - Click **Browse files** to see the repository at that point in time.
   - Copy the content of the original `data/README.md`.
   - Return to the current repository, open the file in the IDE, paste the original content, and commit with the message `Restore data README after accidental deletion`.
5. Confirm the file is restored correctly.

*Reflection:* Without version control, what would you have had to do to recover this file?

---

## 5. Putting It All Together: A Public Health Scenario

**Scenario:** You are the data manager for a three-year, five-site study of postpartum depression screening in community health centers. You have a team of four researchers across two universities, an IRB to satisfy, and a funder requiring annual progress reports.

**Task:** Using only GitHub.com and the GitHub IDE (no software installation), design and implement the following:

1. **Repository setup** (5 pts)  
   Create a private GitHub repository named `ppd-screening-study`. Invite all team members as collaborators with appropriate permission levels (discuss: should everyone have write access, or only some?).

2. **Folder structure** (10 pts)  
   Implement a folder structure that accommodates:
   - Raw data from five sites, kept separate by site
   - A merged, cleaned dataset
   - IRB documents (protocol, amendments, approvals) for each university
   - Screening instruments in English and Spanish
   - R analysis scripts
   - Annual reports for Years 1, 2, and 3
   - A data dictionary  
   Add a `README.md` to every folder.

3. **Branching and pull requests** (10 pts)  
   - One team member creates a branch to add the Year 1 annual report draft.
   - A second team member reviews the pull request, leaves two comments, and requests one change.
   - The first team member addresses the change and commits.
   - The second team member approves and the PR is merged.  
   Screenshot (or share a link to) the merged pull request showing the review conversation.

4. **Audit trail** (5 pts)  
   Write a one-page memo to your IRB explaining how your GitHub repository serves as a data management audit trail. Address: who can access the data, how changes are tracked, and how you would recover a file that was accidentally modified.

---

## 6. Quick-Reference Glossary

| Term | Plain-language definition |
|------|--------------------------|
| **Branch** | A parallel workspace where you can make changes without affecting the main version of the project. |
| **Clone** | A complete copy of a repository on your computer (advanced use). |
| **Collaborator** | Someone invited to contribute to your repository. |
| **Commit** | A saved snapshot of changes, with a descriptive message. Like a checkpoint in a video game. |
| **Commit history** | The full record of every commit — who changed what, when, and why. |
| **Diff** | A side-by-side or line-by-line comparison showing exactly what changed between two versions. |
| **File path** | The address of a file within a folder hierarchy, e.g., `data/raw/survey.csv`. |
| **Fork** | Your personal copy of someone else's repository, hosted in your own GitHub account. |
| **Git** | The underlying version-control software that tracks changes. |
| **GitHub** | The website and service that hosts Git repositories and adds collaboration tools. |
| **GitHub IDE** | GitHub's browser-based file editor; open it by pressing `.` on any repository page. |
| **Main branch** | The primary, stable branch of a repository. |
| **Merge** | Combining changes from one branch into another. |
| **Merge conflict** | When two branches change the same lines incompatibly; a human must resolve it. |
| **Organization** | A shared GitHub account for a team or institution. |
| **Pull request (PR)** | A formal proposal to merge changes, with a built-in space for review and discussion. |
| **README** | A Markdown file that explains a folder's or repository's contents. |
| **Repository (repo)** | A project folder whose complete history of changes is tracked by Git. |
| **Review** | Structured feedback on a pull request — approve, comment, or request changes. |
| **Revert** | Undoing a past commit by creating a new commit that reverses it. |
| **Version control** | A system that records changes to files over time so any earlier state can be retrieved. |

---

*This document is part of the **DataSciWithAI** learning resources. Feedback and corrections are welcome via pull request.*
