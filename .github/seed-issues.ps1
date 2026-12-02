# Etiketleri, milestone'ları ve issue'ları issues-seed.json'dan oluşturur.
# Kullanım: powershell -File .github\seed-issues.ps1 -Repo furkan-blt/meta-hackaton-deneme-repo
param([Parameter(Mandatory = $true)][string]$Repo)

$ErrorActionPreference = "Stop"
$gh = "C:\Program Files\GitHub CLI\gh.exe"
$utf8 = New-Object System.Text.UTF8Encoding $false
$tmp = Join-Path $env:TEMP "seed-issue.json"

function Invoke-GhJson($path, $obj) {
  [IO.File]::WriteAllText($tmp, ($obj | ConvertTo-Json -Depth 5), $utf8)
  & $gh api "repos/$Repo/$path" --method POST --input $tmp | ConvertFrom-Json
}

$labels = @(
  @{ name = "on-hazirlik"; color = "8E9BA6"; description = "Ön hazırlık" },
  @{ name = "pitch"; color = "2F5BD3"; description = "Pitch deck" },
  @{ name = "teknik"; color = "0D6E62"; description = "Teknik yapı" },
  @{ name = "uyum"; color = "6B4FBB"; description = "KVKK + EU AI Act" },
  @{ name = "oncelik:sart"; color = "C0392B"; description = "MVP'de şart" },
  @{ name = "oncelik:iyi"; color = "E0A100"; description = "Olursa iyi" },
  @{ name = "oncelik:slayt"; color = "BFC8CF"; description = "Slaytta/dokümanda göstermek yeterli" },
  @{ name = "durum:uzerinde"; color = "1F6FEB"; description = "Biri bu işte çalışıyor" }
)
$existing = (& $gh label list --repo $Repo --limit 100 --json name | ConvertFrom-Json).name
foreach ($l in $labels) {
  if ($existing -notcontains $l.name) { Invoke-GhJson "labels" $l | Out-Null; Write-Host "Etiket: $($l.name)" }
}

$msTitles = @("Cmt 11:00", "Cmt 20:00", "Paz 10:00", "Paz 13:00 teslim")
$msDue = @{ "Cmt 11:00" = "2026-12-05T08:00:00Z"; "Cmt 20:00" = "2026-12-05T17:00:00Z"; "Paz 10:00" = "2026-12-06T07:00:00Z"; "Paz 13:00 teslim" = "2026-12-06T10:00:00Z" }
$ms = @{}
foreach ($m in (& $gh api "repos/$Repo/milestones?state=all&per_page=100" | ConvertFrom-Json)) { $ms[$m.title] = $m.number }
foreach ($t in $msTitles) {
  if (-not $ms.ContainsKey($t)) { $r = Invoke-GhJson "milestones" @{ title = $t; due_on = $msDue[$t] }; $ms[$t] = $r.number; Write-Host "Milestone: $t" }
}

$pri = @{ 1 = "oncelik:sart"; 2 = "oncelik:iyi"; 3 = "oncelik:slayt" }
$have = (& $gh issue list --repo $Repo --state all --limit 500 --json title | ConvertFrom-Json).title
$items = [IO.File]::ReadAllText((Join-Path $PSScriptRoot "issues-seed.json"), $utf8) | ConvertFrom-Json
$n = 0
foreach ($i in $items) {
  if ($have -contains $i.t) { continue }
  $body = $i.b
  if ($body) { $body += "`n`n" }
  $body += "_Çalışmadan önce AGENTS.md'deki iş döngüsünü izleyin: issue'yu kendinize atayın, bitince PR'da ``Closes #<no>`` yazın._"
  $r = Invoke-GhJson "issues" @{ title = $i.t; body = $body; labels = @($i.k, $pri[[int]$i.p]); milestone = $ms[$i.m] }
  $n++
  Write-Host "#$($r.number) $($i.t)"
  Start-Sleep -Seconds 2
}
Write-Host "Toplam yeni issue: $n"
