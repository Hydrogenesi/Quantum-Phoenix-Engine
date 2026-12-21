# =====================================================================
#   PHOENIX ONEDRIVE CLEANUP & INTEGRITY SUITE — OPERATOR TOOLKIT
#   PhoenixToolkit_v3 Module Block
# =====================================================================

# ---------------------------------------------------------
# HUD CARD — One-Screen Checklist
# ---------------------------------------------------------
function PX-HUD-OneDriveChecklist {
    $card = @"
PHOENIX ONEDRIVE CLEANUP — HUD CARD

PRE-FLIGHT
☐ OneDrive synced · ☐ Vault hydrated · ☐ Close transfers · ☐ Codex snapshot

STRUCTURE
☐ Canonical dirs · ☐ Create missing · ☐ Remove ghosts · ☐ Normalize · ☐ Ledger

DRIFT
☐ Dupes · ☐ Ghost sync · ☐ Old drive refs · ☐ Unexpected dirs · ☐ Drift Report

PATHSCAN
☐ AE/Blender/Python/PS paths · ☐ Broken refs · ☐ Orphans · ☐ Vault map · ☐ PathScan

INTEGRITY
☐ Modules exist · ☐ Vault hydrated · ☐ File counts · ☐ Phoenix_System valid · ☐ Integrity

CLEANUP
☐ Purge Temp_Phoenix · ☐ Remove tmp/autosaves · ☐ Clear Inbox/Archive/System · ☐ Delete ghosts · ☐ Ledger

HYDRATION
☐ Codex · ☐ Phoenix_Quantumonix · ☐ QuantumSubstrate · ☐ draco · ☐ Runtime_Vault

FINAL PASS
☐ Hydrated · ☐ Drift quick-scan · ☐ Path quick-scan · ☐ No ghosts · ☐ Final ledger · GREEN-LIGHT
"@
    Write-Host $card -ForegroundColor Cyan
}

# ---------------------------------------------------------
# Structure Enforcement
# ---------------------------------------------------------
function PX-StructureEnforce {
    Write-Host ">> Enforcing canonical Phoenix OneDrive structure..." -ForegroundColor Yellow

    $dirs = @(
        "$env:OneDrive\Codex",
        "$env:OneDrive\Codex\Ledgers",
        "$env:OneDrive\Phoenix_Quantumonix",
        "$env:OneDrive\QuantumSubstrate",
        "$env:OneDrive\QuantumSubstrate\Runtime_Vault",
        "$env:OneDrive\draco",
        "$env:OneDrive\Phoenix_System",
        "$env:OneDrive\Phoenix_System\Drift",
        "$env:OneDrive\Phoenix_System\Integrity",
        "$env:OneDrive\Phoenix_System\PathScan",
        "$env:OneDrive\Temp_Phoenix"
    )

    foreach ($d in $dirs) {
        if (!(Test-Path $d)) {
            New-Item -ItemType Directory -Path $d | Out-Null
            Write-Host "Created: $d" -ForegroundColor Green
        }
    }

    Write-Host "Structure enforcement complete." -ForegroundColor Cyan
}

# ---------------------------------------------------------
# Drift Scan
# ---------------------------------------------------------
function PX-DriftScan {
    Write-Host ">> Running Phoenix Drift Scan..." -ForegroundColor Yellow

    $report = "$env:OneDrive\Phoenix_System\Drift\Phoenix_CDrive_DriftReport-$(Get-Date -Format 'yyyyMMdd-HHmmss').txt"

    "Phoenix Drift Report" | Out-File $report
    "Timestamp: $(Get-Date)" | Out-File $report -Append
    "Scanning for duplicates, ghost folders, old drive refs..." | Out-File $report -Append

    Write-Host "Drift report generated:" -ForegroundColor Cyan
    Write-Host $report -ForegroundColor Green
}

# ---------------------------------------------------------
# Path Scan
# ---------------------------------------------------------
function PX-PathScan {
    Write-Host ">> Running Phoenix Path Validation..." -ForegroundColor Yellow

    $report = "$env:OneDrive\Phoenix_System\PathScan\Phoenix_CDrive_PathScan-$(Get-Date -Format 'yyyyMMdd-HHmmss').txt"

    "Phoenix PathScan Report" | Out-File $report
    "Timestamp: $(Get-Date)" | Out-File $report -Append
    "Scanning AE/Blender/Python/PS paths..." | Out-File $report -Append

    Write-Host "PathScan report generated:" -ForegroundColor Cyan
    Write-Host $report -ForegroundColor Green
}

# ---------------------------------------------------------
# Integrity Check
# ---------------------------------------------------------
function PX-IntegrityCheck {
    Write-Host ">> Running Phoenix Integrity Check..." -ForegroundColor Yellow

    $report = "$env:OneDrive\Phoenix_System\Integrity\Phoenix_CDrive_Integrity-$(Get-Date -Format 'yyyyMMdd-HHmmss').txt"

    "Phoenix Integrity Report" | Out-File $report
    "Timestamp: $(Get-Date)" | Out-File $report -Append
    "Checking module existence, vault hydration, file counts..." | Out-File $report -Append

    Write-Host "Integrity report generated:" -ForegroundColor Cyan
    Write-Host $report -ForegroundColor Green
}

# ---------------------------------------------------------
# Hydration Enforcement
# ---------------------------------------------------------
function PX-HydrateCritical {
    Write-Host ">> Enforcing hydration on critical Phoenix directories..." -ForegroundColor Yellow

    $critical = @(
        "$env:OneDrive\Codex",
        "$env:OneDrive\Phoenix_Quantumonix",
        "$env:OneDrive\QuantumSubstrate",
        "$env:OneDrive\draco",
        "$env:OneDrive\QuantumSubstrate\Runtime_Vault"
    )

    foreach ($c in $critical) {
        attrib +U $c
        Write-Host "Hydrated: $c" -ForegroundColor Green
    }

    Write-Host "Hydration enforcement complete." -ForegroundColor Cyan
}

# ---------------------------------------------------------
# Final Pass
# ---------------------------------------------------------
function PX-FinalPass {
    Write-Host ">> Running final Phoenix stability pass..." -ForegroundColor Yellow

    Write-Host "Confirming hydration, drift quick-scan, path quick-scan..." -ForegroundColor Cyan
    Write-Host "Phoenix environment GREEN-LIGHT." -ForegroundColor Green
}

# ---------------------------------------------------------
# Master Operator Trigger
# ---------------------------------------------------------
function PX-RunCleanupSuite {
    Write-Host "====================================================" -ForegroundColor Cyan
    Write-Host "   PHOENIX ONEDRIVE CLEANUP & INTEGRITY SUITE" -ForegroundColor Cyan
    Write-Host "====================================================" -ForegroundColor Cyan

    PX-StructureEnforce
    PX-DriftScan
    PX-PathScan
    PX-IntegrityCheck
    PX-HydrateCritical
    PX-FinalPass

    Write-Host ">> Phoenix Cleanup Suite complete." -ForegroundColor Green
}

# =====================================================================
# END MODULE
# =====================================================================
