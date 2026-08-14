# Training Practice Scripts

A personal training repository containing scripts for automation, file management, system and network administration, and more, in several languages. Its purpose is to serve as a portfolio for recruiters and instructors, showcasing my skills as an aspiring IT professional.

---

## 📁 Repository Structure

```text
training-scripts/
│
├── powershell/
│   ├── Files/
<<<<<<< HEAD
│   │   └── Get-FolderReport.ps1             # File size analysis & custom reporting
│   │
│   ├── Services/
│   │   └── Get-ServiceHealthReport.ps1      # Service health auditing & auto-restart remediation
│   │
│   └── System/
│       ├── BrightnessLevelAutomation.ps1    # Automated screen brightness control via CIM
│       └── Get-SystemHealthReport.ps1       # Disk space & OS health auditing via CIM
│
├── vbs/
│   └── Run-BrightnessSilent.vbs             # Silent background launcher for PowerShell scripts
│
└── README.md                                # Repository documentation
=======
│   │   └── Get-FolderReport.ps1            # File size analysis & custom reporting
│   │
│   ├── Services/
│   │   └── Get-ServiceHealthReport.ps1     # Service health auditing & auto-restart remediation
│   │
│   └── System/
│       ├── BrightnessLevelAutomation.ps1  # Automated screen brightness control via CIM
│       └── Get-SystemHealthReport.ps1      # Disk space & OS health auditing via CIM
│
├── vbs/
│   └── Run-BrightnessSilent.vbs            # Silent background launcher for PowerShell scripts
│
└── README.md                               # Repository documentation
>>>>>>> 4b055be422c86611bafd60d710dfcbcf01fc5bdf
```

---

## 🚀 Scripts Overview & Features

### 📂 File Management (`powershell/Files/`)

- **`Get-FolderReport.ps1`**
  - Analyzes files in a given directory and categorizes them (`Volumineux` vs `Léger`) based on custom size thresholds.
  - Outputs structured `[PSCustomObject]` items, fully compatible with pipeline commands like `Export-Csv`, `Where-Object`, or `Sort-Object`.

### ⚙️ Services Auditing & Remediation (`powershell/Services/`)

- **`Get-ServiceHealthReport.ps1`**
  - Identifies automatic Windows services that are unexpectedly stopped using CIM queries.
  - Highlights critical system services with prioritized alerts.
  - Features an optional `-AutoRestart` switch for automated service remediation with structured error logging.

### 🖥️ System & Hardware Automation (`powershell/System/`)

- **`Get-SystemHealthReport.ps1`**
  - Queries local disks and OS information via native CIM classes (`Win32_LogicalDisk`, `Win32_OperatingSystem`).
  - Calculates total storage (GB), free space (GB), and free space percentage dynamically.
  - Assigns health status (`Normal` or `Critique`) with configurable alert thresholds.
- **`BrightnessLevelAutomation.ps1`**
  - Automatically adjusts display brightness depending on AC power status and battery level via `WmiMonitorBrightnessMethods`.

### 🤫 Silent Execution Wrapper (`vbs/`)

- **`Run-BrightnessSilent.vbs`**
  - A lightweight VBScript wrapper leveraging `WScript.Shell` to execute PowerShell background tasks with zero console flash or UI popups (`SW_HIDE`).

---

## ⚙️ Key Technical Concepts Mastered

- **Advanced Functions:** `[CmdletBinding()]` for native `-Verbose` and `-ErrorAction` pipeline integration.
- **Input Validation & Switches:** Parameter decorators (`[ValidateRange()]`, `[ValidateNotNullOrEmpty()]`) and `[switch]` parameters.
- **Hardware & OS Querying:** Modern Windows administration using `Get-CimInstance` and `Invoke-CimMethod`.
- **Error Handling & Automation:** Structured `try / catch` blocks with `-ErrorAction Stop` and Task Scheduler event-based triggers.

---

## 💡 Quick Usage Examples

**1. Run System Health Audit with Verbose Output**

\```powershell
# Load the function into your PowerShell session
. .\powershell\System\Get-SystemHealthReport.ps1

# Execute health check with a custom 20% critical threshold
Get-SystemHealthReport -MinFreePercent 20 -Verbose
\```

**2. Audit and Auto-Restart Stopped Windows Services**

<<<<<<< HEAD
```powershell
# Load the function into your PowerShell session
. .\powershell\Services\Get-ServiceHealthReport.ps1

# Initiate the function with auto-remediation enabled
Get-ServiceHealthReport -AutoRestart -Verbose
```

**3. Analyze Folder and Export Report to CSV**

```powershell
# Load the function into your PowerShell session
=======
\```powershell
# Load the function into your PowerShell session
. .\powershell\Services\Get-ServiceHealthReport.ps1

# Initiate the function with auto-remediation enabled
Get-ServiceHealthReport -AutoRestart -Verbose
\```

**3. Analyze Folder and Export Report to CSV**

\```powershell
# Load the function into your PowerShell session
>>>>>>> 4b055be422c86611bafd60d710dfcbcf01fc5bdf
. .\powershell\Files\Get-FolderReport.ps1

# Scan C:\Windows for files larger than 5MB and export directly to CSV
Get-FolderReport -Path 'C:\Windows' -SizeLimit 5MB | Export-Csv -Path 'C:\Temp\FolderReport.csv' -NoTypeInformation
\```

**4. Trigger Silent Brightness Automation via VBScript**

<<<<<<< HEAD
```powershell
# Execute the silent wrapper (used by Windows Task Scheduler)
wscript.exe "C:\Github\training-scripts\vbs\Run-BrightnessSilent.vbs"
```
=======
\```powershell
# Execute the silent wrapper (used by Windows Task Scheduler)
wscript.exe "C:\Github\training-scripts\vbs\Run-BrightnessSilent.vbs"
\```
>>>>>>> 4b055be422c86611bafd60d710dfcbcf01fc5bdf

---

👤 **Author:** [Mand-ar](https://github.com/Mand-ar)