# Copilot Chat Conversation Export: Setting up Fabric and Codex application

**User:** @Bunshin-v2
**Thread URL:** https://github.com/copilot/c/83ce623e-9a15-4b02-ab0f-972255e5d898

## @Bunshin-v2

Help me identify what I need as a starter, to setup FABRIC, and furthermore, 

To classify and control and ensure all commands and possibilities and options are exactly how I want them, with my style and preferences. 

I am someone with a little experience vibe coding, and I need you to consider that, contemplating and perceiving all subject matters we are discussing as under technical specification and know-how and who still gets confused between fsh zsh bsh etc. || I need a meticulously crafted optimal user friendly set of instructions and POV hands-on setup and installation guidance, where whenever possible, and feasible, I would opt for (and require you to prepare) ''batteries-included / plug-n-play'' -style HAND-HOLDING WALKTHROUGH, DESCRIBING WHERE TO OPEN, WHERE TO CLICK, WHERE TO FIND, SHORTCUTS TO FIND, BEST PRACTICES, CATEGORIZING AND SHOWING HIERARCHICAL CATEGORICAL FOLDER STRUCTURING AND INFORMATION STRUCTURING, AND FLOWCHARTS AND WORKFLOW DIAGRAMS (ASCII SKETCHES CLEAR AND OPTIMIZED - UNLESS ANSI CAN BE MORE CLEAR AND IS PREFERRED WITH NEGLIGIBLE COST/ DIFFERENCE IN COMPATIBILITY - TBD) + these instructions and everything once fully mapped out should give me reminder/ refresher methods for using Daniel's Fabric, and how to invoke and use patterns, strategies and also I need you to help me set up CODEX APPLICATION, and 

Architecture-wise, ReAct patterns and MCP are becoming the default.

Orchestration tools like n8n and LangGraph are handling the chaos of real workflows.

DAGs, event triggers, the messy stuff that production demands.



## Copilot

Of course. I will provide a detailed, step-by-step guide to help you set up and use the `danielmiessler/Fabric` repository, tailored for someone who wants a structured, user-friendly, "batteries-included" experience. We will build your personal "cockpit" for interacting with these powerful AI patterns.

This guide will be broken down into clear, sequential phases. We will start with the absolute basics and progressively build a powerful, customized environment.

### **Phase 0: Understanding the Landscape**

Before we install anything, let's clarify what we're building. The goal is to take the collection of powerful AI prompts and organizational documents from the `Fabric` repository and make them easily accessible and usable for you.

**What is `danielmiessler/Fabric`?**
It's not a single application you run, but a **collection of text files and markdown documents** that contain sophisticated prompts, templates, and frameworks. Think of it as a library of recipes for getting high-quality results from AI. The files you've provided from the repository are examples of these "recipes".

**What We Will Build:**
We will create a structured environment on your computer that allows you to easily find, use, and customize these patterns. The architecture will look like this:

```ascii
      +--------------------------------+
      |       YOUR COMPUTER (PC)       |
      |                                |
      |   +--------------------------+ |
      |   |    TERMINAL (PowerShell) | |  <-- Your main "cockpit"
      |   |                          | |
      |   |   +--------------------+ | |
      |   |   |   FABRIC FOLDER    | | |  <-- Where all the patterns live
      |   |   |  (Your local copy) | | |
      |   |   +--------------------+ | |
      |   |                          | |
      |   +--------------------------+ |
      |                                |
      +--------------------------------+
```

---

### **Phase 1: Setting Up Your "Cockpit" (The Terminal)**

Your primary tool will be the terminal. Let's get the right one set up on Windows.

