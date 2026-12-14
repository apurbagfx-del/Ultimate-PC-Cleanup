# Ultimate-PC-Cleanup
A lightweight Windows PC cleanup tool that removes temporary files, empties the Recycle Bin, flushes DNS, cleans Windows components, resets Windows Update cache, and shuts down WSL — all with a single batch script.




# Ultimate PC Cleanup v2.0

A simple yet powerful Windows cleanup utility built with Batch scripting. Clean temporary files, free up storage space, maintain Windows components, and perform essential system cleanup tasks with a single script.

## 🚀 Features

Ultimate PC Cleanup includes 7 automated cleanup operations:

| No. | Feature | Description |
|---|---|---|
| 01 | User Temp Cleanup | Removes temporary files from the current user's TEMP directory. |
| 02 | Windows Temp Cleanup | Removes temporary files from the Windows Temp directory. |
| 03 | Recycle Bin Cleanup | Empties the Windows Recycle Bin. |
| 04 | DNS Cache Flush | Clears the DNS resolver cache. |
| 05 | Windows Component Cleanup | Uses DISM to clean up Windows component storage. |
| 06 | Windows Update Cache Reset | Stops Windows Update services, removes the SoftwareDistribution folder, and restarts the services. |
| 07 | WSL Shutdown | Shuts down running Windows Subsystem for Linux instances. |

## ✨ Highlights

- One-click cleanup process.
- Simple and lightweight `.bat` file.
- Automatic administrator permission check.
- No additional software required.
- Uses built-in Windows utilities.
- Easy to run and understand.
- Displays cleanup progress in the terminal.

## 💻 Requirements

- Windows 10 / Windows 11.
- Administrator privileges.
- Windows PowerShell.
- DISM utility.
- Optional: Windows Subsystem for Linux (WSL).

## 📥 Installation

1. Download or clone this repository.
2. Locate the `CleanPC.bat` file.
3. Right-click the file.
4. Select **Run as administrator**.
5. Allow the cleanup process to execute.

## ⚙️ How It Works

The script automatically checks for administrator privileges before starting.

After successful permission verification, it executes all 7 cleanup operations sequentially.

Once the operations finish, it displays a completion message and waits for user input before closing.

## ⚠️ Important Notes

- Run the script as Administrator.
- Emptying the Recycle Bin permanently removes its contents.
- Temporary files may be deleted permanently.
- Windows Update cache is reset during execution.
- WSL instances will be shut down.
- Close important applications before running the script.
- Some files may remain if they are currently in use or Windows denies access.
- The completion message does not independently verify that every operation succeeded.

**Recommendation:** Save important files and close running applications before execution.

## 🔒 Safety & Transparency

This script uses built-in Windows commands and utilities to perform the listed cleanup operations.

It does not promise a specific performance improvement or storage recovery amount. Results depend on your system and the files available for cleanup.

Review the batch file before running it.

## 🛠️ Technology Used

- Windows Batch (.bat)
- Windows PowerShell
- DISM
- Windows Command-Line Utilities

## 📌 Project Information

| Property | Details |
|---|---|
| Project Name | Ultimate PC Cleanup |
| Version | 2.0 |
| File Type | Batch Script (.bat) |
| Platform | Windows |
| License | Not specified |

## 🤝 Contributions

Suggestions, bug reports, and improvements are welcome.

Feel free to fork this repository and contribute.

## 📄 License

No license has been specified yet. All rights reserved by the project owner unless a license is added.

---

**Ultimate PC Cleanup v2.0**

*Simple. Lightweight. Effective.*
