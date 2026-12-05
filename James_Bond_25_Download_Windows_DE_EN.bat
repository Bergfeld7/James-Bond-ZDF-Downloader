@echo off
setlocal
set "BOND_SCRIPT=%~f0"
powershell.exe -NoLogo -NoProfile -Command "$s=[IO.File]::ReadAllText($env:BOND_SCRIPT); $p=$s -split '(?m)^# POWERSHELL_PAYLOAD\r?$',2; & ([scriptblock]::Create($p[1]))"
set "RC=%ERRORLEVEL%"
echo.
pause
exit /b %RC%
# POWERSHELL_PAYLOAD
# James Bond ZDF Downloader 2.0 - Windows 10/11, DE + EN
# Source: existing Bergfeld7 GitHub project and ifun.de, 04.12.2026.
# https://www.ifun.de/james-bond-kostenlos-im-zdf-alle-25-filme-zum-direkt-download-296578/
# Public MP4 sources only. No DRM or region bypass. No automatic software installation.
# All film data is embedded below. No separate script or link list required.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $env:BOND_SCRIPT
$dest = Join-Path $root 'James_Bond_ZDF_DE_EN'
$old = Join-Path $root 'James_Bond_ZDF'
$work = Join-Path $dest '_temp'
$base = 'https://nrodlzdf-a.akamaihd.net/de/zdf/26/12'
$films = @'
01|1962|James Bond jagt Dr. No|261201_1000_007_jagt_dr_no_spf|1
02|1963|Liebesgruesse aus Moskau|261201_1000_007_liebesgruesse_aus_moskau_spf|1
03|1964|Goldfinger|261201_100_007_goldfinger_spf|1
04|1965|Feuerball|261201_1000_007_feuerball_spf|1
05|1967|Man lebt nur zweimal|261201_1000_007_man_lebt_nur_zweimal_spf|1
06|1969|Im Geheimdienst Ihrer Majestaet|261201_1000_007_im_geheimdienst_spf|11
07|1971|Diamantenfieber|261201_1000_007_diamantenfieber_spf|1
08|1973|Leben und sterben lassen|261201_1000_007_leben_und_sterben_lassen_spf|1
09|1974|Der Mann mit dem goldenen Colt|261201_1000_007_mann_mit_dem_goldenen_colt_spf|1
10|1977|Der Spion, der mich liebte|261201_1000_007_der_spion_der_mich_liebte_spf|10
11|1979|Moonraker - Streng geheim|261201_1000_007_moonraker|1
12|1981|In toedlicher Mission|261201_007_in_toedlicher_mission_spf|1
13|1983|Octopussy|261201_1000_007_octopussy_spf|1
14|1983|Sag niemals nie|261201_1000_007_sag_niemals_nie_spf|4
15|1985|Im Angesicht des Todes|261201_1000_007_im_angesicht_des_todes_spf|1
16|1987|Der Hauch des Todes|261201_1000_007_der_hauch_des_todes_spf|4
17|1989|Lizenz zum Toeten|261201_1000_007_lizenz_zum_toeten_spf|4
18|1995|GoldenEye|261201_1000_007_goldeneye_spf|1
19|1997|Der Morgen stirbt nie|261201_1000_007_der_morgen_stirbt_nie_spf|1
20|1999|Die Welt ist nicht genug|261201_007_die_welt_ist_nicht_genug_spf|1
21|2002|Stirb an einem anderen Tag|261201_1000_007_stirb_an_einem_anderen_tag_spf|1
22|2006|Casino Royale|261201_1000_007_casino_royale_spf|1
23|2008|Ein Quantum Trost|261201_1000_007_ein_quantum_trost_spf|1
24|2012|Skyfall|261201_1000_007_skyfall_spf|3
25|2015|Spectre|261201_1000_007_spectre_spf|1
'@ -split '\r?\n' | ForEach-Object {
    $n,$year,$title,$slug,$folder = $_ -split '\|'
    [pscustomobject]@{
        Number=$n; Name="$n - $year - $title";
        DE="$base/$slug/$folder/${slug}_a1a2_6660k_p37v17.mp4";
        EN="$base/$slug/$folder/${slug}_a3a4_6660k_p37v17.mp4"
    }
}
function Find-Exe([string]$name) {
    foreach ($dir in @($root,(Join-Path $root 'bin'),(Join-Path $root 'ffmpeg\bin'))) {
        $p = Join-Path $dir $name
        if (Test-Path -LiteralPath $p -PathType Leaf) { return $p }
    }
    $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) { return $cmd.Source }
    throw "$name fehlt. FFmpeg/FFprobe von https://ffmpeg.org/download.html beziehen; EXE-Dateien neben die BAT legen oder PATH nutzen."
}
function Probe([string]$path) {
    $raw = & $ffprobe -v error -show_streams -show_format -of json -i $path
    if ($LASTEXITCODE -ne 0) { throw "FFprobe konnte Datei nicht lesen: $path" }
    return ($raw -join "`n" | ConvertFrom-Json)
}
function Streams($info,[string]$type) { @($info.streams | Where-Object { $_.codec_type -eq $type }) }
function Seconds($value) {
    if ($null -eq $value -or $value -eq 'N/A') { throw 'Zeitangabe fehlt.' }
    return [double]::Parse([string]$value,[Globalization.CultureInfo]::InvariantCulture)
}
function Check-Pair($de,$en) {
    $dv = @(Streams $de 'video'); $ev = @(Streams $en 'video')
    $da = @(Streams $de 'audio'); $ea = @(Streams $en 'audio')
    if (!$dv.Count -or !$ev.Count -or !$da.Count -or !$ea.Count) { throw 'Video oder Tonspur fehlt.' }
    if ([math]::Abs((Seconds $de.format.duration)-(Seconds $en.format.duration)) -gt 1.5) {
        throw 'DE/EN haben unterschiedliche Laufzeiten. Bitte Fassungen manuell vergleichen.'
    }
    if ([math]::Abs((Seconds $dv[0].duration)-(Seconds $ev[0].duration)) -gt 1.5) {
        throw 'Videolaufzeiten weichen ab. Keine automatische Zusammenfuehrung.'
    }
    $deOffset = (Seconds $da[0].start_time)-(Seconds $dv[0].start_time)
    $enOffset = (Seconds $ea[0].start_time)-(Seconds $ev[0].start_time)
    if ([math]::Abs($deOffset-$enOffset) -gt 0.25 -or [math]::Abs((Seconds $da[0].duration)-(Seconds $ea[0].duration)) -gt 1.5) {
        throw 'Tonspur-Zeitangaben weichen ab. Bitte Synchronitaet manuell pruefen.'
    }
}
function Check-Output($info) {
    $v = @(Streams $info 'video'); $a = @(Streams $info 'audio')
    if ($v.Count -ne 1 -or $a.Count -ne 2 -or $a[0].tags.language -ne 'deu' -or $a[1].tags.language -ne 'eng' -or $a[0].disposition.default -ne 1 -or $a[1].disposition.default -ne 0) {
        throw 'Ausgabedatei hat nicht die erwarteten Tonspuren.'
    }
    if ((Seconds $info.format.duration) -le 0) { throw 'Ungueltige Laufzeit.' }
}
function Download([string]$url,[string]$path) {
    if (Test-Path -LiteralPath $path) { return }
    $part = "$path.part"
    & $curl --fail --location --retry 3 --connect-timeout 30 --continue-at - --output $part $url
    if ($LASTEXITCODE -ne 0) { throw "Download fehlgeschlagen (curl $LASTEXITCODE). Teil bleibt erhalten: $part" }
    if (!(Test-Path -LiteralPath $part -PathType Leaf) -or (Get-Item -LiteralPath $part).Length -eq 0) { throw 'Leerer Download.' }
    Move-Item -LiteralPath $part -Destination $path
}
try {
    $curl = Find-Exe 'curl.exe'; $ffmpeg = Find-Exe 'ffmpeg.exe'; $ffprobe = Find-Exe 'ffprobe.exe'
    Write-Host '=== James Bond ZDF Downloader 2.0 - Deutsch + Englisch ==='
    Write-Host '1 = Test: Dr. No | 2 = Alle 25 Filme | 3 = Einzelner Film'
    $choice = Read-Host 'Auswahl (1/2/3)'
    switch ($choice) {
        '1' { $selected = @($films[0]) }
        '2' { $selected = @($films) }
        '3' {
            $films | ForEach-Object { Write-Host $_.Name }
            $num = Read-Host 'Filmnummer (01-25)'
            if ($num -notmatch '^(0?[1-9]|1[0-9]|2[0-5])$') { throw 'Ungueltige Filmnummer.' }
            $selected = @($films | Where-Object { [int]$_.Number -eq [int]$num })
        }
        default { Write-Host 'Abgebrochen.'; exit 0 }
    }
    New-Item -ItemType Directory -Force -Path $dest,$work | Out-Null
    Write-Host "Ziel: $dest"
    Write-Host 'Empfehlung: 150 GB frei fuer alle Filme; mehr falls Altbestand mitgespeichert wird.'
    Write-Host 'Pro Film wird EN komplett geladen. Nur das deutsche Video und beide Tonspuren bleiben.'
    Write-Host 'Hinweis: Laufzeitpruefung ersetzt keine Kontrolle der Lippensynchronitaet.'
    $ok = 0; $failed = 0
    foreach ($f in $selected) {
        Write-Host "`n=== $($f.Name) ==="
        $output = Join-Path $dest ($f.Name + ' [DE-EN].mp4')
        $tmpOut = Join-Path $work ($f.Name + '.mux.mp4')
        $deTemp = Join-Path $work ($f.Name + '.DE.mp4')
        $enTemp = Join-Path $work ($f.Name + '.EN.mp4')
        $oldDE = Join-Path $old ($f.Name + '.mp4')
        try {
            if (Test-Path -LiteralPath $output) {
                Check-Output (Probe $output)
                Write-Host 'Bereits vorhanden und Tonspuren geprueft.'
                $ok++; continue
            }
            if (Test-Path -LiteralPath $oldDE -PathType Leaf) {
                $dePath = $oldDE
                Write-Host 'Vorhandene deutsche Version wird verwendet (bleibt unveraendert).'
            } else {
                $dePath = $deTemp
                Write-Host 'Lade deutsche Version ...'
                Download $f.DE $dePath
            }
            $deInfo = Probe $dePath
            Write-Host 'Lade englische Version ...'
            Download $f.EN $enTemp
            $enInfo = Probe $enTemp
            Check-Pair $deInfo $enInfo
            Write-Host 'Fuege Video und beide Tonspuren ohne Neukodierung zusammen ...'
            & $ffmpeg -hide_banner -nostdin -y -i $dePath -i $enTemp -map '0:v:0' -map '0:a:0' -map '1:a:0' -c copy -metadata:s:a:0 language=deu -metadata:s:a:0 handler_name=Deutsch -metadata:s:a:1 language=eng -metadata:s:a:1 handler_name=English -disposition:a:0 default -disposition:a:1 0 -movflags '+faststart' $tmpOut
            if ($LASTEXITCODE -ne 0) { throw "FFmpeg fehlgeschlagen ($LASTEXITCODE)." }
            $outInfo = Probe $tmpOut
            Check-Output $outInfo
            if ([math]::Abs((Seconds $outInfo.format.duration)-(Seconds $deInfo.format.duration)) -gt 1.5) { throw 'Ausgabelaufzeit weicht ab.' }
            Move-Item -LiteralPath $tmpOut -Destination $output
            foreach ($temp in @($deTemp,$enTemp)) {
                if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force -ErrorAction Continue }
            }
            $ok++
            Write-Host "Fertig: $output" -ForegroundColor Green
        } catch {
            $failed++
            Write-Host "FEHLER: $($_.Exception.Message)" -ForegroundColor Red
            Write-Host 'Quelldateien bleiben erhalten. Bei defekten Dateien nur die betroffene Datei in _temp entfernen und erneut starten.'
        }
    }
    Write-Host "`nErfolgreich: $ok / $($selected.Count) | Fehler: $failed"
    if ($failed) { exit 1 }
    exit 0
} catch {
    Write-Host "FEHLER: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
