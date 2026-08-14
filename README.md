# PowerShell Practice Scripts for Automation and System/Network Administration

A personal PowerShell training repository containing scripts for automation, file management, system and network administration, and more. Its purpose is to serve as a portfolio for recruiters and instructors, showcasing my skills as an aspiring IT professional.

---

## 📁 Repository Structure

```text
training-powershell-scripts/
│
├── Files/
│   └── Get-FolderReport.ps1            # File size analysis & custom reporting
│
├── Services/
│   └── Get-ServiceHealthReport.ps1     # Service health auditing & auto-restart remediation
│
├── System/
│   ├── BrightnessLevelAutomation.ps1  # Automated screen brightness control via WMI/CIM
│   └── Get-SystemHealthReport.ps1      # Disk space & OS health auditing via CIM
│
└── README.md                           # Repository documentation
```

---

## 🚀 Scripts Overview & Features

### 📂 File Management (`Files/`)
* **`Get-FolderReport.ps1`**
  * Analyzes files in a given folder and categorizes them (`Volumineux` vs `Léger`) based on custom size thresholds.
  * Outputs structured `[PSCustomObject]` items, making it fully pipeline-compatible with `Export-Csv`, `Where-Object`, or `Sort-Object`.

### ⚙️ Services & Process Auditing (`Services/`)
*  **`Get-ServiceHealthReport.ps1`**
  * Identifies automatic services that are unexpectedly stopped using CIM queries
  * Highlights critical system services with prioritized alerts.
  * Includes an optional -AutoRestart switch for automated service remediation with error capture.

### 🖥️ System & Hardware Automation (`System/`)
* **`Get-SystemHealthReport.ps1`**
  * Queries local drives using native CIM classes (`Win32_LogicalDisk`, `Win32_OperatingSystem`).
  * Calculates total size (GB), free space (GB), and free space percentage dynamically.
  * Assigns a health status (`Normal` or `Critical`) with customizable warning thresholds and robust `try/catch` error handling.

* **`BrightnessLevelAutomation.ps1`**
  * Automates screen brightness adjustments by querying and calling methods on WMI/CIM monitor classes (`WmiMonitorBrightness` / `WmiMonitorBrightnessMethods`).

---

## ⚙️ Key Technical Concepts Mastered

* **Advanced Functions:** `[CmdletBinding()]` for native `-Verbose` and `-ErrorAction` parameter handling.
* **Input Validation & Switches:** Parameter decorators like `[ValidateRange()]`, `[ValidateNotNullOrEmpty()]`, `[ValidateSet()]` and boolean `[switch]` parameters.
* **Hardware & OS Querying:** Native Windows management via `Get-CimInstance` and `Get-WmiObject`.
* **Error Handling:** Structured `try / catch` blocks with `-ErrorAction Stop` for reliable execution in production environments.

---

## 💡 Quick Usage Examples

* **1. Run System Health Audit with Verbose Logs**

```powershell
# Load the function into your PowerShell session
. .\System\Get-SystemHealthReport.ps1

# Execute health check with a custom 20% critical threshold
Get-SystemHealthReport -MinFreePercent 20 -Verbose
```

* **2. Audit and Auto-Restart Stopped Windows Services**
```powershell
# Load the function into PowerShell session
. .\Services\Get-ServiceHealthReport.ps1

# Initiate the function with AutoRestart parameter
Get-ServiceHealthReport -AutoRestart -Verbose
```

* **3. Analyze Folder and Export Report to CSV**
```powershell
# Load the function into your PowerShell session
. .\Files\Get-FolderReport.ps1

# Scan C:\Windows for files larger than 5MB and export directly to CSV
Get-FolderReport -Path 'C:\Windows' -SizeLimit 5MB | Export-Csv -Path 'C:\Temp\FolderReport.csv' -NoTypeInformation
```

* **4. Automate Screen Brightness via WMI/CIM**
```powershell
# Run the screen brightness adjustment script
.\System\BrightnessLevelAutomation.ps1
```

---

👤 **Author:** [Mand-ar](https://github.com/Mand-ar)
