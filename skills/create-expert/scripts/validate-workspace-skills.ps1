param(
    [string]$TargetDir = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$skills = Get-ChildItem -Path $TargetDir -Recurse -Filter 'SKILL.md' | Sort-Object FullName
if (-not $skills -or $skills.Count -eq 0) {
    Write-Output "NO SKILL.md FOUND UNDER: $TargetDir"
    exit 0
}

$names = @{}
$errors = @()
$warnings = @()

foreach ($file in $skills) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    $lines = (Get-Content -Path $file.FullName -Encoding UTF8).Count
    $dirName = $file.Directory.Name
    $rel = $file.FullName.Replace($TargetDir.TrimEnd('\', '/') + '\', '')

    if ($content -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {
        $errors += "Missing YAML frontmatter: $rel"
        continue
    }
    $fm = $Matches[1]
    $name = if ($fm -match '(?m)^name:\s*(.+?)\s*$') { $Matches[1].Trim() } else { '' }
    $desc = if ($fm -match '(?m)^description:\s*(.+?)\s*$') { $Matches[1].Trim() } else { '' }
    $dmi  = if ($fm -match '(?m)^disable-model-invocation:\s*(.+?)\s*$') { $Matches[1].Trim() } else { '-' }

    if ($name -notmatch '^[a-z0-9-]+$' -or $name.Length -gt 64) {
        $errors += "Invalid name '$name' in $rel (must match ^[a-z0-9-]+$, <=64 chars)"
    }
    if ($name -and $dirName -ne $name) {
        $warnings += "Directory name '$dirName' != frontmatter name '$name' in $rel"
    }
    if ($names.ContainsKey($name)) {
        $errors += "Duplicate skill name '$name': $rel and $($names[$name])"
    } else {
        $names[$name] = $rel
    }
    if (-not $desc -or $desc.Length -gt 1024) {
        $errors += "Invalid/empty description in $rel (len=$($desc.Length))"
    }
    if ($lines -ge 500) {
        $errors += "SKILL.md exceeds 500 lines ($lines): $rel"
    }

    # Verify one-level references/ and scripts/ links resolve
    [regex]::Matches($content, '\]\(((?:references|scripts)/[^)]+)\)') | ForEach-Object {
        $link = $_.Groups[1].Value
        $target = Join-Path $file.DirectoryName $link.Replace('/', '\')
        if (-not (Test-Path $target)) {
            $errors += "Broken link '$link' in $rel"
        }
    }

    # Guardrail for expert-* skills: ensure separation from task-worker generic receipt boilerplate
    if ($name -like 'expert-*' -and $content -notmatch 'task-worker') {
        $warnings += "Expert skill '$name' does not declare task-worker layering boundary: $rel"
    }

    Write-Output ("OK   | {0,-28} | lines={1,3} | desc={2,3} | manual={3,-5} | {4}" -f $name, $lines, $desc.Length, $dmi, $rel)
}

if ($warnings.Count -gt 0) {
    Write-Output "`n=== WARNINGS ==="
    $warnings | ForEach-Object { Write-Output "WARN | $_" }
}
if ($errors.Count -gt 0) {
    Write-Output "`n=== ERRORS ==="
    $errors | ForEach-Object { Write-Output "ERR  | $_" }
    exit 1
}
Write-Output ("`nPASSED: {0} skill(s) validated with 0 errors and {1} warning(s)." -f $skills.Count, $warnings.Count)
