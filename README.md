# 🔒 BitLocker Rightmenu Lock by Zulali

Add a UAC-free Lock Drive option to the File Explorer right-click
menu for unlocked BitLocker drives.

---

## 📋 Overview

BitLocker Rightmenu Lock adds a right-click context menu entry for
locking BitLocker-protected drives without triggering a UAC prompt
each time. It pairs `Lock Installer.cmd` and `Lock Uninstaller.cmd`
with registry files so you can enable or remove the feature cleanly.

---

## ✨ Features

- **⚡ UAC-Free Locking:** Locks unlocked BitLocker drives directly
  from the File Explorer right-click menu without UAC prompts.
- **🧩 Paired Registry Files:** Uses `Enable_BitLocker_Rightmenu_Lock.reg`
  and `Disable_BitLocker_Rightmenu_Lock.reg` for clean toggling.
- **🧹 Clean Uninstaller:** Removes the context menu entry and helper
  configuration via `Lock Uninstaller.cmd`.
- **✅ Clear Status Wording:** Reports `Feature installed successfully.`
  on setup, `Feature uninstalled successfully.` on removal, and
  `PowerShell failed with exit code %PS_EXIT%.` on errors.

---

## ⚙️ How It Works

1. **🔍 Pre-Check:** `Lock Installer.cmd` checks permissions and prints
   `Setting up UAC-Free BitLocker Rightmenu Lock Drive...` before
   applying changes.
2. **🔧 Registry Setup:** Applies `Enable_BitLocker_Rightmenu_Lock.reg`
   and configures the UAC-free lock command via PowerShell.
3. **✅ Install Complete:** Prints `Feature installed successfully.`
   above the closing divider line.
4. **🧹 Removal Flow:** `Lock Uninstaller.cmd` prints `Removing UAC-Free BitLocker Rightmenu Lock Drive...`, applies
   `Disable_BitLocker_Rightmenu_Lock.reg`, cleans up the task, and
   prints `Feature uninstalled successfully.`

---

## 📦 Contents

- 📄 `Lock Installer.cmd` (installs the right-click Lock Drive entry)
- 📄 `Lock Uninstaller.cmd` (removes the right-click entry)
- 📄 `Enable_BitLocker_Rightmenu_Lock.reg` (enables registry keys)
- 📄 `Disable_BitLocker_Rightmenu_Lock.reg` (removes registry keys)
- 📄 `LICENSE.txt` (separate MIT license file)
- 📄 `Readme.txt` (this documentation file)

---

## ▶️ Usage

1. 📂 Keep all script and `.reg` files together in the same folder.
2. ▶️ Run `Lock Installer.cmd` as Administrator and wait for `Feature installed successfully.`
3. 🖱️ Right-click any unlocked BitLocker drive in File Explorer
   and choose **Lock Drive**.
4. 🧹 **Removal:** Run `Lock Uninstaller.cmd` as Administrator and wait
   for `Feature uninstalled successfully.`

---

## 💻 Requirements

- 🪟 Windows 10 or Windows 11 with BitLocker support
- 💻 Windows PowerShell (built into Windows)
- 🛡️ Administrator privileges (required for install and removal)

---

## 📌 Notes

- ⚠️ Keep `Enable_BitLocker_Rightmenu_Lock.reg` and
  `Disable_BitLocker_Rightmenu_Lock.reg` in the same folder as the
  `.cmd` scripts.
- 💡 Locking a data drive closes open handles on that volume; save
  open files before locking.
- 📜 License terms are kept separately in `LICENSE.txt`.

---

## 🛠️ Troubleshooting

- **🔧 Non-zero exit message:** Check the code printed by `PowerShell failed with exit code %PS_EXIT%.` and confirm the script ran as
  Administrator.
- **🔧 Option missing on right-click:** Confirm the drive is protected
  by BitLocker and currently unlocked, then re-run `Lock Installer.cmd`.
- **🔧 Missing `.reg` file:** Keep both `.reg` files beside `Lock Installer.cmd` and `Lock Uninstaller.cmd`.

---

## ⚠️ Disclaimer

All materials provided here are offered **"as is"**, without warranty of any kind, express or implied, under the terms of the included MIT License.

- **Use at Your Own Risk:** Using or applying any of these materials may alter files, settings, or behavior. Always back up your important data and review documentation before use.
- **Limitation of Liability:** The author (Zulali) shall not be held liable for any data loss, damages, disruptions, or unintended consequences resulting from the use, misuse, or inability to use these materials.
- **No Affiliation:** All projects provided here are independent creations and are not affiliated with, endorsed by, or sponsored by any third parties.
- **Trademarks & Third-Party Components:** All product names, logos, and brands are property of their respective owners. Any bundled or referenced third-party components remain subject to their own respective licenses. Users are solely responsible for complying with all applicable third-party terms.

---

## 🏷️ About

```text
===================================================================
                   _____ _____ __    _____ __    __
                  |__   |  |  |  |  |  _  |  |  |  |
                  |   __|  |  |  |__|     |  |__|  |
                  |_____|_____|_____|__|__|_____|__|

PROJECT: BitLocker Rightmenu Lock
VERSION: v0.79 by Zulali 12/12/2026
===================================================================
```

### 📝 Changelog

- v0.79 (12/12/2026): Initial baseline release.

---

## 🖥️ Screenshots

![](./BitLocker%20Rightmenu%20Lock%20v0.79%20%5BInstaller%5D.png)

> **1. Lock Installer (`Installer.cmd`):** Configures the UAC-free BitLocker right-click option, confirms `Feature installed successfully.`, and notes how to right-click an unlocked `D:`, `E:`, or `F:` drive to select `"Lock Drive"`.

<br>

![](./BitLocker%20Rightmenu%20Lock%20v0.79%20%5BUninstaller%5D.png)

> **2. Lock Uninstaller (`Uninstaller.cmd`):** Removes the UAC-free BitLocker context menu option, confirms `Feature uninstalled successfully.`, and prompts a PC restart to complete uninstallation.
