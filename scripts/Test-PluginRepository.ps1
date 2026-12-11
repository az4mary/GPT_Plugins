#Requires -Version 5.1
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Assert-True($Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}

function Read-Json([string]$Path) {
    Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json
}

function Resolve-Local([string]$Base, [string]$Relative) {
    Assert-True ($Relative -match '^\./' -and $Relative -notmatch '(^|/)\.\.(/|$)|\\') "Invalid package path: $Relative"
    Join-Path $Base $Relative.Substring(2)
}

function Test-Png([string]$Path, [int]$Size) {
    $bytes = [IO.File]::ReadAllBytes($Path)
    Assert-True ($bytes.Length -ge 33) "Truncated PNG: $Path"
    Assert-True ([BitConverter]::ToString($bytes, 0, 16) -eq '89-50-4E-47-0D-0A-1A-0A-00-00-00-0D-49-48-44-52') "Invalid PNG header: $Path"
    $width = [int]$bytes[16]*16777216 + [int]$bytes[17]*65536 + [int]$bytes[18]*256 + [int]$bytes[19]
    $height = [int]$bytes[20]*16777216 + [int]$bytes[21]*65536 + [int]$bytes[22]*256 + [int]$bytes[23]
    Assert-True ($width -eq $Size -and $height -eq $Size) "Expected ${Size}x${Size} PNG: $Path"
}

$root = Split-Path -Parent $PSScriptRoot
$market = Read-Json (Join-Path $root '.agents/plugins/marketplace.json')
Assert-True (@($market.plugins).Count -gt 0) 'Marketplace contains no plugins.'
$seen = @{}
foreach ($entry in $market.plugins) {
    Assert-True ($entry.source.source -eq 'local') "Unsupported source: $($entry.name)"
    Assert-True (-not $seen.ContainsKey($entry.name)) "Duplicate entry: $($entry.name)"
    $seen[$entry.name] = $true
    $package = Resolve-Local $root $entry.source.path
    $manifest = Read-Json (Join-Path $package 'plugin.json')
    Assert-True ($manifest.'$schema' -eq 'https://agent-plugins.org/schemas/1.0.0/plugin.schema.json') 'Unexpected plugin schema.'
    Assert-True ($manifest.name -ceq $entry.name -and $manifest.name -cmatch '^[a-z0-9]+(-[a-z0-9]+)*$') 'Manifest and marketplace names do not match or are invalid.'
    Assert-True ($manifest.version -match '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$') 'Expected a semantic version.'
    Assert-True (-not [string]::IsNullOrWhiteSpace($manifest.description)) 'Missing plugin description.'
    $interface = $manifest.extensions.'com.openai'.interface
    Test-Png (Resolve-Local $package $interface.composerIcon) 512
    Test-Png (Resolve-Local $package $interface.logo) 1024

    $skills = @(Get-ChildItem -LiteralPath (Join-Path $package 'skills') -Directory)
    Assert-True ($skills.Count -gt 0) "No skills found in $($entry.name)."
    foreach ($skill in $skills) {
        $file = Join-Path $skill.FullName 'SKILL.md'
        $body = (Get-Content -LiteralPath $file -Raw -Encoding UTF8) -replace '\r\n', "`n"
        $front = [regex]::Match($body, '(?s)\A---\n(.*?)\n---\n(\S|\s)+')
        Assert-True ($front.Success) "Missing front matter or body: $file"
        $expected = [regex]::Escape($skill.Name)
        Assert-True ($front.Groups[1].Value -cmatch "(?m)^name: ${expected}$") "Invalid skill name: $file"
        Assert-True ($front.Groups[1].Value -match '(?m)^description: +\S') "Missing description: $file"
        foreach ($link in [regex]::Matches($body, '\]\((references/[^)]+)\)')) {
            $path = Resolve-Local $skill.FullName ('./' + $link.Groups[1].Value)
            Assert-True (Test-Path -LiteralPath $path -PathType Leaf) "Missing skill reference: $path"
        }
        foreach ($csv in Get-ChildItem -LiteralPath $skill.FullName -Filter '*.csv' -File -Recurse) {
            $fields = (Get-Content -LiteralPath $csv.FullName -TotalCount 1 -Encoding UTF8) -split ','
            Assert-True ($fields.Count -gt 1 -and @($fields | Where-Object { $_ -cnotmatch '^[a-z][a-z0-9_]*$' }).Count -eq 0) "Invalid CSV header: $($csv.FullName)"
            Assert-True (@($fields | Sort-Object -Unique).Count -eq $fields.Count) "Duplicate CSV columns: $($csv.FullName)"
        }
    }
    $cases = @(Read-Json (Join-Path $package 'qa/smoke-tests.json'))
    Assert-True ($cases.Count -gt 0) 'No smoke-test definitions.'
    $caseIds = @{}
    foreach ($case in $cases) {
        Assert-True ($case.id -match '^\S+$' -and -not $caseIds.ContainsKey($case.id) -and $case.prompt -match '\S' -and @($case.expect).Count -gt 0) 'Invalid or duplicate smoke-test definition.'
        $caseIds[$case.id] = $true
    }
    Write-Host "Validated $($manifest.name) $($manifest.version): $($skills.Count) skills and $($cases.Count) smoke-test definitions."
}