**1. Install Windows Terminal (If you don't have it):**
This is a modern terminal application that can host different command-line tools (like PowerShell, which we'll use).
*   **Action:**
    1.  Press the **Windows Key**.
    2.  Type `Microsoft Store` and open it.
    3.  Search for `Windows Terminal`.
    4.  Click **Install**. It's free.

**2. Understanding Shells (PowerShell vs. Bash/Zsh):**
You mentioned `fsh`, `zsh`, `bsh`. Let's clarify:
*   **PowerShell:** This is the modern, powerful, default command-line shell for Windows. **We will use this.** It's already installed on Windows 10/11.
*   **Bash/Zsh:** These are popular shells for Linux and macOS. They can be used on Windows via a tool called "Windows Subsystem for Linux" (WSL), but for a simple, native setup, we'll stick with PowerShell.

From now on, whenever I mention "open your terminal," I mean **open Windows Terminal, which will run PowerShell by default.**

---

### **Phase 2: Getting the Fabric Repository**

Now, let's get a local copy of `danielmiessler/Fabric` onto your computer. We'll use `git`, which is the standard tool for downloading and managing code repositories.

**1. Install Git for Windows:**
*   **Action:**
    1.  Open your web browser and search for `git for windows`.
    2.  Go to the official site (`git-scm.com`).
    3.  Download and run the installer.
    4.  **Important:** During installation, accept all the default settings. It's perfectly configured out of the box.

**2. Clone the Fabric Repository:**
*   **Action:**
    1.  Open **Windows Terminal**.
    2.  First, let's navigate to your main user folder. Type this command and press Enter:
        ```powershell
        cd ~
        ```
    3.  Now, we'll create a dedicated folder for your projects. Type this and press Enter:
        ```powershell
        mkdir Projects
        ```
    4.  Move into that new folder. Type this and press Enter:
        ```powershell
        cd Projects
        ```
    5.  Now, use `git` to download (clone) the repository. Copy and paste this exact command and press Enter:
        ```powershell
        git clone https://github.com/danielmiessler/Fabric.git
        ```

You will see some text as it downloads. Once it's done, you will have a new folder named `Fabric` inside your `C:\Users\YourUsername\Projects` directory.

**3. Explore the Fabric Folder:**
*   **Action:**
    1.  In your terminal, type `cd Fabric` and press Enter to move into the new folder.
    2.  Type `ls` (short for "list") and press Enter. You will see the contents of the repository, including the `chrisroyse-usefulprompts` directory.

You have now successfully set up the raw materials!

---

### **Phase 3: Building Your "Codex Application"**

The "Codex Application" isn't a piece of software you install, but a **systematic way of using the patterns** from Fabric. We will make it easy to find and use them from your terminal.

**1. Install a Better File Viewer (for the Terminal):**
The `ls` command is basic. Let's install a tool that gives you a nice, interactive, tree-like view of your files.
*   **Action:**
    1.  Open **Windows Terminal**.
    2.  We need to install a package manager for Windows called `winget`. It should already be on Windows 11. Let's install a tool called `btm` (bottom) for a better file viewer experience.
    3.  Type the following command and press Enter:
        ```powershell
        winget install -e --id NavidZ.btm
        ```
        (If `winget` is not found, you can get it from the Microsoft Store by installing "App Installer").
    4.  Close and reopen your terminal.
    5.  Navigate back to your Fabric folder: `cd ~\Projects\Fabric`
    6.  Run `btm`. You will see a much nicer, interactive view of your files. You can navigate with the arrow keys and press `q` to quit.

**2. Creating Your First "Pattern Launcher":**
Let's create a simple way to view a specific pattern. We'll make a shortcut (an "alias") to open the `sherlock-holmes.md` pattern.

*   **Action:**
    1.  First, we need to find the location of your PowerShell profile file. This file runs every time you open a terminal, and it's where we can store our custom shortcuts. Type this in the terminal:
        ```powershell
        notepad $PROFILE
        ```
    2.  It might say the file doesn't exist and ask if you want to create it. Click **Yes**.
    3.  An empty Notepad window will open. This is your personal PowerShell startup script.
    4.  Add the following lines to the file. This creates a simple function and an alias.

        ```powershell
        # Function to view a specific Fabric pattern
        function Show-Pattern {
            param (
                [string]$PatternName
            )
            # This is the full path to your Fabric directory's useful prompts
            $PatternPath = "$HOME\Projects\Fabric\chrisroyse-usefulprompts\$PatternName"
            
            # Check if the file exists before trying to show it
            if (Test-Path $PatternPath) {
                Get-Content $PatternPath | Out-Host -Paging
            } else {
                Write-Host "Pattern '$PatternName' not found." -ForegroundColor Red
            }
        }

        # Create a simple alias (shortcut) for the Sherlock Holmes pattern
        Set-Alias -Name holmes -Value "Show-Pattern sherlock-holmes.md"
        ```

    5.  Save the file (Ctrl + S) and close Notepad.
    6.  **Close and reopen your Windows Terminal.** This is crucial for the new settings to load.
    7.  Now, simply type `holmes` and press Enter. The contents of the `sherlock-holmes.md` file will be displayed directly in your terminal, page by page! You can press `q` to exit the view.

Congratulations, you've just built the first piece of your "Codex Application"! You can now add more aliases for other patterns you use frequently. For example, to add a shortcut for `SAPPO.md`, you would add this line to your profile file:

```powershell
Set-Alias -Name sappo -Value "Show-Pattern SAPPO.md"
```

### **Phase 4: Understanding the Orchestrator Model**

The image you sent shows an "Orchestrator" model. In our setup, **YOU are the Orchestrator**. The AI (like me), the terminal, and the Fabric patterns are your tools.

Here’s how the diagram maps to your new workflow:

```ascii
+--------------------------------+
|      YOU (The Orchestrator)    |
|      (Human in the loop)       |
+--------------------------------+
     |          |           |
     |          |           |
     ▼          ▼           ▼
+----------+ +-----------+ +-------------+
| DASHBOARD| | SESSIONS  | | WORKSPACES  |
|(Your     | |(Your Chat | |(Your Project|
| Terminal)| | with AI)  | | Folder)     |
+----------+ +-----------+ +-------------+
```

*   **Orchestrator (You):** You decide what task to perform.
*   **Dashboard (Your Terminal):** This is your command center where you launch patterns (`holmes`, `sappo`) and manage files.
*   **Sessions (Your Chat with an AI):** When you need to use a pattern, you'll copy it from your terminal and paste it into your chat with an AI like me.
*   **Workspaces (Your `Projects/Fabric` folder):** This is where your tools and materials are stored.

This model keeps you in full control, using the AI as a powerful engine and the terminal as your control panel. It avoids the "chaos of real workflows" by providing a clear, manual, and structured process. This is the essence of moving from "vibe-based" coding to disciplined engineering.
