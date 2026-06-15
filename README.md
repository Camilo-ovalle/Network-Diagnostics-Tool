# 🛠️ Network Diagnostic Tool

**Network Diagnostic Tool** is an automated CMD script that runs common network tests for different campaigns quickly and in an organized way. Its goal is to reduce diagnosis time during critical events and standardize the collection of technical network information.

## 📌 Objective

Develop and implement an automated diagnostic tool to reduce response times during critical events across multiple campaigns, making it easier to generate technical network logs.

---

## 📁 Repository Contents

- `Network Diagnostic Tool.bat`: main script, ready to run.
- `README.md`: this document.

---

## ⚙️ System Requirements

- Windows 10 or later (compatible with Windows 11 24H2 / 25H2)
- CMD access (no administrator privileges required)
- Network connection

---

## 🚀 How to Use

1. **Run the script**

   - Double-click `Network Diagnostic Tool.bat`.

2. **Select a campaign**

   - Choose a campaign from the menu by number.
     ![menu screenshot](/images/tool_menu_1.png)

3. **Choose a destination**

   - Select the site or tool you want to diagnose.
     ![destination screenshot](/images/tool_menu_2.png)

4. **Run diagnostics**

   - The script will automatically run the following commands:
     - `ipconfig /all`
     - `ping [url]`
     - `tracert -h 15 [url]`
     - `nslookup [url]`

5. **Results**
   - Results are saved automatically to a `.txt` file on the Desktop.
   - The exact file path is shown on screen and the file opens in Notepad.

---

## 📂 Log File Location Example

- **_C:\Users\username\Desktop\logs_google_com_\<date\>.txt_**

![log path screenshot](/images/tool_patch.png)

---

## ✏️ How to Add or Remove Campaigns

All campaign and destination settings live in the **CONFIG** section at the top of `Network Diagnostic Tool.bat`. It is the **only part you need to edit**.

```bat
set "CAMPAIGN_COUNT=7"          <- total number of campaigns (update this)

set "CAMP_1_NAME=Campaign 1"    <- name shown in the main menu
set "CAMP_1_LINKS=google.com cloudflare.com"   <- space-separated URLs
```

**To add a campaign:**
1. Copy an existing `CAMP_<n>_NAME` / `CAMP_<n>_LINKS` block.
2. Change the number to the next available one (e.g. `CAMP_8_NAME`).
3. Increase `CAMPAIGN_COUNT` by 1.

**To remove a campaign:**
1. Delete the corresponding block.
2. Decrease `CAMPAIGN_COUNT` by 1.
3. If there are gaps in the numbering, renumber the remaining blocks.

The script menus are generated automatically from these values — no other part of the file needs to be modified.
