@echo off
setlocal
rem Source: ifun.de, 04.12.2026; public ZDF MP4 URLs.
rem Downloads are saved next to this batch file, in James_Bond_ZDF.
where curl.exe >nul 2>&1
if errorlevel 1 (
  echo curl.exe fehlt. Bitte Windows 10 oder 11 mit curl verwenden.
  pause
  exit /b 1
)
set "DEST=%~dp0James_Bond_ZDF"
if not exist "%DEST%\" mkdir "%DEST%"
if not exist "%DEST%\" (
  echo Zielordner konnte nicht erstellt werden.
  pause
  exit /b 1
)
set /a FAILED=0
 echo 25 Filme - Deutsch - MP4
 echo Bitte mindestens 130 GB freien Speicher einplanen.
 echo Ziel: "%DEST%"
 echo.
call :get "01 - 1962 - James Bond jagt Dr. No.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_jagt_dr_no_spf/1/261201_1000_007_jagt_dr_no_spf_a1a2_6660k_p37v17.mp4"
call :get "02 - 1963 - Liebesgruesse aus Moskau.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_liebesgruesse_aus_moskau_spf/1/261201_1000_007_liebesgruesse_aus_moskau_spf_a1a2_6660k_p37v17.mp4"
call :get "03 - 1964 - Goldfinger.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_100_007_goldfinger_spf/1/261201_100_007_goldfinger_spf_a1a2_6660k_p37v17.mp4"
call :get "04 - 1965 - Feuerball.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_feuerball_spf/1/261201_1000_007_feuerball_spf_a1a2_6660k_p37v17.mp4"
call :get "05 - 1967 - Man lebt nur zweimal.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_man_lebt_nur_zweimal_spf/1/261201_1000_007_man_lebt_nur_zweimal_spf_a1a2_6660k_p37v17.mp4"
call :get "06 - 1969 - Im Geheimdienst Ihrer Majestaet.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_im_geheimdienst_spf/11/261201_1000_007_im_geheimdienst_spf_a1a2_6660k_p37v17.mp4"
call :get "07 - 1971 - Diamantenfieber.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_diamantenfieber_spf/1/261201_1000_007_diamantenfieber_spf_a1a2_6660k_p37v17.mp4"
call :get "08 - 1973 - Leben und sterben lassen.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_leben_und_sterben_lassen_spf/1/261201_1000_007_leben_und_sterben_lassen_spf_a1a2_6660k_p37v17.mp4"
call :get "09 - 1974 - Der Mann mit dem goldenen Colt.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_mann_mit_dem_goldenen_colt_spf/1/261201_1000_007_mann_mit_dem_goldenen_colt_spf_a1a2_6660k_p37v17.mp4"
call :get "10 - 1977 - Der Spion, der mich liebte.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_der_spion_der_mich_liebte_spf/10/261201_1000_007_der_spion_der_mich_liebte_spf_a1a2_6660k_p37v17.mp4"
call :get "11 - 1979 - Moonraker - Streng geheim.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_moonraker/1/261201_1000_007_moonraker_a1a2_6660k_p37v17.mp4"
call :get "12 - 1981 - In toedlicher Mission.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_007_in_toedlicher_mission_spf/1/261201_007_in_toedlicher_mission_spf_a1a2_6660k_p37v17.mp4"
call :get "13 - 1983 - Octopussy.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_octopussy_spf/1/261201_1000_007_octopussy_spf_a1a2_6660k_p37v17.mp4"
call :get "14 - 1983 - Sag niemals nie.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_sag_niemals_nie_spf/4/261201_1000_007_sag_niemals_nie_spf_a1a2_6660k_p37v17.mp4"
call :get "15 - 1985 - Im Angesicht des Todes.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_im_angesicht_des_todes_spf/1/261201_1000_007_im_angesicht_des_todes_spf_a1a2_6660k_p37v17.mp4"
call :get "16 - 1987 - Der Hauch des Todes.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_der_hauch_des_todes_spf/4/261201_1000_007_der_hauch_des_todes_spf_a1a2_6660k_p37v17.mp4"
call :get "17 - 1989 - Lizenz zum Toeten.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_lizenz_zum_toeten_spf/4/261201_1000_007_lizenz_zum_toeten_spf_a1a2_6660k_p37v17.mp4"
call :get "18 - 1995 - GoldenEye.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_goldeneye_spf/1/261201_1000_007_goldeneye_spf_a1a2_6660k_p37v17.mp4"
call :get "19 - 1997 - Der Morgen stirbt nie.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_der_morgen_stirbt_nie_spf/1/261201_1000_007_der_morgen_stirbt_nie_spf_a1a2_6660k_p37v17.mp4"
call :get "20 - 1999 - Die Welt ist nicht genug.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_007_die_welt_ist_nicht_genug_spf/1/261201_007_die_welt_ist_nicht_genug_spf_a1a2_6660k_p37v17.mp4"
call :get "21 - 2002 - Stirb an einem anderen Tag.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_stirb_an_einem_anderen_tag_spf/1/261201_1000_007_stirb_an_einem_anderen_tag_spf_a1a2_6660k_p37v17.mp4"
call :get "22 - 2006 - Casino Royale.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_casino_royale_spf/1/261201_1000_007_casino_royale_spf_a1a2_6660k_p37v17.mp4"
call :get "23 - 2008 - Ein Quantum Trost.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_ein_quantum_trost_spf/1/261201_1000_007_ein_quantum_trost_spf_a1a2_6660k_p37v17.mp4"
call :get "24 - 2012 - Skyfall.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_skyfall_spf/3/261201_1000_007_skyfall_spf_a1a2_6660k_p37v17.mp4"
call :get "25 - 2015 - Spectre.mp4" "https://nrodlzdf-a.akamaihd.net/de/zdf/26/12/261201_1000_007_spectre_spf/1/261201_1000_007_spectre_spf_a1a2_6660k_p37v17.mp4"

echo.
if %FAILED% EQU 0 (
  echo Alle 25 Dateien sind vorhanden.
) else (
  echo %FAILED% Download^(s^) nicht abgeschlossen. Erneut starten zum Fortsetzen.
)
pause
exit /b %FAILED%

:get
set "FILE=%DEST%\%~1"
if exist "%FILE%" (
  echo Bereits vorhanden: %~1
  exit /b 0
)
echo Lade: %~1
curl.exe --fail --location --retry 3 --connect-timeout 30 --continue-at - --output "%FILE%.part" "%~2"
if errorlevel 1 (
  echo FEHLER: %~1
  set /a FAILED+=1 >nul
  exit /b 0
)
move /y "%FILE%.part" "%FILE%" >nul
if errorlevel 1 (
  echo FEHLER beim Speichern: %~1
  set /a FAILED+=1 >nul
)
exit /b 0
