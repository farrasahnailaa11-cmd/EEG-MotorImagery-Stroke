@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Klasifikasi Motor Imagery Stroke Akut
rem Aplikasi tunggal. Isi aplikasi ada di bagian bawah file ini. Klik dua kali untuk membuka.
set "SELF=%~f0"
set "OUTDIR=%TEMP%\KlasifikasiMI_Stroke_PF"
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set "HTMLF=%OUTDIR%\Klasifikasi_MI_Stroke_PF.html"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:SELF,[Text.Encoding]::UTF8); $m='#PAYLOAD'+'-START#'; $i=$t.LastIndexOf($m); if($i -lt 0){exit 2}; $s=$t.Substring($i+$m.Length).TrimStart(); [IO.File]::WriteAllText($env:HTMLF,$s,(New-Object Text.UTF8Encoding($false)))"
if errorlevel 1 (
  echo Gagal menyiapkan aplikasi. Pastikan PowerShell tersedia.
  pause
  exit /b 1
)
set "U=!HTMLF:\=/!"
set "U=!U: =%%20!"
set "U=file:///!U!"
if /i "%~1"=="/test" (
  echo Berkas aplikasi: !HTMLF!
  echo Alamat         : !U!
  exit /b 0
)
set "B="
for %%P in (
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
  "%LocalAppData%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
) do (
  if not defined B if exist "%%~P" set "B=%%~P"
)
if defined B (
  start "" "!B!" --app="!U!" --window-size=1360,900
) else (
  start "" "!HTMLF!"
)
exit /b 0
#PAYLOAD-START#
<!doctype html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Klasifikasi Motor Imagery Stroke Akut</title>
<style>
:root{--bg:#F4F7F9;--surf:#FFFFFF;--surf2:#EBF1F5;--ink:#13222C;--ink2:#4A5B68;--ink3:#7C8D99;--line:#D9E2E8;--line2:#B3C2CD;
 --accent:#0E7C86;--accent-bg:#DDF1F2;--accent-ink:#0A5960;--kanan:#2F6FDE;--kiri:#D9622B;--good:#1D9E75;--erd:#D9622B;
 --warn-bg:#FAEEDA;--warn-ink:#633806;--err-bg:#FAECE7;--err-ink:#712B13;--ok-bg:#E1F5EE;--ok-ink:#085041;color-scheme:light}
@media (prefers-color-scheme:dark){:root{--bg:#0E1820;--surf:#15232D;--surf2:#1B2D39;--ink:#E6EEF3;--ink2:#A7B8C4;--ink3:#6F8391;--line:#26394A;--line2:#3A5164;
 --accent:#4FC3CC;--accent-bg:#14343A;--accent-ink:#9BE0E5;--kanan:#6EA2FF;--kiri:#F08A5A;--good:#4FC9A0;--erd:#F08A5A;
 --warn-bg:#633806;--warn-ink:#FAC775;--err-bg:#712B13;--err-ink:#F5C4B3;--ok-bg:#085041;--ok-ink:#9FE1CB;color-scheme:dark}}
*,*::before,*::after{box-sizing:border-box}
html,body{margin:0}
body{background:var(--bg);color:var(--ink);font-family:"Segoe UI",system-ui,-apple-system,Roboto,sans-serif;font-size:15px;line-height:1.6}
header.bar{padding:14px 24px;border-bottom:1px solid var(--line);background:var(--surf);display:flex;gap:16px;align-items:baseline;flex-wrap:wrap}
.brand{font-weight:600;font-size:18px}.sub{color:var(--ink2);font-size:13px}
.app{display:grid;grid-template-columns:250px minmax(0,1fr);gap:22px;padding:20px 24px;max-width:1240px;margin:0 auto}
@media (max-width:860px){.app{grid-template-columns:1fr;padding:14px}}
aside.side{position:sticky;top:12px;align-self:start}
@media (max-width:860px){aside.side{position:static}}
ol.steps{list-style:none;margin:0 0 14px;padding:0;display:flex;flex-direction:column;gap:4px}
@media (max-width:860px){ol.steps{flex-direction:row;overflow-x:auto}}
.st{display:flex;gap:10px;align-items:center;padding:8px 10px;border-radius:8px;cursor:pointer;white-space:nowrap;font-weight:500;font-size:14px;color:var(--ink2)}
.st:hover{background:var(--surf2)}.st.cur{background:var(--accent-bg);color:var(--accent-ink)}
.st .dot{width:24px;height:24px;border-radius:50%;background:var(--surf2);color:var(--ink2);display:inline-flex;align-items:center;justify-content:center;font-size:12px;font-weight:600;flex:none}
.st.s1 .dot{background:var(--warn-bg);color:var(--warn-ink)}.st.s2 .dot{background:var(--good);color:#fff}.st.s3 .dot{background:var(--erd);color:#fff}
.btn{font:inherit;font-size:14px;font-weight:500;padding:8px 14px;border:1px solid var(--line2);background:var(--surf);color:var(--ink);border-radius:8px;cursor:pointer}
.btn:hover{background:var(--surf2)}.btn:disabled{opacity:.5;cursor:default}
.btn.primary{background:var(--accent);border-color:var(--accent);color:#fff}.btn.primary:hover{filter:brightness(1.08)}
.btn.block{width:100%;margin-bottom:8px}
:focus-visible{outline:2px solid var(--accent);outline-offset:2px}
.sumbox{background:var(--surf);border:1px solid var(--line);border-radius:10px;padding:12px 14px;font-size:13px;color:var(--ink2);line-height:1.7}
.sumbox b{color:var(--ink);font-weight:600}
section.stage{display:none}section.stage.on{display:block}
h2{font-size:22px;margin:0 0 4px;font-weight:600}
.why{color:var(--ink2);margin:0 0 14px;max-width:78ch}
.card{background:var(--surf);border:1px solid var(--line);border-radius:12px;padding:16px;margin-bottom:14px}
.card h3{font-size:15px;margin:0 0 10px;font-weight:600}
.params{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px}
.fld label{display:block;font-size:12px;color:var(--ink2);margin-bottom:3px}
.fld input,.fld select{width:100%;font:inherit;font-size:14px;padding:6px 8px;border:1px solid var(--line2);border-radius:8px;background:var(--surf);color:var(--ink)}
.fld input[type=range]{padding:0;border:0;accent-color:var(--accent)}.fld input[type=checkbox]{width:auto}
.fld .row{display:flex;gap:8px;align-items:center}
.actions{display:flex;gap:8px;flex-wrap:wrap;margin:14px 0 4px;align-items:center}
.prog{height:22px;background:var(--surf2);border-radius:6px;position:relative;overflow:hidden;margin:8px 0}
.prog i{position:absolute;left:0;top:0;bottom:0;width:0;background:var(--accent);opacity:.35;transition:width .15s}
.prog span{position:relative;font-size:12px;line-height:22px;padding:0 10px;color:var(--ink)}
.msg{font-size:14px;border-radius:8px;padding:8px 12px;margin:8px 0;display:none}
.msg.show{display:block}.msg.err{background:var(--err-bg);color:var(--err-ink)}.msg.warn{background:var(--warn-bg);color:var(--warn-ink)}.msg.ok{background:var(--ok-bg);color:var(--ok-ink)}.msg.info{background:var(--accent-bg);color:var(--accent-ink)}
svg.fig{display:block;width:100%;height:auto}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px;margin:10px 0}
.stat{background:var(--surf2);border-radius:8px;padding:8px 12px}.stat .l{font-size:12px;color:var(--ink2)}.stat .v{font-weight:600;font-size:18px;line-height:1.4}
.drop{border:2px dashed var(--line2);border-radius:12px;padding:16px;text-align:center;color:var(--ink2);margin-bottom:12px}
.drop.over{border-color:var(--accent);background:var(--accent-bg)}
.chlist{display:flex;flex-wrap:wrap;gap:6px 12px;font-size:13px;max-height:130px;overflow:auto}
.chlist label{display:inline-flex;gap:4px;align-items:center;white-space:nowrap}.chlist .oth{color:var(--ink3)}
.nav{display:flex;justify-content:space-between;margin-top:6px}
table.cm{border-collapse:collapse;font-size:14px;margin:6px 0}table.cm th,table.cm td{border:1px solid var(--line);padding:6px 12px;text-align:center}table.cm th{background:var(--surf2);font-weight:600;font-size:12px;color:var(--ink2)}
details.log{margin-top:18px;background:var(--surf);border:1px solid var(--line);border-radius:10px;padding:8px 14px}details.log summary{cursor:pointer;font-weight:500;color:var(--ink2)}
pre#log{margin:8px 0 0;font-size:12px;line-height:1.5;max-height:200px;overflow:auto;color:var(--ink2);white-space:pre-wrap}
.note{font-size:13px;color:var(--ink2);margin:6px 0 0}
table.dt{border-collapse:collapse;font-size:13px;margin:10px 0 4px;width:100%}table.dt th,table.dt td{border:1px solid var(--line);padding:5px 8px;text-align:right}table.dt th{background:var(--surf2);font-weight:600;font-size:12px;color:var(--ink2);text-align:center}table.dt td:first-child,table.dt td:nth-child(2){text-align:left}
table.dt td.yes{color:var(--ok-ink);background:var(--ok-bg)}table.dt td.no{color:var(--warn-ink);background:var(--warn-bg)}table.dt td.fail{color:var(--err-ink);background:var(--err-bg)}table.dt td:last-child{text-align:left}
.concl h4{font-size:15px;margin:16px 0 6px;font-weight:600}.concl h4:first-child{margin-top:0}.concl p{margin:6px 0;max-width:80ch}.concl ul{margin:6px 0;padding-left:20px;max-width:80ch}.concl li{margin:4px 0}
.verdict{border-radius:10px;padding:12px 14px;margin:8px 0;font-weight:500}.verdict.ok{background:var(--ok-bg);color:var(--ok-ink)}.verdict.warn{background:var(--warn-bg);color:var(--warn-ink)}.verdict.err{background:var(--err-bg);color:var(--err-ink)}
.legend{display:flex;gap:16px;flex-wrap:wrap;font-size:13px;color:var(--ink2);margin:6px 0}
.legend i{display:inline-block;width:11px;height:11px;margin-right:6px;vertical-align:-1px}
/* SVG */
svg text{font-family:inherit;fill:var(--ink2);font-size:12px}
svg .b{fill:var(--ink);font-weight:600}
svg .ax{stroke:var(--line2);stroke-width:.7;fill:none}svg .fr{fill:none;stroke:var(--line2);stroke-width:.7}svg .gr{stroke:var(--line);stroke-width:.6}
svg .tr{fill:none;stroke-width:1;stroke:var(--ink2)}svg .tr.g{stroke:var(--good)}svg .tr.a{stroke:var(--accent)}
svg .pk{fill:var(--kanan);opacity:.85}svg .pl{fill:var(--kiri);opacity:.85}svg .ring{fill:none;stroke:var(--ink);stroke-width:2}svg .bad{stroke:var(--erd);stroke-width:2.2;fill:none}
svg .bar{fill:var(--ink3)}svg .bar.g{fill:var(--good)}svg .bar.e{fill:var(--erd)}svg .bar.a{fill:var(--accent)}
svg .thr{stroke:var(--erd);stroke-dasharray:5 4;stroke-width:1.3;fill:none}svg .mean{stroke:var(--accent);stroke-width:1.5;fill:none}svg .ref{stroke:var(--ink3);stroke-dasharray:4 4;stroke-width:1;fill:none}
svg .shK{fill:var(--kanan);opacity:.16}svg .shL{fill:var(--kiri);opacity:.16}svg .shX{fill:var(--ink3);opacity:.18}
svg .band{fill:var(--accent);opacity:.12}svg .head{fill:none;stroke:var(--line2);stroke-width:1.2}
/* ===== REVISI CV & EVALUASI: semua aturan di bawah hanya berlaku di tahap 8 (#sec8) dan 9 (#sec5) ===== */
#sec8 .evr-learn,#sec5 .evr-learn{border-left:4px solid var(--accent);background:linear-gradient(180deg,var(--accent-bg),var(--surf) 90px)}
#sec8 .evr-learn h3,#sec5 .evr-learn h3{display:flex;justify-content:space-between;align-items:center;gap:10px}
#sec8 .evr-tog,#sec5 .evr-tog{font:inherit;font-size:12px;font-weight:600;color:var(--accent-ink);background:var(--surf);border:1px solid var(--line2);border-radius:999px;padding:2px 12px;cursor:pointer}
#sec8 .evr-learn.closed > :not(h3),#sec5 .evr-learn.closed > :not(h3){display:none}
#sec5 table.evr-met{border-collapse:collapse;font-size:13.5px;width:100%;margin:6px 0}
#sec5 table.evr-met th,#sec5 table.evr-met td{border:1px solid var(--line);padding:6px 10px;text-align:right}
#sec5 table.evr-met th{background:var(--surf2);font-size:12px;color:var(--ink2);text-align:center}
#sec5 table.evr-met td:first-child{text-align:left;font-weight:600}
#sec5 table.evr-met tr:last-child td{background:var(--surf2);font-weight:600}
#sec5 .evr-stat .bar{display:block;position:relative;height:6px;border-radius:3px;background:var(--line);margin-top:6px;overflow:hidden}
#sec5 .evr-stat .bar i{position:absolute;left:0;top:0;bottom:0;background:var(--accent);border-radius:3px}
#sec5 .evr-stat .bar i.neg{background:var(--erd)}
#sec5 .evr-stat .bar b{position:absolute;top:-2px;bottom:-2px;width:2px;background:var(--ink2)}
#sec5 .evr-stat .h{font-size:11.5px;color:var(--ink2);margin-top:3px}
#sec5 table.evr-cm{border-collapse:separate;border-spacing:4px;margin:4px 0}
#sec5 table.evr-cm th{font-size:12px;font-weight:600;color:var(--ink2);padding:2px 6px;text-align:right}
#sec5 table.evr-cm tr:first-child th{text-align:center}
#sec5 table.evr-cm td{min-width:76px;padding:10px 8px;text-align:center;font-size:20px;font-weight:700;border-radius:8px;outline:3px solid transparent;outline-offset:1px;transition:outline-color .15s}
#sec5 table.evr-cm td small{display:block;font-size:11px;font-weight:600;color:var(--ink2)}
#sec5 table.evr-cm td.ok{background:color-mix(in srgb,var(--good) calc(var(--h,.5)*50%),var(--surf))}
#sec5 table.evr-cm td.no{background:color-mix(in srgb,var(--err-ink) calc(var(--h,.5)*30%),var(--surf))}
#sec5 table.evr-cm td.hl{outline-color:var(--accent)}
#sec5 .evr-grid{display:grid;grid-template-columns:250px minmax(0,1fr);gap:20px;align-items:start}
@media (max-width:760px){#sec5 .evr-grid{grid-template-columns:1fr}}
#sec5 .evr-cmbox{position:sticky;top:12px;background:var(--surf);border:1px solid var(--line);border-radius:10px;padding:10px}
#sec5 .evr-grid li[data-hl]{cursor:pointer;border-radius:6px;padding:2px 6px;margin-left:-6px}
#sec5 .evr-grid li[data-hl]:hover,#sec5 .evr-grid li[data-hl].on{background:var(--accent-bg)}
#sec8 .evr-pl,#sec5 .evr-pl{display:flex;flex-wrap:wrap;gap:8px;align-items:center;margin:4px 0 12px}
#sec8 .evr-pl input[type=range],#sec5 .evr-pl input[type=range]{flex:1 1 200px;accent-color:var(--accent)}
#sec8 .evr-pl select,#sec5 .evr-pl select{font:inherit;font-size:13px;padding:5px 8px;border:1px solid var(--line2);border-radius:8px;background:var(--surf);color:var(--ink)}
#sec8 .evr-pl .lab,#sec5 .evr-pl .lab{font-size:13px;color:var(--ink2);min-width:120px}
#sec8 .evr-sim,#sec5 .evr-sim{display:grid;grid-template-columns:minmax(0,1.15fr) minmax(0,1fr);gap:16px;align-items:start}
@media (max-width:900px){#sec8 .evr-sim,#sec5 .evr-sim{grid-template-columns:1fr}}
#sec8 .evr-say,#sec5 .evr-say{background:var(--accent-bg);color:var(--accent-ink);border-radius:10px;padding:10px 12px;font-size:14px;margin-bottom:10px}
#sec8 .evr-say b,#sec5 .evr-say b{color:var(--ink)}
#sec8 .evr-calc,#sec5 .evr-calc{font-size:13.5px;line-height:1.7;background:var(--surf2);border-radius:10px;padding:10px 12px;margin-bottom:10px}
#sec8 table.evr-tb,#sec5 table.evr-tb{border-collapse:collapse;font-size:12.5px;width:100%}
#sec8 table.evr-tb th,#sec8 table.evr-tb td,#sec5 table.evr-tb th,#sec5 table.evr-tb td{border:1px solid var(--line);padding:3px 6px;text-align:center}
#sec8 table.evr-tb th,#sec5 table.evr-tb th{background:var(--surf2);color:var(--ink2);font-weight:600}
#sec8 table.evr-tb tr.uji td{background:var(--accent-bg);font-weight:600}
#sec8 table.evr-tb td.ok,#sec5 table.evr-tb td.ok{color:var(--ok-ink)}#sec8 table.evr-tb td.no,#sec5 table.evr-tb td.no{color:var(--err-ink)}
#sec5 .evr-thr{display:grid;grid-template-columns:minmax(0,1.4fr) minmax(0,1fr);gap:16px;align-items:start}
@media (max-width:900px){#sec5 .evr-thr{grid-template-columns:1fr}}
#sec5 .evr-dot{cursor:pointer}#sec5 .evr-dot:hover{stroke:var(--ink);stroke-width:2}
#sec5 .evr-mini{display:grid;grid-template-columns:repeat(auto-fit,minmax(130px,1fr));gap:8px;margin:8px 0}
#sec5 .evr-mini div{background:var(--surf2);border-radius:8px;padding:6px 10px}
#sec5 .evr-mini .l{font-size:12px;color:var(--ink2)}#sec5 .evr-mini .v{font-size:18px;font-weight:700}#sec5 .evr-mini .f{font-size:11.5px;color:var(--ink2)}
/* ===== SIMULASI SEMUA TAHAP (.simc) ===== */
.simc{border-left:4px solid var(--accent)}
.simc .evr-pl{display:flex;flex-wrap:wrap;gap:8px;align-items:center;margin:4px 0 12px}
.simc .evr-pl input[type=range]{flex:1 1 200px;accent-color:var(--accent)}
.simc .evr-pl select{font:inherit;font-size:13px;padding:5px 8px;border:1px solid var(--line2);border-radius:8px;background:var(--surf);color:var(--ink)}
.simc .evr-pl .lab{font-size:13px;color:var(--ink2);min-width:110px}
.simc .evr-sim{display:grid;grid-template-columns:minmax(0,1.15fr) minmax(0,1fr);gap:16px;align-items:start}
@media (max-width:900px){.simc .evr-sim{grid-template-columns:1fr}}
.simc .evr-say{background:var(--accent-bg);color:var(--accent-ink);border-radius:10px;padding:10px 12px;font-size:14px;margin-bottom:10px}
.simc .evr-say b{color:var(--ink)}
.simc .evr-calc{font-size:13.5px;line-height:1.7;background:var(--surf2);border-radius:10px;padding:10px 12px;margin-bottom:10px;overflow-wrap:anywhere}
.simc table.evr-tb{border-collapse:collapse;font-size:12.5px;width:100%}
.simc table.evr-tb th,.simc table.evr-tb td{border:1px solid var(--line);padding:3px 6px;text-align:center}
.simc table.evr-tb th{background:var(--surf2);color:var(--ink2);font-weight:600}
.simc table.evr-tb tr.uji td{background:var(--accent-bg);font-weight:600}
.simc .tbwrap{overflow-x:auto}
#sec8 .evr-term,#sec5 .evr-term{border-bottom:1.5px dotted var(--accent);cursor:help;position:relative;outline:none}
#sec8 .evr-term:hover::after,#sec8 .evr-term:focus::after,#sec5 .evr-term:hover::after,#sec5 .evr-term:focus::after{content:attr(data-tip);position:absolute;left:0;bottom:calc(100% + 6px);z-index:20;width:min(280px,70vw);background:var(--ink);color:var(--bg);font-size:12.5px;font-weight:400;line-height:1.5;padding:8px 10px;border-radius:8px;white-space:normal}
</style>
</head>
<body>
<header class="bar"><div class="brand">Klasifikasi Motor Imagery Tangan Kiri-Kanan, Pasien Stroke Akut</div><div class="sub">EEG mentah + label → filter 8–30 Hz → epoching → kontrol kualitas → analisis C3/C4 → CSP → LDA → cross-validation → evaluasi → kesimpulan → rekap per pasien. Semua dihitung di komputermu, data tidak dikirim ke mana pun.</div></header>
<div class="app">
<aside class="side">
 <ol class="steps" id="steps"></ol>
 <button class="btn primary block" id="runAll">Jalankan semua tahap</button>
 <button class="btn block" id="reset">Atur ulang</button>
 <div class="sumbox" id="sum">Belum ada data. Mulai dari tahap 1.</div>
</aside>
<main>

<!-- TAHAP 1 -->
<section class="stage on" id="sec0">
<h2>1. Unggah data (EEG mentah + label)</h2>
<p class="why">Membaca rekaman EEG mentah (kanal × waktu) dan label trial (kiri atau kanan). Pada dataset Liu dkk. 2024, unggah satu berkas <b>sub-XX_task-motor-imagery_eeg.edf</b> bersama <b>task-motor-imagery_events.tsv</b> (label yang sama untuk semua pasien). Semua tahap lain bergantung pada data yang terbaca benar: kanal, sampling rate, dan label.</p>
<div class="card">
 <h3>Sumber data</h3>
 <div class="drop" id="drop">Seret berkas ke sini, atau
  <label class="btn" style="margin-left:6px">Pilih berkas…<input type="file" id="fileIn" multiple accept=".edf,.csv,.tsv,.txt" hidden></label>
  <div class="note">Format: <b>.edf</b> (sinyal EEG), <b>.tsv/.csv</b> berkolom onset dan trial_type (penanda), atau <b>.csv</b> sinyal (satu kolom per kanal). Boleh memilih beberapa berkas sekaligus.</div>
 </div>
 <div class="params">
  <div class="fld"><label for="csvFs">Sampling rate untuk CSV sinyal (Hz)</label><input type="number" id="csvFs" value="250" min="1"></div>
  <div class="fld"><label for="simErd">Simulasi: kekuatan ERD (<span id="simErdV">25</span>%)</label><input type="range" id="simErd" min="0" max="60" value="25"></div>
  <div class="fld"><label for="simNoise">Simulasi: tingkat noise (<span id="simNoiseV">3</span>×)</label><input type="range" id="simNoise" min="1" max="5" step=".5" value="3"></div>
 </div>
 <div class="actions"><button class="btn" id="bSim">Pakai data simulasi</button><span class="note" id="evInfo">Penanda: belum ada berkas.</span></div>
 <div class="prog" id="p0"><i></i><span>Menunggu data</span></div>
 <div class="msg" id="m0"></div>
</div>
<div class="card" id="chCard" style="display:none">
 <h3>Kanal yang dipakai</h3>
 <div class="chlist" id="chList"></div>
 <p class="note">Hapus centang untuk membuang kanal yang kamu tahu bermasalah. Kanal EOG, pemicu, dan datar (referensi) otomatis tidak dipakai.</p>
</div>
<div class="stats" id="k0"></div>
<div class="card" id="viewCard" style="display:none">
 <h3>Lihat sinyal mentah</h3>
 <div class="params"><div class="fld"><label for="selA">Kanal atas</label><select id="selA"></select></div><div class="fld"><label for="selB">Kanal bawah</label><select id="selB"></select></div>
 <div class="fld"><label for="tStart">Mulai dari detik <span id="tStartV">0</span></label><input type="range" id="tStart" min="0" max="100" value="0" step="1"></div></div>
 <svg class="fig" id="g1" viewBox="0 0 680 290" role="img" aria-label="Sinyal mentah dua kanal"></svg>
</div>
<div class="card simc"><h3>Simulasi: dari file menjadi tabel sinyal dan label</h3><p class="note" style="margin:0 0 8px">Melihat isi file EEG sebagai tabel angka, sampling rate, jenis kanal, dan cara waktu di file penanda diubah menjadi nomor sampel. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim0"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><span></span><button class="btn primary" id="n0">Lanjut ke Filter →</button></div>
</section>

<!-- TAHAP 2 -->
<section class="stage" id="sec1">
<h2>2. Filter 8–30 Hz (preprocessing)</h2>
<p class="why">Menyaring gangguan listrik 50 Hz dan memotong sinyal ke pita 8–30 Hz (tempat ritme mu dan beta), lalu membuang kanal yang rusak. Tanpa ini, model bisa belajar dari noise, bukan dari ritme motorik.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label>Filter notch (gangguan listrik)</label><div class="row"><input type="checkbox" id="pNotch" checked><input type="number" id="pNotchF" value="50" min="40" max="70"><span>Hz</span></div></div>
  <div class="fld"><label for="pLo">Bandpass bawah (Hz)</label><input type="number" id="pLo" value="8" min="0" step=".5"></div>
  <div class="fld"><label for="pHi">Bandpass atas (Hz)</label><input type="number" id="pHi" value="30" min="2" step=".5"></div>
  <div class="fld"><label for="pBad">Kanal rusak bila simpangan baku &gt; (µV)</label><input type="number" id="pBad" value="30" min="1"></div>
 </div>
 <div class="actions"><button class="btn primary" id="r1">Jalankan tahap ini</button></div>
 <div class="prog" id="p1"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m1"></div>
</div>
<div class="stats" id="k1"></div>
<div class="card"><h3>Sebelum dan sesudah filter</h3>
 <div class="params"><div class="fld"><label for="selP">Kanal</label><select id="selP"></select></div><div class="fld"><label for="tStart2">Mulai dari detik <span id="tStart2V">0</span></label><input type="range" id="tStart2" min="0" max="100" value="0"></div></div>
 <svg class="fig" id="g2a" viewBox="0 0 680 284" role="img" aria-label="Sinyal sebelum dan sesudah filter"></svg>
 <svg class="fig" id="g2b" viewBox="0 0 680 250" role="img" aria-label="Spektrum daya sebelum dan sesudah filter"></svg>
</div>
<div class="card"><h3>Kualitas kanal</h3><svg class="fig" id="g2c" viewBox="0 0 680 250" role="img" aria-label="Simpangan baku tiap kanal"></svg><p class="note">Batang oranye melewati ambang dan dibuang. Kanal rusak biasanya karena elektroda lepas atau kontak buruk.</p></div>
<div class="card simc"><h3>Simulasi: bagaimana filter membuang gangguan</h3><p class="note" style="margin:0 0 8px">Sinyal buatan berisi 5 gelombang (drift, mu, beta, otot, listrik) dilewatkan ke filter yang sama persis dengan tahap ini, langkah demi langkah. Lalu cara kanal rusak dipilih. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim1"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b1">← Impor data</button><button class="btn primary" id="n1">Lanjut ke Epoching →</button></div>
</section>

<!-- TAHAP 3 -->
<section class="stage" id="sec2">
<h2>3. Epoching</h2>
<p class="why">Memotong sinyal panjang menjadi potongan per trial di sekitar awal imajinasi, lalu memberi label kiri atau kanan dari penanda. Potongan dengan amplitudo ekstrem (kedip, gerakan) dibuang.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label for="pSrc">Sumber penanda</label><select id="pSrc"><option value="file">Berkas penanda (events)</option><option value="trigger">Kanal pemicu</option><option value="pattern">Pola tetap</option></select></div>
  <div class="fld"><label for="pCode">Kode awal imajinasi (berkas dan pemicu)</label><input type="number" id="pCode" value="2" min="0"></div>
  <div class="fld"><label for="pFirst">Label trial pertama (pemicu dan pola)</label><select id="pFirst"><option value="kiri">Kiri (bergantian)</option><option value="kanan">Kanan (bergantian)</option></select></div>
  <div class="fld"><label for="pMap">Angka label di berkas</label><select id="pMap"><option value="12">1 = kiri, 2 = kanan</option><option value="01">0 = kiri, 1 = kanan</option></select></div>
  <div class="fld"><label for="pUnit">Satuan onset berkas</label><select id="pUnit"><option value="auto">Otomatis</option><option value="ms">Milidetik</option><option value="s">Detik</option></select></div>
  <div class="fld"><label for="pTrial">Pola tetap: panjang trial (detik)</label><input type="number" id="pTrial" value="8" min="1" step=".5"></div>
  <div class="fld"><label for="pOff">Pola tetap: imajinasi mulai pada detik ke</label><input type="number" id="pOff" value="2" min="0" step=".5"></div>
  <div class="fld"><label for="pT0">Jendela epoch mulai (detik setelah awal)</label><input type="number" id="pT0" value="0.5" step=".25"></div>
  <div class="fld"><label for="pT1">Jendela epoch berakhir (detik)</label><input type="number" id="pT1" value="3.5" step=".25"></div>
  <div class="fld"><label for="pP2P">Buang epoch bila puncak-ke-puncak &gt; (µV)</label><input type="number" id="pP2P" value="150" min="10"></div>
 </div>
 <div class="actions"><button class="btn primary" id="r2">Jalankan tahap ini</button></div>
 <div class="prog" id="p2"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m2"></div>
</div>
<div class="stats" id="k2"></div>
<div class="card"><h3>Letak epoch pada rekaman</h3><div class="legend"><span><i style="background:var(--kanan)"></i>kanan</span><span><i style="background:var(--kiri)"></i>kiri</span><span><i style="background:var(--ink3)"></i>dibuang</span></div>
 <svg class="fig" id="g3a" viewBox="0 0 680 120" role="img" aria-label="Garis waktu epoch"></svg></div>
<div class="card"><h3>Pratinjau: power C3 dan C4 tiap epoch</h3><svg class="fig" id="g3b" viewBox="0 0 680 330" role="img" aria-label="Diagram sebar power C3 dan C4"></svg>
 <p class="note">Bila teori kontralateral berlaku, epoch kanan condong ke power C3 kecil dan epoch kiri ke power C4 kecil. Pada pasien stroke polanya sering kabur.</p></div>
<div class="card simc"><h3>Simulasi: memotong epoch dan meringkasnya</h3><p class="note" style="margin:0 0 8px">Satu trial dipotong menjadi epoch, dicek artefaknya, lalu diringkas menjadi matriks kovarians. Pilih trial lain di daftar. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim2"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b2">← Filter</button><button class="btn primary" id="n2">Lanjut ke Kontrol kualitas →</button></div>
</section>

<!-- TAHAP 4: kontrol kualitas (indeks internal 9) -->
<section class="stage" id="sec9">
<h2>4. Kontrol kualitas data</h2>
<p class="why">Tidak semua rekaman layak dianalisis. Satu file = satu pasien, dan tahap ini memeriksa file itu: label, jumlah kanal yang baik, ada tidaknya C3 dan C4, serta berapa epoch yang tersisa. File yang bermasalah berat ditandai <b>tidak layak</b> dan dikeluarkan, tetapi tetap tercatat di rekap supaya jelas kenapa. Dengan begitu pasien dengan data rusak tidak menarik turun atau menaikkan rata-rata secara menyesatkan.</p>
<div class="card"><h3>Kriteria (bisa diubah)</h3>
 <div class="params">
  <div class="fld"><label for="pQcCh">Kanal layak minimal (% dari kanal EEG)</label><input type="number" id="pQcCh" value="50" min="0" max="100"></div>
  <div class="fld"><label for="pQcEp">Epoch dipakai minimal</label><input type="number" id="pQcEp" value="24" min="0"></div>
  <div class="fld"><label for="pQcCls">Epoch minimal per kelas (kiri dan kanan)</label><input type="number" id="pQcCls" value="10" min="0"></div>
  <div class="fld"><label>Bila tidak layak</label><div class="row"><input type="checkbox" id="pQcOver"><span>Tetap lanjutkan walau tidak layak</span></div></div>
 </div>
 <div class="actions"><button class="btn primary" id="r9">Jalankan tahap ini</button></div>
 <div class="prog" id="p9"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m9"></div>
</div>
<div class="stats" id="k9"></div>
<div class="card"><h3>Hasil pemeriksaan file ini</h3><div id="tbQc"></div>
 <p class="note">Gagal = file dikeluarkan. Perhatian = file tetap dianalisis, tetapi hasilnya perlu dibaca dengan hati-hati. Ambang bawaan dipilih dari 50 pasien dataset ini: hanya satu pasien (sub-13, 7 dari 29 kanal baik) yang bermasalah berat.</p></div>
<div class="card simc"><h3>Simulasi: bagaimana keputusan kelayakan diambil</h3><p class="note" style="margin:0 0 8px">Enam pemeriksaan dijalankan satu per satu, lalu digabung menjadi satu keputusan. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim9"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b9">← Epoching</button><button class="btn primary" id="n9">Lanjut ke Analisis C3/C4 →</button></div>
</section>

<!-- TAHAP 5: analisis C3/C4 (indeks internal 6) -->
<section class="stage" id="sec6">
<h2>5. Analisis C3/C4</h2>
<p class="why">Sebelum memakai machine learning, lihat langsung apakah sinyalnya berbeda. Teori kontralateral: saat membayangkan tangan <b>kanan</b>, daya mu dan beta di C3 (belahan kiri) turun; saat membayangkan tangan <b>kiri</b>, daya di C4 (belahan kanan) turun. Di sini daya spektral (PSD) tiap epoch dihitung lalu dibandingkan antara kelas kiri dan kanan.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label for="aL">Kanal belahan kiri</label><select id="aL"></select></div>
  <div class="fld"><label for="aR">Kanal belahan kanan</label><select id="aR"></select></div>
  <div class="fld"><label for="aMuLo">Pita mu bawah (Hz)</label><input type="number" id="aMuLo" value="8" min="1" step=".5"></div>
  <div class="fld"><label for="aMuHi">Pita mu atas (Hz)</label><input type="number" id="aMuHi" value="12" min="2" step=".5"></div>
  <div class="fld"><label for="aBeLo">Pita beta bawah (Hz)</label><input type="number" id="aBeLo" value="13" min="2" step=".5"></div>
  <div class="fld"><label for="aBeHi">Pita beta atas (Hz)</label><input type="number" id="aBeHi" value="30" min="3" step=".5"></div>
 </div>
 <div class="actions"><button class="btn primary" id="r6">Jalankan tahap ini</button></div>
 <div class="prog" id="p6"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m6"></div>
</div>
<div class="stats" id="k6"></div>
<div class="card"><h3>PSD: imajinasi kiri vs kanan</h3><div class="legend"><span><i style="background:var(--kiri)"></i>imajinasi kiri</span><span><i style="background:var(--kanan)"></i>imajinasi kanan</span><span>area transparan = ± galat baku antar epoch</span></div>
 <svg class="fig" id="gPsd" viewBox="0 0 680 310" role="img" aria-label="Spektrum daya C3 dan C4 untuk imajinasi kiri dan kanan"></svg>
 <p class="note">Bila teori berlaku: di kanal kiri (C3) garis biru (kanan) berada di bawah garis oranye (kiri), dan di kanal kanan (C4) sebaliknya. Pita mu dan beta diberi bayangan.</p></div>
<div class="card"><h3>Seberapa besar bedanya?</h3>
 <svg class="fig" id="gErd" viewBox="0 0 680 240" role="img" aria-label="Perubahan daya kanan dibanding kiri"></svg>
 <div id="tbC34"></div>
 <p class="note">Perubahan = (daya saat kanan − daya saat kiri) ÷ daya saat kiri. Hijau: arahnya sesuai teori kontralateral. Nilai p memakai uji t Welch pada log daya per epoch, tanpa koreksi untuk 4 pengujian (batas Bonferroni sekitar 0,0125).</p></div>
<div class="card simc"><h3>Simulasi: dari sinyal ke daya mu dan uji t</h3><p class="note" style="margin:0 0 8px">Metode Welch langkah demi langkah pada satu epoch (segmen, jendela Hann, FFT, rata-rata), lalu daya pita, perbandingan kiri vs kanan, dan uji t. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim6"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b6">← Kontrol kualitas</button><button class="btn primary" id="nAn">Lanjut ke CSP →</button></div>
</section>

<!-- TAHAP 4 -->
<section class="stage" id="sec3">
<h2>6. Ekstraksi fitur (CSP)</h2>
<p class="why">CSP mencari kombinasi kanal yang membuat varians sangat berbeda antara kelas kiri dan kanan, lalu meringkas tiap epoch menjadi beberapa angka (fitur). Di sini CSP dilatih pada semua epoch hanya untuk ilustrasi. Evaluasi yang jujur dilakukan di tahap 8 dan 9.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label for="pM">Pasang komponen (fitur = 2 × nilai ini)</label><input type="number" id="pM" value="2" min="1" max="6"></div>
  <div class="fld"><label for="pAlpha">Regularisasi kovarians</label><input type="number" id="pAlpha" value="0.05" min="0" max="0.5" step=".01"></div>
  <div class="fld"><label for="pMode">Peta kepala menampilkan</label><select id="pMode"><option value="A">Pola spasial (lebih mudah ditafsirkan)</option><option value="W">Bobot filter</option></select></div>
 </div>
 <div class="actions"><button class="btn primary" id="r3">Jalankan tahap ini</button></div>
 <div class="prog" id="p3"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m3"></div>
</div>
<div class="stats" id="k3"></div>
<div class="card"><h3>Fitur tiap epoch</h3><div class="legend"><span><i style="background:var(--kanan)"></i>kanan</span><span><i style="background:var(--kiri)"></i>kiri</span></div>
 <svg class="fig" id="g4a" viewBox="0 0 680 330" role="img" aria-label="Fitur CSP pertama dan terakhir"></svg></div>
<div class="card"><h3>Eigenvalue komponen</h3><svg class="fig" id="g4b" viewBox="0 0 680 200" role="img" aria-label="Eigenvalue CSP"></svg>
 <p class="note">Nilai dekat 1: varians besar saat kelas kanan. Nilai dekat 0: varians besar saat kelas kiri. Komponen di kedua ujung (berwarna) dipakai sebagai fitur.</p></div>
<div class="card"><h3>Di kepala mana komponen itu berada?</h3><svg class="fig" id="g4c" viewBox="0 0 680 310" role="img" aria-label="Peta kepala komponen CSP"></svg>
 <p class="note">Warna menunjukkan arah dan besar bobot tiap elektroda (posisi diperkirakan dari namanya). Pada data yang baik, bobot besar jatuh di sekitar C3 dan C4. Bila jatuh di dahi atau pinggir kepala, curigai noise.</p></div>
<div class="card simc"><h3>Simulasi: CSP dengan 2 kanal yang bisa dihitung tangan</h3><p class="note" style="margin:0 0 8px">CSP yang sama dengan tahap ini, tetapi hanya memakai C3 dan C4 supaya matriksnya 2 × 2: kovarians, rata-rata kelas, arah terbaik, dan fitur. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim3"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b3">← Analisis C3/C4</button><button class="btn primary" id="n3">Lanjut ke LDA →</button></div>
</section>

<!-- TAHAP 5 -->
<section class="stage" id="sec4">
<h2>7. Machine learning (LDA)</h2>
<p class="why">Data dibagi menjadi latih dan uji. CSP dan LDA dilatih hanya pada data latih, lalu menebak data uji yang belum pernah dilihat. Skor LDA positif berarti tebakan kanan, negatif berarti kiri.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label for="pTest">Porsi data uji (<span id="pTestV">30</span>%)</label><input type="range" id="pTest" min="10" max="50" value="30" step="5"></div>
  <div class="fld"><label for="pSeed">Seed pembagian acak</label><input type="number" id="pSeed" value="1" min="0"></div>
  <div class="fld"><label for="pShr">Shrinkage LDA</label><input type="number" id="pShr" value="0.05" min="0" max="0.9" step=".01"></div>
 </div>
 <div class="actions"><button class="btn primary" id="r4">Latih dan uji</button><button class="btn" id="r4b">Acak ulang pembagian</button></div>
 <div class="prog" id="p4"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m4"></div>
</div>
<div class="stats" id="k4"></div>
<div class="card"><h3>Skor LDA tiap epoch</h3><div class="legend"><span><i style="background:var(--kanan);border-radius:50%"></i>kanan</span><span><i style="background:var(--kiri)"></i>kiri</span><span><i style="border:2px solid var(--ink);box-sizing:border-box"></i>tebakan salah</span></div>
 <svg class="fig" id="g5a" viewBox="0 0 680 270" role="img" aria-label="Skor LDA data latih dan uji"></svg>
 <div id="cm5"></div></div>
<div class="card simc"><h3>Simulasi: cara LDA belajar dan menebak</h3><p class="note" style="margin:0 0 8px">Memakai pembagian latih/uji yang sama dengan tahap ini: rata-rata kelas, kovarians + shrinkage, bobot dan bias, lalu skor epoch uji. Pilih epoch uji lain di daftar. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim4"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b4">← CSP</button><button class="btn primary" id="n4">Lanjut ke Cross-validation →</button></div>
</section>

<!-- TAHAP 7: cross-validation (indeks internal 8) -->
<section class="stage" id="sec8">
<h2>8. Cross-validation</h2>
<p class="why">Satu kali bagi data menjadi latih dan uji (tahap 7) bisa menyesatkan, apalagi dengan hanya sekitar 40 epoch. Cross-validation membagi epoch menjadi <b>k bagian (fold)</b>. Bergiliran, satu fold menjadi data uji dan sisanya data latih, sehingga setiap epoch diuji tepat satu kali. Seluruh proses diulang dengan pengacakan berbeda, dan CSP serta LDA <b>dilatih ulang di dalam setiap fold</b> supaya data uji benar-benar belum pernah dilihat (tanpa data leakage).</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label for="pK">Jumlah fold (k)</label><input type="number" id="pK" value="5" min="2" max="10"></div>
  <div class="fld"><label for="pReps">Pengulangan (pengacakan ulang)</label><input type="number" id="pReps" value="5" min="1" max="10"></div>
  <div class="fld"><label for="pCvSeed">Seed pengacakan fold</label><input type="number" id="pCvSeed" value="0" min="0"></div>
 </div>
 <div class="actions"><button class="btn primary" id="r8">Jalankan cross-validation</button></div>
 <div class="prog" id="p8"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m8"></div>
</div>
<div class="stats" id="k8"></div>
<div class="card"><h3>Cara data dibagi</h3><svg class="fig" id="gCvMap" viewBox="0 0 680 160" role="img" aria-label="Pembagian data latih dan uji tiap fold"></svg>
 <p class="note">Tiap baris adalah satu putaran. Kotak berwarna adalah epoch yang diuji pada putaran itu, kotak abu-abu dipakai melatih. Dalam lima baris, setiap kotak berwarna muncul tepat satu kali.</p></div>
<div class="card"><h3>Akurasi tiap fold</h3><svg class="fig" id="g6a" viewBox="0 0 680 280" role="img" aria-label="Akurasi tiap fold"></svg>
 <p class="note">Tiap batang adalah satu fold. Fold hanya menguji sekitar 8 epoch, jadi satu epoch salah menggeser akurasi fold lebih dari 10 poin. Karena itu yang dipakai adalah rata-rata semua fold, bukan satu fold saja.</p></div>
<div class="card"><h3>Simulasi bergerak: cross-validation dengan data mini</h3>
 <p class="note" style="margin:0 0 8px">Supaya bisa dihitung dengan tangan, simulasi ini memakai 12 epoch pasien ini (6 kiri, 6 kanan) dengan 2 fitur saja (log-daya C3 dan C4) dan 3 fold. Langkahnya sama persis dengan cross-validation asli di atas: acak per kelas, bagi ke fold, latih ulang di setiap putaran, uji, lalu rata-rata. Tekan ▶ Putar atau geser langkahnya.</p>
 <div id="evrSimCv"><p class="note">Jalankan cross-validation di atas dulu.</p></div></div>
<div class="card evr-learn"><h3>Bahan belajar: konsep kunci cross-validation</h3>
 <ul class="concl">
  <li><b>Kenapa tidak cukup sekali bagi data?</b> Di tahap 7 data uji hanya sekitar 12 epoch. Ganti seed sedikit saja, akurasinya bisa melompat puluhan poin. Hasil satu kali bagi data lebih banyak dipengaruhi keberuntungan daripada kemampuan model.</li>
  <li><b>k-fold.</b> Epoch dibagi menjadi k bagian. Bergiliran, satu bagian menjadi data uji dan sisanya data latih. Setelah k putaran, setiap epoch pernah diuji tepat satu kali. Akurasi akhir = rata-rata semua fold.</li>
  <li><b>Stratified.</b> Setiap fold berisi kiri dan kanan dengan proporsi seimbang (misalnya 4 kiri + 4 kanan). Tanpa ini, satu fold bisa berisi satu kelas saja dan akurasinya menyesatkan.</li>
  <li><b>Pengulangan dan seed.</b> Seluruh k-fold diulang dengan pengacakan berbeda, lalu dirata-rata. Seed menentukan pengacakan, jadi seed yang sama selalu memberi hasil yang sama dan bisa diulang orang lain. Simpangan baku menunjukkan seberapa stabil hasilnya.</li>
  <li><b>Tanpa data leakage.</b> CSP dan LDA dilatih ulang di dalam setiap fold hanya dari data latih. Kalau CSP dihitung dari semua epoch sebelum dibagi, informasi data uji ikut bocor dan akurasi terlihat jauh lebih tinggi dari kenyataan (lihat pembanding leakage di tahap 9).</li>
  <li><b>Memilih angka.</b> k = 5 adalah jalan tengah untuk sekitar 40 epoch: 32 epoch untuk latih, 8 untuk uji. k kecil membuat data latih sedikit; k besar membuat tiap fold hanya menguji sedikit epoch sehingga akurasi per fold sangat bergejolak.</li>
  <li><b>Coba sendiri:</b> jalankan dengan seed 0, 1, dan 2 lalu bandingkan rata-ratanya; ganti k = 5 menjadi k = 10. Jangan memilih setelan yang akurasinya paling tinggi lalu hanya melaporkan itu, karena itu juga bentuk "mengintip" data uji.</li>
 </ul></div>
<div class="nav"><button class="btn" id="b8">← LDA</button><button class="btn primary" id="nCv">Lanjut ke Evaluasi →</button></div>
</section>

<!-- TAHAP 8: evaluasi -->
<section class="stage" id="sec5">
<h2>9. Evaluasi</h2>
<p class="why">Menilai hasil cross-validation dari tahap 8: akurasi rata-rata, matriks konfusi, dan apakah akurasi melewati batas tebakan acak. Hasilnya juga dibandingkan dengan skenario data leakage dan dengan model sederhana yang hanya memakai C3 dan C4.</p>
<div class="card"><h3>Parameter</h3>
 <div class="params">
  <div class="fld"><label>Pembanding</label><div class="row"><input type="checkbox" id="pCmp" checked><span>Tampilkan leakage dan C3/C4 saja</span></div></div>
 </div>
 <div class="actions"><button class="btn primary" id="r5">Jalankan tahap ini</button></div>
 <div class="prog" id="p5"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m5"></div>
</div>
<div class="stats" id="k5"></div>
<div class="card"><h3>Tiga cara menghitung akurasi</h3><svg class="fig" id="g6b" viewBox="0 0 680 190" role="img" aria-label="Perbandingan CSP benar, leakage, dan C3 C4 saja"></svg><div id="cm6"></div>
 <p class="note" id="n6"></p></div>
<div class="card"><h3>Metrik evaluasi lengkap</h3>
 <div id="evrMet"><p class="note">Jalankan tahap ini untuk menghitung metrik.</p></div>
 <p class="note">Metrik dihitung dari matriks konfusi gabungan semua pengulangan (setiap epoch diuji sekali di tiap pengulangan), sehingga akurasinya sama dengan akurasi rata-rata cross-validation. Matriks konfusi di kartu atas hanya dari pengulangan pertama.</p></div>
<div class="card"><h3>Keputusan model: geser ambang dan lihat akibatnya</h3>
 <p class="note" style="margin:0 0 8px">Setiap titik adalah satu epoch saat menjadi data uji (pengulangan pertama). Posisi kiri-kanan = skor LDA. Model menebak <b>kanan</b> bila skor di sebelah kanan garis ambang. Geser ambang untuk melihat matriks konfusi, sensitivitas, spesifisitas, dan titik ROC berubah. Klik sebuah titik untuk melihat cara skornya dihitung.</p>
 <div id="evrThr"><p class="note">Jalankan tahap ini dulu.</p></div></div>
<div class="card"><h3>Simulasi bergerak: dari skor ke matriks konfusi</h3>
 <p class="note" style="margin:0 0 8px">Epoch uji dimasukkan satu per satu: skor dibandingkan dengan ambang 0, ditebak kiri atau kanan, lalu masuk ke sel matriks konfusi. Setelah semua masuk, metrik dihitung langkah demi langkah.</p>
 <div id="evrSimCm"><p class="note">Jalankan tahap ini dulu.</p></div></div>
<div class="card evr-learn"><h3>Bahan belajar: cara menghitung, dengan angka pasien ini</h3><div id="evrLearn" class="concl"><p class="note">Jalankan tahap ini dulu.</p></div></div>
<div class="card"><h3>Uji permutasi (apakah akurasinya hanya kebetulan?)</h3>
 <p class="why" style="margin:0 0 10px">Label kiri/kanan diacak, lalu seluruh cross-validation diulang dengan pengaturan yang sama. Ini diulang berkali-kali untuk melihat sebaran akurasi bila model sebenarnya tidak belajar apa-apa. Bila akurasi asli jarang dicapai oleh label acak (p &lt; 0,05), hasilnya bukan kebetulan. Uji ini melengkapi ambang binomial.</p>
 <div class="params"><div class="fld"><label for="pPermN">Jumlah permutasi</label><select id="pPermN"><option value="50">50 (cepat)</option><option value="100" selected>100</option><option value="200">200</option><option value="500">500 (lama)</option></select></div></div>
 <div class="actions"><button class="btn primary" id="rPerm">Jalankan uji permutasi</button></div>
 <div class="prog" id="pPerm"><i></i><span>Belum dijalankan</span></div><div class="msg" id="mPerm"></div>
 <svg class="fig" id="gPerm" viewBox="0 0 680 230" role="img" aria-label="Sebaran akurasi dari label acak"></svg>
 <p class="note" id="permTxt"></p></div>
<div class="card"><h3>Teks siap pakai untuk laporan (bagian cross-validation dan evaluasi)</h3>
 <p class="note" style="margin:0 0 8px">Disusun otomatis dari angka di atas. Periksa dan sesuaikan gaya bahasanya sebelum dipakai.</p>
 <div class="actions"><button class="btn" id="repCopy">Salin teks</button><button class="btn" id="repSave">Unduh .txt</button></div><div class="msg" id="mRep"></div>
 <div id="repTxt" class="concl"></div></div>
<div class="nav"><button class="btn" id="b5">← Cross-validation</button><button class="btn primary" id="nEv">Lanjut ke Kesimpulan →</button></div>
</section>

<!-- TAHAP 8: kesimpulan (indeks internal 7) -->
<section class="stage" id="sec7">
<h2>10. Kesimpulan</h2>
<p class="why">Menyusun kesimpulan dari hasil yang sudah kamu jalankan: apakah EEG pasien ini cukup bisa dibedakan antara imajinasi tangan kiri dan kanan, dan kenapa akurasinya tinggi atau rendah. Teks disusun otomatis dari angka di tahap sebelumnya, jadi berubah mengikuti data yang kamu unggah.</p>
<div class="card"><h3>Susun kesimpulan</h3>
 <div class="actions"><button class="btn primary" id="r7">Susun kesimpulan</button><button class="btn" id="cCopy">Salin teks</button><button class="btn" id="cSave">Unduh .txt</button></div>
 <div class="prog" id="p7"><i></i><span>Belum dijalankan</span></div><div class="msg" id="m7"></div>
</div>
<div class="card" id="conclCard" style="display:none"><div id="concl" class="concl"></div></div>
<div class="card simc"><h3>Simulasi: aturan yang menyusun kesimpulan</h3><p class="note" style="margin:0 0 8px">Kesimpulan di atas disusun dari beberapa aturan. Di sini setiap aturan diperiksa dengan angka pasien ini. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim7"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="b7">← Evaluasi</button><button class="btn primary" id="nKs">Lanjut ke Rekap per pasien →</button></div>
</section>

<!-- TAHAP 11: rekap per pasien (indeks internal 10) -->
<section class="stage" id="sec10">
<h2>11. Rekap per pasien</h2>
<p class="why">Tiap file diproses sendiri-sendiri. Begitu sebuah file selesai di tahap Evaluasi (atau dikeluarkan di Kontrol kualitas), hasilnya otomatis dicatat di sini, satu baris per pasien. Dari sini kamu bisa melihat hasil tiap pasien, membandingkannya, dan membaca kenapa ada yang tinggi dan ada yang rendah. Rekap tersimpan di komputer ini sampai kamu menghapusnya; memproses ulang file yang sama menimpa barisnya. Data simulasi tidak dicatat.</p>
<div class="card"><div class="actions"><button class="btn" id="rCsv">Unduh CSV</button><button class="btn" id="rCopy">Salin ringkasan</button><button class="btn" id="rClear">Hapus rekap</button></div><div class="msg" id="m10"></div></div>
<div class="stats" id="k10"></div>
<div class="card"><h3>Akurasi tiap pasien</h3><div class="legend"><span><i style="background:var(--good)"></i>di atas ambang acak</span><span><i style="background:var(--ink3)"></i>di atas 50% tetapi belum melewati ambang</span><span><i style="background:var(--erd)"></i>50% atau kurang</span></div>
 <svg class="fig" id="gRek" viewBox="0 0 680 100" role="img" aria-label="Akurasi cross-validation tiap pasien"></svg>
 <p class="note">Garis putus oranye pendek pada tiap baris adalah ambang tebakan acak pasien itu. Pasien yang dikeluarkan tidak punya batang.</p></div>
<div class="card"><h3>Tabel per pasien</h3><div id="tbRek"></div></div>
<div class="card"><h3>Kenapa ada yang tinggi dan rendah?</h3><div id="rekTxt" class="concl"></div></div>
<div class="card simc"><h3>Simulasi: merangkum semua pasien</h3><p class="note" style="margin:0 0 8px">Rata-rata, simpangan baku, jumlah pasien yang lolos ambang, dan uji t satu sampel, dengan angka dari tabel rekap. Tekan ▶ Putar atau geser langkahnya.</p><div id="sim10"><p class="note">Jalankan tahap ini dulu, simulasinya akan muncul otomatis.</p></div></div>
<div class="nav"><button class="btn" id="bRk">← Kesimpulan</button><span></span></div>
</section>

<details class="log"><summary>Log proses</summary><pre id="log"></pre></details>
</main>
</div>

<script>
(function (root) {
'use strict';
/* ====== Inti algoritma pipeline EEG motor imagery (tanpa DOM, bisa diuji di Node) ====== */

function mulberry(a) { return function () { a |= 0; a = a + 0x6D2B79F5 | 0; var t = Math.imul(a ^ a >>> 15, 1 | a); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; }; }
function gaussFn(r) { return function () { var u = 1 - r(), v = r(); return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * v); }; }

/* ---------- EDF ---------- */
function parseEdf(buf) {
  var u8 = new Uint8Array(buf), dv = new DataView(buf);
  if (u8.length < 256) throw new Error('Berkas terlalu kecil untuk EDF');
  function txt(o, l) { var s = ''; for (var i = 0; i < l; i++) s += String.fromCharCode(u8[o + i]); return s.trim(); }
  var hdr = parseInt(txt(184, 8), 10), nrec = parseInt(txt(236, 8), 10), rdur = parseFloat(txt(244, 8)), ns = parseInt(txt(252, 4), 10);
  if (!(ns > 0 && hdr >= 256 && rdur > 0)) throw new Error('Header EDF tidak valid. Pastikan ini berkas .edf.');
  var o = 256, labels = [], dims = [], pmin = [], pmax = [], dmin = [], dmax = [], nsamp = [];
  function field(len, arr, conv) { for (var i = 0; i < ns; i++) arr.push(conv ? conv(txt(o + i * len, len)) : txt(o + i * len, len)); o += ns * len; }
  field(16, labels); o += ns * 80; field(8, dims); field(8, pmin, Number); field(8, pmax, Number); field(8, dmin, Number); field(8, dmax, Number); o += ns * 80; field(8, nsamp, Number);
  var per = 0, i;
  for (i = 0; i < ns; i++) per += nsamp[i];
  var recBytes = per * 2, maxRec = Math.floor((buf.byteLength - hdr) / recBytes);
  if (!(nrec > 0)) nrec = maxRec;
  nrec = Math.min(nrec, maxRec);
  if (nrec < 1) throw new Error('Berkas EDF tidak berisi data');
  var data = [], gain = [], off = [], unit = [];
  for (i = 0; i < ns; i++) {
    data.push(new Float64Array(nrec * nsamp[i]));
    var g = (pmax[i] - pmin[i]) / (dmax[i] - dmin[i]); if (!isFinite(g) || g === 0) g = 1;
    gain.push(g); off.push(pmin[i] - dmin[i] * g);
    var d = dims[i].toLowerCase().replace(/\s/g, ''); unit.push(d === 'mv' ? 1000 : (d === 'v' ? 1e6 : 1));
  }
  var p = hdr;
  for (var r = 0; r < nrec; r++) {
    for (i = 0; i < ns; i++) {
      var n = nsamp[i], arr = data[i], base = r * n, gi = gain[i], oi = off[i], ui = unit[i];
      for (var k = 0; k < n; k++) { arr[base + k] = (dv.getInt16(p, true) * gi + oi) * ui; p += 2; }
    }
  }
  var out = [];
  for (i = 0; i < ns; i++) { if (/annotations/i.test(labels[i])) continue; out.push({ name: labels[i], fs: nsamp[i] / rdur, x: data[i] }); }
  return { signals: out, dur: nrec * rdur };
}

function parseCsvSignals(text, fs) {
  var lines = text.split(/\r?\n/).filter(function (l) { return l.trim().length; });
  if (lines.length < 3) throw new Error('CSV terlalu pendek');
  var sep = lines[0].indexOf('\t') >= 0 ? '\t' : (lines[0].indexOf(';') >= 0 ? ';' : ',');
  var head = lines[0].split(sep).map(function (s) { return s.trim().replace(/^"|"$/g, ''); });
  var keep = [];
  head.forEach(function (h, i) { if (!/^(time|waktu|t|sample|index)$/i.test(h)) keep.push(i); });
  var n = lines.length - 1, cols = keep.map(function () { return new Float64Array(n); });
  for (var r = 0; r < n; r++) {
    var parts = lines[r + 1].split(sep);
    for (var c = 0; c < keep.length; c++) { var v = parseFloat(parts[keep[c]]); cols[c][r] = isFinite(v) ? v : 0; }
  }
  return { signals: keep.map(function (k, c) { return { name: head[k], fs: fs, x: cols[c] }; }), dur: n / fs };
}

function classify(sigs) {
  return sigs.map(function (s) {
    var n = s.name, t;
    if (n === '' || /^(trig|trigger|status|sti|stim|event|marker)/i.test(n)) t = 'trigger';
    else if (/eog|^heo|^veo/i.test(n)) t = 'eog';
    else t = 'eeg';
    if (t === 'eeg') {
      var L = s.x.length, m = 0, v = 0, c = 0, i;
      for (i = 0; i < L; i += 7) { m += s.x[i]; c++; } m /= c;
      for (i = 0; i < L; i += 7) v += (s.x[i] - m) * (s.x[i] - m);
      if (Math.sqrt(v / c) < 1e-9) t = 'flat';
    }
    return t;
  });
}

/* ---------- filter ---------- */
function biquad(type, fs, f0, Q) {
  var w = 2 * Math.PI * f0 / fs, c = Math.cos(w), s = Math.sin(w), al = s / (2 * Q), b0, b1, b2, a0 = 1 + al, a1 = -2 * c, a2 = 1 - al;
  if (type === 'lp') { b0 = (1 - c) / 2; b1 = 1 - c; b2 = (1 - c) / 2; }
  else if (type === 'hp') { b0 = (1 + c) / 2; b1 = -(1 + c); b2 = (1 + c) / 2; }
  else { b0 = 1; b1 = -2 * c; b2 = 1; }
  return [b0 / a0, b1 / a0, b2 / a0, a1 / a0, a2 / a0];
}
function biquadRun(x, co) {
  var y = new Float64Array(x.length), z1 = 0, z2 = 0;
  for (var i = 0; i < x.length; i++) { var v = x[i], o = co[0] * v + z1; z1 = co[1] * v - co[3] * o + z2; z2 = co[2] * v - co[4] * o; y[i] = o; }
  return y;
}
function filtfilt(x, co) {
  var n = x.length, P = Math.min(n - 1, 2000), e = new Float64Array(n + 2 * P), i;
  for (i = 0; i < P; i++) { e[i] = 2 * x[0] - x[P - i]; e[n + P + i] = 2 * x[n - 1] - x[n - 2 - i]; }
  e.set(x, P);
  var y = biquadRun(e, co); y.reverse(); y = biquadRun(y, co); y.reverse();
  return y.slice(P, P + n);
}
function preprocess(x, fs, o) {
  var n = x.length, m = 0, i, y = new Float64Array(n);
  for (i = 0; i < n; i++) m += x[i]; m /= n;
  for (i = 0; i < n; i++) y[i] = x[i] - m;
  if (o.notch) for (var h = 1; h <= 2; h++) { var f = o.notch * h; if (f < fs / 2 * 0.9) y = filtfilt(y, biquad('notch', fs, f, 30)); }
  if (o.lo > 0) y = filtfilt(y, biquad('hp', fs, o.lo, Math.SQRT1_2));
  if (o.hi > 0 && o.hi < fs / 2) y = filtfilt(y, biquad('lp', fs, o.hi, Math.SQRT1_2));
  return y;
}
function stdev(x) { var n = x.length, m = 0, v = 0, i; for (i = 0; i < n; i++) m += x[i]; m /= n; for (i = 0; i < n; i++) v += (x[i] - m) * (x[i] - m); return Math.sqrt(v / n); }

/* ---------- FFT dan PSD Welch ---------- */
function fft(re, im) {
  var n = re.length, i, j, bit, t;
  for (i = 1, j = 0; i < n; i++) { bit = n >> 1; for (; j & bit; bit >>= 1) j ^= bit; j ^= bit; if (i < j) { t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; } }
  for (var len = 2; len <= n; len <<= 1) {
    var ang = -2 * Math.PI / len, wr = Math.cos(ang), wi = Math.sin(ang), half = len >> 1;
    for (i = 0; i < n; i += len) {
      var cr = 1, ci = 0;
      for (var k = 0; k < half; k++) {
        var a = i + k, b = a + half, vr = re[b] * cr - im[b] * ci, vi = re[b] * ci + im[b] * cr;
        re[b] = re[a] - vr; im[b] = im[a] - vi; re[a] += vr; im[a] += vi;
        t = cr * wr - ci * wi; ci = cr * wi + ci * wr; cr = t;
      }
    }
  }
}
function welch(x, fs) {
  var nper = 1; while (nper * 2 <= 2 * fs) nper *= 2;
  nper = Math.min(nper, Math.pow(2, Math.floor(Math.log2(x.length))));
  var hop = nper >> 1, w = new Float64Array(nper), sw = 0, i;
  for (i = 0; i < nper; i++) { w[i] = 0.5 - 0.5 * Math.cos(2 * Math.PI * i / nper); sw += w[i] * w[i]; }
  var nb = nper / 2 + 1, p = new Float64Array(nb), cnt = 0, re = new Float64Array(nper), im = new Float64Array(nper);
  for (var s = 0; s + nper <= x.length; s += hop) {
    var m = 0; for (i = 0; i < nper; i++) m += x[s + i]; m /= nper;
    for (i = 0; i < nper; i++) { re[i] = (x[s + i] - m) * w[i]; im[i] = 0; }
    fft(re, im);
    for (i = 0; i < nb; i++) p[i] += (re[i] * re[i] + im[i] * im[i]) / (fs * sw) * (i > 0 && i < nb - 1 ? 2 : 1);
    cnt++;
  }
  var f = new Float64Array(nb);
  for (i = 0; i < nb; i++) { f[i] = i * fs / nper; p[i] /= Math.max(1, cnt); }
  return { f: f, p: p };
}

/* ---------- penanda ---------- */
function eventsFromPattern(o) {
  var n = o.count || Math.floor(o.nSamples / o.fs / o.trialSec), ev = [];
  for (var i = 0; i < n; i++) {
    var s = Math.round((i * o.trialSec + o.miOffsetSec) * o.fs);
    ev.push({ s: s, label: (i + (o.first === 'kanan' ? 1 : 0)) % 2 });
  }
  return ev;
}
function eventsFromTrigger(trig, fs, code, first) {
  var ev = [], prev = false;
  for (var i = 0; i < trig.length; i++) {
    var on = Math.round(trig[i]) === code;
    if (on && !prev) ev.push({ s: i, label: (ev.length + (first === 'kanan' ? 1 : 0)) % 2 });
    prev = on;
  }
  return ev;
}
function parseLabel(v, numMap) {
  var s = String(v).trim().toLowerCase();
  if (/kiri|left|^l$/.test(s)) return 0;
  if (/kanan|right|^r$/.test(s)) return 1;
  var n = Number(s);
  if (isFinite(n)) { if (numMap === '12') return n === 1 ? 0 : (n === 2 ? 1 : -1); return n === 0 ? 0 : (n === 1 ? 1 : -1); }
  return -1;
}
function parseEvents(text, o) {
  var lines = text.split(/\r?\n/).filter(function (l) { return l.trim().length; });
  if (lines.length < 2) throw new Error('Berkas penanda kosong');
  var sep = lines[0].indexOf('\t') >= 0 ? '\t' : (lines[0].indexOf(';') >= 0 ? ';' : ',');
  var head = lines[0].split(sep).map(function (s) { return s.trim().toLowerCase().replace(/^"|"$/g, ''); });
  var iO = head.indexOf('onset'), iV = head.indexOf('value');
  var iT = head.indexOf('trial_type'); if (iT < 0) iT = head.indexOf('label'); if (iT < 0) iT = head.indexOf('class');
  if (iO < 0 || iT < 0) throw new Error('Berkas penanda perlu kolom "onset" dan "trial_type" (atau "label").');
  function collect(useCode) {
    var rows = [];
    for (var r = 1; r < lines.length; r++) {
      var p = lines[r].split(sep);
      if (useCode && iV >= 0 && Number(p[iV]) !== o.code) continue;
      var t = parseFloat(p[iO]), lab = parseLabel(p[iT], o.numMap);
      if (!isFinite(t) || lab < 0) continue;
      rows.push({ t: t, label: lab });
    }
    return rows;
  }
  function both(rows) { var a = 0, b = 0; rows.forEach(function (x) { if (x.label === 0) a++; else b++; }); return a > 0 && b > 0; }
  var rows = collect(true);
  // Format BIDS (versi .bdf): satu baris per trial dan kolom value berisi label. Bila saringan kode hanya menyisakan satu kelas, baca semua baris.
  if (iV >= 0 && !both(rows)) { var all = collect(false); if (both(all)) { all.bidsStyle = true; return all; } }
  return rows;
}

/* ---------- epoch ---------- */
function epochOne(chs, fs, ev, t0, t1, limUv) {
  var N = chs.length, n = chs[0].length, a = Math.round(t0 * fs), T = Math.round((t1 - t0) * fs), s0 = ev.s + a;
  if (s0 < 0 || s0 + T > n) return { s: ev.s, label: ev.label, keep: false, pp: NaN, reason: 'di luar rekaman' };
  var pp = 0, mean = new Float64Array(N), c, i, d;
  for (c = 0; c < N; c++) {
    var x = chs[c], mn = Infinity, mx = -Infinity, sm = 0;
    for (i = 0; i < T; i++) { var v = x[s0 + i]; if (v < mn) mn = v; if (v > mx) mx = v; sm += v; }
    if (mx - mn > pp) pp = mx - mn; mean[c] = sm / T;
  }
  if (pp > limUv) return { s: ev.s, label: ev.label, keep: false, pp: pp, reason: 'amplitudo ekstrem' };
  var cov = new Float64Array(N * N);
  for (c = 0; c < N; c++) for (d = c; d < N; d++) {
    var xc = chs[c], xd = chs[d], mc = mean[c], md = mean[d], sum = 0;
    for (i = 0; i < T; i++) sum += (xc[s0 + i] - mc) * (xd[s0 + i] - md);
    sum /= (T - 1); cov[c * N + d] = sum; cov[d * N + c] = sum;
  }
  return { s: ev.s, label: ev.label, keep: true, pp: pp, cov: cov };
}

/* ---------- aljabar kecil ---------- */
function matMul(A, B, n) { var C = new Float64Array(n * n); for (var i = 0; i < n; i++) for (var k = 0; k < n; k++) { var a = A[i * n + k]; if (a === 0) continue; for (var j = 0; j < n; j++) C[i * n + j] += a * B[k * n + j]; } return C; }
function transpose(A, n) { var T = new Float64Array(n * n); for (var i = 0; i < n; i++) for (var j = 0; j < n; j++) T[j * n + i] = A[i * n + j]; return T; }
function eigSym(A0, n) {
  var A = Float64Array.from(A0), V = new Float64Array(n * n), i, j, k, p, q;
  for (i = 0; i < n; i++) V[i * n + i] = 1;
  var scale = 0; for (i = 0; i < n * n; i++) scale += A[i] * A[i];
  for (var sweep = 0; sweep < 80; sweep++) {
    var off = 0; for (i = 0; i < n; i++) for (j = i + 1; j < n; j++) off += A[i * n + j] * A[i * n + j];
    if (off <= 1e-26 * scale) break;
    for (p = 0; p < n - 1; p++) for (q = p + 1; q < n; q++) {
      var apq = A[p * n + q]; if (Math.abs(apq) < 1e-300) continue;
      var th = (A[q * n + q] - A[p * n + p]) / (2 * apq), t = (th >= 0 ? 1 : -1) / (Math.abs(th) + Math.sqrt(th * th + 1)), c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (k = 0; k < n; k++) { var akp = A[k * n + p], akq = A[k * n + q]; A[k * n + p] = c * akp - s * akq; A[k * n + q] = s * akp + c * akq; }
      for (k = 0; k < n; k++) { var apk = A[p * n + k], aqk = A[q * n + k]; A[p * n + k] = c * apk - s * aqk; A[q * n + k] = s * apk + c * aqk; }
      for (k = 0; k < n; k++) { var vkp = V[k * n + p], vkq = V[k * n + q]; V[k * n + p] = c * vkp - s * vkq; V[k * n + q] = s * vkp + c * vkq; }
    }
  }
  var vals = new Float64Array(n); for (i = 0; i < n; i++) vals[i] = A[i * n + i];
  return { vals: vals, vecs: V };
}
function solve(A0, b0, n) {
  var A = Float64Array.from(A0), b = Float64Array.from(b0), i, j, k;
  for (i = 0; i < n; i++) {
    var piv = i; for (j = i + 1; j < n; j++) if (Math.abs(A[j * n + i]) > Math.abs(A[piv * n + i])) piv = j;
    if (piv !== i) { for (k = 0; k < n; k++) { var t = A[i * n + k]; A[i * n + k] = A[piv * n + k]; A[piv * n + k] = t; } var tb = b[i]; b[i] = b[piv]; b[piv] = tb; }
    var d = A[i * n + i] || 1e-12;
    for (j = i + 1; j < n; j++) { var f = A[j * n + i] / d; for (k = i; k < n; k++) A[j * n + k] -= f * A[i * n + k]; b[j] -= f * b[i]; }
  }
  var x = new Float64Array(n);
  for (i = n - 1; i >= 0; i--) { var s = b[i]; for (j = i + 1; j < n; j++) s -= A[i * n + j] * x[j]; x[i] = s / (A[i * n + i] || 1e-12); }
  return x;
}

/* ---------- CSP ---------- */
function meanCov(covs, idx, N, alpha) {
  var M = new Float64Array(N * N), k;
  idx.forEach(function (i) { var c = covs[i], tr = 0; for (k = 0; k < N; k++) tr += c[k * N + k]; for (k = 0; k < N * N; k++) M[k] += c[k] / tr; });
  for (k = 0; k < N * N; k++) M[k] /= idx.length;
  if (alpha > 0) { var t = 0; for (k = 0; k < N; k++) t += M[k * N + k]; for (k = 0; k < N * N; k++) M[k] *= (1 - alpha); for (k = 0; k < N; k++) M[k * N + k] += alpha * t / N; }
  return M;
}
function cspFit(covs, y, idx, N, alpha) {
  var ia = idx.filter(function (i) { return y[i] === 1; }), ib = idx.filter(function (i) { return y[i] === 0; });
  var A = meanCov(covs, ia, N, alpha), B = meanCov(covs, ib, N, alpha), Cc = new Float64Array(N * N), k, i, j;
  for (k = 0; k < N * N; k++) Cc[k] = A[k] + B[k];
  var e1 = eigSym(Cc, N), L = e1.vals, U = e1.vecs, mx = 0; for (i = 0; i < N; i++) if (L[i] > mx) mx = L[i];
  var P = new Float64Array(N * N);
  for (i = 0; i < N; i++) { var sc = 1 / Math.sqrt(Math.max(L[i], mx * 1e-12)); for (k = 0; k < N; k++) P[i * N + k] = sc * U[k * N + i]; }
  var S1 = matMul(matMul(P, A, N), transpose(P, N), N), e2 = eigSym(S1, N), V = e2.vecs;
  var ord = []; for (i = 0; i < N; i++) ord.push(i);
  ord.sort(function (a, b) { return e2.vals[b] - e2.vals[a]; });
  var W = [], Apat = [], g = [];
  ord.forEach(function (jj) {
    var w = new Float64Array(N), a = new Float64Array(N);
    for (i = 0; i < N; i++) { var vij = V[i * N + jj]; for (k = 0; k < N; k++) { w[k] += vij * P[i * N + k]; a[k] += U[k * N + i] * Math.sqrt(Math.max(L[i], 0)) * vij; } }
    W.push(w); Apat.push(a); g.push(e2.vals[jj]);
  });
  return { W: W, A: Apat, g: g, N: N };
}
function cspFeat(cov, W, sel, N) {
  var v = [], sum = 0, q, i, j;
  for (q = 0; q < sel.length; q++) {
    var w = W[sel[q]], t = 0;
    for (i = 0; i < N; i++) { var r = 0; for (j = 0; j < N; j++) r += cov[i * N + j] * w[j]; t += w[i] * r; }
    v.push(t); sum += t;
  }
  return v.map(function (x) { return Math.log(Math.max(x, 1e-300)); });
}
function selIdx(N, m) { var s = [], i; for (i = 0; i < m; i++) s.push(i); for (i = 0; i < m; i++) s.push(N - 1 - i); return s; }

/* ---------- LDA ---------- */
function ldaFit(F, y, idx, shr) {
  var d = F[idx[0]].length, m1 = new Float64Array(d), m0 = new Float64Array(d), n1 = 0, n0 = 0, i, j, k;
  idx.forEach(function (t) { var f = F[t]; if (y[t] === 1) { n1++; for (k = 0; k < d; k++) m1[k] += f[k]; } else { n0++; for (k = 0; k < d; k++) m0[k] += f[k]; } });
  for (k = 0; k < d; k++) { m1[k] /= n1; m0[k] /= n0; }
  var S = new Float64Array(d * d);
  idx.forEach(function (t) { var f = F[t], m = y[t] === 1 ? m1 : m0; for (i = 0; i < d; i++) for (j = 0; j < d; j++) S[i * d + j] += (f[i] - m[i]) * (f[j] - m[j]); });
  var tr = 0; for (i = 0; i < d * d; i++) S[i] /= Math.max(1, idx.length - 2);
  for (i = 0; i < d; i++) tr += S[i * d + i];
  for (i = 0; i < d * d; i++) S[i] *= (1 - shr);
  for (i = 0; i < d; i++) S[i * d + i] += shr * tr / d + 1e-9;
  var diff = new Float64Array(d); for (k = 0; k < d; k++) diff[k] = m1[k] - m0[k];
  var w = solve(S, diff, d), b = 0; for (k = 0; k < d; k++) b -= w[k] * (m1[k] + m0[k]) / 2;
  return { w: w, b: b };
}
function ldaScore(m, f) { var s = m.b; for (var i = 0; i < f.length; i++) s += m.w[i] * f[i]; return s; }

/* ---------- model gabungan ---------- */
function fitModel(covs, y, idx, N, p) {
  var csp = cspFit(covs, y, idx, N, p.alpha), sel = selIdx(N, p.m), F = {};
  idx.forEach(function (i) { F[i] = cspFeat(covs[i], csp.W, sel, N); });
  return { csp: csp, sel: sel, lda: ldaFit(F, y, idx, p.shr), F: F, N: N };
}
function scoreCov(model, cov) { return ldaScore(model.lda, cspFeat(cov, model.csp.W, model.sel, model.N)); }
function accuracyOn(model, covs, y, idx) { var ok = 0, pred = []; idx.forEach(function (i) { var s = scoreCov(model, covs[i]), pr = s > 0 ? 1 : 0; pred.push(pr); if (pr === y[i]) ok++; }); return { acc: ok / idx.length, pred: pred }; }

/* ---------- pembagian data ---------- */
function shuffle(a, rng) { for (var i = a.length - 1; i > 0; i--) { var j = Math.floor(rng() * (i + 1)), t = a[i]; a[i] = a[j]; a[j] = t; } return a; }
function stratSplit(y, idx, testFrac, seed) {
  var rng = mulberry(seed), tr = [], te = [];
  [0, 1].forEach(function (c) {
    var a = shuffle(idx.filter(function (i) { return y[i] === c; }), rng), nt = Math.max(1, Math.round(a.length * testFrac));
    a.forEach(function (i, j) { (j < nt ? te : tr).push(i); });
  });
  return { train: tr, test: te };
}
function cvPlan(y, idx, k, reps, seed) {
  var plan = [];
  for (var r = 0; r < reps; r++) {
    var rng = mulberry(seed + 1000 * r + 17), folds = [], f, c = 0;
    for (f = 0; f < k; f++) folds.push([]);
    [0, 1].forEach(function (cl) { shuffle(idx.filter(function (i) { return y[i] === cl; }), rng).forEach(function (i) { folds[c % k].push(i); c++; }); });
    for (f = 0; f < k; f++) {
      var test = folds[f], tr = [];
      for (var g = 0; g < k; g++) if (g !== f) tr = tr.concat(folds[g]);
      plan.push({ rep: r, fold: f, train: tr, test: test });
    }
  }
  return plan;
}
function chanceThr(n) {
  var lf = [0], i; for (i = 1; i <= n; i++) lf[i] = lf[i - 1] + Math.log(i);
  for (var k = 0; k <= n; k++) {
    var tail = 0; for (var j = k; j <= n; j++) tail += Math.exp(lf[n] - lf[j] - lf[n - j] - n * Math.LN2);
    if (tail <= 0.05) return k / n;
  }
  return 1;
}

/* ---------- peta elektroda 2D (perkiraan) ---------- */
var POS = {
  fp1: [-.31, .92], fp2: [.31, .92], af3: [-.25, .78], af4: [.25, .78], afz: [0, .78],
  f7: [-.8, .58], f5: [-.62, .59], f3: [-.42, .6], f1: [-.22, .61], fz: [0, .62], f2: [.22, .61], f4: [.42, .6], f6: [.62, .59], f8: [.8, .58],
  ft7: [-.92, .3], fc5: [-.72, .31], fc3: [-.46, .31], fc1: [-.23, .31], fcz: [0, .31], fc2: [.23, .31], fc4: [.46, .31], fc6: [.72, .31], ft8: [.92, .3],
  t7: [-.98, 0], t3: [-.98, 0], c5: [-.75, 0], c3: [-.5, 0], c1: [-.25, 0], cz: [0, 0], c2: [.25, 0], c4: [.5, 0], c6: [.75, 0], t8: [.98, 0], t4: [.98, 0],
  tp7: [-.92, -.3], cp5: [-.72, -.31], cp3: [-.46, -.31], cp1: [-.23, -.31], cpz: [0, -.31], cp2: [.23, -.31], cp4: [.46, -.31], cp6: [.72, -.31], tp8: [.92, -.3],
  p7: [-.8, -.58], t5: [-.8, -.58], p5: [-.62, -.59], p3: [-.42, -.6], p1: [-.22, -.61], pz: [0, -.62], p2: [.22, -.61], p4: [.42, -.6], p6: [.62, -.59], p8: [.8, -.58], t6: [.8, -.58],
  o1: [-.3, -.92], oz: [0, -.98], o2: [.3, -.92]
};
function posOf(name, idx, total) {
  var p = POS[String(name).toLowerCase()];
  if (p) return p;
  var a = Math.PI * 2 * idx / Math.max(1, total);
  return [1.12 * Math.cos(a), 1.12 * Math.sin(a), true];
}

/* ---------- data simulasi ---------- */
var SIM_NAMES = ['FP1', 'FP2', 'Fz', 'F3', 'F4', 'F7', 'F8', 'FCz', 'FC3', 'FC4', 'FT7', 'FT8', 'Cz', 'C3', 'C4', 'T3', 'T4', 'CP3', 'CP4', 'TP7', 'TP8', 'Pz', 'P3', 'P4', 'T5', 'T6', 'Oz', 'O1', 'O2'];
function simulate(o) {
  var fs = 500, dur = 320, n = fs * dur, rng = mulberry(o.seed || 5), gs = gaussFn(rng), nc = SIM_NAMES.length, c, i, k;
  var erd = o.erd, nz = o.noise;
  var pl = POS.c3, pr = POS.c4;
  var gain = SIM_NAMES.map(function (nm) { var p = POS[nm.toLowerCase()]; var dl = Math.pow(p[0] - pl[0], 2) + Math.pow(p[1] - pl[1], 2), dr = Math.pow(p[0] - pr[0], 2) + Math.pow(p[1] - pr[1], 2); return [Math.exp(-dl / (2 * .32 * .32)), Math.exp(-dr / (2 * .32 * .32))]; });
  function sstep(x) { x = Math.max(0, Math.min(1, x)); return x * x * (3 - 2 * x); }
  var wMI = new Float64Array(n), cls = new Int8Array(n);
  for (i = 0; i < n; i++) {
    var t = i / fs, tr = Math.floor(t / 8), w = t - tr * 8;
    wMI[i] = sstep((w - 2) / .3) * (1 - sstep((w - 6) / .3)); cls[i] = tr % 2;
  }
  var phL = 0, phR = 1.3, srcL = new Float64Array(n), srcR = new Float64Array(n);
  for (i = 0; i < n; i++) {
    phL += 2 * Math.PI * 10.2 / fs + .03 * gs(); phR += 2 * Math.PI * 10.8 / fs + .03 * gs();
    var eL = cls[i] === 1 ? erd : .25 * erd, eR = cls[i] === 0 ? erd : .25 * erd;
    srcL[i] = 9 * (1 - eL * wMI[i]) * Math.sin(phL); srcR[i] = 9 * (1 - eR * wMI[i]) * Math.sin(phR);
  }
  var data = [], blinks = [];
  for (var b = 4; b < dur - 2; b += 9 + Math.floor(rng() * 8)) blinks.push(b);
  for (c = 0; c < nc; c++) {
    var x = new Float64Array(n), ar = 0, dph = rng() * 6.28, lph = rng() * 6.28, isFp = SIM_NAMES[c].indexOf('FP') === 0;
    for (i = 0; i < n; i++) {
      ar = .985 * ar + gs() * 1.1 * nz; var tt = i / fs;
      x[i] = gain[c][0] * srcL[i] + gain[c][1] * srcR[i] + ar + gs() * .8 * nz + 14 * Math.sin(2 * Math.PI * .2 * tt + dph) + 2.5 * Math.sin(2 * Math.PI * 50 * tt + lph);
    }
    if (isFp) blinks.forEach(function (bt) { for (var j = -75; j < 75; j++) { var idx = Math.round(bt * fs) + j; if (idx >= 0 && idx < n) x[idx] += 110 * Math.exp(-j * j / (2 * 28 * 28)); } });
    data.push({ name: SIM_NAMES[c], fs: fs, x: x });
  }
  var bad = [11, 27];
  bad.forEach(function (tr) { var ch = 1 + Math.floor(rng() * (nc - 1)), s0 = Math.round((tr * 8 + 3) * fs); for (var j = 0; j < 400; j++) data[ch].x[s0 + j] += 350 * Math.sin(j / 12); });
  var trg = new Float64Array(n);
  for (var tr2 = 0; tr2 < dur / 8; tr2++) { [[0, 1], [2, 2], [6, 3]].forEach(function (cd) { var s = Math.round((tr2 * 8 + cd[0]) * fs); trg[s] = cd[1]; trg[s + 1] = cd[1]; }); }
  data.push({ name: '', fs: fs, x: trg });
  return { signals: data, dur: dur };
}

root.Core = { mulberry: mulberry, gaussFn: gaussFn, parseEdf: parseEdf, parseCsvSignals: parseCsvSignals, classify: classify, preprocess: preprocess, stdev: stdev, welch: welch,
  eventsFromPattern: eventsFromPattern, eventsFromTrigger: eventsFromTrigger, parseEvents: parseEvents, epochOne: epochOne, cspFit: cspFit, cspFeat: cspFeat, selIdx: selIdx,
  ldaFit: ldaFit, ldaScore: ldaScore, fitModel: fitModel, scoreCov: scoreCov, accuracyOn: accuracyOn, stratSplit: stratSplit, cvPlan: cvPlan, chanceThr: chanceThr,
  posOf: posOf, POS: POS, simulate: simulate, eigSym: eigSym, SIM_NAMES: SIM_NAMES };
if (typeof module !== 'undefined') module.exports = root.Core;
})(typeof window !== 'undefined' ? window : globalThis);

</script>
<script>
(function () {
'use strict';
var C = window.Core;
var $ = function (i) { return document.getElementById(i); }, NS = 'http://www.w3.org/2000/svg';
function el(tag, cls, txt) { var e = document.createElement(tag); if (cls) e.className = cls; if (txt !== undefined) e.textContent = txt; return e; }
function sv(tag, attrs, txt, parent) { var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined && txt !== null) e.textContent = txt; if (parent) parent.appendChild(e); return e; }
function clear(n) { while (n.firstChild) n.removeChild(n.firstChild); }
function sleep(ms) { return new Promise(function (r) { setTimeout(r, ms); }); }
function fmt(x, d) { return x.toFixed(d).replace('.', ','); }
function pct(x, d) { return fmt(x * 100, d === undefined ? 1 : d) + '%'; }
function mean(a) { return a.reduce(function (s, v) { return s + v; }, 0) / a.length; }
function sd(a) { var m = mean(a); return Math.sqrt(a.reduce(function (s, v) { return s + (v - m) * (v - m); }, 0) / Math.max(1, a.length - 1)); }

/* Indeks internal tahap (dipertahankan dari versi awal): 0 unggah, 1 filter, 2 epoching, 3 CSP, 4 LDA, 5 evaluasi, 6 analisis C3/C4, 7 kesimpulan.
   Urutan tampil (sesuai outline) ditentukan ORDER. */
var STAGES = ['Unggah data', 'Filter 8–30 Hz', 'Epoching', 'Ekstraksi fitur (CSP)', 'Machine learning (LDA)', 'Evaluasi', 'Analisis C3/C4', 'Kesimpulan', 'Cross-validation', 'Kontrol kualitas', 'Rekap per pasien'];
var ORDER = [0, 1, 2, 9, 6, 3, 4, 8, 5, 7, 10], PRE = { 1: 0, 2: 1, 3: 9, 4: 3, 5: 8, 6: 9, 7: 5, 8: 3, 9: 2 }, NST = 11;
function posOf(i) { return ORDER.indexOf(i) + 1; }
var S, EV = { text: null, name: '' }, cur = 0, busy = false;
function fresh() { S = { sig: null, types: [], srcName: '', isSim: false, fs: 500, dur: 0, inc: [], flt: null, fo: null, good: [], std: [], names: [], events: null, epochs: null, kept: [], y: [], covs: [], N: 0, t0: .5, t1: 3.5, cspAll: null, split: null, model: null, cv: null, status: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], accCv: null, cvr: null, qc: null, ev: null, c34: null, conclText: '' }; }
fresh();

/* ---------- log, status, progres ---------- */
function log(t) { var d = new Date(), p = function (n) { return (n < 10 ? '0' : '') + n; }; var pre = $('log'); pre.textContent += p(d.getHours()) + ':' + p(d.getMinutes()) + ':' + p(d.getSeconds()) + '  ' + t + '\n'; pre.scrollTop = pre.scrollHeight; }
function renderSteps() {
  var ol = $('steps'); clear(ol);
  ORDER.forEach(function (i, pos) {
    var n = STAGES[i], li = el('li', 'st s' + S.status[i] + (i === cur ? ' cur' : '')); li.tabIndex = 0;
    li.appendChild(el('span', 'dot', S.status[i] === 2 ? '✓' : (S.status[i] === 3 ? '!' : String(pos + 1)))); li.appendChild(el('span', '', n));
    li.addEventListener('click', function () { go(i); }); li.addEventListener('keydown', function (e) { if (e.key === 'Enter') go(i); });
    ol.appendChild(li);
  });
  smSync();
}
function go(i) { cur = i; for (var k = 0; k < NST; k++) $('sec' + k).classList.toggle('on', k === i); renderSteps(); if (i === 10) renderRekap(); window.scrollTo(0, 0); }
function setStatus(i, s) { S.status[i] = s; renderSteps(); summary(); }
function msg(i, t, kind) { var m = $('m' + i); if (!m) return; m.className = 'msg' + (t ? ' show ' + (kind || 'info') : ''); m.textContent = t || ''; }
function prog(i, f, t) { var p = $('p' + i); if (!p) return; p.firstChild.style.width = Math.round(f * 100) + '%'; p.lastChild.textContent = t; }
function stats(i, list) { var b = $('k' + i); clear(b); list.forEach(function (x) { var d = el('div', 'stat'); d.appendChild(el('div', 'l', x[0])); d.appendChild(el('div', 'v', x[1])); b.appendChild(d); }); }
function lock(on) { busy = on; document.querySelectorAll('button').forEach(function (b) { b.disabled = on; }); }
function need(i) { var p = PRE[i]; if (S.status[p] !== 2) { msg(i, 'Selesaikan tahap ' + posOf(p) + ' (' + STAGES[p] + ') dulu.', 'warn'); return false; } return true; }
function invalidate(from) { // from: indeks internal tahap pertama (urutan 1..5) yang dibatalkan; C3/C4 (6) hanya bergantung pada epoch, kesimpulan (7) pada semuanya
  var targets = { 1: ['g2a', 'g2b', 'g2c', 'k1'], 2: ['g3a', 'g3b', 'k2'], 3: ['g4a', 'g4b', 'g4c', 'k3'], 4: ['g5a', 'cm5', 'k4'], 5: ['g6b', 'cm6', 'k5'], 6: ['gPsd', 'gErd', 'tbC34', 'k6'], 7: [], 8: ['gCvMap', 'g6a', 'k8'], 9: ['tbQc', 'k9'] };
  var list = []; for (var q = from; q < 6; q++) list.push(q); list.push(8); if (from <= 2) { list.push(6); list.push(9); } list.push(7);
  list.forEach(function (i) { S.status[i] = 0; (targets[i] || []).forEach(function (id) { clear($(id)); }); msg(i, ''); prog(i, 0, 'Belum dijalankan'); });
  S.ev = null; S.accCv = null; S.cvr = null; if (list.indexOf(6) >= 0) S.c34 = null; if (list.indexOf(9) >= 0) S.qc = null;
  clearConcl(); $('n6').textContent = ''; renderSteps(); summary();
}
function clearConcl() { S.conclText = ''; clear($('concl')); $('conclCard').style.display = 'none'; if (S.status[7]) { S.status[7] = 0; msg(7, ''); prog(7, 0, 'Belum dijalankan'); } }
function summary() {
  var b = $('sum'); clear(b);
  if (!S.sig) { b.textContent = 'Belum ada data. Mulai dari tahap 1.'; return; }
  function line(l, v) { var d = el('div'); d.appendChild(el('b', '', l + ': ')); d.appendChild(document.createTextNode(v)); b.appendChild(d); }
  line('Sumber', S.srcName); line('Sampling rate', fmt(S.fs, 0) + ' Hz'); line('Durasi', fmt(S.dur, 0) + ' detik'); line('Kanal EEG', String(S.inc.length));
  if (S.flt) line('Kanal layak', String(S.good.length));
  if (S.epochs) line('Epoch dipakai', S.kept.length + ' dari ' + S.epochs.length);
  if (S.accCv !== null) line('Akurasi CV', pct(S.accCv));
}

/* ---------- gambar ---------- */
function axisT(svg, t0, win, y, X0, W) {
  sv('line', { x1: X0, x2: X0 + W, y1: y, y2: y, class: 'ax' }, null, svg);
  var step = win <= 12 ? 1 : (win <= 40 ? 5 : 10);
  for (var t = Math.ceil(t0 / step) * step; t <= t0 + win + 1e-6; t += step) { var x = X0 + (t - t0) / win * W; sv('line', { x1: x, x2: x, y1: y, y2: y + 4, class: 'ax' }, null, svg); sv('text', { x: x, y: y + 17, 'text-anchor': 'middle' }, String(t), svg); }
}
function drawTrace(svg, x, fs, t0, win, top, h, cls, label) {
  var X0 = 60, W = 600, s0 = Math.max(0, Math.round(t0 * fs)), cnt = Math.min(Math.round(win * fs), x.length - s0), i, mn0 = 0;
  if (cnt < 2) return 0;
  for (i = 0; i < cnt; i++) mn0 += x[s0 + i]; mn0 /= cnt;
  var mx = 0; for (i = 0; i < cnt; i++) { var a = Math.abs(x[s0 + i] - mn0); if (a > mx) mx = a; } if (mx === 0) mx = 1;
  var d = '', cy = top + h / 2;
  for (var px = 0; px < W; px++) {
    var a0 = s0 + Math.floor(px * cnt / W), b0 = s0 + Math.floor((px + 1) * cnt / W); if (b0 <= a0) b0 = a0 + 1;
    var lo = 1e99, hi = -1e99; for (var k = a0; k < b0 && k < x.length; k++) { var v = x[k] - mn0; if (v < lo) lo = v; if (v > hi) hi = v; }
    d += (px ? 'L' : 'M') + (X0 + px) + ' ' + (cy - lo / mx * h * .45).toFixed(1) + 'L' + (X0 + px) + ' ' + (cy - hi / mx * h * .45).toFixed(1);
  }
  sv('line', { x1: X0, x2: X0 + W, y1: cy, y2: cy, class: 'gr' }, null, svg);
  sv('path', { d: d, class: 'tr ' + (cls || '') }, null, svg);
  sv('text', { x: 6, y: cy + 4, class: 'b' }, label, svg);
  sv('text', { x: X0 + W, y: top + 10, 'text-anchor': 'end' }, '±' + fmt(mx, mx < 10 ? 1 : 0) + ' µV', svg);
  return mx;
}
function scatter(svg, pts, o) {
  var X0 = o.x0, Y0 = o.y0, W = o.w, H = o.h;
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
  if (!pts.length) return null;
  var xs = pts.map(function (p) { return p.x; }), ys = pts.map(function (p) { return p.y; });
  var x0 = Math.min.apply(null, xs), x1 = Math.max.apply(null, xs), y0 = Math.min.apply(null, ys), y1 = Math.max.apply(null, ys);
  if (x1 === x0) x1 = x0 + 1; if (y1 === y0) y1 = y0 + 1;
  var px = (x1 - x0) * .07, py = (y1 - y0) * .07; x0 -= px; x1 += px; y0 -= py; y1 += py;
  sv('text', { x: X0 + W / 2, y: Y0 + H + 22, 'text-anchor': 'middle' }, o.xl, svg); sv('text', { x: X0, y: Y0 - 8 }, o.yl, svg);
  var g = sv('g', {}, null, svg);
  function map(p) { return [X0 + (p.x - x0) / (x1 - x0) * W, Y0 + H - (p.y - y0) / (y1 - y0) * H]; }
  return { g: g, map: map, add: function (p) { var m = map(p), e; if (p.c === 1) e = sv('circle', { cx: m[0].toFixed(1), cy: m[1].toFixed(1), r: 4.5, class: 'pk' }, null, g); else e = sv('rect', { x: (m[0] - 4).toFixed(1), y: (m[1] - 4).toFixed(1), width: 8, height: 8, class: 'pl' }, null, g); return e; } };
}
function drawHead(svg, cx, cy, r, w, names, title) {
  sv('text', { x: cx, y: cy - r - 22, 'text-anchor': 'middle', class: 'b' }, title, svg);
  sv('circle', { cx: cx, cy: cy, r: r, class: 'head' }, null, svg);
  sv('path', { d: 'M' + (cx - 10) + ' ' + (cy - r + 1) + ' L' + cx + ' ' + (cy - r - 12) + ' L' + (cx + 10) + ' ' + (cy - r + 1), class: 'head' }, null, svg);
  var mx = 0; w.forEach(function (v) { if (Math.abs(v) > mx) mx = Math.abs(v); }); if (!mx) mx = 1;
  var sign = 1; w.forEach(function (v) { if (Math.abs(v) === mx) sign = v < 0 ? -1 : 1; });
  var order = w.map(function (v, i) { return i; }).sort(function (a, b) { return Math.abs(w[b]) - Math.abs(w[a]); }), top = {}; order.slice(0, 3).forEach(function (i) { top[i] = 1; });
  names.forEach(function (nm, i) {
    var p = C.posOf(nm, i, names.length), v = sign * w[i] / mx, x = cx + p[0] * r * .88, y = cy - p[1] * r * .88;
    sv('circle', { cx: x.toFixed(1), cy: y.toFixed(1), r: 8, fill: v >= 0 ? 'var(--kanan)' : 'var(--kiri)', 'fill-opacity': (.08 + .92 * Math.abs(v)).toFixed(2), stroke: 'var(--ink3)', 'stroke-width': .6 }, null, svg);
    if (top[i]) sv('text', { x: x, y: y - 12, 'text-anchor': 'middle', class: 'b' }, nm, svg);
  });
}

/* ---------- TAHAP 1: impor ---------- */
function readFile(f, asText) { return new Promise(function (res, rej) { var r = new FileReader(); r.onload = function () { res(r.result); }; r.onerror = function () { rej(new Error('Gagal membaca berkas')); }; if (asText) r.readAsText(f); else r.readAsArrayBuffer(f); }); }
function evInfo() {
  var t = 'Penanda: belum ada berkas.';
  if (EV.text) {
    t = 'Penanda: ' + EV.name + ' dimuat.';
    try {
      var rows = C.parseEvents(EV.text, { code: +$('pCode').value, numMap: $('pMap').value }), a = rows.filter(function (r) { return r.label === 0; }).length;
      t += (rows.bidsStyle ? ' Format BIDS terdeteksi (satu baris per trial), kolom value dibaca sebagai label.' : '') + ' Cek label: ' + rows.length + ' trial terbaca (kiri ' + a + ', kanan ' + (rows.length - a) + '; pemetaan ' + ($('pMap').value === '12' ? '1 = kiri, 2 = kanan' : '0 = kiri, 1 = kanan') + ').';
      if (!rows.length) t += ' Tidak ada baris yang cocok: periksa kode awal imajinasi dan pemetaan label di tahap Epoching.';
    } catch (e) { t += ' ' + e.message; }
  }
  $('evInfo').textContent = t;
}
function afterLoad(res, name) {
  fresh(); S.sig = res.signals; S.types = C.classify(res.signals); S.srcName = name;
  var ei = S.types.indexOf('eeg'); if (ei < 0) { S.sig = null; throw new Error('Tidak ditemukan kanal EEG pada data ini.'); }
  S.fs = S.sig[ei].fs; S.dur = S.sig[ei].x.length / S.fs; S.inc = [];
  S.types.forEach(function (t, i) { if (t === 'eeg') S.inc.push(i); });
  S.status[0] = 2;
  $('pSrc').value = EV.text ? 'file' : (S.types.indexOf('trigger') >= 0 ? 'trigger' : 'pattern');
  buildCh(); buildSel(); stats0(); drawRaw(); invalidate(1); setStatus(0, 2);
  $('chCard').style.display = ''; $('viewCard').style.display = '';
  log('Data dimuat: ' + name + ', ' + S.inc.length + ' kanal EEG, ' + fmt(S.fs, 0) + ' Hz, ' + fmt(S.dur, 0) + ' detik');
}
function stats0() {
  var ex = {}; S.types.forEach(function (t) { ex[t] = (ex[t] || 0) + 1; });
  stats(0, [['Sampling rate', fmt(S.fs, 0) + ' Hz'], ['Durasi', fmt(S.dur, 0) + ' detik'], ['Kanal EEG', String(S.inc.length)], ['Kanal lain', 'EOG ' + (ex.eog || 0) + ', pemicu ' + (ex.trigger || 0) + ', datar ' + (ex.flat || 0)]]);
}
function buildCh() {
  var b = $('chList'); clear(b);
  S.sig.forEach(function (s, i) {
    var t = S.types[i], l = el('label', t === 'eeg' ? '' : 'oth');
    var cb = document.createElement('input'); cb.type = 'checkbox'; cb.checked = (S.inc.indexOf(i) >= 0); cb.disabled = t !== 'eeg';
    cb.addEventListener('change', function () {
      S.inc = []; b.querySelectorAll('input').forEach(function (c, k) { if (c.checked && S.types[k] === 'eeg') S.inc.push(k); });
      S.flt = null; invalidate(1); buildSel(); stats0(); drawRaw(); summary();
    });
    l.appendChild(cb); l.appendChild(document.createTextNode((s.name || '(tanpa nama)') + (t === 'eeg' ? '' : ' [' + (t === 'trigger' ? 'pemicu' : (t === 'eog' ? 'EOG' : 'datar')) + ']'))); b.appendChild(l);
  });
}
function nameIdx(n) { for (var k = 0; k < S.inc.length; k++) if (S.sig[S.inc[k]].name.toUpperCase() === n) return k; return -1; }
function fillSel(id, def) { var s = $(id); clear(s); S.inc.forEach(function (ix, k) { var o = el('option', '', S.sig[ix].name || ('kanal ' + (k + 1))); o.value = k; s.appendChild(o); }); s.value = String(Math.max(0, Math.min(S.inc.length - 1, def))); }
function buildSel() {
  var a = nameIdx('C3'), b = nameIdx('C4'); fillSel('selA', a >= 0 ? a : 0); fillSel('selB', b >= 0 ? b : Math.min(1, S.inc.length - 1)); fillSel('selP', a >= 0 ? a : 0);
  var mx = Math.max(0, Math.floor(S.dur - 10)); ['tStart', 'tStart2'].forEach(function (id) { $(id).max = mx; $(id).value = 0; });
  $('tStartV').textContent = '0'; $('tStart2V').textContent = '0';
}
function drawRaw() {
  var svg = $('g1'); clear(svg); if (!S.sig || !S.inc.length) return;
  var t0 = +$('tStart').value, a = +$('selA').value, b = +$('selB').value;
  drawTrace(svg, S.sig[S.inc[a]].x, S.fs, t0, 10, 6, 120, '', S.sig[S.inc[a]].name);
  drawTrace(svg, S.sig[S.inc[b]].x, S.fs, t0, 10, 136, 120, 'a', S.sig[S.inc[b]].name);
  axisT(svg, t0, 10, 266, 60, 600); sv('text', { x: 660, y: 282, 'text-anchor': 'end' }, 'detik', svg);
}
async function handleFiles(files) {
  if (busy) return; lock(true);
  try {
    for (var i = 0; i < files.length; i++) {
      var f = files[i], n = f.name.toLowerCase();
      if (/\.edf$/.test(n)) {
        prog(0, .2, 'Membaca ' + f.name + '…'); var buf = await readFile(f); prog(0, .6, 'Menguraikan EDF…'); await sleep(20);
        afterLoad(C.parseEdf(buf), f.name); prog(0, 1, 'Selesai: ' + f.name); msg(0, 'Berkas EDF terbaca.', 'ok');
      } else if (/\.(csv|tsv|txt)$/.test(n)) {
        var t = await readFile(f, true), head = t.slice(0, 600).split(/\r?\n/)[0].toLowerCase();
        if (/(^|[,;\t])onset([,;\t]|$)/.test(head)) { EV.text = t; EV.name = f.name; evInfo(); if (S.sig) $('pSrc').value = 'file'; msg(0, 'Berkas penanda dimuat: ' + f.name, 'ok'); log('Penanda dimuat: ' + f.name); }
        else { afterLoad(C.parseCsvSignals(t, +$('csvFs').value || 250), f.name); prog(0, 1, 'Selesai: ' + f.name); msg(0, 'CSV sinyal terbaca dengan sampling rate ' + $('csvFs').value + ' Hz.', 'ok'); }
      } else msg(0, 'Format ' + f.name + ' tidak dikenali. Gunakan .edf, .tsv, atau .csv.', 'err');
    }
  } catch (e) { msg(0, e.message, 'err'); log('Galat impor: ' + e.message); prog(0, 0, 'Gagal'); }
  lock(false);
}
async function useSim() {
  if (busy) return; lock(true); msg(0, '', '');
  try { prog(0, .3, 'Membangkitkan sinyal simulasi…'); await sleep(30); var r = C.simulate({ erd: +$('simErd').value / 100, noise: +$('simNoise').value, seed: 5 }); afterLoad(r, 'Data simulasi'); S.isSim = true; prog(0, 1, 'Selesai: data simulasi'); msg(0, 'Data simulasi siap: 29 kanal, 40 trial bergantian kiri dan kanan, lengkap dengan kanal pemicu.', 'ok'); }
  catch (e) { msg(0, e.message, 'err'); }
  lock(false);
}

/* ---------- TAHAP 2: preprocessing ---------- */
function drawPair() {
  var svg = $('g2a'); clear(svg); if (!S.flt) return;
  var k = +$('selP').value, t0 = +$('tStart2').value, ix = S.inc[k];
  sv('text', { x: 60, y: 14 }, 'Mentah', svg); sv('text', { x: 60, y: 138 }, 'Setelah filter', svg);
  drawTrace(svg, S.sig[ix].x, S.fs, t0, 10, 10, 112, '', S.sig[ix].name);
  drawTrace(svg, S.flt[k], S.fs, t0, 10, 134, 112, 'g', S.sig[ix].name);
  axisT(svg, t0, 10, 252, 60, 600);
}
function drawPsd() {
  var svg = $('g2b'); clear(svg); if (!S.flt) return;
  var k = +$('selP').value, ix = S.inc[k], p1 = C.welch(S.sig[ix].x, S.fs), p2 = C.welch(S.flt[k], S.fs), X0 = 60, W = 590, Y0 = 20, H = 180, fmax = Math.min(45, S.fs / 2);
  var lo = 1e99, hi = -1e99;
  [p1, p2].forEach(function (p) { for (var i = 0; i < p.f.length; i++) if (p.f[i] >= 1 && p.f[i] <= fmax) { var v = Math.log10(Math.max(p.p[i], 1e-12)); if (v < lo) lo = v; if (v > hi) hi = v; } });
  if (hi - lo < 1) hi = lo + 1;
  function X(f) { return X0 + (f - 1) / (fmax - 1) * W; } function Y(v) { return Y0 + H - (v - lo) / (hi - lo) * H; }
  var fo = S.fo; if (fo) sv('rect', { x: X(Math.max(1, fo.lo)), y: Y0, width: Math.max(0, X(Math.min(fmax, fo.hi)) - X(Math.max(1, fo.lo))), height: H, class: 'band' }, null, svg);
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
  [p1, p2].forEach(function (p, j) {
    var d = ''; for (var i = 0; i < p.f.length; i++) if (p.f[i] >= 1 && p.f[i] <= fmax) d += (d ? 'L' : 'M') + X(p.f[i]).toFixed(1) + ' ' + Y(Math.log10(Math.max(p.p[i], 1e-12))).toFixed(1);
    sv('path', { d: d, class: 'tr ' + (j ? 'g' : ''), style: 'stroke-width:1.6' }, null, svg);
  });
  for (var f = 5; f <= fmax; f += 5) { sv('line', { x1: X(f), x2: X(f), y1: Y0 + H, y2: Y0 + H + 4, class: 'ax' }, null, svg); sv('text', { x: X(f), y: Y0 + H + 17, 'text-anchor': 'middle' }, String(f), svg); }
  sv('text', { x: X0 + W / 2, y: Y0 + H + 36, 'text-anchor': 'middle' }, 'Frekuensi (Hz)', svg);
  sv('text', { x: X0 + 8, y: Y0 + 14 }, 'Spektrum daya (skala log). Abu-abu: mentah. Hijau: terfilter. Area biru: pita yang dipertahankan.', svg);
}
function drawBad(thr) {
  var svg = $('g2c'); clear(svg); var n = S.std.length; if (!n) return;
  var X0 = 50, W = 610, Y0 = 14, H = 150, mx = Math.max(thr * 2, Math.min(Math.max.apply(null, S.std), thr * 5)), bw = W / S.inc.length;
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
  S.std.forEach(function (s, k) {
    var h = Math.min(1, s / mx) * H, x = X0 + k * bw;
    sv('rect', { x: (x + 1).toFixed(1), y: (Y0 + H - h).toFixed(1), width: Math.max(1, bw - 2).toFixed(1), height: h.toFixed(1), class: 'bar ' + (s > thr ? 'e' : 'g') }, null, svg);
    sv('text', { transform: 'translate(' + (x + bw / 2 + 4).toFixed(1) + ',' + (Y0 + H + 8) + ') rotate(60)', 'text-anchor': 'start' }, S.sig[S.inc[k]].name, svg);
  });
  var ty = Y0 + H - Math.min(1, thr / mx) * H; sv('line', { x1: X0, x2: X0 + W, y1: ty, y2: ty, class: 'thr' }, null, svg); sv('text', { x: X0 + W, y: ty - 4, 'text-anchor': 'end' }, 'ambang ' + fmt(thr, 0) + ' µV', svg);
  sv('text', { x: X0 - 6, y: Y0 + 12, 'text-anchor': 'end' }, fmt(mx, 0), svg); sv('text', { x: X0 - 6, y: Y0 + H, 'text-anchor': 'end' }, '0', svg);
}
async function run1() {
  if (busy) return; if (!S.sig) { msg(1, 'Impor data dulu di tahap 1.', 'warn'); return; }
  var o = { notch: $('pNotch').checked ? +$('pNotchF').value : 0, lo: +$('pLo').value, hi: +$('pHi').value }, thr = +$('pBad').value;
  if (!(o.hi > o.lo) || o.hi >= S.fs / 2) { msg(1, 'Pita bandpass tidak valid: batas atas harus lebih besar dari batas bawah dan di bawah ' + fmt(S.fs / 2, 0) + ' Hz.', 'err'); return; }
  lock(true); invalidate(1); setStatus(1, 1); msg(1, '', ''); var t0 = Date.now();
  S.flt = []; S.std = []; S.fo = o; log('Preprocessing: notch ' + (o.notch || 'mati') + ', bandpass ' + o.lo + '–' + o.hi + ' Hz');
  try {
    for (var k = 0; k < S.inc.length; k++) {
      prog(1, k / S.inc.length, 'Memfilter kanal ' + S.sig[S.inc[k]].name + ' (' + (k + 1) + ' dari ' + S.inc.length + ')');
      S.flt.push(C.preprocess(S.sig[S.inc[k]].x, S.fs, o)); S.std.push(C.stdev(S.flt[k])); drawBad(thr); await sleep(8);
    }
    S.good = []; S.std.forEach(function (s, k) { if (s <= thr) S.good.push(k); });
    S.names = S.good.map(function (k) { return S.sig[S.inc[k]].name; }); fillAn();
    prog(1, 1, 'Selesai dalam ' + fmt((Date.now() - t0) / 1000, 1) + ' detik'); drawBad(thr); drawPair(); drawPsd();
    var bad = S.inc.length - S.good.length;
    stats(1, [['Kanal dipakai', S.good.length + ' dari ' + S.inc.length], ['Kanal dibuang', String(bad)], ['Pita', o.lo + '–' + o.hi + ' Hz'], ['Notch', o.notch ? o.notch + ' Hz' : 'mati']]);
    log('Preprocessing selesai: ' + bad + ' kanal dibuang');
    if (S.good.length < 6) { msg(1, 'Hanya ' + S.good.length + ' kanal yang layak. Naikkan ambang kanal rusak atau periksa datamu.', 'err'); setStatus(1, 3); }
    else { if (bad) msg(1, 'Kanal dibuang karena simpangan baku melewati ambang: ' + S.inc.filter(function (_, k) { return S.good.indexOf(k) < 0; }).map(function (ix) { return S.sig[ix].name; }).join(', ') + '.', 'warn'); setStatus(1, 2); }
  } catch (e) { msg(1, 'Galat: ' + e.message, 'err'); setStatus(1, 3); }
  lock(false);
}

/* ---------- TAHAP 3: epoching ---------- */
function drawTimeline(n) {
  var svg = $('g3a'); clear(svg); var X0 = 40, W = 620, a = +$('pT0').value, b = +$('pT1').value;
  function X(t) { return X0 + t / S.dur * W; }
  axisT(svg, 0, S.dur, 92, X0, W);
  for (var i = 0; i < n && i < S.epochs.length; i++) {
    var e = S.epochs[i], t = e.s / S.fs, x = X(t + a), w = Math.max(2, (b - a) / S.dur * W);
    sv('rect', { x: x, y: 24, width: w, height: 56, class: e.keep ? (e.label === 1 ? 'shK' : 'shL') : 'shX' }, null, svg);
    sv('line', { x1: X(t), x2: X(t), y1: 20, y2: 84, stroke: e.keep ? (e.label === 1 ? 'var(--kanan)' : 'var(--kiri)') : 'var(--ink3)', 'stroke-width': 1.3 }, null, svg);
  }
  sv('text', { x: X0, y: 14 }, 'Garis = awal imajinasi, kotak = jendela epoch', svg);
}
function logVar(ep, i) { return Math.log(ep.cov[i * S.N + i]); }
async function run2() {
  if (busy) return; if (!need(2)) return;
  var src = $('pSrc').value, t0 = +$('pT0').value, t1 = +$('pT1').value, lim = +$('pP2P').value, fs = S.fs;
  if (!(t1 > t0)) { msg(2, 'Jendela epoch tidak valid: akhir harus lebih besar dari awal.', 'err'); return; }
  lock(true); invalidate(2); setStatus(2, 1); msg(2, '', ''); S.t0 = t0; S.t1 = t1;
  try {
    var ev = [], n = S.flt[0].length;
    if (src === 'file') {
      if (!EV.text) throw new Error('Belum ada berkas penanda. Impor berkas events di tahap 1 atau pilih sumber lain.');
      var rows = C.parseEvents(EV.text, { code: +$('pCode').value, numMap: $('pMap').value }); if (!rows.length) throw new Error('Tidak ada baris penanda yang cocok. Periksa kode awal imajinasi dan angka label.');
      var unit = $('pUnit').value, mxT = Math.max.apply(null, rows.map(function (r) { return r.t; })); if (unit === 'auto') unit = mxT > S.dur * 1.5 ? 'ms' : 's';
      ev = rows.map(function (r) { return { s: Math.round(r.t / (unit === 'ms' ? 1000 : 1) * fs), label: r.label }; }); log('Penanda dari berkas (' + unit + '): ' + ev.length);
    } else if (src === 'trigger') {
      var ti = S.types.indexOf('trigger'); if (ti < 0) throw new Error('Data ini tidak punya kanal pemicu. Pilih sumber penanda lain.');
      ev = C.eventsFromTrigger(S.sig[ti].x, fs, +$('pCode').value, $('pFirst').value); log('Penanda dari kanal pemicu (kode ' + $('pCode').value + '): ' + ev.length);
    } else { ev = C.eventsFromPattern({ fs: fs, nSamples: n, trialSec: +$('pTrial').value, miOffsetSec: +$('pOff').value, first: $('pFirst').value }); log('Penanda dari pola tetap: ' + ev.length); }
    ev.sort(function (a, b) { return a.s - b.s; });
    var nL = ev.filter(function (e) { return e.label === 0; }).length, nR = ev.length - nL;
    if (ev.length < 8 || nL < 4 || nR < 4) throw new Error('Penanda terlalu sedikit (' + nL + ' kiri, ' + nR + ' kanan). Perlu minimal 4 per kelas. Periksa kode awal imajinasi atau sumber penanda.');
    var chs = S.good.map(function (k) { return S.flt[k]; }); S.epochs = []; S.events = ev;
    var delay = ev.length <= 120 ? 14 : 0;
    for (var i = 0; i < ev.length; i++) { S.epochs.push(C.epochOne(chs, fs, ev[i], t0, t1, lim)); prog(2, (i + 1) / ev.length, 'Memotong epoch ' + (i + 1) + ' dari ' + ev.length); if (i % 2 === 0 || i === ev.length - 1) { drawTimeline(i + 1); await sleep(delay); } }
    S.kept = []; S.y = []; S.covs = []; S.N = chs.length;
    S.epochs.forEach(function (e, i) { S.y.push(e.label); S.covs.push(e.cov); if (e.keep) S.kept.push(i); });
    var kk = S.kept.filter(function (i) { return S.y[i] === 0; }).length, kr = S.kept.length - kk, rj = S.epochs.length - S.kept.length;
    var reasons = {}; S.epochs.forEach(function (e) { if (!e.keep) reasons[e.reason] = (reasons[e.reason] || 0) + 1; });
    stats(2, [['Epoch total', String(S.epochs.length)], ['Dipakai', String(S.kept.length)], ['Dibuang', String(rj)], ['Kiri / kanan (dipakai)', kk + ' / ' + kr]]);
    var i3 = S.names.map(function (s) { return s.toUpperCase(); }).indexOf('C3'), i4 = S.names.map(function (s) { return s.toUpperCase(); }).indexOf('C4'), a = i3 >= 0 ? i3 : 0, b = i4 >= 0 ? i4 : 1;
    var svg = $('g3b'); clear(svg);
    var sc = scatter(svg, S.kept.map(function (i) { return { x: logVar(S.epochs[i], a), y: logVar(S.epochs[i], b), c: S.y[i] }; }), { x0: 80, y0: 24, w: 520, h: 250, xl: 'log power ' + S.names[a], yl: 'log power ' + S.names[b] });
    if (sc) for (var j = 0; j < S.kept.length; j++) { sc.add({ x: logVar(S.epochs[S.kept[j]], a), y: logVar(S.epochs[S.kept[j]], b), c: S.y[S.kept[j]] }); if (j % 4 === 0) await sleep(10); }
    log('Epoching selesai: ' + S.kept.length + ' epoch dipakai, ' + rj + ' dibuang' + (rj ? ' (' + Object.keys(reasons).map(function (k) { return reasons[k] + ' ' + k; }).join(', ') + ')' : ''));
    if (kk < 4 || kr < 4) { msg(2, 'Setelah pembuangan, salah satu kelas kurang dari 4 epoch. Naikkan ambang amplitudo.', 'err'); setStatus(2, 3); }
    else setStatus(2, 2);
  } catch (e) { msg(2, e.message, 'err'); setStatus(2, 3); log('Galat epoching: ' + e.message); }
  lock(false);
}

/* ---------- TAHAP 4: CSP ---------- */
function cspParams() { var m = Math.max(1, Math.min(Math.floor(S.N / 2), Math.round(+$('pM').value) || 2)); return { m: m, alpha: Math.max(0, +$('pAlpha').value || 0), shr: Math.max(0, +$('pShr').value || 0.05) }; }
async function run3() {
  if (busy) return; if (!need(3)) return;
  lock(true); invalidate(3); setStatus(3, 1); msg(3, '', '');
  try {
    var p = cspParams(); prog(3, .1, 'Menghitung kovarians kelas dan filter spasial…'); await sleep(40);
    var model = C.fitModel(S.covs, S.y, S.kept, S.N, p); S.cspAll = model; var N = S.N, m = p.m, g = model.csp.g;
    prog(3, .4, 'Menggambar eigenvalue…');
    // eigenvalue
    var svg = $('g4b'), X0 = 50, W = 610, Y0 = 14, H = 140, bw = W / N; sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
    for (var j = 0; j < N; j++) { var h = Math.max(1, g[j] * H); sv('rect', { x: (X0 + j * bw + 1).toFixed(1), y: (Y0 + H - h).toFixed(1), width: Math.max(1, bw - 2).toFixed(1), height: h.toFixed(1), class: 'bar ' + ((j < m || j >= N - m) ? 'a' : '') }, null, svg); if (j % 3 === 0) await sleep(6); }
    sv('line', { x1: X0, x2: X0 + W, y1: Y0 + H / 2, y2: Y0 + H / 2, class: 'ref' }, null, svg); sv('text', { x: X0 - 6, y: Y0 + 12, 'text-anchor': 'end' }, '1', svg); sv('text', { x: X0 - 6, y: Y0 + H, 'text-anchor': 'end' }, '0', svg);
    sv('text', { x: X0 + W / 2, y: Y0 + H + 22, 'text-anchor': 'middle' }, 'Komponen CSP (urut dari eigenvalue terbesar)', svg);
    // fitur
    prog(3, .65, 'Menggambar fitur…');
    var f1 = 0, f2 = 2 * m - 1, sv4 = $('g4a'); clear(sv4);
    var pts = S.kept.map(function (i) { return { x: model.F[i][f1], y: model.F[i][f2], c: S.y[i] }; });
    var sc = scatter(sv4, pts, { x0: 80, y0: 24, w: 520, h: 250, xl: 'Komponen pertama (kuat saat kanan), log power', yl: 'Komponen terakhir (kuat saat kiri), log power' });
    if (sc) for (var q = 0; q < pts.length; q++) { sc.add(pts[q]); if (q % 3 === 0) await sleep(12); }
    // peta kepala
    prog(3, .85, 'Menggambar peta kepala…'); var hs = $('g4c'), arr = $('pMode').value === 'A' ? model.csp.A : model.csp.W;
    drawHead(hs, 170, 160, 100, Array.from(arr[0]), S.names, 'Komponen pertama (kuat saat kanan)'); drawHead(hs, 510, 160, 100, Array.from(arr[N - 1]), S.names, 'Komponen terakhir (kuat saat kiri)');
    stats(3, [['Kanal', String(N)], ['Fitur per epoch', String(2 * m)], ['Eigenvalue terbesar', fmt(g[0], 2)], ['Eigenvalue terkecil', fmt(g[N - 1], 2)]]);
    prog(3, 1, 'Selesai'); log('CSP (ilustrasi, semua epoch): ' + N + ' kanal, ' + 2 * m + ' fitur'); setStatus(3, 2);
    if (m * 2 > N) msg(3, 'Jumlah komponen melebihi jumlah kanal.', 'warn');
  } catch (e) { msg(3, 'Galat: ' + e.message, 'err'); setStatus(3, 3); log('Galat CSP: ' + e.message); }
  lock(false);
}

/* ---------- TAHAP 5: LDA ---------- */
async function run4(reshuffle) {
  if (busy) return; if (!need(4)) return;
  if (reshuffle) $('pSeed').value = String((+$('pSeed').value || 0) + 1);
  lock(true); setStatus(4, 1); msg(4, '', ''); clear($('g5a')); clear($('cm5'));
  try {
    var p = cspParams(), frac = +$('pTest').value / 100, seed = Math.round(+$('pSeed').value) || 0;
    prog(4, .15, 'Membagi data latih dan uji…'); await sleep(40);
    var sp = C.stratSplit(S.y, S.kept, frac, seed); S.split = sp;
    prog(4, .4, 'Melatih CSP dan LDA pada data latih…'); await sleep(40);
    var model = C.fitModel(S.covs, S.y, sp.train, S.N, p); S.model = model;
    var sTr = sp.train.map(function (i) { return C.ldaScore(model.lda, model.F[i]); }), sTe = sp.test.map(function (i) { return C.scoreCov(model, S.covs[i]); });
    function accOf(idx, sc) { var ok = 0; idx.forEach(function (i, j) { if ((sc[j] > 0 ? 1 : 0) === S.y[i]) ok++; }); return ok / idx.length; }
    var aTr = accOf(sp.train, sTr), aTe = accOf(sp.test, sTe), thr = C.chanceThr(sp.test.length);
    prog(4, .6, 'Menggambar skor…');
    var svg = $('g5a'), X0 = 70, W = 570, all = sTr.concat(sTe), R = Math.max(1, Math.max.apply(null, all.map(Math.abs)) * 1.1);
    function X(v) { return X0 + (v + R) / (2 * R) * W; }
    sv('rect', { x: X0, y: 40, width: W, height: 200, class: 'fr' }, null, svg); sv('line', { x1: X(0), x2: X(0), y1: 30, y2: 250, class: 'thr' }, null, svg);
    sv('text', { x: X(0) - 8, y: 24, 'text-anchor': 'end' }, '← tebak kiri', svg); sv('text', { x: X(0) + 8, y: 24 }, 'tebak kanan →', svg);
    sv('text', { x: 8, y: 105 }, 'Latih', svg); sv('text', { x: 8, y: 195 }, 'Uji', svg); sv('line', { x1: X0, x2: X0 + W, y1: 150, y2: 150, class: 'gr' }, null, svg);
    var rng = C.mulberry(7);
    function dot(i, s, yc, test) { var x = X(s), y = yc + (rng() - .5) * 60, c = S.y[i], wrong = (s > 0 ? 1 : 0) !== c; if (c === 1) sv('circle', { cx: x.toFixed(1), cy: y.toFixed(1), r: 5, class: 'pk' }, null, svg); else sv('rect', { x: (x - 4.5).toFixed(1), y: (y - 4.5).toFixed(1), width: 9, height: 9, class: 'pl' }, null, svg); if (test && wrong) sv('circle', { cx: x.toFixed(1), cy: y.toFixed(1), r: 9, class: 'ring' }, null, svg); }
    for (var a = 0; a < sp.train.length; a++) { dot(sp.train[a], sTr[a], 95, false); if (a % 3 === 0) await sleep(12); }
    for (var b = 0; b < sp.test.length; b++) { dot(sp.test[b], sTe[b], 195, true); await sleep(22); }
    sv('text', { x: X0 + W / 2, y: 266, 'text-anchor': 'middle' }, 'Skor LDA', svg);
    var cm = [[0, 0], [0, 0]]; sp.test.forEach(function (i, j) { cm[S.y[i]][sTe[j] > 0 ? 1 : 0]++; }); S.cm5 = cm;
    renderCm($('cm5'), cm, 'Matriks konfusi (data uji)');
    stats(4, [['Akurasi latih', pct(aTr)], ['Akurasi uji', pct(aTe)], ['Epoch latih / uji', sp.train.length + ' / ' + sp.test.length], ['Ambang tebakan acak (uji)', pct(thr, 0)]]);
    prog(4, 1, 'Selesai'); log('LDA: latih ' + pct(aTr) + ', uji ' + pct(aTe) + ' (seed ' + seed + ', ' + sp.test.length + ' epoch uji)');
    msg(4, aTe >= thr ? 'Akurasi uji ' + pct(aTe) + ' melewati ambang tebakan acak (' + pct(thr, 0) + ').' : 'Akurasi uji ' + pct(aTe) + ' belum melewati ambang tebakan acak (' + pct(thr, 0) + '). Dengan epoch uji sedikit, hasil satu kali bagi data mudah menyesatkan. Lihat tahap 8 (Cross-validation) dan 9 (Evaluasi).', aTe >= thr ? 'ok' : 'warn');
    setStatus(4, 2);
  } catch (e) { msg(4, 'Galat: ' + e.message, 'err'); setStatus(4, 3); log('Galat LDA: ' + e.message); }
  lock(false);
}
function renderCm(box, cm, title) {
  clear(box); var t = el('table', 'cm'), h = el('tr'); ['', 'Ditebak kiri', 'Ditebak kanan'].forEach(function (x) { h.appendChild(el('th', '', x)); }); t.appendChild(h);
  [['Sebenarnya kiri', 0], ['Sebenarnya kanan', 1]].forEach(function (r) { var tr = el('tr'); tr.appendChild(el('th', '', r[0])); [0, 1].forEach(function (c) { var td = el('td', '', String(cm[r[1]][c])); if (r[1] === c) td.style.fontWeight = '600'; tr.appendChild(td); }); t.appendChild(tr); });
  box.appendChild(el('div', 'note', title)); box.appendChild(t);
}

/* ---------- TAHAP 7 (tampil): cross-validation ---------- */
function resetEval() { S.ev = null; ['g6b', 'cm6', 'k5'].forEach(function (id) { clear($(id)); }); $('n6').textContent = ''; S.status[5] = 0; msg(5, ''); prog(5, 0, 'Belum dijalankan'); clearConcl(); }
function drawCvMap(plan, k, done, cur) {
  var svg = $('gCvMap'); clear(svg); var kept = S.kept, n = kept.length, X0 = 76, cw = Math.min(16, 540 / n), rh = 24, Y0 = 30;
  svg.setAttribute('viewBox', '0 0 680 ' + (Y0 + k * rh + 26));
  sv('text', { x: X0, y: 14 }, 'Satu pengulangan. Tiap baris = satu fold. Berwarna = data uji (oranye kiri, biru kanan), abu-abu = data latih.', svg);
  for (var f = 0; f < k; f++) {
    var pl = plan[f], y = Y0 + f * rh, test = {}; pl.test.forEach(function (e) { test[e] = 1; });
    if (f === cur) sv('rect', { x: X0 - 4, y: y - 3, width: n * cw + 6, height: rh - 2, rx: 4, fill: 'none', stroke: 'var(--accent)', 'stroke-width': 1.5 }, null, svg);
    sv('text', { x: X0 - 10, y: y + 13, 'text-anchor': 'end' }, 'Fold ' + (f + 1), svg);
    kept.forEach(function (e, i) { sv('rect', { x: X0 + i * cw, y: y, width: Math.max(2, cw - 2), height: rh - 8, rx: 2, fill: test[e] ? (S.y[e] === 1 ? 'var(--kanan)' : 'var(--kiri)') : 'var(--ink3)', opacity: test[e] ? 1 : .28 }, null, svg); });
    if (f < done) sv('text', { x: X0 + n * cw + 10, y: y + 13, class: 'b', style: 'fill:var(--good)' }, '✓', svg);
  }
  sv('text', { x: X0, y: Y0 + k * rh + 12 }, 'Epoch urut menurut waktu rekaman, pembagian fold diacak. Tiap epoch menjadi data uji tepat satu kali.', svg);
}
async function run8() {
  if (busy) return; if (S.status[3] !== 2) { msg(8, 'Selesaikan tahap ' + posOf(3) + ' (Ekstraksi fitur CSP) dulu. Tahap ' + posOf(4) + ' (LDA) boleh dilewati.', 'warn'); return; }
  lock(true); S.cvr = null; S.accCv = null; resetEval(); setStatus(8, 1); msg(8, '', ''); clear($('g6a')); clear($('gCvMap')); clear($('k8'));
  try {
    var p = cspParams(), k = Math.max(2, Math.min(10, Math.round(+$('pK').value) || 5)), reps = Math.max(1, Math.min(10, Math.round(+$('pReps').value) || 5));
    if (S.kept.length < k * 2) throw new Error('Epoch terlalu sedikit untuk ' + k + ' fold.');
    var cvSeed = Math.max(0, Math.round(+$('pCvSeed').value) || 0), plan = C.cvPlan(S.y, S.kept, k, reps, cvSeed), cmAll = [[0, 0], [0, 0]], sc0 = [], accs = [], map0 = plan.filter(function (q) { return q.rep === 0; }).slice(0, k), svg = $('g6a'), X0 = 50, W = 610, Y0 = 16, H = 200, bw = W / plan.length, cm = [[0, 0], [0, 0]];
    function Y(a) { return Y0 + H - a * H; }
    sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg); [0, .5, 1].forEach(function (a) { sv('text', { x: X0 - 6, y: Y(a) + 4, 'text-anchor': 'end' }, Math.round(a * 100) + '%', svg); });
    sv('line', { x1: X0, x2: X0 + W, y1: Y(.5), y2: Y(.5), class: 'ref' }, null, svg);
    var thr = C.chanceThr(S.kept.length), meanLine = sv('line', { x1: X0, x2: X0 + W, y1: Y(0), y2: Y(0), class: 'mean' }, null, svg), t0 = Date.now();
    drawCvMap(map0, k, 0, -1);
    for (var i = 0; i < plan.length; i++) {
      var pl = plan[i], fi = pl.rep === 0 ? pl.fold : -1; if (fi >= 0) drawCvMap(map0, k, fi, fi);
      var mdl = C.fitModel(S.covs, S.y, pl.train, S.N, p), r = C.accuracyOn(mdl, S.covs, S.y, pl.test); accs.push(r.acc);
      if (pl.rep === 0) pl.test.forEach(function (idx, j) { cm[S.y[idx]][r.pred[j]]++; });
      pl.test.forEach(function (idx, j) { cmAll[S.y[idx]][r.pred[j]]++; });
      if (pl.rep === 0) pl.test.forEach(function (idx) { var fv = C.cspFeat(S.covs[idx], mdl.csp.W, mdl.sel, S.N); sc0.push({ i: idx, y: S.y[idx], fold: pl.fold, f: fv, w: Array.from(mdl.lda.w), b: mdl.lda.b, s: C.ldaScore(mdl.lda, fv) }); });
      var h = r.acc * H; sv('rect', { x: (X0 + i * bw + 1).toFixed(1), y: (Y0 + H - h).toFixed(1), width: Math.max(1, bw - 2).toFixed(1), height: h.toFixed(1), class: 'bar ' + (r.acc > .5 ? 'g' : 'e') }, null, svg);
      var mn = mean(accs); meanLine.setAttribute('y1', Y(mn)); meanLine.setAttribute('y2', Y(mn));
      prog(8, (i + 1) / plan.length, 'Fold ' + (i + 1) + ' dari ' + plan.length + ': rata-rata sementara ' + pct(mn)); stats(8, [['Rata-rata sementara', pct(mn)], ['Fold selesai', (i + 1) + ' dari ' + plan.length]]);
      await sleep(plan.length <= 60 ? 30 : 0);
    }
    drawCvMap(map0, k, k, -1);
    sv('text', { x: X0 + W / 2, y: Y0 + H + 22, 'text-anchor': 'middle' }, 'Fold (' + reps + ' pengulangan × ' + k + ' fold). Garis biru: rata-rata. Garis putus: 50%.', svg);
    var mAcc = mean(accs), sAcc = sd(accs); S.accCv = mAcc;
    S.cvr = { plan: plan, accs: accs, cm: cm, cmAll: cmAll, sc0: sc0, seed: cvSeed, k: k, reps: reps, thr: thr, p: p, mAcc: mAcc, sAcc: sAcc, nTest: plan[0].test.length };
    stats(8, [['Akurasi rata-rata', pct(mAcc)], ['Simpangan baku antar fold', fmt(sAcc * 100, 1) + ' poin'], ['Fold terendah / tertinggi', pct(Math.min.apply(null, accs), 0) + ' / ' + pct(Math.max.apply(null, accs), 0)], ['Fold di atas 50%', accs.filter(function (a) { return a > .5; }).length + ' dari ' + accs.length]]);
    log('Cross-validation (seed ' + cvSeed + '): ' + pct(mAcc) + ' ± ' + fmt(sAcc * 100, 1) + ', ' + plan.length + ' fold, ' + fmt((Date.now() - t0) / 1000, 1) + ' detik');
    msg(8, 'Cross-validation selesai: rata-rata ' + pct(mAcc) + ' dengan simpangan baku ' + fmt(sAcc * 100, 1) + ' poin. Dibandingkan dengan tebakan acak di tahap ' + posOf(5) + ' (Evaluasi).', 'info');
    evrBuildCvSim();
    prog(8, 1, 'Selesai'); setStatus(8, 2);
  } catch (e) { msg(8, 'Galat: ' + e.message, 'err'); setStatus(8, 3); log('Galat cross-validation: ' + e.message); }
  lock(false);
}

/* ---------- TAHAP 8 (tampil): evaluasi ---------- */
async function run5() {
  if (busy) return; if (!need(5)) return;
  lock(true); clearConcl(); S.ev = null; setStatus(5, 1); msg(5, '', ''); clear($('g6b')); clear($('cm6')); clear($('k5')); $('n6').textContent = '';
  try {
    var R = S.cvr, p = R.p, plan = R.plan, mAcc = R.mAcc, sAcc = R.sAcc, thr = R.thr, cm = R.cm, accs = R.accs, k = R.k, reps = R.reps, t0 = Date.now();
    prog(5, .2, 'Menyusun matriks konfusi…'); renderCm($('cm6'), cm, 'Matriks konfusi (satu pengulangan, tiap epoch diuji sekali)'); await sleep(40);
    var cmp = [['CSP + LDA (benar)', mAcc, 'g']], lkAcc = null, c34Acc = null;
    if ($('pCmp').checked) {
      prog(5, .5, 'Menghitung pembanding…'); await sleep(30);
      var all = C.fitModel(S.covs, S.y, S.kept, S.N, p), lk = [];
      plan.forEach(function (pl) { var l = C.ldaFit(all.F, S.y, pl.train, p.shr), ok = 0; pl.test.forEach(function (i) { if ((C.ldaScore(l, all.F[i]) > 0 ? 1 : 0) === S.y[i]) ok++; }); lk.push(ok / pl.test.length); });
      cmp.push(['CSP dengan data leakage', mean(lk), 'e']); lkAcc = mean(lk);
      var i3 = S.names.map(function (s) { return s.toUpperCase(); }).indexOf('C3'), i4 = S.names.map(function (s) { return s.toUpperCase(); }).indexOf('C4');
      if (i3 >= 0 && i4 >= 0) {
        var BF = {}; S.kept.forEach(function (i) { BF[i] = [Math.log(S.covs[i][i3 * S.N + i3]), Math.log(S.covs[i][i4 * S.N + i4])]; }); var bl = [];
        plan.forEach(function (pl) { var l = C.ldaFit(BF, S.y, pl.train, p.shr), ok = 0; pl.test.forEach(function (i) { if ((C.ldaScore(l, BF[i]) > 0 ? 1 : 0) === S.y[i]) ok++; }); bl.push(ok / pl.test.length); }); cmp.unshift(['Hanya C3 dan C4', mean(bl), '']); c34Acc = mean(bl);
      }
    }
    var g = $('g6b'), CX = 200, CW = 430; g.setAttribute('viewBox', '0 0 680 ' + (40 + cmp.length * 46)); sv('text', { x: CX + CW * .5, y: 16, 'text-anchor': 'middle' }, 'tebakan acak 50%', g);
    function CXs(a) { return CX + a * CW; }
    sv('line', { x1: CXs(.5), x2: CXs(.5), y1: 24, y2: 24 + cmp.length * 46, class: 'ref' }, null, g);
    sv('line', { x1: CXs(thr), x2: CXs(thr), y1: 24, y2: 24 + cmp.length * 46, class: 'thr' }, null, g); sv('text', { x: CXs(thr) + 6, y: 16 }, 'ambang ' + pct(thr, 0), g);
    cmp.forEach(function (c, i) { var y = 30 + i * 46; sv('text', { x: CX - 10, y: y + 18, 'text-anchor': 'end', class: 'b' }, c[0], g); sv('rect', { x: CX, y: y, width: (c[1] * CW).toFixed(1), height: 28, rx: 4, class: 'bar ' + c[2] }, null, g); sv('text', { x: CX + c[1] * CW + 8, y: y + 19, class: 'b' }, pct(c[1]), g); });
    stats(5, [['Akurasi CV (rata-rata)', pct(mAcc)], ['Simpangan baku antar fold', fmt(sAcc * 100, 1) + ' poin'], ['Ambang tebakan acak', pct(thr, 0)], ['Status', mAcc >= thr ? 'Melewati ambang' : 'Belum melewati ambang']]);
    var note = 'Akurasi cross-validation ' + pct(mAcc) + ' (ambang tebakan acak untuk ' + S.kept.length + ' epoch: ' + pct(thr, 0) + ').';
    if (cmp.length > 1) {
      var lkv = cmp.filter(function (c) { return c[2] === 'e'; })[0][1];
      if (lkv - mAcc >= 0.02) note += ' Bila CSP dilatih pada semua data sebelum cross-validation, akurasi tampak ' + pct(lkv) + ', naik ' + fmt((lkv - mAcc) * 100, 1) + ' poin tanpa informasi baru. Itulah data leakage.';
      else note += ' Pada data ini leakage nyaris tidak menaikkan akurasi karena polanya sangat jelas. Pada data berisik dampaknya besar: coba kecilkan ERD simulasi ke 0% dan lihat akurasi leakage tetap tinggi.';
    }
    $('n6').textContent = note; log('Evaluasi: CV ' + pct(mAcc) + ' ± ' + fmt(sAcc * 100, 1) + ', ambang ' + pct(thr, 0) + ', ' + fmt((Date.now() - t0) / 1000, 1) + ' detik');
    msg(5, mAcc >= thr ? 'Akurasi melewati ambang tebakan acak. Tetap periksa bahwa ini konsisten antar fold (simpangan baku ' + fmt(sAcc * 100, 1) + ' poin).' : 'Akurasi belum bisa dibedakan dari tebakan acak. Ini umum pada pasien stroke akut: sinyal berisik, polanya bergeser, dan epoch sedikit.', mAcc >= thr ? 'ok' : 'warn');
    S.ev = { folds: accs.slice(), acc: mAcc, sd: sAcc, thr: thr, lk: lkAcc, c34: c34Acc, cm: cm, n: S.kept.length, k: k, reps: reps, nFold: plan.length, nTest: R.nTest };
    S.ev.met = evrMetrics(R.cmAll); S.ev.cmAll = R.cmAll; S.ev.seed = R.seed; S.ev.permP = null; S.ev.permN = 0; evrResetPerm(); evrRender();
    prog(5, 1, 'Selesai'); setStatus(5, 2); recordHist('dianalisis');
  } catch (e) { msg(5, 'Galat: ' + e.message, 'err'); setStatus(5, 3); log('Galat evaluasi: ' + e.message); }
  lock(false);
}


/* ===== REVISI CV & EVALUASI: metrik lengkap, bahan belajar, uji permutasi, teks laporan =====
   Semua kode di blok ini hanya membaca hasil tahap 8 dan menulis ke elemen di tahap 9. */
function evrMetrics(cm) {
  // cm[aktual][tebakan], 0 = kiri, 1 = kanan
  var a = cm[0][0], b = cm[0][1], c = cm[1][0], d = cm[1][1], n = a + b + c + d;
  function cls(tp, fp, fn) { var pr = tp + fp ? tp / (tp + fp) : 0, rc = tp + fn ? tp / (tp + fn) : 0; return { pr: pr, rc: rc, f1: pr + rc ? 2 * pr * rc / (pr + rc) : 0, sup: tp + fn }; }
  var L = cls(a, c, b), R = cls(d, b, c), po = n ? (a + d) / n : 0, pe = n ? ((a + b) * (a + c) + (c + d) * (b + d)) / (n * n) : 0;
  return { a: a, b: b, c: c, d: d, n: n, acc: po, L: L, R: R, f1m: (L.f1 + R.f1) / 2, bal: (L.rc + R.rc) / 2, po: po, pe: pe, kappa: pe < 1 ? (po - pe) / (1 - pe) : 0 };
}
function evrKappaWord(k) { return k < -.05 ? 'lebih buruk dari kebetulan' : (k < .05 ? 'setara kebetulan' : (k <= .2 ? 'sangat lemah' : (k <= .4 ? 'lemah' : (k <= .6 ? 'sedang' : (k <= .8 ? 'kuat' : 'sangat kuat'))))); }
function evrF3(x) { return fmt(x, 3); }
function evrCm(box, cm, title) {
  var t = el('table', 'evr-cm'), h = el('tr'); ['', 'Ditebak kiri', 'Ditebak kanan'].forEach(function (x) { h.appendChild(el('th', '', x)); }); t.appendChild(h);
  [['Sebenarnya kiri', 0], ['Sebenarnya kanan', 1]].forEach(function (r) {
    var tr = el('tr'), tot = cm[r[1]][0] + cm[r[1]][1]; tr.appendChild(el('th', '', r[0]));
    [0, 1].forEach(function (c) { var v = cm[r[1]][c], ok = r[1] === c, td = el('td', ok ? 'ok' : 'no', String(v)); td.setAttribute('data-rc', r[1] + '' + c); td.style.setProperty('--h', tot ? (v / tot).toFixed(3) : '0'); td.appendChild(el('small', '', (ok ? 'benar ' : 'salah ') + (tot ? Math.round(v / tot * 100) : 0) + '%')); tr.appendChild(td); });
    t.appendChild(tr);
  });
  box.appendChild(el('div', 'note', title)); box.appendChild(t);
}
function evrRender() {
  var E = S.ev, M = E.met, box = $('evrMet'); clear(box);
  var d = el('div', 'stats');
  [['Akurasi', pct(M.acc), M.acc, .5, 'garis = 50% (acak)'], ['Balanced accuracy', pct(M.bal), M.bal, .5, 'rata-rata recall kiri dan kanan'], ['F1 makro', evrF3(M.f1m), M.f1m, .5, 'gabungan precision dan recall'], ["Cohen's kappa", fmt(M.kappa, 3), (M.kappa + 1) / 2, .5, evrKappaWord(M.kappa) + '; garis = 0']].forEach(function (x, i) {
    var t = el('div', 'stat evr-stat'), bar = el('span', 'bar'), fill = el('i', i === 3 && M.kappa < 0 ? 'neg' : ''), tick = el('b');
    t.appendChild(el('div', 'l', x[0])); t.appendChild(el('div', 'v', x[1]));
    fill.style.width = Math.max(0, Math.min(1, x[2])) * 100 + '%'; tick.style.left = x[3] * 100 + '%'; bar.appendChild(fill); bar.appendChild(tick); t.appendChild(bar); t.appendChild(el('div', 'h', x[4])); d.appendChild(t);
  });
  box.appendChild(d);
  var tb = el('table', 'evr-met'), hd = el('tr'); ['Kelas', 'Precision', 'Recall (sensitivitas)', 'F1-score', 'Jumlah tebakan diuji'].forEach(function (x) { hd.appendChild(el('th', '', x)); }); tb.appendChild(hd);
  [['Kiri', M.L], ['Kanan', M.R]].forEach(function (r) { var tr = el('tr'); [r[0], evrF3(r[1].pr), evrF3(r[1].rc), evrF3(r[1].f1), String(r[1].sup)].forEach(function (x) { tr.appendChild(el('td', '', x)); }); tb.appendChild(tr); });
  var tr2 = el('tr'); ['Rata-rata makro', evrF3((M.L.pr + M.R.pr) / 2), evrF3(M.bal), evrF3(M.f1m), String(M.n)].forEach(function (x) { tr2.appendChild(el('td', '', x)); }); tb.appendChild(tr2);
  box.appendChild(tb);
  var cmb = el('div'); box.appendChild(cmb); evrCm(cmb, E.cmAll, 'Matriks konfusi gabungan: ' + E.reps + ' pengulangan × ' + E.n + ' epoch = ' + M.n + ' tebakan');
  evrLearn(); evrReport(); evrBuildThr(); evrBuildCmSim();
}
function evrLearn() {
  var E = S.ev, M = E.met, root = $('evrLearn'); clear(root);
  var grid = el('div', 'evr-grid'), cmb = el('div', 'evr-cmbox'), box = el('div'); grid.appendChild(cmb); grid.appendChild(box); root.appendChild(grid);
  evrCm(cmb, E.cmAll, 'Matriks konfusi gabungan (' + M.n + ' tebakan)'); cmb.appendChild(el('p', 'note', 'Arahkan kursor atau klik sebuah rumus: sel yang dipakai rumus itu akan disorot di sini.'));
  function li(ul, html, hl) { var x = el('li'); x.innerHTML = html; if (hl) x.setAttribute('data-hl', hl); ul.appendChild(x); }
  function sec(t) { box.appendChild(el('h4', '', t)); var ul = el('ul'); box.appendChild(ul); return ul; }
  var a = M.a, b = M.b, c = M.c, d = M.d, n = M.n, u;
  u = sec('1. Membaca matriks konfusi gabungan');
  li(u, 'Baris = kelas sebenarnya, kolom = tebakan model. Diagonal (<b>' + a + '</b> dan <b>' + d + '</b>) adalah tebakan benar; sisanya salah.', '00 11');
  li(u, '<b>' + b + '</b> epoch kiri ditebak kanan, dan <b>' + c + '</b> epoch kanan ditebak kiri. Total ' + n + ' tebakan (' + E.n + ' epoch × ' + E.reps + ' pengulangan).', '01 10');
  li(u, 'Bila kelas "kanan" dianggap positif: TP = ' + d + ' (kanan benar), TN = ' + a + ' (kiri benar), FP = ' + b + ' (kiri dikira kanan), FN = ' + c + ' (kanan dikira kiri).', '00 01 10 11');
  u = sec('2. Akurasi');
  li(u, 'Akurasi = (TP + TN) / total = (' + d + ' + ' + a + ') / ' + n + ' = <b>' + pct(M.acc) + '</b>.', '00 11');
  li(u, Math.abs(M.acc - E.acc) < .0005 ? 'Hasilnya sama dengan akurasi rata-rata cross-validation (' + pct(E.acc) + ') karena semua fold berukuran sama.' : 'Sedikit berbeda dari rata-rata per fold (' + pct(E.acc) + ') karena ukuran fold tidak persis sama.');
  u = sec('3. Precision, recall, F1 (per kelas)');
  li(u, '<b>Precision kanan</b> = TP / (TP + FP) = ' + d + ' / (' + d + ' + ' + b + ') = <b>' + evrF3(M.R.pr) + '</b>. Artinya: dari semua tebakan "kanan", ' + pct(M.R.pr, 0) + ' memang kanan.', '11 01');
  li(u, '<b>Recall kanan</b> = TP / (TP + FN) = ' + d + ' / (' + d + ' + ' + c + ') = <b>' + evrF3(M.R.rc) + '</b>. Artinya: dari semua epoch kanan, ' + pct(M.R.rc, 0) + ' berhasil dikenali.', '11 10');
  li(u, '<b>F1 kanan</b> = 2 × P × R / (P + R) = 2 × ' + evrF3(M.R.pr) + ' × ' + evrF3(M.R.rc) + ' / (' + evrF3(M.R.pr) + ' + ' + evrF3(M.R.rc) + ') = <b>' + evrF3(M.R.f1) + '</b>. F1 tinggi hanya bila precision dan recall sama-sama tinggi.', '11 01 10');
  li(u, 'Untuk kelas kiri caranya sama, dengan kiri sebagai positif: precision kiri = ' + a + ' / (' + a + ' + ' + c + ') = ' + evrF3(M.L.pr) + ', recall kiri = ' + a + ' / (' + a + ' + ' + b + ') = ' + evrF3(M.L.rc) + ', F1 kiri = ' + evrF3(M.L.f1) + '.', '00 10 01');
  li(u, '<b>F1 makro</b> = (' + evrF3(M.L.f1) + ' + ' + evrF3(M.R.f1) + ') / 2 = ' + evrF3(M.f1m) + '. <b>Balanced accuracy</b> = rata-rata recall kedua kelas = ' + pct(M.bal) + '.');
  li(u, Math.abs(M.L.rc - M.R.rc) >= .15 ? 'Recall kiri (' + pct(M.L.rc, 0) + ') dan kanan (' + pct(M.R.rc, 0) + ') berbeda jauh: model cenderung lebih sering menebak <b>' + (M.L.rc > M.R.rc ? 'kiri' : 'kanan') + '</b>. Akurasi saja tidak menunjukkan bias seperti ini, itulah gunanya metrik per kelas.' : 'Recall kiri (' + pct(M.L.rc, 0) + ') dan kanan (' + pct(M.R.rc, 0) + ') mirip: model tidak condong ke salah satu kelas.');
  u = sec("4. Cohen's kappa");
  li(u, 'p<sub>o</sub> (kesesuaian teramati) = akurasi = ' + evrF3(M.po) + '.', '00 11');
  li(u, 'p<sub>e</sub> (kesesuaian karena kebetulan) = [(total aktual kiri × total tebak kiri) + (total aktual kanan × total tebak kanan)] / n² = [(' + (a + b) + ' × ' + (a + c) + ') + (' + (c + d) + ' × ' + (b + d) + ')] / ' + n + '² = ' + evrF3(M.pe) + '.', '00 01 10 11');
  li(u, 'κ = (p<sub>o</sub> − p<sub>e</sub>) / (1 − p<sub>e</sub>) = (' + evrF3(M.po) + ' − ' + evrF3(M.pe) + ') / (1 − ' + evrF3(M.pe) + ') = <b>' + fmt(M.kappa, 3) + '</b>, termasuk <b>' + evrKappaWord(M.kappa) + '</b>. Kappa 0 berarti setara tebakan acak, 1 berarti sempurna, negatif berarti lebih buruk dari acak.');
  u = sec('5. Apakah hasilnya bermakna?');
  li(u, 'Dengan 2 kelas, menebak asal sudah memberi sekitar 50%. Dengan hanya ' + E.n + ' epoch, akurasi di atas 50% pun bisa muncul karena kebetulan.');
  li(u, '<b>Ambang binomial:</b> akurasi minimal agar peluang mendapatkannya secara kebetulan ≤ 5% adalah <b>' + pct(E.thr, 0) + '</b> (untuk ' + E.n + ' epoch). Akurasi ' + pct(E.acc) + (E.acc >= E.thr ? ' <b>mencapai</b> ambang ini.' : ' <b>belum mencapai</b> ambang ini.'));
  li(u, '<b>Uji permutasi</b> (kartu di bawah) mengecek hal yang sama dengan cara lain: membandingkan akurasi asli dengan akurasi saat label diacak.' + (E.permP !== null ? ' Hasil: p = ' + fmtP(E.permP) + '.' : ''));
}
function evrResetPerm() { clear($('gPerm')); $('permTxt').textContent = ''; msg('Perm', ''); prog('Perm', 0, 'Belum dijalankan'); }
function evrDrawPerm(P) {
  var svg = $('gPerm'); clear(svg); var X0 = 50, W = 610, Y0 = 26, H = 160, nb = 25, bins = []; for (var q = 0; q < nb; q++) bins.push(0);
  P.accs.forEach(function (a) { bins[Math.min(nb - 1, Math.floor(a * nb))]++; });
  var mx = Math.max.apply(null, bins) || 1, bw = W / nb; function X(a) { return X0 + a * W; }
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
  bins.forEach(function (c, i) { var h = c / mx * H; if (c) sv('rect', { x: (X0 + i * bw + 1).toFixed(1), y: (Y0 + H - h).toFixed(1), width: (bw - 2).toFixed(1), height: h.toFixed(1), class: 'bar' }, null, svg); });
  [0, .25, .5, .75, 1].forEach(function (a) { sv('text', { x: X(a), y: Y0 + H + 16, 'text-anchor': 'middle' }, Math.round(a * 100) + '%', svg); });
  sv('line', { x1: X(P.real), x2: X(P.real), y1: Y0 - 8, y2: Y0 + H, class: 'mean', style: 'stroke-width:2.5' }, null, svg);
  sv('text', { x: X(P.real), y: Y0 - 12, 'text-anchor': 'middle', class: 'b' }, 'akurasi asli ' + pct(P.real), svg);
  sv('line', { x1: X(P.thr), x2: X(P.thr), y1: Y0, y2: Y0 + H, class: 'thr' }, null, svg);
  sv('text', { x: X0 + W / 2, y: Y0 + H + 34, 'text-anchor': 'middle' }, 'Akurasi CV dengan label acak (' + P.accs.length + ' permutasi). Garis putus: ambang binomial.', svg);
}
async function evrRunPerm() {
  if (busy) return; if (!S.ev || !S.cvr || !S.ev.met) { msg('Perm', 'Jalankan tahap Cross-validation dan Evaluasi dulu.', 'warn'); return; }
  var R = S.cvr, N = +$('pPermN').value, p = R.p, kept = S.kept, labs = kept.map(function (i) { return S.y[i]; }), rng = C.mulberry(12345 + R.seed), accs = [], t0 = Date.now();
  lock(true); msg('Perm', ''); clear($('gPerm')); $('permTxt').textContent = '';
  try {
    for (var t = 0; t < N; t++) {
      var sh = labs.slice(); for (var i = sh.length - 1; i > 0; i--) { var j = Math.floor(rng() * (i + 1)), tmp = sh[i]; sh[i] = sh[j]; sh[j] = tmp; }
      var yp = S.y.slice(); kept.forEach(function (e, q) { yp[e] = sh[q]; });
      var plan = C.cvPlan(yp, kept, R.k, R.reps, R.seed), ok = 0, tot = 0;
      plan.forEach(function (pl) { var m = C.fitModel(S.covs, yp, pl.train, S.N, p), r = C.accuracyOn(m, S.covs, yp, pl.test); ok += r.acc * pl.test.length; tot += pl.test.length; });
      accs.push(ok / tot);
      if (t % 2 === 1 || t === N - 1) { prog('Perm', (t + 1) / N, 'Permutasi ' + (t + 1) + ' dari ' + N); evrDrawPerm({ accs: accs, real: R.mAcc, thr: R.thr }); await sleep(0); }
    }
    var real = R.mAcc, ge = accs.filter(function (a) { return a >= real - 1e-9; }).length, pv = (ge + 1) / (N + 1), srt = accs.slice().sort(function (a, b) { return a - b; });
    var P = { n: N, accs: accs, real: real, p: pv, thr: R.thr, mean: mean(accs), q95: srt[Math.floor(.95 * (N - 1))] };
    S.ev.permP = pv; S.ev.permN = N; S.ev.perm = P; evrDrawPerm(P);
    $('permTxt').textContent = 'Rata-rata akurasi dengan label acak ' + pct(P.mean) + ' (persentil ke-95: ' + pct(P.q95) + '). ' + ge + ' dari ' + N + ' permutasi mencapai atau melewati akurasi asli ' + pct(real) + ', sehingga p = (' + ge + ' + 1) / (' + N + ' + 1) = ' + fmtP(pv) + '.';
    msg('Perm', pv < .05 ? 'p = ' + fmtP(pv) + ' < 0,05: akurasi asli jarang dicapai oleh label acak, jadi model menangkap pola yang nyata.' : 'p = ' + fmtP(pv) + ' ≥ 0,05: akurasi asli masih sering dicapai oleh label acak, jadi hasilnya belum bisa dibedakan dari kebetulan.', pv < .05 ? 'ok' : 'warn');
    prog('Perm', 1, 'Selesai dalam ' + fmt((Date.now() - t0) / 1000, 1) + ' detik'); log('Uji permutasi: ' + N + ' kali, p = ' + fmtP(pv));
    evrLearn(); evrReport();
  } catch (e) { msg('Perm', 'Galat: ' + e.message, 'err'); }
  lock(false);
}
function evrBuildReport() {
  var E = S.ev, M = E.met, R = S.cvr, kk = S.kept.filter(function (j) { return S.y[j] === 0; }).length, kr = S.kept.length - kk, P = E.perm || null, out = [];
  out.push(['Metode evaluasi', 'Kinerja klasifikasi dievaluasi dengan stratified ' + E.k + '-fold cross-validation yang diulang ' + E.reps + ' kali dengan pengacakan berbeda (seed ' + E.seed + '). Stratified berarti setiap fold berisi epoch kiri dan kanan dengan proporsi seimbang, sehingga setiap epoch menjadi data uji tepat satu kali pada setiap pengulangan. Pada setiap fold, filter spasial CSP (' + 2 * R.p.m + ' fitur) dan classifier LDA (shrinkage ' + fmt(R.p.shr, 2) + ') dilatih hanya menggunakan data latih, lalu diuji pada fold yang disisihkan, sehingga tidak terjadi kebocoran data (data leakage). Metrik yang dilaporkan adalah akurasi (rata-rata ± simpangan baku antar fold), matriks konfusi, precision, recall, dan F1-score per kelas, F1 makro, balanced accuracy, serta Cohen\'s kappa. Signifikansi diuji terhadap ambang tebakan acak berdasarkan distribusi binomial (p < 0,05)' + (P ? ' dan uji permutasi dengan ' + P.n + ' kali pengacakan label' : '') + '.']);
  out.push(['Hasil', 'Data ' + S.srcName + ' menghasilkan ' + E.n + ' epoch (' + kk + ' kiri, ' + kr + ' kanan). Akurasi cross-validation adalah ' + pct(E.acc) + ' ± ' + fmt(E.sd * 100, 1) + ' poin (fold terendah ' + pct(Math.min.apply(null, E.folds), 0) + ', tertinggi ' + pct(Math.max.apply(null, E.folds), 0) + '). Dari matriks konfusi gabungan (' + M.n + ' tebakan), epoch kiri dikenali dengan recall ' + evrF3(M.L.rc) + ' dan precision ' + evrF3(M.L.pr) + ' (F1 ' + evrF3(M.L.f1) + '), sedangkan epoch kanan dengan recall ' + evrF3(M.R.rc) + ' dan precision ' + evrF3(M.R.pr) + ' (F1 ' + evrF3(M.R.f1) + '). F1 makro ' + evrF3(M.f1m) + ', balanced accuracy ' + pct(M.bal) + ', dan Cohen\'s kappa ' + fmt(M.kappa, 3) + ' (' + evrKappaWord(M.kappa) + '). Akurasi ini ' + (E.acc >= E.thr ? 'mencapai' : 'tidak mencapai') + ' ambang tebakan acak ' + pct(E.thr, 0) + ' untuk ' + E.n + ' epoch' + (P ? ', dan uji permutasi memberi p = ' + fmtP(P.p) + ' (rata-rata akurasi label acak ' + pct(P.mean) + ')' : '') + '.']);
  var cmp = [];
  if (E.lk !== null) cmp.push('Bila CSP dilatih pada seluruh data sebelum cross-validation (data leakage), akurasi tampak ' + pct(E.lk) + (E.lk - E.acc >= .02 ? ', lebih tinggi ' + fmt((E.lk - E.acc) * 100, 1) + ' poin tanpa informasi baru. Angka ini menunjukkan pentingnya melatih ulang CSP di dalam setiap fold dan tidak boleh dilaporkan sebagai kinerja model.' : '.'));
  if (E.c34 !== null) cmp.push('Model pembanding yang hanya memakai daya C3 dan C4 memberi akurasi ' + pct(E.c34) + (E.c34 >= E.thr ? ', mencapai ambang tebakan acak' : '') + '.' + (E.c34 > E.acc + .05 ? ' Model sederhana ini lebih baik daripada CSP dengan ' + S.N + ' kanal, yang kemungkinan mengalami overfitting karena jumlah epoch sedikit. Temuan ini perlu diuji pada pasien lain sebelum disimpulkan.' : ''));
  if (cmp.length) out.push(['Pembanding', cmp.join(' ')]);
  var sig = E.acc >= E.thr && (!P || P.p < .05);
  out.push(['Interpretasi', sig ? 'Pada pasien ini, imajinasi tangan kiri dan kanan dapat dibedakan di atas tingkat kebetulan.' + (E.sd >= .12 ? ' Namun simpangan baku antar fold cukup besar (' + fmt(E.sd * 100, 1) + ' poin), sehingga hasilnya belum stabil.' : '') : 'Pada pasien ini, model belum dapat membedakan imajinasi tangan kiri dan kanan secara meyakinkan: akurasi ' + (E.acc >= E.thr ? 'mencapai ambang binomial tetapi uji permutasi tidak signifikan' : 'tidak mencapai ambang tebakan acak') + ', dan kappa ' + fmt(M.kappa, 3) + ' menunjukkan kesesuaian ' + evrKappaWord(M.kappa) + '. Keterbatasan utama adalah jumlah epoch yang sedikit (' + E.n + ' epoch, sekitar ' + E.nTest + ' epoch uji per fold), sehingga satu epoch salah menggeser akurasi fold sekitar ' + fmt(100 / E.nTest, 0) + ' poin.']);
  return out;
}
var evrRepText = '';
function evrReport() {
  var box = $('repTxt'); clear(box); evrRepText = ''; if (!S.ev || !S.ev.met) return;
  var txt = ['CROSS-VALIDATION DAN EVALUASI', ''];
  evrBuildReport().forEach(function (s) { box.appendChild(el('h4', '', s[0])); box.appendChild(el('p', '', s[1])); txt.push(s[0].toUpperCase()); txt.push(s[1]); txt.push(''); });
  evrRepText = txt.join('\n');
}
function evrCopyRep() {
  if (!evrRepText) { msg('Rep', 'Jalankan tahap Evaluasi dulu.', 'warn'); return; }
  function fb() { var ta = document.createElement('textarea'); ta.value = evrRepText; document.body.appendChild(ta); ta.select(); try { document.execCommand('copy'); msg('Rep', 'Teks disalin.', 'ok'); } catch (e) { msg('Rep', 'Gagal menyalin. Pilih teks lalu salin manual.', 'err'); } document.body.removeChild(ta); }
  if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(evrRepText).then(function () { msg('Rep', 'Teks disalin.', 'ok'); }, fb); else fb();
}
function evrSaveRep() {
  if (!evrRepText) { msg('Rep', 'Jalankan tahap Evaluasi dulu.', 'warn'); return; }
  var b = new Blob(['﻿' + evrRepText], { type: 'text/plain;charset=utf-8' }), a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = 'evaluasi_' + patientId(S.srcName) + '.txt'; document.body.appendChild(a); a.click(); document.body.removeChild(a); setTimeout(function () { URL.revokeObjectURL(a.href); }, 2000);
}
function evrClearAll() { evrStopAll(); ['evrThr', 'evrSimCm'].forEach(function (id) { clear($(id)); $(id).appendChild(el('p', 'note', 'Jalankan tahap ini dulu.')); }); clear($('evrMet')); $('evrMet').appendChild(el('p', 'note', 'Jalankan tahap ini untuk menghitung metrik.')); clear($('evrLearn')); $('evrLearn').appendChild(el('p', 'note', 'Jalankan tahap ini dulu.')); clear($('repTxt')); evrRepText = ''; evrResetPerm(); }

/* ===== REVISI CV & EVALUASI (lanjutan): simulasi bergerak dan keputusan interaktif ===== */
var evrPlayers = [];
function evrStopAll() { evrPlayers.forEach(function (p) { p.stop(); }); evrPlayers = []; }
function evrPlayer(host, n, draw) {
  if (host._evrApi) host._evrApi.stop(); clear(host);
  var bar = el('div', 'evr-pl'), bPrev = el('button', 'btn', '◀'), bPlay = el('button', 'btn primary', '▶ Putar'), bNext = el('button', 'btn', '▶'), rg = document.createElement('input'), lab = el('span', 'lab', ''), sp = document.createElement('select'), stage = el('div');
  rg.type = 'range'; rg.min = 0; rg.max = n - 1; rg.value = 0; bPrev.type = bPlay.type = bNext.type = 'button';
  [['1600', 'Lambat'], ['900', 'Sedang'], ['350', 'Cepat']].forEach(function (o) { var x = el('option', '', o[1]); x.value = o[0]; sp.appendChild(x); }); sp.value = '900';
  [bPrev, bPlay, bNext, rg, lab, sp].forEach(function (x) { bar.appendChild(x); }); host.appendChild(bar); host.appendChild(stage);
  var i = 0, timer = null;
  function show(k) { i = Math.max(0, Math.min(n - 1, k)); rg.value = i; lab.textContent = 'Langkah ' + (i + 1) + ' dari ' + n; draw(i, stage); }
  function stop() { if (timer) { clearInterval(timer); timer = null; } bPlay.textContent = '▶ Putar'; }
  function tick() { if (i >= n - 1) { stop(); return; } show(i + 1); }
  bPlay.addEventListener('click', function () { if (timer) { stop(); return; } if (i >= n - 1) show(0); bPlay.textContent = '⏸ Jeda'; timer = setInterval(tick, +sp.value); });
  sp.addEventListener('change', function () { if (timer) { clearInterval(timer); timer = setInterval(tick, +sp.value); } });
  bPrev.addEventListener('click', function () { stop(); show(i - 1); }); bNext.addEventListener('click', function () { stop(); show(i + 1); });
  rg.addEventListener('input', function () { stop(); show(+rg.value); });
  var api = { stop: stop }; host._evrApi = api; evrPlayers.push(api); show(0); return api;
}
function evrSvg(w, h) { var s = sv('svg', { viewBox: '0 0 ' + w + ' ' + h, class: 'fig', role: 'img' }); return s; }
function evrF(x, d) { return fmt(x, d === undefined ? 2 : d); }
function evrSign(x, d) { return (x < 0 ? '− ' : '+ ') + evrF(Math.abs(x), d); }

/* ---------- Tahap 8: simulasi CV mini ---------- */
function evrBuildCvSim() {
  var host = $('evrSimCv'); if (!S.kept || !S.kept.length) return;
  var up = S.names.map(function (s) { return s.toUpperCase(); }), a = up.indexOf('C3'), b = up.indexOf('C4'); if (a < 0) a = 0; if (b < 0) b = 1;
  var na = S.names[a], nb = S.names[b], kiri = S.kept.filter(function (i) { return S.y[i] === 0; }).slice(0, 6), kanan = S.kept.filter(function (i) { return S.y[i] === 1; }).slice(0, 6);
  if (kiri.length < 3 || kanan.length < 3) { clear(host); host.appendChild(el('p', 'note', 'Epoch terlalu sedikit untuk simulasi mini.')); return; }
  var ids = kiri.concat(kanan), X = {}, K = 3, shr = cspParams().shr;
  ids.forEach(function (i) { X[i] = [Math.log(S.covs[i][a * S.N + a]), Math.log(S.covs[i][b * S.N + b])]; });
  // acak per kelas lalu bagikan bergiliran (sama seperti cvPlan)
  var rng = C.mulberry((S.cvr ? S.cvr.seed : 0) + 17), fold = {}, order = {}, c = 0;
  [kiri, kanan].forEach(function (g) { var sh = g.slice(); for (var q = sh.length - 1; q > 0; q--) { var j = Math.floor(rng() * (q + 1)), t = sh[q]; sh[q] = sh[j]; sh[j] = t; } sh.forEach(function (i, r) { order[i] = r + 1; fold[i] = c % K; c++; }); });
  var rounds = [];
  for (var f = 0; f < K; f++) {
    var te = ids.filter(function (i) { return fold[i] === f; }), tr = ids.filter(function (i) { return fold[i] !== f; });
    var m = C.ldaFit(X, S.y, tr, shr), meanOf = function (cl) { var g = tr.filter(function (i) { return S.y[i] === cl; }); return [g.reduce(function (s, i) { return s + X[i][0]; }, 0) / g.length, g.reduce(function (s, i) { return s + X[i][1]; }, 0) / g.length]; };
    var res = te.map(function (i) { var s = C.ldaScore(m, X[i]); return { i: i, s: s, p: s > 0 ? 1 : 0 }; });
    rounds.push({ te: te, tr: tr, w: [m.w[0], m.w[1]], b: m.b, m0: meanOf(0), m1: meanOf(1), res: res, acc: res.filter(function (r) { return r.p === S.y[r.i]; }).length / te.length });
  }
  var accs = rounds.map(function (r) { return r.acc; }), mAcc = mean(accs), sAcc = sd(accs);
  var xs = ids.map(function (i) { return X[i][0]; }), ys = ids.map(function (i) { return X[i][1]; });
  var x0 = Math.min.apply(null, xs), x1 = Math.max.apply(null, xs), y0 = Math.min.apply(null, ys), y1 = Math.max.apply(null, ys), px = (x1 - x0) * .15 || 1, py = (y1 - y0) * .15 || 1; x0 -= px; x1 += px; y0 -= py; y1 += py;
  var FR = [{ t: 'data' }, { t: 'acak' }, { t: 'bagi' }]; rounds.forEach(function (r, k) { FR.push({ t: 'uji', f: k }, { t: 'latih', f: k }, { t: 'tebak', f: k }); }); FR.push({ t: 'rata' });
  var epNo = function (i) { return 'E' + (i + 1); }, cls = function (i) { return S.y[i] === 1 ? 'kanan' : 'kiri'; };
  evrPlayer(host, FR.length, function (k, stage) {
    var fr = FR[k], R = fr.f !== undefined ? rounds[fr.f] : null; clear(stage);
    var say = el('div', 'evr-say'), wrap = el('div', 'evr-sim'), left = el('div'), right = el('div'); stage.appendChild(say); stage.appendChild(wrap); wrap.appendChild(left); wrap.appendChild(right);
    var svg = evrSvg(420, 330); left.appendChild(svg);
    var X0 = 56, W = 344, Y0 = 16, H = 260; function PX(v) { return X0 + (v - x0) / (x1 - x0) * W; } function PY(v) { return Y0 + H - (v - y0) / (y1 - y0) * H; }
    sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
    sv('text', { x: X0 + W / 2, y: Y0 + H + 30, 'text-anchor': 'middle' }, 'log-daya ' + na + ' (fitur 1)', svg); sv('text', { transform: 'translate(14 ' + (Y0 + H / 2) + ') rotate(-90)', 'text-anchor': 'middle' }, 'log-daya ' + nb + ' (fitur 2)', svg);
    [x0, (x0 + x1) / 2, x1].forEach(function (v) { sv('text', { x: PX(v), y: Y0 + H + 14, 'text-anchor': 'middle' }, evrF(v, 1), svg); });
    [y0, (y0 + y1) / 2, y1].forEach(function (v) { sv('text', { x: X0 - 6, y: PY(v) + 4, 'text-anchor': 'end' }, evrF(v, 1), svg); });
    if (R && (fr.t === 'latih' || fr.t === 'tebak')) {
      // garis keputusan w1*x + w2*y + b = 0
      var pts = [], w = R.w, bb = R.b;
      [x0, x1].forEach(function (xx) { if (Math.abs(w[1]) > 1e-12) { var yy = -(w[0] * xx + bb) / w[1]; if (yy >= y0 && yy <= y1) pts.push([xx, yy]); } });
      [y0, y1].forEach(function (yy) { if (Math.abs(w[0]) > 1e-12) { var xx = -(w[1] * yy + bb) / w[0]; if (xx >= x0 && xx <= x1) pts.push([xx, yy]); } });
      if (pts.length >= 2) sv('line', { x1: PX(pts[0][0]), y1: PY(pts[0][1]), x2: PX(pts[1][0]), y2: PY(pts[1][1]), stroke: 'var(--ink)', 'stroke-width': 2, 'stroke-dasharray': '6 4' }, null, svg);
      [[R.m0, 'var(--kiri)'], [R.m1, 'var(--kanan)']].forEach(function (mm) { var cx = PX(mm[0][0]), cy = PY(mm[0][1]); sv('path', { d: 'M' + (cx - 7) + ' ' + (cy - 7) + 'L' + (cx + 7) + ' ' + (cy + 7) + 'M' + (cx + 7) + ' ' + (cy - 7) + 'L' + (cx - 7) + ' ' + (cy + 7), stroke: mm[1], 'stroke-width': 3 }, null, svg); });
    }
    var FC = ['var(--accent)', 'var(--good)', 'var(--ink2)'];
    ids.forEach(function (i) {
      var cx = PX(X[i][0]), cy = PY(X[i][1]), isTe = R && R.te.indexOf(i) >= 0, dim = R && !isTe && fr.t === 'tebak';
      var op = dim ? .35 : 1;
      if (S.y[i] === 1) sv('circle', { cx: cx, cy: cy, r: 6, class: 'pk', opacity: op }, null, svg); else sv('rect', { x: cx - 5.5, y: cy - 5.5, width: 11, height: 11, class: 'pl', opacity: op }, null, svg);
      if (fr.t === 'bagi') sv('text', { x: cx + 9, y: cy - 6, class: 'b', style: 'fill:' + FC[fold[i]] }, 'F' + (fold[i] + 1), svg);
      if (fr.t === 'acak') sv('text', { x: cx + 9, y: cy - 6 }, (S.y[i] === 1 ? 'R' : 'L') + order[i], svg);
      if (isTe) sv('circle', { cx: cx, cy: cy, r: 11, fill: 'none', stroke: 'var(--accent)', 'stroke-width': 2 }, null, svg);
      if (R && fr.t === 'tebak' && isTe) { var rr = R.res.filter(function (z) { return z.i === i; })[0], ok = rr.p === S.y[i]; sv('text', { x: cx + 13, y: cy + 5, class: 'b', style: 'fill:' + (ok ? 'var(--good)' : 'var(--erd)') + ';font-size:15px' }, ok ? '✓' : '✗', svg); }
    });
    var lg = sv('g', {}, null, svg); sv('rect', { x: X0, y: Y0 + H + 40, width: 10, height: 10, class: 'pl' }, null, lg); sv('text', { x: X0 + 14, y: Y0 + H + 49 }, 'kiri', lg); sv('circle', { cx: X0 + 60, cy: Y0 + H + 45, r: 5, class: 'pk' }, null, lg); sv('text', { x: X0 + 70, y: Y0 + H + 49 }, 'kanan', lg);
    if (R) { sv('circle', { cx: X0 + 130, cy: Y0 + H + 45, r: 7, fill: 'none', stroke: 'var(--accent)', 'stroke-width': 2 }, null, lg); sv('text', { x: X0 + 142, y: Y0 + H + 49 }, 'data uji putaran ini', lg); }
    // teks & tabel
    var calc = el('div', 'evr-calc');
    if (fr.t === 'data') { say.innerHTML = '<b>Data mini.</b> 12 epoch pasien ini: 6 kiri (kotak) dan 6 kanan (bulat). Setiap epoch diringkas jadi 2 angka: log-daya ' + na + ' dan log-daya ' + nb + '. Tugas model: menebak kelas dari 2 angka itu.'; }
    else if (fr.t === 'acak') { say.innerHTML = '<b>Acak per kelas (stratified).</b> Urutan epoch kiri diacak sendiri (L1–L6), begitu juga kanan (R1–R6). Mengacak per kelas menjamin tiap fold nanti dapat kiri dan kanan yang seimbang.'; }
    else if (fr.t === 'bagi') { say.innerHTML = '<b>Bagi ke 3 fold bergiliran.</b> Hasil acakan dibagikan seperti membagi kartu: F1, F2, F3, F1, F2, … Setiap fold berisi 2 kiri + 2 kanan = 4 epoch.'; }
    else if (fr.t === 'uji') { say.innerHTML = '<b>Putaran ' + (fr.f + 1) + ' dari 3.</b> Fold ' + (fr.f + 1) + ' (4 epoch, dilingkari) disisihkan sebagai <b>data uji</b>. 8 epoch lainnya menjadi <b>data latih</b>. Model tidak boleh melihat data uji sama sekali.'; }
    else if (fr.t === 'latih') {
      say.innerHTML = '<b>Latih LDA hanya dari 8 epoch latih.</b> Tanda × adalah rata-rata tiap kelas. LDA menarik garis pemisah (putus-putus) di antara kedua rata-rata, dengan memperhitungkan sebaran data.';
      calc.innerHTML = 'Rata-rata kiri = (' + evrF(R.m0[0]) + ', ' + evrF(R.m0[1]) + '), rata-rata kanan = (' + evrF(R.m1[0]) + ', ' + evrF(R.m1[1]) + ')<br>Bobot w = (' + evrF(R.w[0]) + ', ' + evrF(R.w[1]) + '), bias b = ' + evrF(R.b) + '<br><b>Skor = ' + evrF(R.w[0]) + ' × ' + na + ' ' + evrSign(R.w[1]) + ' × ' + nb + ' ' + evrSign(R.b) + '</b><br>Skor &gt; 0 → tebak kanan, skor &lt; 0 → tebak kiri. Garis putus-putus adalah tempat skor = 0.';
    } else if (fr.t === 'tebak') {
      say.innerHTML = '<b>Uji 4 epoch fold ' + (fr.f + 1) + '.</b> Setiap epoch uji dimasukkan ke rumus skor. ✓ = tebakan benar, ✗ = salah. Akurasi putaran ini = ' + R.res.filter(function (z) { return z.p === S.y[z.i]; }).length + ' / 4 = <b>' + pct(R.acc, 0) + '</b>.';
      calc.innerHTML = R.res.map(function (z) { return epNo(z.i) + ': ' + evrF(R.w[0]) + '×' + evrF(X[z.i][0]) + ' ' + evrSign(R.w[1]) + '×' + evrF(X[z.i][1]) + ' ' + evrSign(R.b) + ' = <b>' + evrF(z.s) + '</b> → tebak ' + (z.p ? 'kanan' : 'kiri') + ' (sebenarnya ' + cls(z.i) + ') ' + (z.p === S.y[z.i] ? '✓' : '✗'); }).join('<br>');
    } else {
      say.innerHTML = '<b>Rata-rata semua putaran.</b> Setiap epoch sudah diuji tepat satu kali. Akurasi akhir = rata-rata 3 putaran.';
      calc.innerHTML = 'Akurasi per putaran: ' + accs.map(function (x) { return pct(x, 0); }).join(', ') + '<br>Rata-rata = (' + accs.map(function (x) { return evrF(x, 2); }).join(' + ') + ') / 3 = <b>' + pct(mAcc) + '</b>, simpangan baku ' + evrF(sAcc * 100, 1) + ' poin.<br>Cross-validation asli di atas melakukan hal yang sama, hanya lebih besar: ' + S.kept.length + ' epoch, ' + (S.cvr ? S.cvr.k + ' fold × ' + S.cvr.reps + ' pengulangan' : 'k fold') + ', dan fitur CSP dari ' + S.N + ' kanal (CSP juga dilatih ulang di tiap putaran).';
    }
    if (calc.innerHTML) right.appendChild(calc);
    var tb = el('table', 'evr-tb'), hd = el('tr'); ['Epoch', 'Kelas', na, nb, 'Fold', 'Peran', 'Tebakan'].forEach(function (x) { hd.appendChild(el('th', '', x)); }); tb.appendChild(hd);
    ids.forEach(function (i) {
      var tr = el('tr'), isTe = R && R.te.indexOf(i) >= 0, rr = R && fr.t === 'tebak' && isTe ? R.res.filter(function (z) { return z.i === i; })[0] : null;
      if (isTe) tr.className = 'uji';
      var cells = [epNo(i), cls(i), evrF(X[i][0]), evrF(X[i][1]), fr.t === 'data' || fr.t === 'acak' ? '–' : 'F' + (fold[i] + 1), R ? (isTe ? 'uji' : 'latih') : '–', rr ? (rr.p ? 'kanan' : 'kiri') : '–'];
      cells.forEach(function (x, q) { var td = el('td', q === 6 && rr ? (rr.p === S.y[i] ? 'ok' : 'no') : '', x); tr.appendChild(td); }); tb.appendChild(tr);
    });
    right.appendChild(tb); right.appendChild(el('p', 'note', 'E = nomor epoch (trial) di rekaman.'));
  });
}

/* ---------- Tahap 9: ambang keputusan interaktif ---------- */
function evrCountAt(sc, t) { var cm = [[0, 0], [0, 0]]; sc.forEach(function (z) { cm[z.y][z.s > t ? 1 : 0]++; }); return cm; }
function evrRoc(sc) {
  var P = sc.filter(function (z) { return z.y === 1; }).length, N = sc.length - P, ts = sc.map(function (z) { return z.s; }).sort(function (a, b) { return b - a; }), pts = [[0, 0]];
  ts.forEach(function (t) { var cm = evrCountAt(sc, t - 1e-12); pts.push([cm[0][1] / N, cm[1][1] / P]); });
  var win = 0; sc.forEach(function (p) { if (p.y !== 1) return; sc.forEach(function (q) { if (q.y !== 0) return; win += p.s > q.s ? 1 : (p.s === q.s ? .5 : 0); }); });
  return { pts: pts, auc: P && N ? win / (P * N) : .5, win: win, P: P, N: N };
}
function evrBuildThr() {
  var host = $('evrThr'); clear(host); var sc = S.cvr && S.cvr.sc0; if (!sc || !sc.length) return;
  var smin = Math.min.apply(null, sc.map(function (z) { return z.s; })), smax = Math.max.apply(null, sc.map(function (z) { return z.s; })), pad = (smax - smin) * .08 || 1, lo = smin - pad, hi = smax + pad, roc = evrRoc(sc), sel = null;
  var bar = el('div', 'evr-pl'), rg = document.createElement('input'), lab = el('span', 'lab', ''), b0 = el('button', 'btn', 'Kembalikan ke 0 (aturan LDA)');
  rg.type = 'range'; rg.min = lo; rg.max = hi; rg.step = 'any'; rg.value = Math.max(lo, Math.min(hi, 0)); b0.type = 'button';
  bar.appendChild(el('span', 'lab', 'Ambang')); bar.appendChild(rg); bar.appendChild(lab); bar.appendChild(b0); host.appendChild(bar);
  var grid = el('div', 'evr-thr'), L = el('div'), Rg = el('div'); grid.appendChild(L); grid.appendChild(Rg); host.appendChild(grid);
  var line = el('div'), det = el('div', 'evr-calc'), cmb = el('div'), mini = el('div', 'evr-mini'), rocBox = el('div'), form = el('div', 'evr-calc');
  L.appendChild(line); L.appendChild(det); Rg.appendChild(cmb); Rg.appendChild(mini); Rg.appendChild(form); Rg.appendChild(rocBox);
  host.appendChild(el('p', 'note', 'Lingkaran merah tua = tebakan salah pada ambang ini. Ambang 0 adalah aturan bawaan LDA dan yang dipakai untuk semua angka di tahap ini. Menggeser ambang di sini hanya untuk memahami trade-off sensitivitas–spesifisitas; ambang yang dipilih dengan melihat data uji tidak boleh dilaporkan sebagai hasil. Sensitivitas di sini memakai kanan sebagai kelas positif.'));
  det.innerHTML = 'Klik salah satu titik untuk melihat cara skornya dihitung.';
  function draw() {
    var t = +rg.value, cm = evrCountAt(sc, t), TN = cm[0][0], FP = cm[0][1], FN = cm[1][0], TP = cm[1][1], n = sc.length;
    lab.textContent = 't = ' + evrF(t, 2);
    clear(line); var svg = evrSvg(520, 200); line.appendChild(svg); var X0 = 70, W = 430; function X(v) { return X0 + (v - lo) / (hi - lo) * W; }
    sv('rect', { x: X0, y: 20, width: X(t) - X0, height: 140, fill: 'var(--kiri)', opacity: .07 }, null, svg); sv('rect', { x: X(t), y: 20, width: X0 + W - X(t), height: 140, fill: 'var(--kanan)', opacity: .07 }, null, svg);
    sv('text', { x: X0 + 4, y: 14 }, '← ditebak kiri', svg); sv('text', { x: X0 + W - 4, y: 14, 'text-anchor': 'end' }, 'ditebak kanan →', svg);
    sv('text', { x: X0 - 8, y: 58, 'text-anchor': 'end', class: 'b' }, 'kiri', svg); sv('text', { x: X0 - 8, y: 122, 'text-anchor': 'end', class: 'b' }, 'kanan', svg); sv('text', { x: X0 - 8, y: 72, 'text-anchor': 'end' }, '(asli)', svg); sv('text', { x: X0 - 8, y: 136, 'text-anchor': 'end' }, '(asli)', svg);
    sv('line', { x1: X0, x2: X0 + W, y1: 90, y2: 90, class: 'gr' }, null, svg);
    var jr = C.mulberry(9);
    sc.forEach(function (z, q) {
      var cx = X(z.s), cy = (z.y ? 124 : 60) + (jr() - .5) * 34, wrong = (z.s > t ? 1 : 0) !== z.y, e;
      if (z.y === 1) e = sv('circle', { cx: cx, cy: cy, r: 6, class: 'pk evr-dot' }, null, svg); else e = sv('rect', { x: cx - 5.5, y: cy - 5.5, width: 11, height: 11, class: 'pl evr-dot' }, null, svg);
      if (wrong) sv('circle', { cx: cx, cy: cy, r: 10, fill: 'none', stroke: 'var(--err-ink)', 'stroke-width': 1.6 }, null, svg);
      if (sel === q) sv('circle', { cx: cx, cy: cy, r: 13, fill: 'none', stroke: 'var(--ink)', 'stroke-width': 2.2 }, null, svg);
      e.addEventListener('click', function () { sel = q; showDet(z); draw(); });
    });
    sv('line', { x1: X(t), x2: X(t), y1: 18, y2: 166, stroke: 'var(--ink)', 'stroke-width': 2.2 }, null, svg); sv('text', { x: X(t), y: 182, 'text-anchor': 'middle', class: 'b' }, 'ambang ' + evrF(t, 2), svg);
    [smin, 0, smax].forEach(function (v) { if (v >= lo && v <= hi) sv('text', { x: X(v), y: 196, 'text-anchor': 'middle' }, evrF(v, 1), svg); });
    clear(cmb); evrCm(cmb, cm, 'Matriks konfusi pada ambang ini (' + n + ' epoch uji, pengulangan 1)');
    var acc = (TP + TN) / n, sen = TP + FN ? TP / (TP + FN) : 0, spe = TN + FP ? TN / (TN + FP) : 0, pre = TP + FP ? TP / (TP + FP) : 0, f1 = pre + sen ? 2 * pre * sen / (pre + sen) : 0;
    clear(mini); [['Akurasi', pct(acc), '(TP+TN)/n'], ['Sensitivitas', pct(sen), 'TP/(TP+FN)'], ['Spesifisitas', pct(spe), 'TN/(TN+FP)'], ['Precision', pct(pre), 'TP/(TP+FP)'], ['F1', evrF(f1, 3), '2PR/(P+R)']].forEach(function (x) { var d = el('div'); d.appendChild(el('div', 'l', x[0])); d.appendChild(el('div', 'v', x[1])); d.appendChild(el('div', 'f', x[2])); mini.appendChild(d); });
    form.innerHTML = 'TP = ' + TP + ' (kanan benar), TN = ' + TN + ' (kiri benar), FP = ' + FP + ' (kiri dikira kanan), FN = ' + FN + ' (kanan dikira kiri)<br>Akurasi = (' + TP + ' + ' + TN + ') / ' + n + ' = ' + pct(acc) + '<br>Sensitivitas = ' + TP + ' / (' + TP + ' + ' + FN + ') = ' + pct(sen) + ' &nbsp;·&nbsp; Spesifisitas = ' + TN + ' / (' + TN + ' + ' + FP + ') = ' + pct(spe) + '<br><b>Geser ambang ke kanan</b>: model makin jarang menebak kanan, spesifisitas naik dan sensitivitas turun. <b>Ke kiri</b>: sebaliknya.';
    clear(rocBox); var rs = evrSvg(300, 290); rocBox.appendChild(rs); var RX = 46, RW = 230, RY = 14, RH = 230; function rx(v) { return RX + v * RW; } function ry(v) { return RY + RH - v * RH; }
    sv('rect', { x: RX, y: RY, width: RW, height: RH, class: 'fr' }, null, rs); sv('line', { x1: rx(0), y1: ry(0), x2: rx(1), y2: ry(1), class: 'ref' }, null, rs);
    sv('path', { d: roc.pts.map(function (p, q) { return (q ? 'L' : 'M') + rx(p[0]).toFixed(1) + ' ' + ry(p[1]).toFixed(1); }).join(''), fill: 'none', stroke: 'var(--accent)', 'stroke-width': 2 }, null, rs);
    sv('circle', { cx: rx(1 - spe), cy: ry(sen), r: 6, fill: 'var(--ink)' }, null, rs);
    sv('text', { x: RX + RW / 2, y: RY + RH + 30, 'text-anchor': 'middle' }, '1 − spesifisitas (kiri dikira kanan)', rs); sv('text', { transform: 'translate(12 ' + (RY + RH / 2) + ') rotate(-90)', 'text-anchor': 'middle' }, 'sensitivitas', rs);
    sv('text', { x: RX + 8, y: RY + 16, class: 'b' }, 'ROC, AUC = ' + evrF(roc.auc, 3), rs);
    [0, .5, 1].forEach(function (v) { sv('text', { x: rx(v), y: RY + RH + 14, 'text-anchor': 'middle' }, String(v).replace('.', ','), rs); sv('text', { x: RX - 6, y: ry(v) + 4, 'text-anchor': 'end' }, String(v).replace('.', ','), rs); });
    rocBox.appendChild(el('p', 'note', 'Titik hitam = posisi ambang sekarang. AUC = peluang skor epoch kanan lebih besar daripada skor epoch kiri: dari ' + roc.P + ' × ' + roc.N + ' = ' + roc.P * roc.N + ' pasangan, ' + evrF(roc.win, 1) + ' pasangan benar urutannya → AUC = ' + evrF(roc.auc, 3) + '. AUC 0,5 = setara tebakan acak, 1 = sempurna.'));
  }
  function showDet(z) {
    var t = +rg.value, terms = z.f.map(function (v, q) { return '(' + evrF(z.w[q], 2) + ' × ' + evrF(v, 2) + ')'; }).join(' + ');
    det.innerHTML = '<b>Epoch E' + (z.i + 1) + '</b> (sebenarnya ' + (z.y ? 'kanan' : 'kiri') + '), diuji di fold ' + (z.fold + 1) + '. Model fold ini dilatih tanpa epoch ini.<br>Fitur CSP f = (' + z.f.map(function (v) { return evrF(v, 2); }).join(', ') + ')<br>Bobot LDA w = (' + z.w.map(function (v) { return evrF(v, 2); }).join(', ') + '), bias b = ' + evrF(z.b, 2) + '<br>Skor = ' + terms + ' ' + evrSign(z.b) + ' = <b>' + evrF(z.s, 3) + '</b><br>Skor ' + (z.s > t ? '&gt;' : '≤') + ' ambang ' + evrF(t, 2) + ' → ditebak <b>' + (z.s > t ? 'kanan' : 'kiri') + '</b> → ' + ((z.s > t ? 1 : 0) === z.y ? 'benar ✓' : 'salah ✗');
  }
  rg.addEventListener('input', function () { draw(); if (sel !== null) showDet(sc[sel]); });
  b0.addEventListener('click', function () { rg.value = Math.max(lo, Math.min(hi, 0)); draw(); if (sel !== null) showDet(sc[sel]); });
  draw();
}

/* ---------- Tahap 9: simulasi bergerak skor → matriks konfusi ---------- */
function evrBuildCmSim() {
  var host = $('evrSimCm'), sc = S.cvr && S.cvr.sc0; if (!sc || !sc.length) return;
  var list = sc.slice().sort(function (a, b) { return a.fold - b.fold || a.i - b.i; }), n = list.length, FIN = 6, total = 1 + n + FIN;
  var cmF = evrCountAt(sc, 0), TN = cmF[0][0], FP = cmF[0][1], FN = cmF[1][0], TP = cmF[1][1];
  var acc = (TP + TN) / n, sen = TP + FN ? TP / (TP + FN) : 0, spe = TN + FP ? TN / (TN + FP) : 0, pre = TP + FP ? TP / (TP + FP) : 0, f1 = pre + sen ? 2 * pre * sen / (pre + sen) : 0;
  var smin = Math.min.apply(null, sc.map(function (z) { return z.s; })), smax = Math.max.apply(null, sc.map(function (z) { return z.s; })), pad = (smax - smin) * .08 || 1, lo = Math.min(smin - pad, -pad), hi = Math.max(smax + pad, pad);
  var FINT = [
    ['Akurasi', 'Berapa persen semua tebakan yang benar.', 'Akurasi = (TP + TN) / n = (' + TP + ' + ' + TN + ') / ' + n + ' = <b>' + pct(acc) + '</b>'],
    ['Sensitivitas (recall kanan)', 'Dari semua epoch yang sebenarnya kanan, berapa yang berhasil dikenali sebagai kanan.', 'Sensitivitas = TP / (TP + FN) = ' + TP + ' / (' + TP + ' + ' + FN + ') = <b>' + pct(sen) + '</b>'],
    ['Spesifisitas (recall kiri)', 'Dari semua epoch yang sebenarnya kiri, berapa yang benar ditebak kiri.', 'Spesifisitas = TN / (TN + FP) = ' + TN + ' / (' + TN + ' + ' + FP + ') = <b>' + pct(spe) + '</b>'],
    ['Precision kanan', 'Dari semua tebakan "kanan", berapa yang memang kanan.', 'Precision = TP / (TP + FP) = ' + TP + ' / (' + TP + ' + ' + FP + ') = <b>' + pct(pre) + '</b>'],
    ['F1-score kanan', 'Gabungan precision dan sensitivitas; tinggi hanya bila keduanya tinggi.', 'F1 = 2 × P × S / (P + S) = 2 × ' + evrF(pre, 3) + ' × ' + evrF(sen, 3) + ' / (' + evrF(pre, 3) + ' + ' + evrF(sen, 3) + ') = <b>' + evrF(f1, 3) + '</b>'],
    ['Kesimpulan', 'Bandingkan dengan tebakan acak.', 'Akurasi ' + pct(acc) + ' untuk pengulangan pertama. Ambang tebakan acak untuk ' + n + ' epoch adalah ' + pct(S.cvr.thr, 0) + ', jadi hasil ini ' + (acc >= S.cvr.thr ? '<b>melewati</b>' : '<b>belum melewati</b>') + ' ambang. (Akurasi di kartu atas adalah rata-rata semua pengulangan.)']
  ];
  evrPlayer(host, total, function (k, stage) {
    clear(stage); var upto = Math.min(k, n), cm = [[0, 0], [0, 0]], last = null;
    for (var q = 0; q < upto; q++) { var z = list[q]; cm[z.y][z.s > 0 ? 1 : 0]++; last = z; }
    var say = el('div', 'evr-say'), wrap = el('div', 'evr-sim'), L = el('div'), R = el('div'); stage.appendChild(say); stage.appendChild(wrap); wrap.appendChild(L); wrap.appendChild(R);
    var svg = evrSvg(520, 190); L.appendChild(svg); var X0 = 70, W = 430; function X(v) { return X0 + (v - lo) / (hi - lo) * W; }
    sv('rect', { x: X0, y: 20, width: X(0) - X0, height: 130, fill: 'var(--kiri)', opacity: .07 }, null, svg); sv('rect', { x: X(0), y: 20, width: X0 + W - X(0), height: 130, fill: 'var(--kanan)', opacity: .07 }, null, svg);
    sv('line', { x1: X(0), x2: X(0), y1: 16, y2: 156, stroke: 'var(--ink)', 'stroke-width': 2 }, null, svg); sv('text', { x: X(0), y: 172, 'text-anchor': 'middle', class: 'b' }, 'ambang 0', svg);
    sv('text', { x: X0 + 4, y: 14 }, '← ditebak kiri', svg); sv('text', { x: X0 + W - 4, y: 14, 'text-anchor': 'end' }, 'ditebak kanan →', svg);
    sv('text', { x: X0 - 8, y: 58, 'text-anchor': 'end', class: 'b' }, 'kiri', svg); sv('text', { x: X0 - 8, y: 118, 'text-anchor': 'end', class: 'b' }, 'kanan', svg);
    var jr = C.mulberry(9), jit = sc.map(function () { return (jr() - .5) * 30; });
    for (q = 0; q < upto; q++) { var zz = list[q], cx = X(zz.s), cy = (zz.y ? 114 : 54) + jit[q], isLast = q === upto - 1 && k <= n; if (zz.y === 1) sv('circle', { cx: cx, cy: cy, r: isLast ? 8 : 5.5, class: 'pk' }, null, svg); else sv('rect', { x: cx - (isLast ? 7 : 5), y: cy - (isLast ? 7 : 5), width: isLast ? 14 : 10, height: isLast ? 14 : 10, class: 'pl' }, null, svg); if (isLast) sv('circle', { cx: cx, cy: cy, r: 13, fill: 'none', stroke: 'var(--ink)', 'stroke-width': 2 }, null, svg); }
    var cmb = el('div'); R.appendChild(cmb); evrCm(cmb, cm, 'Matriks konfusi: ' + upto + ' dari ' + n + ' epoch sudah masuk');
    if (last && k <= n) { var p = last.s > 0 ? 1 : 0, td = cmb.querySelector('td[data-rc="' + last.y + p + '"]'); if (td) td.classList.add('hl'); }
    var calc = el('div', 'evr-calc');
    if (k === 0) { say.innerHTML = '<b>Mulai.</b> Matriks konfusi masih kosong. Setiap epoch uji punya skor dari model fold-nya. Aturannya: skor &gt; 0 → tebak kanan, skor ≤ 0 → tebak kiri.'; calc.innerHTML = 'Baris = kelas sebenarnya, kolom = tebakan.<br>TP = kanan ditebak kanan, TN = kiri ditebak kiri, FP = kiri dikira kanan, FN = kanan dikira kiri (kanan sebagai kelas positif).'; }
    else if (k <= n) {
      var pp = last.s > 0 ? 1 : 0, ok = pp === last.y, nama = last.y ? (pp ? 'TP' : 'FN') : (pp ? 'FP' : 'TN');
      say.innerHTML = '<b>Epoch E' + (last.i + 1) + '</b> (fold ' + (last.fold + 1) + ', sebenarnya ' + (last.y ? 'kanan' : 'kiri') + '): skor ' + evrF(last.s, 3) + (last.s > 0 ? ' &gt; 0 → ditebak kanan' : ' ≤ 0 → ditebak kiri') + ' → ' + (ok ? 'benar ✓' : 'salah ✗') + ', masuk sel <b>' + nama + '</b>.';
      calc.innerHTML = 'Sementara: TP = ' + cm[1][1] + ', TN = ' + cm[0][0] + ', FP = ' + cm[0][1] + ', FN = ' + cm[1][0] + '. Benar ' + (cm[0][0] + cm[1][1]) + ' dari ' + upto + '.';
    } else { var Fi = FINT[k - n - 1]; say.innerHTML = '<b>' + Fi[0] + '.</b> ' + Fi[1]; calc.innerHTML = 'TP = ' + TP + ', TN = ' + TN + ', FP = ' + FP + ', FN = ' + FN + ', n = ' + n + '<br>' + Fi[2]; }
    R.appendChild(calc);
  });
}
(function evrSetup2() {
  new MutationObserver(function () { if (!S.cvr && !$('k8').firstChild) { evrStopAll(); clear($('evrSimCv')); $('evrSimCv').appendChild(el('p', 'note', 'Jalankan cross-validation di atas dulu.')); } }).observe($('k8'), { childList: true });
})();

(function evrSetup() {
  // Bila hasil evaluasi lama dihapus (data/tahap sebelumnya diubah), kartu tambahan ikut dikosongkan.
  new MutationObserver(function () { if (!S.ev && !$('k5').firstChild) evrClearAll(); }).observe($('k5'), { childList: true });
  $('rPerm').addEventListener('click', evrRunPerm); $('repCopy').addEventListener('click', evrCopyRep); $('repSave').addEventListener('click', evrSaveRep);
  var lb = $('evrLearn');
  function mark(li) { lb.querySelectorAll('td.hl').forEach(function (td) { td.classList.remove('hl'); }); lb.querySelectorAll('li.on').forEach(function (x) { x.classList.remove('on'); }); if (!li) return; li.classList.add('on'); li.getAttribute('data-hl').split(' ').forEach(function (rc) { var td = lb.querySelector('td[data-rc="' + rc + '"]'); if (td) td.classList.add('hl'); }); }
  lb.addEventListener('mouseover', function (e) { var li = e.target.closest('li[data-hl]'); if (li) mark(li); });
  lb.addEventListener('mouseleave', function () { mark(null); });
  lb.addEventListener('click', function (e) { mark(e.target.closest('li[data-hl]')); });
  document.querySelectorAll('#sec8 .evr-learn, #sec5 .evr-learn').forEach(function (c) { var h = c.querySelector('h3'), b = el('button', 'evr-tog', 'Sembunyikan'); b.type = 'button'; b.addEventListener('click', function () { var cl = c.classList.toggle('closed'); b.textContent = cl ? 'Tampilkan' : 'Sembunyikan'; }); h.appendChild(b); });
  var GLOS = [['fold', 'Satu bagian dari data saat cross-validation. Bergiliran, satu fold menjadi data uji dan sisanya data latih.'], ['epoch', 'Potongan sinyal pendek di sekitar satu trial. Satu epoch = satu contoh data untuk model.'], ['data leakage', 'Kebocoran data: informasi dari data uji ikut dipakai saat melatih, sehingga akurasi terlihat lebih tinggi dari kenyataan.'], ['CSP', 'Common Spatial Pattern: mencari kombinasi kanal yang membuat varians sinyal sangat berbeda antara kelas kiri dan kanan.'], ['LDA', 'Linear Discriminant Analysis: classifier yang menarik satu garis atau bidang pemisah antara dua kelas.'], ['matriks konfusi', 'Tabel 2×2 yang membandingkan kelas sebenarnya dengan tebakan model; diagonalnya adalah tebakan benar.'], ['tebakan acak', 'Dengan 2 kelas seimbang, menebak asal sudah benar sekitar 50%.'], ['Stratified', 'Pembagian yang menjaga proporsi kiri dan kanan tetap seimbang di setiap fold.']];
  function glossify(root) {
    var used = {}, w = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, null), nodes = [], nd;
    while ((nd = w.nextNode())) { if (nd.parentNode.closest('.evr-term,button,h3')) continue; nodes.push(nd); }
    nodes.forEach(function (t) { GLOS.forEach(function (g) { if (used[g[0]] || !t.parentNode) return; var m = new RegExp('(^|[^\\w-])(' + g[0] + ')(?![\\w-])', 'i').exec(t.nodeValue); if (!m) return; var at = m.index + m[1].length, af = t.splitText(at), rest = af.splitText(m[2].length), sp = el('span', 'evr-term', af.nodeValue); sp.setAttribute('data-tip', g[1]); sp.tabIndex = 0; af.parentNode.replaceChild(sp, af); used[g[0]] = 1; t = rest; }); });
  }
  ['#sec8 > .why', '#sec5 > .why', '#sec8 .evr-learn ul'].forEach(function (q) { var x = document.querySelector(q); if (x) glossify(x); });
  window.__evalRev = { runPerm: evrRunPerm, report: function () { return evrRepText; }, ev: function () { return S.ev; } };
})();

/* ===================== SIMULASI INTERAKTIF SEMUA TAHAP =====================
   Tiap tahap punya kartu "Simulasi" yang terisi otomatis dari data pasien yang sedang dimuat
   begitu tahapnya selesai. Simulasi hanya membaca hasil tahap; perhitungan pipeline tidak diubah. */
function smFrame(stage, say, calc) {
  clear(stage); var s = el('div', 'evr-say'); s.innerHTML = say; stage.appendChild(s);
  var g = el('div', 'evr-sim'), L = el('div'), R = el('div'); g.appendChild(L); g.appendChild(R); stage.appendChild(g);
  if (calc) { var c = el('div', 'evr-calc'); c.innerHTML = calc; R.appendChild(c); }
  return { L: L, R: R };
}
function smTable(host, head, rows, hl) {
  var t = el('table', 'evr-tb'), h = el('tr'); head.forEach(function (x) { h.appendChild(el('th', '', x)); }); t.appendChild(h);
  rows.forEach(function (r, i) { var tr = el('tr'); if (hl && hl(i, r)) tr.className = 'uji'; r.forEach(function (x) { tr.appendChild(el('td', '', String(x))); }); t.appendChild(tr); });
  var wr = el('div', 'tbwrap'); wr.appendChild(t); host.appendChild(wr); return t;
}
function smLine(host, series, o) {
  o = o || {}; var W = o.w || 520, H = o.h || 190, svg = evrSvg(W, H); host.appendChild(svg);
  var L = 50, R = 10, T = 12, B = 30, iw = W - L - R, ih = H - T - B, n = series[0].y.length, dt = o.dt || 1, xa = o.x0 || 0, xb = xa + (n - 1) * dt;
  var lo = Infinity, hi = -Infinity, i, k;
  if (o.yr) { lo = o.yr[0]; hi = o.yr[1]; } else { series.forEach(function (s) { for (var j = 0; j < s.y.length; j++) { var v = s.y[j]; if (v < lo) lo = v; if (v > hi) hi = v; } }); var pd = (hi - lo) * .08 || 1; lo -= pd; hi += pd; }
  function X(v) { return L + (v - xa) / ((xb - xa) || 1) * iw; } function Y(v) { return T + (1 - (v - lo) / ((hi - lo) || 1)) * ih; }
  (o.shade || []).forEach(function (s) { sv('rect', { x: X(Math.max(s.a, xa)), y: T, width: Math.max(0, X(Math.min(s.b, xb)) - X(Math.max(s.a, xa))), height: ih, fill: s.c, opacity: s.o || .15 }, null, svg); });
  sv('rect', { x: L, y: T, width: iw, height: ih, class: 'fr' }, null, svg);
  for (k = 0; k <= 4; k++) { var xv = xa + (xb - xa) * k / 4; sv('text', { x: X(xv), y: T + ih + 14, 'text-anchor': 'middle' }, fmt(xv, Math.abs(xb - xa) < 10 ? 1 : 0), svg); }
  [lo, (lo + hi) / 2, hi].forEach(function (v) { sv('text', { x: L - 6, y: Y(v) + 4, 'text-anchor': 'end' }, fmt(v, Math.abs(hi - lo) < 10 ? 1 : 0), svg); });
  if (lo < 0 && hi > 0) sv('line', { x1: L, x2: L + iw, y1: Y(0), y2: Y(0), class: 'gr' }, null, svg);
  if (o.xl) sv('text', { x: L + iw / 2, y: H - 2, 'text-anchor': 'middle' }, o.xl, svg);
  series.forEach(function (s) {
    var d = '', m = s.y.length, per = Math.max(1, m / iw);
    for (var p = 0; p * per < m; p++) { var a = Math.floor(p * per), b = Math.min(m, Math.floor((p + 1) * per)); if (b <= a) b = a + 1; var mn = Infinity, mx = -Infinity; for (i = a; i < b; i++) { if (s.y[i] < mn) mn = s.y[i]; if (s.y[i] > mx) mx = s.y[i]; } var xx = X(xa + a * dt).toFixed(1); d += (p ? 'L' : 'M') + xx + ' ' + Y(mn).toFixed(1) + (mx !== mn ? 'L' + xx + ' ' + Y(mx).toFixed(1) : ''); }
    sv('path', { d: d, fill: 'none', stroke: s.c || 'var(--ink2)', 'stroke-width': s.w || 1.3, opacity: s.o || 1 }, null, svg);
  });
  (o.vl || []).forEach(function (v) { sv('line', { x1: X(v.x), x2: X(v.x), y1: T, y2: T + ih, stroke: v.c || 'var(--ink)', 'stroke-width': 1.6, 'stroke-dasharray': v.dash || '' }, null, svg); if (v.t) sv('text', { x: X(v.x) + 4, y: T + 12, class: 'b' }, v.t, svg); });
  if (o.hl) o.hl.forEach(function (h) { sv('line', { x1: L, x2: L + iw, y1: Y(h.y), y2: Y(h.y), stroke: h.c || 'var(--erd)', 'stroke-dasharray': '5 4', 'stroke-width': 1.4 }, null, svg); if (h.t) sv('text', { x: L + iw - 4, y: Y(h.y) - 4, 'text-anchor': 'end' }, h.t, svg); });
  return { svg: svg, X: X, Y: Y };
}
function smBars(host, labels, vals, o) {
  o = o || {}; var W = o.w || 520, H = o.h || 180, svg = evrSvg(W, H); host.appendChild(svg);
  var L = 50, R = 10, T = 14, B = 30, iw = W - L - R, ih = H - T - B, mx = o.max || Math.max.apply(null, vals.concat([1e-9])), bw = iw / vals.length;
  sv('rect', { x: L, y: T, width: iw, height: ih, class: 'fr' }, null, svg);
  vals.forEach(function (v, i) { var h = Math.max(0, Math.min(1, v / mx)) * ih, c = o.col ? o.col(i) : 'var(--accent)'; sv('rect', { x: L + i * bw + bw * .15, y: T + ih - h, width: bw * .7, height: h, fill: c, rx: 2 }, null, svg); if (vals.length <= 24 || i % Math.ceil(vals.length / 12) === 0) sv('text', { x: L + i * bw + bw / 2, y: T + ih + 14, 'text-anchor': 'middle' }, labels[i], svg); if (o.val && vals.length <= 12) sv('text', { x: L + i * bw + bw / 2, y: T + ih - h - 4, 'text-anchor': 'middle', class: 'b' }, o.val(v, i), svg); });
  sv('text', { x: L - 6, y: T + 10, 'text-anchor': 'end' }, fmt(mx, mx < 10 ? 1 : 0), svg); sv('text', { x: L - 6, y: T + ih, 'text-anchor': 'end' }, '0', svg);
  if (o.xl) sv('text', { x: L + iw / 2, y: H - 2, 'text-anchor': 'middle' }, o.xl, svg);
  return svg;
}
function smAmp(x, f, fs) { var re = 0, im = 0, n = x.length; for (var i = 0; i < n; i++) { var a = 2 * Math.PI * f * i / fs; re += x[i] * Math.cos(a); im -= x[i] * Math.sin(a); } return 2 * Math.sqrt(re * re + im * im) / n; }
function smPick(sel, n, label, onch) { var w = el('div', 'evr-pl'), s = document.createElement('select'); for (var i = 0; i < n; i++) { var o = el('option', '', label(i)); o.value = i; s.appendChild(o); } w.appendChild(el('span', 'lab', sel)); w.appendChild(s); s.addEventListener('change', function () { onch(+s.value); }); return { box: w, sel: s }; }
function smCh(nm, fallback) { var u = S.names.map(function (s) { return s.toUpperCase(); }), k = u.indexOf(nm); return k >= 0 ? k : fallback; }

/* ---------- Tahap 1: dari file ke matriks sinyal dan label ---------- */
function smBuild0() {
  var host = $('sim0'), fs = S.fs, ks = ['C3', 'CZ', 'C4'].map(function (n) { return nameIdx(n); }).filter(function (k) { return k >= 0; });
  if (ks.length < 2) ks = [0, 1, 2].filter(function (k) { return k < S.inc.length; });
  var s0 = Math.min(Math.round(2 * fs), S.sig[S.inc[0]].x.length - 12), nsm = 10, ns = S.sig[S.inc[0]].x.length;
  var types = {}; S.types.forEach(function (t) { types[t] = (types[t] || 0) + 1; });
  var lines = EV.text ? EV.text.split(/\r?\n/).filter(function (l) { return l.trim().length; }) : null, rows = null, unit = 's';
  if (EV.text) { try { rows = C.parseEvents(EV.text, { code: +$('pCode').value, numMap: $('pMap').value }); var mxT = Math.max.apply(null, rows.map(function (r) { return r.t; })); unit = $('pUnit').value === 'auto' ? (mxT > S.dur * 1.5 ? 'ms' : 's') : $('pUnit').value; } catch (e) { rows = null; } }
  var FR = 6;
  evrPlayer(host, FR, function (k, stage) {
    var f;
    if (k === 0) {
      f = smFrame(stage, '<b>File EEG adalah tabel angka.</b> Setiap baris adalah satu kanal (elektroda di kepala), setiap kolom adalah satu titik waktu. Angkanya tegangan listrik otak dalam mikrovolt (µV).', 'Di bawah ini potongan nyata dari file <b>' + S.srcName + '</b>: ' + ks.length + ' kanal × ' + nsm + ' sampel, mulai detik ke-' + fmt(s0 / fs, 1) + '. Seluruh file berisi ' + S.inc.length + ' kanal EEG × ' + ns.toLocaleString('id-ID') + ' sampel.');
      var head = ['Kanal'].concat(Array.apply(null, Array(nsm)).map(function (_, j) { return 't=' + Math.round((s0 + j) / fs * 1000) + ' ms'; }));
      smTable(f.L, head, ks.map(function (kk) { var x = S.sig[S.inc[kk]].x; return [S.sig[S.inc[kk]].name].concat(Array.apply(null, Array(nsm)).map(function (_, j) { return fmt(x[s0 + j], 1); })); }));
      smLine(f.R, ks.map(function (kk, q) { var x = S.sig[S.inc[kk]].x.subarray(s0, s0 + Math.round(fs)); var m = 0; for (var j = 0; j < x.length; j++) m += x[j]; m /= x.length; return { y: Array.from(x, function (v) { return v - m + (ks.length - 1 - q) * 60; }), c: ['var(--accent)', 'var(--ink2)', 'var(--good)'][q % 3] }; }), { x0: s0 / fs, dt: 1 / fs, xl: 'waktu (detik), 1 detik pertama potongan ini; kanal ditumpuk', h: 200 });
    } else if (k === 1) {
      f = smFrame(stage, '<b>Sampling rate</b> = berapa kali alat mengukur per detik. Dari sini kita tahu jarak antarsampel dan durasi rekaman.', 'Sampling rate f<sub>s</sub> = <b>' + fmt(fs, 0) + ' Hz</b> → satu sampel tiap 1000 / ' + fmt(fs, 0) + ' = <b>' + fmt(1000 / fs, 1) + ' ms</b><br>Jumlah sampel per kanal N = ' + ns.toLocaleString('id-ID') + '<br>Durasi = N / f<sub>s</sub> = ' + ns.toLocaleString('id-ID') + ' / ' + fmt(fs, 0) + ' = <b>' + fmt(ns / fs, 1) + ' detik</b><br>Sinyal hanya bisa menyimpan frekuensi sampai f<sub>s</sub>/2 = ' + fmt(fs / 2, 0) + ' Hz (batas Nyquist), jadi pita 8–30 Hz aman.');
      smBars(f.L, ['f_s', 'Nyquist', 'beta atas', 'mu atas'], [fs, fs / 2, 30, 12], { val: function (v) { return fmt(v, 0) + ' Hz'; }, col: function (i) { return i < 2 ? 'var(--ink3)' : 'var(--accent)'; } });
    } else if (k === 2) {
      f = smFrame(stage, '<b>Memilah jenis kanal.</b> Tidak semua kanal berisi EEG. Aturannya: nama berawalan EOG/HEO/VEO = gerakan mata; nama kosong atau trigger/status = penanda; simpangan baku hampir 0 = kanal datar (biasanya referensi). Hanya kanal EEG yang dipakai.', 'Hasil di file ini: EEG ' + (types.eeg || 0) + ', EOG ' + (types.eog || 0) + ', pemicu ' + (types.trigger || 0) + ', datar ' + (types.flat || 0) + '.');
      smTable(f.L, ['Kanal', 'Jenis', 'Alasan'], S.sig.map(function (s, i) { var t = S.types[i]; return [s.name || '(tanpa nama)', t === 'eeg' ? 'EEG' : (t === 'eog' ? 'EOG' : (t === 'trigger' ? 'pemicu' : 'datar')), t === 'eeg' ? 'dipakai' : (t === 'eog' ? 'nama EOG/HEO/VEO' : (t === 'trigger' ? 'nama kosong/trigger' : 'SD ≈ 0'))]; }).filter(function (r, i) { return S.types[i] !== 'eeg' || i < 4; }), function (i, r) { return r[1] !== 'EEG'; });
      f.L.appendChild(el('p', 'note', 'Ditampilkan 4 kanal EEG pertama dan semua kanal non-EEG.'));
    } else if (k === 3) {
      if (!lines) { f = smFrame(stage, '<b>File penanda (events).</b> File ini belum diunggah, jadi label diambil dari sumber lain (kanal pemicu atau pola tetap) di tahap Epoching.', ''); return; }
      var hd = lines[0].split(/\t|;|,/), body = lines.slice(1, 8).map(function (l) { return l.split(/\t|;|,/); }), iV = hd.map(function (h) { return h.trim().toLowerCase(); }).indexOf('value');
      f = smFrame(stage, '<b>File penanda (events)</b> memberi tahu kapan setiap trial terjadi dan kelasnya. Baris yang dipakai adalah baris awal imajinasi (kolom value = ' + $('pCode').value + '), sedangkan kelasnya dibaca dari trial_type (1 = kiri, 2 = kanan).' + (rows && rows.bidsStyle ? ' File ini berformat BIDS (satu baris per trial), jadi semua barisnya dipakai.' : ''), 'Total baris di file: ' + (lines.length - 1) + '. Baris yang dipakai: ' + (rows ? rows.length : 0) + ' trial.');
      smTable(f.L, hd, body, function (i, r) { return rows && rows.bidsStyle ? true : (iV >= 0 && Number(r[iV]) === +$('pCode').value); });
      f.L.appendChild(el('p', 'note', 'Baris berlatar biru = baris awal imajinasi yang dipakai. 7 baris pertama.'));
    } else if (k === 4) {
      if (!rows || !rows.length) { f = smFrame(stage, '<b>Mengubah waktu menjadi nomor sampel.</b> Belum ada file penanda.', ''); return; }
      f = smFrame(stage, '<b>Mengubah waktu onset menjadi nomor sampel.</b> Sinyal disimpan per sampel, jadi waktu dalam ' + (unit === 'ms' ? 'milidetik' : 'detik') + ' harus diubah ke nomor kolom tabel.', rows.slice(0, 4).map(function (r, i) { var sec = unit === 'ms' ? r.t / 1000 : r.t, s = Math.round(sec * fs); return 'Trial ' + (i + 1) + ': onset ' + fmt(r.t, unit === 'ms' ? 0 : 3) + (unit === 'ms' ? ' ms = ' + fmt(sec, 3) + ' s' : ' s') + ' × ' + fmt(fs, 0) + ' Hz = ' + fmt(sec * fs, 1) + ' → sampel ke-<b>' + s + '</b>, label ' + (r.label ? 'kanan' : 'kiri'); }).join('<br>'));
      smTable(f.L, ['Trial', 'Onset', 'Sampel', 'Kelas'], rows.slice(0, 8).map(function (r, i) { var sec = unit === 'ms' ? r.t / 1000 : r.t; return [i + 1, fmt(sec, 3) + ' s', Math.round(sec * fs), r.label ? 'kanan' : 'kiri']; }));
    } else {
      var rr = rows || [], nl = rr.filter(function (r) { return r.label === 0; }).length;
      f = smFrame(stage, '<b>Hasil tahap 1:</b> matriks sinyal ' + S.inc.length + ' kanal × ' + ns.toLocaleString('id-ID') + ' sampel, ditambah ' + rr.length + ' penanda trial (' + nl + ' kiri, ' + (rr.length - nl) + ' kanan). Keduanya dibawa ke tahap Filter dan Epoching.', 'Garis di bawah adalah posisi setiap trial di sepanjang rekaman. Warna = kelas.');
      var svg = evrSvg(520, 90); f.L.appendChild(svg); var Lx = 20, W = 480; sv('line', { x1: Lx, x2: Lx + W, y1: 50, y2: 50, class: 'ax' }, null, svg);
      rr.forEach(function (r) { var sec = unit === 'ms' ? r.t / 1000 : r.t, x = Lx + sec / S.dur * W; sv('line', { x1: x, x2: x, y1: 26, y2: 50, stroke: r.label ? 'var(--kanan)' : 'var(--kiri)', 'stroke-width': 2 }, null, svg); });
      sv('text', { x: Lx, y: 74 }, '0 s', svg); sv('text', { x: Lx + W, y: 74, 'text-anchor': 'end' }, fmt(S.dur, 0) + ' s', svg);
    }
  });
}

/* ---------- Tahap 2: filter ---------- */
function smBuild1() {
  var host = $('sim1'), fs = S.fs, o = S.fo, N = Math.round(2 * fs), thr = +$('pBad').value;
  var comps = [{ f: 1, a: 20, nm: 'drift lambat (gerak, keringat)' }, { f: 10, a: 10, nm: 'ritme mu' }, { f: 20, a: 6, nm: 'ritme beta' }, { f: 40, a: 6, nm: 'otot (EMG)' }, { f: o.notch || 50, a: 8, nm: 'listrik PLN' }].filter(function (c) { return c.f < fs / 2; });
  function mk(list) { var x = new Float64Array(N); list.forEach(function (c) { for (var i = 0; i < N; i++) x[i] += c.a * Math.sin(2 * Math.PI * c.f * i / fs); }); return x; }
  var raw = mk(comps), st = [raw, C.preprocess(raw, fs, { notch: o.notch, lo: 0, hi: 0 }), C.preprocess(raw, fs, { notch: o.notch, lo: o.lo, hi: 0 }), C.preprocess(raw, fs, o)];
  var mid = function (x) { return x.subarray(Math.round(.25 * N), Math.round(.75 * N)); }, amps = st.map(function (x) { return comps.map(function (c) { return smAmp(mid(x), c.f, fs); }); });
  var fr = [], gain = []; for (var f = 1; f <= Math.min(60, fs / 2 - 1); f++) { var s1 = mk([{ f: f, a: 1 }]), y1 = C.preprocess(s1, fs, o); fr.push(f); gain.push(smAmp(mid(y1), f, fs) / smAmp(mid(s1), f, fs) * 100); }
  var STEP = [['Sinyal mentah', 'Sinyal EEG mentah adalah campuran banyak gelombang. Di simulasi ini dibuat 5 gelombang buatan supaya efek setiap filter terlihat jelas.'], ['Filter notch ' + (o.notch ? o.notch + ' Hz' : '(mati)'), o.notch ? 'Filter notch membuang satu frekuensi sempit, yaitu gangguan listrik ' + o.notch + ' Hz (dan kelipatannya). Gelombang lain hampir tidak tersentuh.' : 'Filter notch dimatikan di pengaturan, jadi gangguan listrik tidak dibuang di langkah ini.'], ['High-pass ' + o.lo + ' Hz', 'High-pass meloloskan frekuensi di atas ' + o.lo + ' Hz. Drift lambat 1 Hz hilang, sehingga sinyal tidak lagi naik-turun pelan.'], ['Low-pass ' + o.hi + ' Hz', 'Low-pass meloloskan frekuensi di bawah ' + o.hi + ' Hz. Gangguan otot 40 Hz hilang. Yang tersisa hanya ritme mu dan beta, tempat informasi motor imagery.']];
  var bad = S.std.map(function (v, k) { return [S.sig[S.inc[k]].name, v]; }).sort(function (a, b) { return b[1] - a[1]; });
  var FR = 7;
  evrPlayer(host, FR, function (k, stage) {
    var f;
    if (k === 0) {
      f = smFrame(stage, '<b>Komponen sinyal.</b> ' + STEP[0][1], comps.map(function (c) { return c.nm + ': ' + c.f + ' Hz, amplitudo ' + c.a + ' µV'; }).join('<br>'));
      comps.forEach(function (c) { smLine(f.L, [{ y: mk([c]).subarray(0, Math.round(fs / 2)), c: (c.f >= o.lo && c.f <= o.hi) ? 'var(--good)' : 'var(--erd)' }], { dt: 1 / fs, h: 70, w: 520, yr: [-22, 22] }); });
      f.L.appendChild(el('p', 'note', 'Hijau = di dalam pita ' + o.lo + '–' + o.hi + ' Hz (ingin dipertahankan), oranye = di luar pita (ingin dibuang). Masing-masing 0,5 detik.'));
    } else if (k <= 4) {
      var j = k - 1, x = st[j];
      f = smFrame(stage, '<b>' + STEP[j][0] + '.</b> ' + STEP[j][1], 'Amplitudo tiap komponen sesudah langkah ini (dihitung dengan transformasi Fourier pada frekuensi itu):');
      smLine(f.L, [{ y: x, c: 'var(--accent)' }], { dt: 1 / fs, xl: 'waktu (detik)', h: 180 });
      smTable(f.R, ['Komponen', 'f (Hz)', 'Awal (µV)', 'Sekarang (µV)', 'Tersisa'], comps.map(function (c, q) { return [c.nm, c.f, fmt(amps[0][q], 1), fmt(amps[j][q], 1), Math.round(amps[j][q] / amps[0][q] * 100) + '%']; }));
    } else if (k === 5) {
      f = smFrame(stage, '<b>Respons frekuensi filter.</b> Grafik ini menjawab "berapa persen gelombang frekuensi f yang lolos". Pita ' + o.lo + '–' + o.hi + ' Hz lolos hampir 100%, di luar itu ditekan.', 'Filter yang dipakai: Butterworth orde 2 (high-pass dan low-pass) plus notch, masing-masing dijalankan maju lalu mundur (filtfilt). Cara maju-mundur membuat <b>fase nol</b>: puncak gelombang tidak bergeser waktunya, sehingga waktu ERD tetap tepat.');
      var p = smLine(f.L, [{ y: gain, c: 'var(--accent)', w: 2 }], { x0: 1, dt: 1, yr: [0, 105], xl: 'frekuensi (Hz)', shade: [{ a: o.lo, b: o.hi, c: 'var(--good)', o: .12 }], h: 200 });
      [10, 20, 40, o.notch || 50].forEach(function (ff) { if (ff <= gain.length) sv('text', { x: p.X(ff), y: p.Y(gain[ff - 1]) - 6, 'text-anchor': 'middle', class: 'b' }, Math.round(gain[ff - 1]) + '%', p.svg); });
    } else {
      var c3 = S.inc.map(function (ix) { return S.sig[ix].name.toUpperCase(); }).indexOf('C3'), kk = c3 >= 0 ? c3 : 0, x3 = S.flt[kk], n = x3.length, m = 0, q; for (q = 0; q < n; q++) m += x3[q]; m /= n;
      f = smFrame(stage, '<b>Membuang kanal rusak.</b> Setelah difilter, simpangan baku (SD) setiap kanal dihitung. Kanal dengan SD di atas ambang ' + thr + ' µV dianggap rusak (elektroda lepas atau kontak buruk) dan tidak dipakai.', 'SD = √( Σ (x − x̄)² / N )<br>Contoh ' + S.sig[S.inc[kk]].name + ': N = ' + n.toLocaleString('id-ID') + ', x̄ = ' + fmt(m, 3) + ' µV, SD = <b>' + fmt(S.std[kk], 2) + ' µV</b> → ' + (S.std[kk] > thr ? 'di atas ambang, dibuang' : '≤ ' + thr + ', dipakai') + '<br>Hasil: ' + S.good.length + ' dari ' + S.inc.length + ' kanal dipakai.');
      smTable(f.L, ['Kanal', 'SD (µV)', 'Keputusan'], bad.slice(0, 8).map(function (r) { return [r[0], fmt(r[1], 2), r[1] > thr ? 'dibuang' : 'dipakai']; }), function (i, r) { return r[2] === 'dibuang'; });
      f.L.appendChild(el('p', 'note', '8 kanal dengan SD terbesar.'));
    }
  });
}

/* ---------- Tahap 3: epoching ---------- */
function smBuild2() {
  var host = $('sim2'); clear(host); var fs = S.fs, n = S.epochs.length, lim = +$('pP2P').value;
  var c3 = smCh('C3', 0), cz = smCh('CZ', Math.min(1, S.N - 1)), c4 = smCh('C4', Math.min(2, S.N - 1)), trio = [c3, cz, c4];
  var box = el('div'); var pk = smPick('Pilih trial:', n, function (i) { return 'Trial ' + (i + 1) + ' (' + (S.epochs[i].label ? 'kanan' : 'kiri') + (S.epochs[i].keep ? '' : ', dibuang') + ')'; }, function (v) { run(v); });
  host.appendChild(pk.box); host.appendChild(box);
  function run(ti) {
    var e = S.epochs[ti], a = Math.round(S.t0 * fs), T = Math.round((S.t1 - S.t0) * fs), s0 = e.s + a, x = S.flt[S.good[c3]];
    var w0 = Math.max(0, e.s - fs), w1 = Math.min(x.length, e.s + 5 * fs);
    var pp = S.good.map(function (g, q) { var y = S.flt[g], mn = Infinity, mx = -Infinity; for (var i = 0; i < T && s0 + i < y.length; i++) { var v = y[s0 + i]; if (v < mn) mn = v; if (v > mx) mx = v; } return [S.names[q], mx - mn]; }).sort(function (p, q) { return q[1] - p[1]; });
    var mu = trio.map(function (q) { var y = S.flt[S.good[q]], m = 0; for (var i = 0; i < T; i++) m += y[s0 + i]; return m / T; });
    function cov(p, q) { var y1 = S.flt[S.good[trio[p]]], y2 = S.flt[S.good[trio[q]]], s = 0; for (var i = 0; i < T; i++) s += (y1[s0 + i] - mu[p]) * (y2[s0 + i] - mu[q]); return s / (T - 1); }
    var nKeep = S.kept.length;
    evrPlayer(box, 5, function (k, stage) {
      var f;
      if (k === 0) {
        f = smFrame(stage, '<b>Di mana trial berada?</b> Setiap garis adalah awal imajinasi satu trial. Rekaman panjang ini akan dipotong menjadi ' + n + ' potongan pendek (epoch), satu per trial.', 'Trial ' + (ti + 1) + ' dimulai di sampel ' + e.s.toLocaleString('id-ID') + ' = detik ' + fmt(e.s / fs, 2) + '.');
        var svg = evrSvg(520, 90); f.L.appendChild(svg); var Lx = 20, W = 480; sv('line', { x1: Lx, x2: Lx + W, y1: 50, y2: 50, class: 'ax' }, null, svg);
        S.epochs.forEach(function (ep, q) { var xx = Lx + ep.s / fs / S.dur * W; sv('line', { x1: xx, x2: xx, y1: q === ti ? 14 : 28, y2: 50, stroke: ep.label ? 'var(--kanan)' : 'var(--kiri)', 'stroke-width': q === ti ? 3.5 : 1.6 }, null, svg); });
        sv('text', { x: Lx, y: 74 }, '0 s', svg); sv('text', { x: Lx + W, y: 74, 'text-anchor': 'end' }, fmt(S.dur, 0) + ' s', svg);
      } else if (k === 1) {
        f = smFrame(stage, '<b>Potong jendela epoch.</b> Dari setiap awal imajinasi diambil jendela ' + fmt(S.t0, 2) + ' sampai ' + fmt(S.t1, 2) + ' detik (area berwarna). Bagian awal sengaja dilewati karena pasien butuh waktu untuk mulai membayangkan.', 'a = round(' + fmt(S.t0, 2) + ' × ' + fmt(fs, 0) + ') = ' + a + ' sampel<br>T = round((' + fmt(S.t1, 2) + ' − ' + fmt(S.t0, 2) + ') × ' + fmt(fs, 0) + ') = <b>' + T + ' sampel</b><br>Mulai = ' + e.s.toLocaleString('id-ID') + ' + ' + a + ' = ' + s0.toLocaleString('id-ID') + ', akhir = ' + (s0 + T - 1).toLocaleString('id-ID') + '<br>Setiap epoch berukuran ' + S.N + ' kanal × ' + T + ' sampel.');
        smLine(f.L, [{ y: x.subarray(w0, w1), c: 'var(--ink2)' }], { x0: (w0 - e.s) / fs, dt: 1 / fs, xl: 'detik relatif terhadap awal imajinasi (' + S.names[c3] + ', sudah difilter)', vl: [{ x: 0, t: 'mulai imajinasi' }], shade: [{ a: S.t0, b: S.t1, c: e.label ? 'var(--kanan)' : 'var(--kiri)', o: .18 }], h: 200 });
      } else if (k === 2) {
        f = smFrame(stage, '<b>Cek artefak.</b> Untuk setiap kanal dihitung puncak-ke-puncak = nilai tertinggi − nilai terendah di dalam jendela. Kalau ada kanal yang melebihi ' + lim + ' µV (kedip, gerakan), seluruh epoch dibuang.', 'Puncak-ke-puncak terbesar di trial ini: ' + pp[0][0] + ' = <b>' + fmt(pp[0][1], 1) + ' µV</b> ' + (pp[0][1] > lim ? '&gt; ' + lim + ' → <b>epoch dibuang</b>' : '≤ ' + lim + ' → <b>epoch dipakai</b>') + (e.reason === 'di luar rekaman' ? '<br>(Trial ini terpotong di ujung rekaman, jadi dibuang.)' : ''));
        smTable(f.L, ['Kanal', 'Puncak-ke-puncak (µV)', 'Status'], pp.slice(0, 8).map(function (r) { return [r[0], fmt(r[1], 1), r[1] > lim ? 'melebihi' : 'aman']; }), function (i, r) { return r[2] === 'melebihi'; });
      } else if (k === 3) {
        var C33 = trio.map(function (p, i) { return trio.map(function (q, j) { return cov(i, j); }); });
        f = smFrame(stage, '<b>Meringkas epoch menjadi matriks kovarians.</b> CSP nanti tidak memakai sinyal mentahnya, melainkan matriks kovarians: seberapa besar daya tiap kanal (diagonal) dan seberapa mirip naik-turunnya dua kanal (luar diagonal).', 'var(' + S.names[c3] + ') = Σ (x − x̄)² / (T − 1) = <b>' + fmt(C33[0][0], 2) + '</b> µV²<br>cov(' + S.names[c3] + ', ' + S.names[c4] + ') = Σ (x − x̄)(y − ȳ) / (T − 1) = <b>' + fmt(C33[0][2], 2) + '</b><br>Rata-rata: x̄ = ' + mu.map(function (v) { return fmt(v, 3); }).join(', ') + ' µV. Matriks lengkapnya ' + S.N + ' × ' + S.N + '; di sini ditampilkan 3 × 3.');
        smTable(f.L, [''].concat(trio.map(function (q) { return S.names[q]; })), C33.map(function (r, i) { return [S.names[trio[i]]].concat(r.map(function (v) { return fmt(v, 2); })); }));
        if (e.cov) f.L.appendChild(el('p', 'note', 'Cek: nilai di matriks aplikasi untuk ' + S.names[c3] + ' = ' + fmt(e.cov[c3 * S.N + c3], 2) + ' (sama).'));
      } else {
        f = smFrame(stage, '<b>Hasil tahap 3.</b> Dari ' + n + ' trial, ' + nKeep + ' epoch dipakai dan ' + (n - nKeep) + ' dibuang. Setiap epoch membawa label kelas dan matriks kovarians ' + S.N + ' × ' + S.N + '.', 'Kiri dipakai: ' + S.kept.filter(function (i) { return S.y[i] === 0; }).length + ', kanan dipakai: ' + S.kept.filter(function (i) { return S.y[i] === 1; }).length + '.');
        smBars(f.L, ['dipakai kiri', 'dipakai kanan', 'dibuang'], [S.kept.filter(function (i) { return S.y[i] === 0; }).length, S.kept.filter(function (i) { return S.y[i] === 1; }).length, n - nKeep], { val: function (v) { return String(v); }, col: function (i) { return ['var(--kiri)', 'var(--kanan)', 'var(--ink3)'][i]; } });
      }
    });
  }
  var first = S.kept.length ? S.kept[0] : 0; pk.sel.value = first; run(first);
}

/* ---------- Tahap 4: kontrol kualitas ---------- */
function smBuild9() {
  var host = $('sim9'), Q = S.qc; if (!Q) return; var ch = Q.checks, n = ch.length;
  evrPlayer(host, n + 1, function (k, stage) {
    var f;
    if (k < n) {
      var c = ch[k], nm = { ok: 'Lolos', warn: 'Perhatian', fail: 'Gagal' }[c.lv];
      f = smFrame(stage, '<b>Pemeriksaan ' + (k + 1) + ' dari ' + n + ': ' + c.name + '.</b> Nilai file ini dibandingkan dengan syaratnya.', 'Nilai: <b>' + c.val + '</b><br>Syarat: ' + c.need + '<br>Hasil: <b>' + nm + '</b>');
    } else {
      f = smFrame(stage, '<b>Keputusan akhir.</b> Aturannya: ada satu saja yang <b>Gagal</b> → tidak layak; tidak ada yang gagal tetapi ada <b>Perhatian</b> → layak dengan catatan; semua <b>Lolos</b> → layak.', 'Keputusan file ini: <b>' + QCNAME[Q.verdict] + '</b>' + (Q.reasons.length ? '<br>Alasan: ' + Q.reasons.join('; ') : ''));
    }
    smTable(f.L, ['No', 'Pemeriksaan', 'Nilai', 'Status'], ch.map(function (c, i) { return [i + 1, c.name, c.val, i <= k ? { ok: 'Lolos', warn: 'Perhatian', fail: 'Gagal' }[c.lv] : '…']; }), function (i) { return i === k; });
  });
}

/* ---------- Tahap 5: analisis C3/C4 ---------- */
function smBuild6() {
  var host = $('sim6'), A = S.c34; if (!A) return; clear(host); var fs = S.fs;
  var iL = +$('aL').value, iR = +$('aR').value, band = A.psd.bands[0], T = Math.round((S.t1 - S.t0) * fs), off = Math.round(S.t0 * fs);
  var nper = 1; while (nper * 2 <= 2 * fs) nper *= 2; nper = Math.min(nper, Math.pow(2, Math.floor(Math.log2(T)))); var hop = nper / 2, nseg = Math.floor((T - nper) / hop) + 1, df = fs / nper;
  function seg(i, ch) { var e = S.epochs[i]; return S.flt[S.good[ch]].subarray(e.s + off, e.s + off + T); }
  function bp(p, f, b) { var s = 0; for (var q = 0; q < f.length; q++) if (f[q] >= b[1] && f[q] <= b[2]) s += p[q] * df; return s; }
  var bpAll = [iL, iR].map(function (ch) { return { L: [], R: [] }; });
  S.kept.forEach(function (i) { [iL, iR].forEach(function (ch, c) { var w = C.welch(seg(i, ch), fs); bpAll[c][S.y[i] ? 'R' : 'L'].push(bp(w.p, w.f, band)); }); });
  var box = el('div'), pk = smPick('Contoh epoch:', S.kept.length, function (q) { var i = S.kept[q]; return 'Trial ' + (i + 1) + ' (' + (S.y[i] ? 'kanan' : 'kiri') + ')'; }, function (v) { run(S.kept[v]); });
  host.appendChild(pk.box); host.appendChild(box);
  function run(ti) {
    var x = seg(ti, iL), w1 = C.welch(x.subarray(0, nper), fs), wa = C.welch(x, fs), win = [];
    for (var q = 0; q < nper; q++) win.push(0.5 - 0.5 * Math.cos(2 * Math.PI * q / nper));
    var fmax = Math.min(40, fs / 2), kmax = Math.floor(fmax / df), inB = []; for (q = 0; q <= kmax; q++) if (wa.f[q] >= band[1] && wa.f[q] <= band[2]) inB.push(q);
    var B = bpAll[0], mL = mean(B.L), mR = mean(B.R), chg = (mR - mL) / mL * 100, lg = function (a) { return a.map(function (v) { return Math.log(Math.max(v, 1e-12)); }); }, tt = welchT(lg(B.R), lg(B.L));
    evrPlayer(box, 7, function (k, stage) {
      var f;
      if (k === 0) {
        f = smFrame(stage, '<b>Mulai dari satu epoch.</b> Kita ingin tahu seberapa besar daya ritme ' + band[0] + ' (' + band[1] + '–' + band[2] + ' Hz) di ' + A.names[0] + '. Caranya dengan metode Welch: epoch dipotong menjadi beberapa segmen yang saling tumpang-tindih 50%.', 'Panjang epoch T = ' + T + ' sampel, panjang segmen = ' + nper + ' sampel (' + fmt(nper / fs, 2) + ' detik), geser ' + hop + ' sampel → <b>' + nseg + ' segmen</b>.');
        var p = smLine(f.L, [{ y: x, c: 'var(--ink2)' }], { dt: 1 / fs, x0: S.t0, xl: 'detik setelah mulai imajinasi (' + A.names[0] + ')', h: 190 });
        for (var s = 0; s < nseg; s++) { var a = S.t0 + s * hop / fs, b = a + nper / fs; sv('rect', { x: p.X(a), y: 14 + (s % 2) * 6, width: p.X(b) - p.X(a), height: 5, fill: s % 2 ? 'var(--accent)' : 'var(--good)', opacity: .8 }, null, p.svg); }
      } else if (k === 1) {
        f = smFrame(stage, '<b>Jendela Hann.</b> Setiap segmen dikalikan dengan jendela berbentuk lonceng supaya kedua ujungnya halus menuju nol. Tanpa ini, potongan yang tiba-tiba membuat frekuensi palsu muncul di spektrum.', 'w[i] = 0,5 − 0,5 · cos(2π · i / ' + nper + ')<br>Segmen 1 × jendela = segmen yang sudah dihaluskan (garis biru).');
        smLine(f.L, [{ y: Array.from(x.subarray(0, nper)), c: 'var(--ink3)' }, { y: Array.from(x.subarray(0, nper), function (v, i) { return v * win[i]; }), c: 'var(--accent)', w: 1.8 }], { dt: 1 / fs, x0: S.t0, xl: 'detik (segmen 1)', h: 170 });
        smLine(f.R, [{ y: win, c: 'var(--good)', w: 2 }], { dt: 1 / fs, yr: [0, 1.05], xl: 'bentuk jendela Hann', h: 130 });
      } else if (k === 2) {
        f = smFrame(stage, '<b>FFT segmen 1.</b> Transformasi Fourier mengubah segmen dari "nilai per waktu" menjadi "daya per frekuensi". Setiap batang = daya di satu frekuensi, dengan jarak antar-frekuensi Δf = f<sub>s</sub> / ' + nper + ' = ' + fmt(df, 2) + ' Hz.', 'Batang berwarna = di dalam pita ' + band[0] + '.');
        smBars(f.L, wa.f.slice(0, kmax + 1).map(function (v) { return fmt(v, 0); }), Array.from(w1.p.slice(0, kmax + 1)), { col: function (i) { return wa.f[i] >= band[1] && wa.f[i] <= band[2] ? 'var(--accent)' : 'var(--ink3)'; }, xl: 'frekuensi (Hz), satuan µV²/Hz' });
      } else if (k === 3) {
        f = smFrame(stage, '<b>Rata-rata semua segmen = PSD.</b> Spektrum ' + nseg + ' segmen dirata-rata, sehingga hasilnya lebih stabil daripada satu segmen saja.', 'PSD(f) = rata-rata dari ' + nseg + ' spektrum segmen');
        smBars(f.L, wa.f.slice(0, kmax + 1).map(function (v) { return fmt(v, 0); }), Array.from(wa.p.slice(0, kmax + 1)), { col: function (i) { return wa.f[i] >= band[1] && wa.f[i] <= band[2] ? 'var(--accent)' : 'var(--ink3)'; }, xl: 'frekuensi (Hz), satuan µV²/Hz' });
      } else if (k === 4) {
        var bpx = bp(wa.p, wa.f, band);
        f = smFrame(stage, '<b>Daya pita ' + band[0] + '.</b> Daya pita = jumlah PSD di semua frekuensi dalam pita, dikali lebar tiap batang Δf.', 'Daya ' + band[0] + ' = Σ PSD(f) × Δf<br>= (' + inB.map(function (q) { return fmt(wa.p[q], 2); }).join(' + ') + ') × ' + fmt(df, 2) + '<br>= <b>' + fmt(bpx, 2) + ' µV²</b> untuk trial ' + (ti + 1) + '.');
        smBars(f.L, inB.map(function (q) { return fmt(wa.f[q], 1); }), inB.map(function (q) { return wa.p[q]; }), { val: function (v) { return fmt(v, 1); }, xl: 'frekuensi di dalam pita (Hz)' });
      } else if (k === 5) {
        f = smFrame(stage, '<b>Ulangi untuk semua epoch.</b> Setiap titik = daya ' + band[0] + ' di ' + A.names[0] + ' untuk satu epoch. Bila teori kontralateral berlaku, saat membayangkan tangan <b>kanan</b> daya di ' + A.names[0] + ' (belahan kiri) <b>turun</b>.', 'Rata-rata kiri = ' + fmt(mL, 2) + ' µV², rata-rata kanan = ' + fmt(mR, 2) + ' µV²<br>Perubahan = (kanan − kiri) / kiri = (' + fmt(mR, 2) + ' − ' + fmt(mL, 2) + ') / ' + fmt(mL, 2) + ' = <b>' + (chg >= 0 ? '+' : '−') + fmt(Math.abs(chg), 1) + '%</b> → ' + (chg < 0 ? 'turun, searah teori' : 'naik, berlawanan dengan teori'));
        var svg = evrSvg(520, 170); f.L.appendChild(svg); var all = B.L.concat(B.R), lo = Math.min.apply(null, all), hi = Math.max.apply(null, all), Lx = 90, W = 410; function X(v) { return Lx + (v - lo) / ((hi - lo) || 1) * W; }
        var jr = C.mulberry(4);
        [['kiri', B.L, 50, 'pl'], ['kanan', B.R, 115, 'pk']].forEach(function (g) { sv('text', { x: Lx - 10, y: g[2] + 4, 'text-anchor': 'end', class: 'b' }, g[0], svg); g[1].forEach(function (v) { var cy = g[2] + (jr() - .5) * 26; if (g[3] === 'pk') sv('circle', { cx: X(v), cy: cy, r: 5, class: 'pk' }, null, svg); else sv('rect', { x: X(v) - 4.5, y: cy - 4.5, width: 9, height: 9, class: 'pl' }, null, svg); }); var mm = mean(g[1]); sv('line', { x1: X(mm), x2: X(mm), y1: g[2] - 20, y2: g[2] + 20, stroke: 'var(--ink)', 'stroke-width': 2.5 }, null, svg); });
        sv('text', { x: Lx + W / 2, y: 160, 'text-anchor': 'middle' }, 'daya ' + band[0] + ' (µV²); garis hitam = rata-rata', svg);
      } else {
        var lL = lg(B.L), lR = lg(B.R);
        f = smFrame(stage, '<b>Apakah bedanya bermakna?</b> Uji t Welch membandingkan rata-rata log-daya kedua kelas, dengan memperhitungkan sebarannya. Log dipakai karena daya sangat menceng ke kanan.', 'x̄ kanan = ' + fmt(mean(lR), 3) + ', x̄ kiri = ' + fmt(mean(lL), 3) + '<br>SD kanan = ' + fmt(sd(lR), 3) + ' (n = ' + lR.length + '), SD kiri = ' + fmt(sd(lL), 3) + ' (n = ' + lL.length + ')<br>SE = √(SD²<sub>kanan</sub>/n + SD²<sub>kiri</sub>/n) = ' + fmt(Math.sqrt(sd(lR) * sd(lR) / lR.length + sd(lL) * sd(lL) / lL.length), 3) + '<br>t = (x̄<sub>kanan</sub> − x̄<sub>kiri</sub>) / SE = <b>' + fmt(tt.t, 2) + '</b>, df = ' + fmt(tt.df, 1) + ', <b>p = ' + fmtP(tt.p) + '</b><br>' + (tt.p < .05 ? 'p &lt; 0,05: bedanya signifikan.' : 'p ≥ 0,05: bedanya belum bisa dibedakan dari variasi acak.'));
        smTable(f.L, ['Kanal', 'Pita', 'Perubahan', 'p', 'Sesuai teori?'], A.rows.map(function (r) { return [r.ch, r.band, (r.change >= 0 ? '+' : '−') + fmt(Math.abs(r.change), 1) + '%', fmtP(r.p), r.match ? 'ya' : 'tidak']; }));
        f.L.appendChild(el('p', 'note', 'Hasil keempat perbandingan (sama dengan tabel di atas).'));
      }
    });
  }
  run(S.kept[0]);
}

/* ---------- Tahap 6: CSP ---------- */
function smBuild3() {
  var host = $('sim3'); if (!S.cspAll) return; var a = smCh('C3', 0), b = smCh('C4', 1), alpha = cspParams().alpha, N = S.N;
  var cv2 = []; S.kept.forEach(function (i) { var c = S.covs[i]; cv2[i] = new Float64Array([c[a * N + a], c[a * N + b], c[b * N + a], c[b * N + b]]); });
  var fit = C.cspFit(cv2, S.y, S.kept, 2, alpha), W = fit.W, g = fit.g;
  function avg(cl) { var M = [0, 0, 0, 0], n = 0; S.kept.forEach(function (i) { if (S.y[i] !== cl) return; var c = cv2[i], tr = c[0] + c[3]; for (var q = 0; q < 4; q++) M[q] += c[q] / tr; n++; }); return M.map(function (v) { return v / n; }); }
  var Ak = avg(1), Bk = avg(0), feat = {}; S.kept.forEach(function (i) { feat[i] = C.cspFeat(cv2[i], W, [0, 1], 2); });
  var eL = S.kept.filter(function (i) { return S.y[i] === 0; })[0], eR = S.kept.filter(function (i) { return S.y[i] === 1; })[0], fs = S.fs, off = Math.round(S.t0 * fs), T = Math.round((S.t1 - S.t0) * fs);
  function cloud(i) { var e = S.epochs[i], x = S.flt[S.good[a]], y = S.flt[S.good[b]], out = []; for (var q = 0; q < T; q += Math.max(1, Math.floor(T / 220))) out.push([x[e.s + off + q], y[e.s + off + q]]); return out; }
  var cL = cloud(eL), cR = cloud(eR), mx = 1e-9; cL.concat(cR).forEach(function (p) { mx = Math.max(mx, Math.abs(p[0]), Math.abs(p[1])); });
  function m2(M) { return '[' + fmt(M[0], 3) + '  ' + fmt(M[1], 3) + ' ; ' + fmt(M[2], 3) + '  ' + fmt(M[3], 3) + ']'; }
  function scat(host, showW) {
    var svg = evrSvg(330, 330); host.appendChild(svg); var c = 165, R = 140; function P(v) { return v / mx * R; }
    sv('rect', { x: c - R, y: c - R, width: 2 * R, height: 2 * R, class: 'fr' }, null, svg); sv('line', { x1: c - R, x2: c + R, y1: c, y2: c, class: 'gr' }, null, svg); sv('line', { x1: c, x2: c, y1: c - R, y2: c + R, class: 'gr' }, null, svg);
    cL.forEach(function (p) { sv('rect', { x: c + P(p[0]) - 2, y: c - P(p[1]) - 2, width: 4, height: 4, class: 'pl', opacity: .55 }, null, svg); });
    cR.forEach(function (p) { sv('circle', { cx: c + P(p[0]), cy: c - P(p[1]), r: 2.2, class: 'pk', opacity: .55 }, null, svg); });
    if (showW) [0, 1].forEach(function (q) { var w = W[q], L = Math.sqrt(w[0] * w[0] + w[1] * w[1]), ux = w[0] / L, uy = w[1] / L; sv('line', { x1: c - ux * R, y1: c + uy * R, x2: c + ux * R, y2: c - uy * R, stroke: q ? 'var(--kiri)' : 'var(--kanan)', 'stroke-width': 3 }, null, svg); sv('text', { x: c + ux * (R - 10), y: c - uy * (R - 10) - 6, class: 'b' }, 'w' + (q + 1), svg); });
    sv('text', { x: c, y: 326, 'text-anchor': 'middle' }, S.names[a] + ' (µV) →', svg); sv('text', { x: 10, y: 20 }, '↑ ' + S.names[b], svg);
  }
  evrPlayer(host, 6, function (k, stage) {
    var f;
    if (k === 0) { f = smFrame(stage, '<b>Awan titik dua kanal.</b> Setiap titik = satu sampel waktu: posisi kiri-kanan = nilai ' + S.names[a] + ', atas-bawah = nilai ' + S.names[b] + '. Kotak oranye dari satu epoch kiri, bulat biru dari satu epoch kanan. Bentuk awannya sedikit berbeda: itulah yang dicari CSP.', 'Supaya bisa dihitung tangan, simulasi ini memakai 2 kanal saja (' + S.names[a] + ' dan ' + S.names[b] + '). CSP asli di atas memakai ' + N + ' kanal dengan cara yang sama.'); scat(f.L, false); }
    else if (k === 1) { var c1 = cv2[eL], c2 = cv2[eR]; f = smFrame(stage, '<b>Kovarians tiap epoch, lalu dinormalkan.</b> Bentuk awan diringkas menjadi matriks kovarians 2 × 2. Matriks dibagi jejaknya (jumlah diagonal) supaya epoch yang kebetulan lebih "keras" tidak mendominasi.', 'Epoch kiri (trial ' + (eL + 1) + '): C = ' + m2(c1) + ', jejak = ' + fmt(c1[0] + c1[3], 2) + '<br>Epoch kanan (trial ' + (eR + 1) + '): C = ' + m2(c2) + ', jejak = ' + fmt(c2[0] + c2[3], 2) + '<br>C<sub>normal</sub> = C / jejak(C)'); scat(f.L, false); }
    else if (k === 2) { f = smFrame(stage, '<b>Rata-rata per kelas.</b> Semua matriks yang sudah dinormalkan dirata-rata per kelas.', 'Kanan: C̄<sub>kanan</sub> = ' + m2(Ak) + '<br>Kiri: C̄<sub>kiri</sub> = ' + m2(Bk) + '<br>Diagonal = porsi daya ' + S.names[a] + ' dan ' + S.names[b] + '. Kalau saat kanan porsi ' + S.names[a] + ' lebih kecil, ada ERD di belahan kiri.'); scat(f.L, false); }
    else if (k === 3) { f = smFrame(stage, '<b>Cari arah terbaik (masalah eigen).</b> CSP mencari arah w sehingga varians kelas kanan sebesar mungkin dibanding total, dan arah lain untuk kebalikannya. Ini diselesaikan dengan C̄<sub>kanan</sub> w = λ (C̄<sub>kanan</sub> + C̄<sub>kiri</sub>) w.', 'w1 = (' + fmt(W[0][0], 3) + ', ' + fmt(W[0][1], 3) + '), λ1 = ' + fmt(g[0], 3) + ' → ' + Math.round(g[0] * 100) + '% varians di arah ini milik kelas kanan<br>w2 = (' + fmt(W[1][0], 3) + ', ' + fmt(W[1][1], 3) + '), λ2 = ' + fmt(g[1], 3) + ' → ' + Math.round(g[1] * 100) + '% milik kelas kanan (jadi ' + Math.round((1 - g[1]) * 100) + '% milik kiri)<br>Semakin jauh λ dari 0,5, semakin berbeda kedua kelas di arah itu.'); scat(f.L, true); }
    else if (k === 4) {
      var fe = feat[eR];
      f = smFrame(stage, '<b>Fitur = log varians di setiap arah.</b> Setiap epoch diproyeksikan ke w1 dan w2, lalu dihitung variansnya dan diambil log-nya. Hasilnya 2 angka per epoch. Titik di bawah adalah semua epoch.', 'Contoh trial ' + (eR + 1) + ' (kanan): f1 = log(w1 · C · w1ᵀ) = <b>' + fmt(fe[0], 3) + '</b>, f2 = log(w2 · C · w2ᵀ) = <b>' + fmt(fe[1], 3) + '</b><br>Kelas kanan cenderung punya f1 besar dan f2 kecil, kiri sebaliknya (kalau polanya kuat).');
      var svg = evrSvg(400, 300); f.L.appendChild(svg); var xs = S.kept.map(function (i) { return feat[i][0]; }), ys = S.kept.map(function (i) { return feat[i][1]; }), x0 = Math.min.apply(null, xs), x1 = Math.max.apply(null, xs), y0 = Math.min.apply(null, ys), y1 = Math.max.apply(null, ys), Lx = 50, Wd = 330, Ty = 10, Hh = 250;
      function X(v) { return Lx + (v - x0) / ((x1 - x0) || 1) * Wd; } function Y(v) { return Ty + Hh - (v - y0) / ((y1 - y0) || 1) * Hh; }
      sv('rect', { x: Lx, y: Ty, width: Wd, height: Hh, class: 'fr' }, null, svg);
      S.kept.forEach(function (i) { if (S.y[i]) sv('circle', { cx: X(feat[i][0]), cy: Y(feat[i][1]), r: 5, class: 'pk' }, null, svg); else sv('rect', { x: X(feat[i][0]) - 4.5, y: Y(feat[i][1]) - 4.5, width: 9, height: 9, class: 'pl' }, null, svg); });
      sv('text', { x: Lx + Wd / 2, y: 292, 'text-anchor': 'middle' }, 'f1 (kuat saat kanan)', svg); sv('text', { transform: 'translate(14 ' + (Ty + Hh / 2) + ') rotate(-90)', 'text-anchor': 'middle' }, 'f2 (kuat saat kiri)', svg);
    } else { f = smFrame(stage, '<b>CSP asli di aplikasi.</b> Langkahnya sama persis, hanya dengan ' + N + ' kanal sehingga matriksnya ' + N + ' × ' + N + ' dan ada ' + N + ' arah. Dipilih ' + cspParams().m + ' arah dari tiap ujung (λ terbesar dan terkecil), jadi setiap epoch menjadi ' + 2 * cspParams().m + ' fitur.', 'Regularisasi kovarians α = ' + fmt(alpha, 2) + ': C̄ = (1 − α) C̄ + α · (jejak/N) · I. Ini menstabilkan matriks saat epoch sedikit dibanding jumlah kanal.<br>Ingat: di tahap ini CSP dilatih pada semua epoch hanya untuk ilustrasi; di tahap 8 CSP dilatih ulang di setiap fold.'); scat(f.L, true); }
  });
}

/* ---------- Tahap 7: LDA ---------- */
function smBuild4() {
  var host = $('sim4'), M = S.model, sp = S.split; if (!M || !sp) return; clear(host);
  var F = M.F, tr = sp.train, d = F[tr[0]].length, shr = cspParams().shr;
  function mv(cl) { var g = tr.filter(function (i) { return S.y[i] === cl; }), m = []; for (var j = 0; j < d; j++) m.push(g.reduce(function (s, i) { return s + F[i][j]; }, 0) / g.length); return m; }
  var m0 = mv(0), m1 = mv(1), Sm = [], i, j; for (i = 0; i < d; i++) { Sm.push([]); for (j = 0; j < d; j++) Sm[i].push(0); }
  tr.forEach(function (t) { var m = S.y[t] ? m1 : m0; for (i = 0; i < d; i++) for (j = 0; j < d; j++) Sm[i][j] += (F[t][i] - m[i]) * (F[t][j] - m[j]); });
  var dn = Math.max(1, tr.length - 2), trc = 0; for (i = 0; i < d; i++) { for (j = 0; j < d; j++) Sm[i][j] /= dn; trc += Sm[i][i]; }
  var Ss = Sm.map(function (r, a) { return r.map(function (v, b) { return v * (1 - shr) + (a === b ? shr * trc / d : 0); }); });
  var w = Array.from(M.lda.w), b = M.lda.b, te = sp.test.map(function (t) { var fv = C.cspFeat(S.covs[t], M.csp.W, M.sel, S.N); return { i: t, f: fv, s: C.ldaScore(M.lda, fv) }; });
  var vec = function (v) { return '(' + v.map(function (x) { return fmt(x, 3); }).join(', ') + ')'; };
  var box = el('div'), pk = smPick('Epoch uji:', te.length, function (q) { return 'Trial ' + (te[q].i + 1) + ' (' + (S.y[te[q].i] ? 'kanan' : 'kiri') + ')'; }, function (v) { run(v); });
  host.appendChild(pk.box); host.appendChild(box);
  function run(sel) {
    var z = te[sel], acc = te.filter(function (q) { return (q.s > 0 ? 1 : 0) === S.y[q.i]; }).length;
    evrPlayer(box, 6, function (k, stage) {
      var f;
      if (k === 0) { f = smFrame(stage, '<b>Data latih.</b> Setiap epoch latih sudah diringkas CSP menjadi ' + d + ' angka (fitur). LDA akan belajar dari ' + tr.length + ' epoch latih ini.', 'Data uji (' + te.length + ' epoch) disimpan dulu dan tidak dilihat saat melatih.'); smTable(f.L, ['Trial', 'Kelas'].concat(Array.apply(null, Array(d)).map(function (_, q) { return 'f' + (q + 1); })), tr.slice(0, 8).map(function (t) { return [t + 1, S.y[t] ? 'kanan' : 'kiri'].concat(F[t].map(function (v) { return fmt(v, 2); })); })); f.L.appendChild(el('p', 'note', '8 epoch latih pertama.')); }
      else if (k === 1) { f = smFrame(stage, '<b>Rata-rata tiap kelas.</b> Untuk setiap fitur, hitung rata-rata epoch kiri dan rata-rata epoch kanan.', 'm<sub>kiri</sub> = ' + vec(m0) + '<br>m<sub>kanan</sub> = ' + vec(m1) + '<br>Δm = m<sub>kanan</sub> − m<sub>kiri</sub> = ' + vec(m1.map(function (v, q) { return v - m0[q]; }))); smBars(f.L, m0.map(function (_, q) { return 'f' + (q + 1); }), m1.map(function (v, q) { return Math.abs(v - m0[q]); }), { val: function (v) { return fmt(v, 2); }, xl: '|Δm| per fitur: makin tinggi, makin berbeda kedua kelas' }); }
      else if (k === 2) { f = smFrame(stage, '<b>Kovarians gabungan + shrinkage.</b> S mengukur sebaran data di dalam kelas. Shrinkage λ = ' + fmt(shr, 2) + ' mencampur S dengan matriks diagonal sederhana supaya stabil walau data sedikit.', 'S = Σ (f − m<sub>kelas</sub>)(f − m<sub>kelas</sub>)ᵀ / (n − 2), n = ' + tr.length + '<br>S′ = (1 − λ) S + λ · (jejak(S) / ' + d + ') · I, jejak(S) = ' + fmt(trc, 3)); smTable(f.L, ['S′'].concat(Ss.map(function (_, q) { return 'f' + (q + 1); })), Ss.map(function (r, q) { return ['f' + (q + 1)].concat(r.map(function (v) { return fmt(v, 3); })); })); }
      else if (k === 3) { f = smFrame(stage, '<b>Bobot dan bias.</b> Arah pemisah terbaik w didapat dari S′⁻¹ Δm (menyelesaikan sistem persamaan linear). Bias b menaruh garis pemisah tepat di tengah kedua rata-rata.', 'w = S′⁻¹ · Δm = ' + vec(w) + '<br>b = −w · (m<sub>kiri</sub> + m<sub>kanan</sub>) / 2 = <b>' + fmt(b, 3) + '</b><br><b>Skor = w · f + b</b>; skor &gt; 0 → kanan, skor ≤ 0 → kiri.'); smBars(f.L, w.map(function (_, q) { return 'w' + (q + 1); }), w.map(Math.abs), { val: function (v, q) { return fmt(w[q], 2); }, xl: 'besar bobot tiap fitur (tanda ditulis di atas batang)' }); }
      else if (k === 4) { var ok = (z.s > 0 ? 1 : 0) === S.y[z.i]; f = smFrame(stage, '<b>Menebak satu epoch uji.</b> Fitur epoch uji dimasukkan ke rumus skor.', 'Trial ' + (z.i + 1) + ': f = ' + vec(z.f) + '<br>Skor = ' + z.f.map(function (v, q) { return '(' + fmt(w[q], 2) + ' × ' + fmt(v, 2) + ')'; }).join(' + ') + ' ' + evrSign(b) + ' = <b>' + fmt(z.s, 3) + '</b><br>' + (z.s > 0 ? 'Skor &gt; 0 → ditebak <b>kanan</b>' : 'Skor ≤ 0 → ditebak <b>kiri</b>') + '; sebenarnya ' + (S.y[z.i] ? 'kanan' : 'kiri') + ' → ' + (ok ? 'benar ✓' : 'salah ✗')); }
      else { f = smFrame(stage, '<b>Semua epoch uji.</b> Setiap titik = skor satu epoch uji. Garis = 0. Akurasi = tebakan benar / jumlah epoch uji.', 'Akurasi uji = ' + acc + ' / ' + te.length + ' = <b>' + pct(acc / te.length) + '</b><br>Karena data ujinya sedikit, hasil satu kali bagi ini bisa naik-turun banyak. Itulah alasan tahap 8 memakai cross-validation.');
        var svg = evrSvg(520, 130); f.L.appendChild(svg); var ss = te.map(function (q) { return q.s; }), lo = Math.min.apply(null, ss.concat([-1])), hi = Math.max.apply(null, ss.concat([1])), Lx = 60, Wd = 440; function X(v) { return Lx + (v - lo) / (hi - lo) * Wd; }
        sv('line', { x1: X(0), x2: X(0), y1: 10, y2: 110, stroke: 'var(--ink)', 'stroke-width': 2 }, null, svg); sv('text', { x: X(0), y: 124, 'text-anchor': 'middle', class: 'b' }, '0', svg);
        te.forEach(function (q, n) { var cy = S.y[q.i] ? 80 : 40, wr = (q.s > 0 ? 1 : 0) !== S.y[q.i]; if (S.y[q.i]) sv('circle', { cx: X(q.s), cy: cy, r: 6, class: 'pk' }, null, svg); else sv('rect', { x: X(q.s) - 5, y: cy - 5, width: 10, height: 10, class: 'pl' }, null, svg); if (wr) sv('circle', { cx: X(q.s), cy: cy, r: 10, fill: 'none', stroke: 'var(--err-ink)', 'stroke-width': 1.6 }, null, svg); });
        sv('text', { x: Lx - 8, y: 44, 'text-anchor': 'end', class: 'b' }, 'kiri', svg); sv('text', { x: Lx - 8, y: 84, 'text-anchor': 'end', class: 'b' }, 'kanan', svg); }
    });
  }
  run(0);
}

/* ---------- Tahap 10: kesimpulan ---------- */
function smBuild7() {
  var host = $('sim7'), E = S.ev, A = S.c34; if (!E) return;
  var acc = E.acc, thr = E.thr, rules = [
    ['Akurasi ≥ ambang acak?', pct(acc) + ' vs ' + pct(thr, 0), acc >= thr, 'Bila ya: "dapat dibedakan di atas kebetulan". Bila tidak, lanjut ke aturan berikut.'],
    ['Akurasi > 50%?', pct(acc), acc >= thr || acc > .5, 'Bila ya (tapi belum ≥ ambang): "sedikit di atas 50% tetapi belum melewati ambang". Bila tidak: "tidak lebih baik dari tebakan acak".'],
    ['Simpangan baku antar fold ≥ 12 poin?', fmt(E.sd * 100, 1) + ' poin', E.sd >= .12, 'Bila ya: hasil dianggap belum stabil.'],
    ['Ada ERD kontralateral signifikan di C3/C4?', A ? A.sigMatch + ' dari ' + A.rows.length + ' perbandingan' : 'belum dianalisis', A ? A.sigMatch >= 1 : false, 'Menjelaskan apakah ada pola otak yang bisa dipelajari model.'],
    ['C3/C4 saja lebih baik > 5 poin dari CSP?', E.c34 !== null ? pct(E.c34) + ' vs ' + pct(acc) : '–', E.c34 !== null && E.c34 > acc + .05, 'Bila ya: CSP dengan banyak kanal kemungkinan overfitting.'],
    ['Leakage lebih tinggi ≥ 10 poin?', E.lk !== null ? pct(E.lk) + ' vs ' + pct(acc) : '–', E.lk !== null && E.lk - acc >= .1, 'Bila ya: model menghafal, angka leakage bukan bukti sinyal.'],
    ['Ada kanal/epoch yang dibuang?', (S.inc.length - S.good.length) + ' kanal, ' + (S.epochs.length - S.kept.length) + ' epoch', S.inc.length - S.good.length + S.epochs.length - S.kept.length > 0, 'Bila ya: noise/artefak ikut menjelaskan hasil.']
  ];
  var verdict = acc >= thr ? 'Dapat dibedakan di atas tingkat kebetulan' : (acc > .5 ? 'Sedikit di atas 50% tetapi belum melewati ambang tebakan acak' : 'Tidak lebih baik dari tebakan acak');
  evrPlayer(host, rules.length + 1, function (k, stage) {
    var f;
    if (k < rules.length) { var r = rules[k]; f = smFrame(stage, '<b>Aturan ' + (k + 1) + ': ' + r[0] + '</b> ' + r[3], 'Nilai pasien ini: <b>' + r[1] + '</b> → <b>' + (r[2] ? 'YA' : 'TIDAK') + '</b>'); }
    else f = smFrame(stage, '<b>Kesimpulan tersusun otomatis</b> dari jawaban aturan-aturan ini. Teks kesimpulan di atas adalah hasil dari tabel ini.', 'Keputusan utama: <b>' + verdict + '</b> (akurasi ' + pct(acc) + ', ambang ' + pct(thr, 0) + ').');
    smTable(f.L, ['No', 'Aturan', 'Nilai', 'Jawaban'], rules.map(function (r, i) { return [i + 1, r[0], r[1], i <= k ? (r[2] ? 'YA' : 'TIDAK') : '…']; }), function (i) { return i === k; });
  });
}

/* ---------- Tahap 11: rekap per pasien ---------- */
function smBuild10() {
  var host = $('sim10'), rows = rekRows(), an = rows.filter(function (h) { return h.status === 'dianalisis' && h.acc !== null; });
  if (!an.length) { if (host._evrApi) host._evrApi.stop(); clear(host); host.appendChild(el('p', 'note', 'Belum ada pasien yang selesai dianalisis.')); return; }
  var acc = an.map(function (h) { return h.acc; }), n = an.length, mn = mean(acc), s = n > 1 ? sd(acc) : 0, srt = acc.slice().sort(function (a, b) { return a - b; }), med = srt[Math.floor((n - 1) / 2)], above = an.filter(function (h) { return h.acc >= h.thr; }).length, t1 = tOne(acc, .5);
  evrPlayer(host, 5, function (k, stage) {
    var f;
    if (k === 0) { f = smFrame(stage, '<b>Data rekap.</b> Satu baris = satu pasien yang sudah selesai dianalisis. Setiap pasien punya akurasi cross-validation dan ambang acaknya sendiri.', n + ' pasien dianalisis.'); }
    else if (k === 1) { f = smFrame(stage, '<b>Rata-rata, simpangan baku, median.</b>', 'Rata-rata = (' + acc.slice(0, 6).map(function (v) { return fmt(v, 3); }).join(' + ') + (n > 6 ? ' + …' : '') + ') / ' + n + ' = <b>' + pct(mn) + '</b><br>SD = √( Σ (x − x̄)² / (n − 1) ) = ' + (n > 1 ? fmt(s * 100, 1) + ' poin' : 'butuh ≥ 2 pasien') + '<br>Median (nilai tengah setelah diurutkan) = ' + pct(med)); }
    else if (k === 2) { f = smFrame(stage, '<b>Berapa yang melewati ambang acak?</b> Dengan ambang 5%, sekitar 5% pasien akan "lolos" hanya karena kebetulan, walau sebenarnya tidak ada sinyal.', 'Lolos: <b>' + above + ' dari ' + n + '</b><br>Diharapkan lolos karena kebetulan: ' + n + ' × 0,05 = ' + fmt(n * .05, 1) + '<br>' + (above <= Math.ceil(n * .05) ? 'Jumlah yang lolos tidak lebih banyak dari kebetulan.' : 'Jumlah yang lolos lebih banyak dari kebetulan.')); }
    else if (k === 3) { f = smFrame(stage, '<b>Uji t satu sampel.</b> Apakah rata-rata akurasi semua pasien berbeda dari 50% (tebakan acak)?', t1 ? 't = (x̄ − 0,5) / (SD / √n) = (' + fmt(mn, 3) + ' − 0,5) / (' + fmt(s, 3) + ' / √' + n + ') = <b>' + fmt(t1.t, 2) + '</b>, df = ' + t1.df + ', <b>p = ' + fmtP(t1.p) + '</b><br>' + (t1.p < .05 ? 'p &lt; 0,05: rata-rata kelompok berbeda dari tebakan acak.' : 'p ≥ 0,05: rata-rata kelompok belum bisa dibedakan dari tebakan acak.') : 'Uji t butuh minimal 3 pasien. Proses pasien lain dulu (unggah file EDF berikutnya lalu Jalankan semua tahap).'); }
    else { f = smFrame(stage, '<b>Kesimpulan kelompok.</b>', rekSummary(rows).items.slice(-1)[0]); }
    smTable(f.L, ['Pasien', 'Akurasi', 'Ambang', 'Lolos?'], an.map(function (h) { return [h.id, pct(h.acc), pct(h.thr, 0), h.acc >= h.thr ? 'ya' : 'tidak']; }), function (i) { return k === 2 && an[i].acc >= an[i].thr; });
  });
}

/* ---------- pengatur: bangun otomatis saat tahap selesai, kosongkan saat dibatalkan ---------- */
var SMB = { 0: smBuild0, 1: smBuild1, 2: smBuild2, 9: smBuild9, 6: smBuild6, 3: smBuild3, 4: smBuild4, 7: smBuild7, 10: smBuild10 }, smSig = {};
function smSignature(k) { if (S.status[k] !== 2) return ''; if (k === 10) return 'r' + HIST.map(function (h) { return h.file + ':' + h.acc + ':' + h.status; }).join('|'); return 'ok' + (S.srcName || '') + (k === 0 ? '|' + (EV.name || '') + '|' + $('pCode').value : ''); }
function smSync() {
  Object.keys(SMB).forEach(function (kk) {
    var k = +kk, sig = smSignature(k), host = $('sim' + k); if (!host || sig === (smSig[k] || '')) return; smSig[k] = sig;
    if (host._evrApi) host._evrApi.stop();
    if (!sig) { clear(host); host.appendChild(el('p', 'note', 'Jalankan tahap ini dulu, simulasinya akan muncul otomatis.')); return; }
    setTimeout(function () { try { SMB[k](); } catch (e) { clear(host); host.appendChild(el('p', 'note', 'Simulasi belum bisa dibuat: ' + e.message)); } }, 0);
  });
}

/* ---------- TAHAP 4 (tampil): analisis C3/C4, PSD kiri vs kanan ---------- */
function fillAn() {
  var l = $('aL'), r = $('aR'); clear(l); clear(r);
  S.names.forEach(function (n, k) { var o = el('option', '', n); o.value = String(k); l.appendChild(o); var o2 = el('option', '', n); o2.value = String(k); r.appendChild(o2); });
  var u = S.names.map(function (s) { return s.toUpperCase(); }), a = u.indexOf('C3'), b = u.indexOf('C4');
  l.value = String(a >= 0 ? a : 0); r.value = String(b >= 0 ? b : Math.min(1, S.names.length - 1));
}
function lgam(x) { var c = [76.18009172947146, -86.50532032941677, 24.01409824083091, -1.231739572450155, 0.1208650973866179e-2, -0.5395239384953e-5], y = x, t = x + 5.5, s = 1.000000000190015; t -= (x + .5) * Math.log(t); for (var j = 0; j < 6; j++) s += c[j] / ++y; return -t + Math.log(2.5066282746310005 * s / x); }
function betacf(a, b, x) {
  var m, m2, aa, c = 1, d, h, del, qab = a + b, qap = a + 1, qam = a - 1; d = 1 - qab * x / qap; if (Math.abs(d) < 1e-30) d = 1e-30; d = 1 / d; h = d;
  for (m = 1; m <= 200; m++) {
    m2 = 2 * m; aa = m * (b - m) * x / ((qam + m2) * (a + m2)); d = 1 + aa * d; if (Math.abs(d) < 1e-30) d = 1e-30; c = 1 + aa / c; if (Math.abs(c) < 1e-30) c = 1e-30; d = 1 / d; h *= d * c;
    aa = -(a + m) * (qab + m) * x / ((a + m2) * (qap + m2)); d = 1 + aa * d; if (Math.abs(d) < 1e-30) d = 1e-30; c = 1 + aa / c; if (Math.abs(c) < 1e-30) c = 1e-30; d = 1 / d; del = d * c; h *= del; if (Math.abs(del - 1) < 3e-12) break;
  }
  return h;
}
function ibeta(a, b, x) { if (x <= 0) return 0; if (x >= 1) return 1; var bt = Math.exp(lgam(a + b) - lgam(a) - lgam(b) + a * Math.log(x) + b * Math.log(1 - x)); return x < (a + 1) / (a + b + 2) ? bt * betacf(a, b, x) / a : 1 - bt * betacf(b, a, 1 - x) / b; }
function welchT(a, b) {
  var na = a.length, nb = b.length; if (na < 2 || nb < 2) return { t: 0, df: 1, p: 1 };
  var va = Math.pow(sd(a), 2) / na, vb = Math.pow(sd(b), 2) / nb, se = Math.sqrt(va + vb); if (!(se > 0)) return { t: 0, df: na + nb - 2, p: 1 };
  var t = (mean(a) - mean(b)) / se, df = (va + vb) * (va + vb) / (va * va / (na - 1) + vb * vb / (nb - 1));
  return { t: t, df: df, p: ibeta(df / 2, .5, df / (df + t * t)) };
}
function fmtP(p) { return p < 0.001 ? '< 0,001' : fmt(p, 3); }
function fmtPow(v) { return v >= 100 ? fmt(v, 0) : (v >= 10 ? fmt(v, 1) : (v >= 1 ? fmt(v, 2) : v.toPrecision(2).replace('.', ','))); }
function decLabel(k) { return k >= 0 ? String(Math.pow(10, k)) : Math.pow(10, k).toFixed(-k).replace('.', ','); }
function drawPsd34(acc, freqs, nm, fl, fh, bands, target) {
  var svg = target || $('gPsd'); clear(svg); if (!freqs) return;
  var i0 = -1, i1 = -1, i, c, cls; for (i = 0; i < freqs.length; i++) { if (freqs[i] >= fl && i0 < 0) i0 = i; if (freqs[i] <= fh) i1 = i; }
  if (i0 < 0 || i1 <= i0) return;
  function st(A, k) { var m = A.sum[k] / A.n, v = A.n > 1 ? Math.max(0, (A.sq[k] - A.n * m * m) / (A.n - 1)) : 0; return [m, Math.sqrt(v / A.n)]; }
  var lo = 1e99, hi = -1e99;
  for (c = 0; c < 2; c++) for (cls = 0; cls < 2; cls++) { var A = acc[c][cls]; if (!A) continue; for (i = i0; i <= i1; i++) { var s = st(A, i); lo = Math.min(lo, Math.log10(Math.max(s[0] - s[1], s[0] * .3, 1e-12))); hi = Math.max(hi, Math.log10(Math.max(s[0] + s[1], 1e-12))); } }
  if (!(hi > lo)) { lo = hi - 1; } var pad = (hi - lo) * .06; lo -= pad; hi += pad;
  var P = [{ x0: 58, w: 246 }, { x0: 392, w: 246 }], Y0 = 34, H = 206;
  function Xf(p, f) { return p.x0 + (f - fl) / (fh - fl) * p.w; } function Yf(v) { return Y0 + H - (v - lo) / (hi - lo) * H; }
  var cols = ['var(--kiri)', 'var(--kanan)'];
  for (c = 0; c < 2; c++) {
    var p = P[c]; sv('text', { x: p.x0 + p.w / 2, y: 16, 'text-anchor': 'middle', class: 'b' }, nm[c] + (c === 0 ? ' (belahan kiri)' : ' (belahan kanan)'), svg);
    sv('rect', { x: p.x0, y: Y0, width: p.w, height: H, class: 'fr' }, null, svg);
    bands.forEach(function (b, bi) { var xa = Xf(p, b[1]), xb = Xf(p, b[2]); sv('rect', { x: xa, y: Y0, width: Math.max(0, xb - xa), height: H, fill: bi === 0 ? 'var(--accent)' : 'var(--ink3)', opacity: bi === 0 ? .14 : .09 }, null, svg); sv('text', { x: (xa + xb) / 2, y: Y0 + 13, 'text-anchor': 'middle' }, b[0], svg); });
    for (cls = 0; cls < 2; cls++) {
      var Ac = acc[c][cls]; if (!Ac) continue; var up = '', dn = '', ln = '';
      for (i = i0; i <= i1; i++) { var s2 = st(Ac, i), x = Xf(p, freqs[i]).toFixed(1); ln += (ln ? 'L' : 'M') + x + ' ' + Yf(Math.log10(Math.max(s2[0], 1e-12))).toFixed(1); up += (up ? 'L' : 'M') + x + ' ' + Yf(Math.log10(Math.max(s2[0] + s2[1], 1e-12))).toFixed(1); }
      for (i = i1; i >= i0; i--) { var s3 = st(Ac, i); dn += 'L' + Xf(p, freqs[i]).toFixed(1) + ' ' + Yf(Math.log10(Math.max(s3[0] - s3[1], s3[0] * .3, 1e-12))).toFixed(1); }
      sv('path', { d: up + dn + 'Z', fill: cols[cls], opacity: .18 }, null, svg); sv('path', { d: ln, fill: 'none', stroke: cols[cls], 'stroke-width': 1.8 }, null, svg);
    }
    var step = (fh - fl) <= 12 ? 2 : ((fh - fl) <= 30 ? 5 : 10);
    for (var f = Math.ceil(fl / step) * step; f <= fh + 1e-6; f += step) { sv('line', { x1: Xf(p, f), x2: Xf(p, f), y1: Y0 + H, y2: Y0 + H + 4, class: 'ax' }, null, svg); sv('text', { x: Xf(p, f), y: Y0 + H + 17, 'text-anchor': 'middle' }, String(f), svg); }
    sv('text', { x: p.x0 + p.w / 2, y: Y0 + H + 34, 'text-anchor': 'middle' }, 'Frekuensi (Hz)', svg);
    var tk = []; for (var kk = Math.ceil(lo); kk <= Math.floor(hi); kk++) tk.push([kk, decLabel(kk)]);
    if (tk.length < 2) tk = [[lo + (hi - lo) * .15, fmtPow(Math.pow(10, lo + (hi - lo) * .15))], [lo + (hi - lo) * .85, fmtPow(Math.pow(10, lo + (hi - lo) * .85))]];
    tk.forEach(function (t) { var y = Yf(t[0]); sv('line', { x1: p.x0 - 4, x2: p.x0, y1: y, y2: y, class: 'ax' }, null, svg); sv('line', { x1: p.x0, x2: p.x0 + p.w, y1: y, y2: y, class: 'gr' }, null, svg); sv('text', { x: p.x0 - 7, y: y + 4, 'text-anchor': 'end' }, t[1], svg); });
  }
  sv('text', { x: 6, y: 16 }, 'µV²/Hz', svg);
  var nL = acc[0][0] ? acc[0][0].n : 0, nR = acc[0][1] ? acc[0][1].n : 0; sv('text', { x: 640, y: 296, 'text-anchor': 'end' }, 'epoch kiri = ' + nL + ', kanan = ' + nR + ' (skala log)', svg);
}
function drawErd(rows, target) {
  var svg = target || $('gErd'); clear(svg); var X0 = 60, W = 580, Y0 = 22, H = 140, mx = 10; rows.forEach(function (r) { mx = Math.max(mx, Math.abs(r.change) * 1.25); });
  function Y(v) { return Y0 + H / 2 - v / mx * (H / 2); }
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg); sv('line', { x1: X0, x2: X0 + W, y1: Y(0), y2: Y(0), class: 'ref' }, null, svg);
  sv('text', { x: X0 - 6, y: Y0 + 10, 'text-anchor': 'end' }, '+' + fmt(mx, 0) + '%', svg); sv('text', { x: X0 - 6, y: Y0 + H, 'text-anchor': 'end' }, '−' + fmt(mx, 0) + '%', svg); sv('text', { x: X0 - 6, y: Y(0) + 4, 'text-anchor': 'end' }, '0', svg);
  var bw = W / rows.length;
  rows.forEach(function (r, i) {
    var x = X0 + i * bw + bw * .25, w = bw * .5, y0 = Y(0), y1 = Y(r.change), top = Math.min(y0, y1), h = Math.max(1, Math.abs(y1 - y0));
    sv('rect', { x: x.toFixed(1), y: top.toFixed(1), width: w.toFixed(1), height: h.toFixed(1), rx: 3, class: 'bar ' + (r.match ? 'g' : 'e') }, null, svg);
    sv('text', { x: x + w / 2, y: r.change >= 0 ? top - 5 : top + h + 13, 'text-anchor': 'middle', class: 'b' }, (r.change >= 0 ? '+' : '−') + fmt(Math.abs(r.change), 1) + '%', svg);
    sv('text', { x: x + w / 2, y: Y0 + H + 18, 'text-anchor': 'middle', class: 'b' }, r.ch + ' ' + r.band, svg);
    sv('text', { x: x + w / 2, y: Y0 + H + 34, 'text-anchor': 'middle' }, 'teori: ' + (r.exp < 0 ? 'turun ▼' : 'naik ▲'), svg);
  });
  sv('text', { x: X0 + W, y: 14, 'text-anchor': 'end' }, 'Perubahan daya saat imajinasi kanan dibanding kiri', svg);
}
async function run6() {
  if (busy) return; if (!need(6)) return;
  var iL = +$('aL').value, iR = +$('aR').value, fs = S.fs, fl = S.fo.lo > 0 ? S.fo.lo : 1, fh = S.fo.hi > 0 ? S.fo.hi : fs / 2;
  if (iL === iR) { msg(6, 'Pilih dua kanal yang berbeda.', 'err'); return; }
  var bands = [['mu', +$('aMuLo').value, +$('aMuHi').value], ['beta', +$('aBeLo').value, +$('aBeHi').value]].map(function (b) { return [b[0], Math.max(b[1], fl), Math.min(b[2], fh)]; }).filter(function (b) { return b[2] - b[1] >= 2; });
  if (!bands.length) { msg(6, 'Pita mu dan beta berada di luar pita filter (' + fl + '–' + fh + ' Hz) atau terlalu sempit.', 'err'); return; }
  lock(true); clearConcl(); S.c34 = null; setStatus(6, 1); msg(6, '', ''); ['gPsd', 'gErd', 'tbC34', 'k6'].forEach(function (id) { clear($(id)); });
  try {
    var ch = [iL, iR], nm = [S.names[iL], S.names[iR]], T = Math.round((S.t1 - S.t0) * fs), off = Math.round(S.t0 * fs), freqs = null, nb = 0, i, c;
    var acc = [[null, null], [null, null]], bp = [0, 1].map(function () { return [0, 1].map(function () { return bands.map(function () { return []; }); }); });
    for (var q = 0; q < S.kept.length; q++) {
      var e = S.epochs[S.kept[q]], cls = e.label;
      for (c = 0; c < 2; c++) {
        var w = C.welch(S.flt[S.good[ch[c]]].subarray(e.s + off, e.s + off + T), fs);
        if (!freqs) { freqs = w.f; nb = w.f.length; }
        var A = acc[c][cls]; if (!A) A = acc[c][cls] = { n: 0, sum: new Float64Array(nb), sq: new Float64Array(nb) };
        A.n++; for (i = 0; i < nb; i++) { A.sum[i] += w.p[i]; A.sq[i] += w.p[i] * w.p[i]; }
        var dfq = freqs[1] - freqs[0]; bands.forEach(function (b, bi) { var s = 0; for (var k = 0; k < nb; k++) if (freqs[k] >= b[1] && freqs[k] <= b[2]) s += w.p[k] * dfq; bp[c][cls][bi].push(s); });
      }
      prog(6, (q + 1) / S.kept.length, 'Menghitung PSD epoch ' + (q + 1) + ' dari ' + S.kept.length);
      if (q % 2 === 1 || q === S.kept.length - 1) { drawPsd34(acc, freqs, nm, fl, fh, bands); await sleep(14); }
    }
    var rows = [];
    bands.forEach(function (b, bi) {
      [0, 1].forEach(function (cc) {
        var L = bp[cc][0][bi], R = bp[cc][1][bi], mL = mean(L), mR = mean(R), chg = (mR - mL) / mL * 100, exp = cc === 0 ? -1 : 1;
        var tt = welchT(R.map(function (v) { return Math.log(Math.max(v, 1e-12)); }), L.map(function (v) { return Math.log(Math.max(v, 1e-12)); }));
        rows.push({ ch: nm[cc], band: b[0], lo: b[1], hi: b[2], mL: mL, mR: mR, change: chg, exp: exp, t: tt.t, df: tt.df, p: tt.p, match: chg * exp > 0, sig: tt.p < .05 });
      });
    });
    drawErd(rows);
    var tb = el('table', 'dt'), hd = el('tr'); ['Kanal', 'Pita', 'Daya kiri (µV²)', 'Daya kanan (µV²)', 'Kanan vs kiri', 't', 'p', 'Sesuai teori?'].forEach(function (x) { hd.appendChild(el('th', '', x)); }); tb.appendChild(hd);
    rows.forEach(function (r) {
      var tr = el('tr'); [r.ch, r.band + ' (' + fmt(r.lo, 0) + '–' + fmt(r.hi, 0) + ' Hz)', fmtPow(r.mL), fmtPow(r.mR), (r.change >= 0 ? '+' : '−') + fmt(Math.abs(r.change), 1) + '%', fmt(r.t, 2), fmtP(r.p)].forEach(function (x) { tr.appendChild(el('td', '', x)); });
      tr.appendChild(el('td', r.match ? 'yes' : 'no', (r.match ? 'Ya' : 'Tidak') + (r.sig ? ', signifikan' : ', tidak signifikan'))); tb.appendChild(tr);
    });
    clear($('tbC34')); $('tbC34').appendChild(tb);
    var nL = S.kept.filter(function (j) { return S.y[j] === 0; }).length, nR = S.kept.length - nL, nMatch = rows.filter(function (r) { return r.match; }).length, nSig = rows.filter(function (r) { return r.sig; }).length;
    var sigMatch = rows.filter(function (r) { return r.sig && r.match; }).length, sigWrong = rows.filter(function (r) { return r.sig && !r.match; }).length;
    var rm = rows.filter(function (r) { return r.band === 'mu'; }), li = rm.length === 2 ? (rm[1].change - rm[0].change) / 2 : null;
    S.c34 = { psd: { acc: acc, freqs: freqs, nm: nm, fl: fl, fh: fh, bands: bands }, rows: rows, nL: nL, nR: nR, nMatch: nMatch, nSig: nSig, sigMatch: sigMatch, sigWrong: sigWrong, li: li, names: nm };
    stats(6, [['Epoch kiri / kanan', nL + ' / ' + nR], ['Sesuai teori kontralateral', nMatch + ' dari ' + rows.length], ['Signifikan (p < 0,05)', nSig + ' dari ' + rows.length], ['Indeks lateralisasi mu', li === null ? '–' : fmt(li, 1) + '%']]);
    prog(6, 1, 'Selesai'); log('Analisis ' + nm[0] + '/' + nm[1] + ': ' + nMatch + ' dari ' + rows.length + ' sesuai teori, ' + nSig + ' signifikan');
    if (sigMatch >= 2 && sigWrong === 0) msg(6, 'Ada perbedaan daya antara imajinasi kiri dan kanan yang searah dengan teori kontralateral (' + sigMatch + ' dari ' + rows.length + ' pembandingan signifikan).', 'ok');
    else if (sigMatch >= 1 && sigWrong === 0) msg(6, 'Hanya ' + sigMatch + ' pembandingan yang signifikan dan searah teori. Bukti lemah, apalagi tanpa koreksi untuk beberapa pengujian.', 'info');
    else msg(6, 'Tidak ada pola kontralateral yang konsisten antara imajinasi kiri dan kanan' + (sigWrong ? ' (ada perbedaan signifikan yang berlawanan arah dengan teori)' : '') + '. Pada pasien stroke akut ini bisa terjadi: lesi melemahkan atau menggeser ERD, dan epoch yang sedikit membuat perbedaan sulit terdeteksi.', 'warn');
    setStatus(6, 2); if (S.ev) recordHist('dianalisis');
  } catch (e) { msg(6, 'Galat: ' + e.message, 'err'); setStatus(6, 3); log('Galat analisis C3/C4: ' + e.message); }
  lock(false);
}

/* ---------- TAHAP 8 (tampil): kesimpulan otomatis ---------- */
function mkSvg(box, h, label) { var s = sv('svg', { viewBox: '0 0 680 ' + h, class: 'fig', role: 'img', 'aria-label': label }); box.appendChild(s); return s; }
function legend(box, items) { var d = el('div', 'legend'); items.forEach(function (x) { var s = el('span'), i = el('i'); i.style.background = x[0]; s.appendChild(i); s.appendChild(document.createTextNode(x[1])); d.appendChild(s); }); box.appendChild(d); }
function drawAccBars(svg, E) {
  var items = [['CSP + LDA (benar)', E.acc, 'g']]; if (E.c34 !== null) items.unshift(['Hanya C3 dan C4', E.c34, '']); if (E.lk !== null) items.push(['CSP dengan data leakage', E.lk, 'e']);
  var CX = 200, CW = 430, y1 = 30 + items.length * 46; function X(a) { return CX + a * CW; }
  sv('text', { x: X(.5), y: 14, 'text-anchor': 'middle' }, 'tebakan acak 50%', svg); sv('line', { x1: X(.5), x2: X(.5), y1: 22, y2: y1, class: 'ref' }, null, svg);
  sv('line', { x1: X(E.thr), x2: X(E.thr), y1: 22, y2: y1, class: 'thr' }, null, svg); sv('text', { x: X(E.thr) + 6, y: 14 }, 'ambang ' + pct(E.thr, 0), svg);
  items.forEach(function (c, i) { var y = 30 + i * 46; sv('text', { x: CX - 10, y: y + 18, 'text-anchor': 'end', class: 'b' }, c[0], svg); sv('rect', { x: CX, y: y, width: (c[1] * CW).toFixed(1), height: 28, rx: 4, class: 'bar ' + c[2] }, null, svg); sv('text', { x: X(c[1]) + 8, y: y + 19, class: 'b' }, pct(c[1]), svg); });
}
function drawFolds(svg, E) {
  var X0 = 50, W = 610, Y0 = 18, H = 52, rng = C.mulberry(3); function X(a) { return X0 + a * W; }
  sv('rect', { x: X0, y: Y0, width: W, height: H, class: 'fr' }, null, svg);
  [0, .5, 1].forEach(function (a) { sv('text', { x: X(a), y: Y0 + H + 16, 'text-anchor': 'middle' }, Math.round(a * 100) + '%', svg); });
  sv('line', { x1: X(.5), x2: X(.5), y1: Y0, y2: Y0 + H, class: 'ref' }, null, svg); sv('line', { x1: X(E.thr), x2: X(E.thr), y1: Y0, y2: Y0 + H, class: 'thr' }, null, svg);
  E.folds.forEach(function (a) { sv('circle', { cx: X(a).toFixed(1), cy: (Y0 + 8 + rng() * (H - 16)).toFixed(1), r: 4.5, fill: a > .5 ? 'var(--good)' : 'var(--erd)', opacity: .8 }, null, svg); });
  sv('line', { x1: X(E.acc), x2: X(E.acc), y1: Y0 - 4, y2: Y0 + H + 2, class: 'mean' }, null, svg); sv('text', { x: X(E.acc), y: 11, 'text-anchor': 'middle', class: 'b' }, 'rata-rata ' + pct(E.acc), svg);
  sv('text', { x: X0 + W / 2, y: Y0 + H + 34, 'text-anchor': 'middle' }, 'Akurasi per fold (garis putus: ambang acak)', svg);
}
function buildConclusion() {
  var E = S.ev, A = S.c34, thr = E.thr, acc = E.acc, secs = [], kk = S.kept.filter(function (j) { return S.y[j] === 0; }).length, kr = S.kept.length - kk;
  var nBad = S.inc.length - S.good.length, nRej = S.epochs.length - S.kept.length, fo = S.fo || {};
  var s1 = [];
  s1.push(S.isSim ? 'Sumber: data simulasi dengan ERD yang sengaja ditanam, bukan pasien nyata.' : 'Sumber: ' + S.srcName + '.');
  s1.push('Sampling rate ' + fmt(S.fs, 0) + ' Hz, durasi ' + fmt(S.dur, 0) + ' detik, ' + S.good.length + ' dari ' + S.inc.length + ' kanal EEG layak. Filter ' + fo.lo + '–' + fo.hi + ' Hz' + (fo.notch ? ', notch ' + fo.notch + ' Hz' : '') + '.');
  if (S.qc) s1.push('Kontrol kualitas: ' + QCNAME[S.qc.verdict] + (S.qc.reasons.length ? ' (' + S.qc.reasons.join('; ') + ')' : '') + (S.qc.verdict === 'fail' ? ', dilanjutkan atas pilihan pengguna.' : '.'));
  s1.push('Epoch: ' + S.kept.length + ' dipakai dari ' + S.epochs.length + ' (kiri ' + kk + ', kanan ' + kr + '), jendela ' + fmt(S.t0, 1) + '–' + fmt(S.t1, 1) + ' detik setelah awal imajinasi.');
  secs.push({ h: 'Data dan alur', items: s1 });
  var s2 = [];
  if (A) {
    A.rows.forEach(function (r) { s2.push(r.ch + ', ' + r.band + ' (' + fmt(r.lo, 0) + '–' + fmt(r.hi, 0) + ' Hz): daya saat imajinasi kanan dibanding kiri ' + (r.change >= 0 ? '+' : '−') + fmt(Math.abs(r.change), 1) + '% (p ' + (r.p < 0.001 ? '< 0,001' : '= ' + fmt(r.p, 3)) + '); ' + (r.match ? 'searah' : 'berlawanan arah') + ' dengan teori kontralateral' + (r.sig ? ', signifikan.' : ', tidak signifikan.')); });
    s2.push(A.sigMatch >= 2 && A.sigWrong === 0 ? 'Ringkasnya, ada tanda ERD kontralateral di ' + A.names[0] + '/' + A.names[1] + '.' : (A.sigMatch >= 1 && A.sigWrong === 0 ? 'Ringkasnya, tanda ERD kontralateral hanya lemah (satu pembandingan signifikan).' : 'Ringkasnya, tidak ada pola ERD kontralateral yang konsisten di ' + A.names[0] + '/' + A.names[1] + '.'));
  } else s2.push('Analisis C3/C4 (tahap 5) belum dijalankan, jadi perbedaan PSD kiri vs kanan belum dinilai.');
  secs.push({ h: 'Perbedaan pola EEG (C3/C4)', items: s2, draw: A ? function (box) {
    legend(box, [['var(--kiri)', 'imajinasi kiri'], ['var(--kanan)', 'imajinasi kanan']]);
    var P = A.psd; drawPsd34(P.acc, P.freqs, P.nm, P.fl, P.fh, P.bands, mkSvg(box, 310, 'Spektrum daya C3 dan C4 untuk imajinasi kiri dan kanan'));
    box.appendChild(el('p', 'note', 'Bila teori kontralateral berlaku: di kanal belahan kiri garis biru (kanan) di bawah garis oranye (kiri), dan di kanal belahan kanan sebaliknya.'));
    drawErd(A.rows, mkSvg(box, 240, 'Perubahan daya kanan dibanding kiri')); box.appendChild(el('p', 'note', 'Batang hijau: arah perubahan sesuai teori kontralateral. Batang oranye: berlawanan.'));
  } : null });
  var cm = E.cm, rl = cm[0][0] + cm[0][1], rr = cm[1][0] + cm[1][1], s3 = [];
  s3.push('Akurasi cross-validation ' + E.k + ' fold × ' + E.reps + ' pengulangan (CSP dan LDA dilatih hanya di data latih tiap fold): ' + pct(acc) + ', simpangan baku antar fold ' + fmt(E.sd * 100, 1) + ' poin.');
  s3.push('Ambang tebakan acak untuk ' + E.n + ' epoch (batas binomial satu sisi 5%): ' + pct(thr, 0) + '. Akurasi ' + (acc >= thr ? 'berada di atas' : 'tidak melewati') + ' ambang ini.');
  s3.push('Matriks konfusi (satu pengulangan): kiri benar ' + cm[0][0] + ' dari ' + rl + ' (' + pct(rl ? cm[0][0] / rl : 0, 0) + '), kanan benar ' + cm[1][1] + ' dari ' + rr + ' (' + pct(rr ? cm[1][1] / rr : 0, 0) + ').');
  if (E.c34 !== null) s3.push('Pembanding: hanya fitur daya C3 dan C4 memberi ' + pct(E.c34) + '.');
  if (E.lk !== null) s3.push('Pembanding: bila CSP dilatih pada seluruh data sebelum validasi (data leakage), akurasi tampak ' + pct(E.lk) + (E.lk - acc >= .02 ? ', naik ' + fmt((E.lk - acc) * 100, 1) + ' poin tanpa informasi baru. Angka ini tidak boleh dilaporkan sebagai hasil model.' : '.'));
  secs.push({ h: 'Akurasi model', items: s3, draw: function (box) {
    var n = 1 + (E.c34 !== null ? 1 : 0) + (E.lk !== null ? 1 : 0);
    drawAccBars(mkSvg(box, 44 + n * 46, 'Perbandingan akurasi dengan ambang tebakan acak'), E);
    box.appendChild(el('p', 'note', 'Garis putus oranye: ambang tebakan acak (batas binomial 5%). Batang yang tidak melewatinya belum bisa dibedakan dari kebetulan.'));
    drawFolds(mkSvg(box, 110, 'Sebaran akurasi tiap fold'), E);
    box.appendChild(el('p', 'note', 'Tiap titik adalah satu fold (' + E.reps + ' pengulangan × ' + E.k + ' fold, ± ' + E.nTest + ' epoch uji). Sebaran lebar berarti hasil tidak stabil.'));
    var cmb = el('div'); box.appendChild(cmb); renderCm(cmb, E.cm, 'Matriks konfusi (satu pengulangan, tiap epoch diuji sekali)');
  } });
  var verdict, vk;
  if (acc >= thr) { vk = 'ok'; verdict = 'Pada ' + (S.isSim ? 'data simulasi ini' : 'pasien ini') + ', imajinasi tangan kiri dan kanan dapat dibedakan di atas tingkat kebetulan (akurasi ' + pct(acc) + ' ≥ ambang ' + pct(thr, 0) + ').' + (E.sd >= .12 ? ' Namun hasilnya naik-turun antar fold (simpangan baku ' + fmt(E.sd * 100, 1) + ' poin), jadi belum stabil.' : ''); }
  else if (acc > .5) { vk = 'warn'; verdict = 'Akurasi ' + pct(acc) + ' sedikit di atas 50% tetapi belum melewati ambang tebakan acak (' + pct(thr, 0) + '). Belum cukup bukti bahwa imajinasi kiri dan kanan dapat dibedakan pada pasien ini.'; }
  else { vk = 'err'; verdict = 'Akurasi ' + pct(acc) + ' tidak lebih baik dari tebakan acak (ambang ' + pct(thr, 0) + '). Pada ' + (S.isSim ? 'data simulasi ini' : 'pasien ini') + ', EEG tidak dapat dibedakan antara imajinasi kiri dan kanan oleh model ini.'; }
  secs.push({ h: 'Apakah EEG ini cukup bisa dibedakan?', verdict: verdict, vk: vk, pre: function (box) {
    var tiles = [['Akurasi CV', pct(acc)], ['Ambang tebakan acak', pct(thr, 0)], ['Status', acc >= thr ? 'Melewati ambang' : 'Belum melewati ambang']];
    if (A) tiles.push(['C3/C4 sesuai teori', A.nMatch + ' dari ' + A.rows.length]);
    var d = el('div', 'stats'); tiles.forEach(function (x) { var t = el('div', 'stat'); t.appendChild(el('div', 'l', x[0])); t.appendChild(el('div', 'v', x[1])); d.appendChild(t); }); box.appendChild(d);
  } });
  var s5 = [];
  if (acc >= thr) {
    s5.push(A && A.sigMatch >= 1 ? 'Ada perbedaan daya C3/C4 yang searah dengan teori kontralateral, dan CSP dapat memanfaatkannya untuk menebak per epoch.' : 'Model menemukan perbedaan varians antar kelas yang cukup konsisten, walaupun analisis C3/C4 saja ' + (A ? 'tidak menunjukkan pola kontralateral yang jelas, jadi cek peta kepala CSP apakah bobotnya benar-benar di area sensorimotor.' : 'belum dijalankan untuk dibandingkan.'));
    s5.push(nBad || nRej ? 'Kualitas data cukup: ' + nBad + ' kanal dan ' + nRej + ' epoch dibuang oleh pemeriksaan otomatis.' : 'Kualitas rekaman baik: tidak ada kanal atau epoch yang dibuang.');
    s5.push('Hati-hati: ini satu rekaman dengan ' + E.n + ' epoch. Hasil belum bisa digeneralisasi ke pasien lain, dan akurasi per fold hanya menguji sekitar ' + E.nTest + ' epoch.');
  } else {
    if (A) s5.push(A.sigMatch >= 1 ? 'Ada sedikit tanda ERD kontralateral di C3/C4, tetapi tidak cukup kuat dan konsisten untuk menghasilkan klasifikasi yang andal per epoch.' : 'Daya C3/C4 tidak berbeda secara konsisten antara imajinasi kiri dan kanan, jadi hampir tidak ada pola yang bisa dipelajari model. Pada stroke, lesi dapat melemahkan atau menggeser ERD (dugaan, tidak diuji dari satu rekaman).');
    if (E.c34 !== null && E.c34 > acc + .05) s5.push('Pembanding yang lebih sederhana (hanya daya ' + (A ? A.names[0] + ' dan ' + A.names[1] : 'C3 dan C4') + ') memberi ' + pct(E.c34) + ', lebih baik daripada CSP + LDA (' + pct(acc) + ')' + (E.c34 >= thr ? ' dan bahkan melewati ambang tebakan acak. Itu menandakan sinyal mungkin ada di kanal motorik, tetapi CSP dengan ' + S.N + ' kanal (banyak parameter kovarians) tidak mampu menangkapnya dari hanya ' + E.n + ' epoch (risiko overfitting). Hati-hati: ini satu dari beberapa metode yang dicoba, jadi pilihannya sebaiknya diuji ulang pada pasien lain sebelum diklaim lebih baik.' : '. Model sederhana lebih cocok untuk data sekecil ini, karena CSP dengan ' + S.N + ' kanal berisiko overfitting.'));
    s5.push('Data sedikit: ' + E.n + ' epoch, dan tiap fold hanya menguji sekitar ' + E.nTest + ' epoch, sehingga satu epoch salah menggeser akurasi fold sekitar ' + fmt(100 / E.nTest, 0) + ' poin. Karena itu simpangan antar fold besar (' + fmt(E.sd * 100, 1) + ' poin) dan ambang tebakan acak tinggi (' + pct(thr, 0) + ').');
    if (nBad || nRej) s5.push('Kualitas rekaman: ' + nBad + ' kanal dan ' + nRej + ' epoch dibuang. Noise dan artefak memperkecil kontras antara kelas.'); else s5.push('Kualitas rekaman tampak baik menurut pemeriksaan otomatis (tidak ada kanal atau epoch yang dibuang), jadi noise kasar bukan penjelasan utama.');
    if (E.lk !== null && E.lk - acc >= .1) s5.push('Akurasi dengan data leakage (' + pct(E.lk) + ') jauh di atas akurasi cross-validation (' + pct(acc) + '). Model mampu menghafal data latih tetapi tidak menggeneralisasi ke data baru, jadi angka tinggi itu bukan bukti adanya sinyal.');
    s5.push('Faktor pasien yang umum pada stroke akut (dugaan, tidak bisa dipastikan dari data ini): sulit membayangkan gerakan secara konsisten, cepat lelah, dan lesi di area motorik atau jalur kortikospinal yang mengubah ritme mu dan beta.');
  }
  secs.push({ h: acc >= thr ? 'Kenapa akurasinya cukup tinggi?' : 'Kenapa akurasinya rendah?', items: s5 });
  var s6 = [];
  if (!S.isSim) s6.push('Rujukan: pada analisis kami sendiri atas seluruh 50 pasien dataset ini dengan alur yang sama (cross-validation 5 × 5, CSP di dalam fold), rata-rata akurasi sekitar 52% dan hanya 7 dari 50 pasien yang melewati ambang tebakan acak. Jadi hasil mendekati tebakan acak pada stroke akut umum terjadi di dataset ini. (Ini angka dari analisis kami, bukan dari makalah.)');
  s6.push('Keterbatasan: satu pasien dan sekitar 40 trial; model dilatih per pasien (subject-dependent); tidak ada koreksi pengujian berganda pada analisis C3/C4; CSP + LDA sederhana; label dianggap benar dan imajinasi pasien tidak dapat diverifikasi.');
  s6.push('Langkah lanjut: ulangi pada beberapa pasien dan laporkan sebarannya; bandingkan kanal sensorimotor saja dengan semua kanal tanpa memilih berdasarkan akurasi uji; coba jendela epoch atau pita frekuensi lain hanya lewat cross-validation.');
  secs.push({ h: 'Rujukan, keterbatasan, dan langkah lanjut', items: s6 });
  return secs;
}
async function run7() {
  if (busy) return; if (!need(7)) return;
  lock(true); setStatus(7, 1); msg(7, '', ''); prog(7, .4, 'Menyusun kesimpulan…'); await sleep(80);
  try {
    var secs = buildConclusion(), box = $('concl'), txt = ['KESIMPULAN: Klasifikasi Motor Imagery Tangan Kiri-Kanan (EEG, pasien stroke akut)', ''];
    clear(box);
    secs.forEach(function (s) {
      box.appendChild(el('h4', '', s.h)); txt.push(s.h.toUpperCase());
      if (s.pre) s.pre(box);
      if (s.verdict) { box.appendChild(el('div', 'verdict ' + s.vk, s.verdict)); txt.push(s.verdict); }
      if (s.items) { var ul = el('ul'); s.items.forEach(function (t) { ul.appendChild(el('li', '', t)); txt.push('- ' + t); }); box.appendChild(ul); }
      if (s.draw) s.draw(box);
      txt.push('');
    });
    S.conclText = txt.join('\n'); $('conclCard').style.display = '';
    prog(7, 1, 'Selesai'); msg(7, 'Kesimpulan disusun dari hasil yang ada. Periksa bahwa angkanya sesuai dengan tahap sebelumnya sebelum dikutip.', 'ok'); setStatus(7, 2); log('Kesimpulan disusun');
  } catch (e) { msg(7, 'Galat: ' + e.message, 'err'); setStatus(7, 3); log('Galat kesimpulan: ' + e.message); }
  lock(false);
}
function copyConcl() {
  if (!S.conclText) { msg(7, 'Susun kesimpulan dulu.', 'warn'); return; }
  function fb() { var ta = document.createElement('textarea'); ta.value = S.conclText; document.body.appendChild(ta); ta.select(); try { document.execCommand('copy'); msg(7, 'Teks disalin.', 'ok'); } catch (e) { msg(7, 'Gagal menyalin. Pilih teks lalu salin manual.', 'err'); } document.body.removeChild(ta); }
  if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(S.conclText).then(function () { msg(7, 'Teks disalin.', 'ok'); }, fb); else fb();
}
function saveConcl() {
  if (!S.conclText) { msg(7, 'Susun kesimpulan dulu.', 'warn'); return; }
  var b = new Blob(['﻿' + S.conclText], { type: 'text/plain;charset=utf-8' }), a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = 'kesimpulan_motor_imagery.txt'; document.body.appendChild(a); a.click(); document.body.removeChild(a); setTimeout(function () { URL.revokeObjectURL(a.href); }, 2000);
}

/* ---------- TAHAP 4 (tampil): kontrol kualitas data ---------- */
function lvCell(l) { return l === 'ok' ? ['yes', 'Lolos'] : (l === 'warn' ? ['no', 'Perhatian'] : ['fail', 'Gagal']); }
var QCNAME = { ok: 'Layak', warn: 'Layak dengan catatan', fail: 'Tidak layak' };
async function run9() {
  if (busy) return; if (!need(9)) return;
  lock(true); S.qc = null; setStatus(9, 1); msg(9, '', ''); clear($('tbQc')); clear($('k9')); prog(9, .3, 'Memeriksa file ini…'); await sleep(60);
  try {
    var chMin = Math.max(0, +$('pQcCh').value || 0), epMin = Math.max(0, +$('pQcEp').value || 0), clsMin = Math.max(0, +$('pQcCls').value || 0), over = $('pQcOver').checked;
    var nEeg = S.inc.length, nGood = S.good.length, pc = nEeg ? nGood / nEeg * 100 : 0, up = S.names.map(function (s) { return s.toUpperCase(); });
    var orig = S.inc.map(function (ix) { return S.sig[ix].name.toUpperCase(); });
    var nTot = S.epochs.length, nKeep = S.kept.length, kk = S.kept.filter(function (j) { return S.y[j] === 0; }).length, kr = nKeep - kk;
    var totL = S.epochs.filter(function (e) { return e.label === 0; }).length, totR = nTot - totL, rejPct = nTot ? (nTot - nKeep) / nTot * 100 : 100, minor = nKeep ? Math.min(kk, kr) / nKeep : 0;
    var g3 = up.indexOf('C3') >= 0, g4 = up.indexOf('C4') >= 0, o3 = orig.indexOf('C3') >= 0, o4 = orig.indexOf('C4') >= 0;
    var checks = [
      { name: 'Label terbaca', val: totL + ' kiri, ' + totR + ' kanan', need: '≥ ' + clsMin + ' trial per kelas', lv: (totL >= clsMin && totR >= clsMin) ? 'ok' : 'fail' },
      { name: 'Kanal layak', val: nGood + ' dari ' + nEeg + ' (' + fmt(pc, 0) + '%)', need: '≥ ' + chMin + '% (catatan bila < 80%)', lv: pc < chMin ? 'fail' : (pc < 80 ? 'warn' : 'ok') },
      { name: 'C3 dan C4 tersedia', val: 'C3 ' + (g3 ? 'baik' : (o3 ? 'dibuang' : 'tidak ada')) + ', C4 ' + (g4 ? 'baik' : (o4 ? 'dibuang' : 'tidak ada')), need: 'keduanya baik', lv: (g3 && g4) ? 'ok' : 'fail' },
      { name: 'Epoch dipakai', val: nKeep + ' dari ' + nTot + ' (kiri ' + kk + ', kanan ' + kr + ')', need: '≥ ' + epMin + ' dan ≥ ' + clsMin + ' per kelas (catatan bila < 30)', lv: (nKeep < epMin || kk < clsMin || kr < clsMin) ? 'fail' : (nKeep < 30 ? 'warn' : 'ok') },
      { name: 'Epoch dibuang', val: fmt(rejPct, 0) + '%', need: '≤ 15%', lv: rejPct > 15 ? 'warn' : 'ok' },
      { name: 'Keseimbangan kelas', val: nKeep ? fmt(minor * 100, 0) + '% kelas terkecil' : '–', need: '≥ 40%', lv: (nKeep && minor < .4) ? 'warn' : 'ok' }
    ];
    var verdict = checks.some(function (c) { return c.lv === 'fail'; }) ? 'fail' : (checks.some(function (c) { return c.lv === 'warn'; }) ? 'warn' : 'ok');
    var reasons = checks.filter(function (c) { return c.lv !== 'ok'; }).map(function (c) { return c.name + ': ' + c.val; });
    S.qc = { verdict: verdict, checks: checks, over: over, reasons: reasons };
    var tb = el('table', 'dt'), hd = el('tr'); ['Pemeriksaan', 'Hasil file ini', 'Syarat', 'Status'].forEach(function (x) { hd.appendChild(el('th', '', x)); }); tb.appendChild(hd);
    checks.forEach(function (c) { var tr = el('tr'), lc = lvCell(c.lv); [c.name, c.val, c.need].forEach(function (x) { tr.appendChild(el('td', '', x)); }); tr.appendChild(el('td', lc[0], lc[1])); tb.appendChild(tr); });
    clear($('tbQc')); $('tbQc').appendChild(tb);
    stats(9, [['Keputusan', QCNAME[verdict]], ['Kanal layak', nGood + ' dari ' + nEeg], ['Epoch dipakai', nKeep + ' dari ' + nTot], ['Pemeriksaan bermasalah', String(reasons.length) + ' dari ' + checks.length]]);
    prog(9, 1, 'Selesai'); log('Kontrol kualitas ' + S.srcName + ': ' + QCNAME[verdict] + (reasons.length ? ' (' + reasons.join('; ') + ')' : ''));
    if (verdict === 'fail' && !over) {
      msg(9, 'File ini tidak layak dianalisis (' + reasons.join('; ') + '). Dikeluarkan dan dicatat di rekap. Centang "Tetap lanjutkan walau tidak layak" lalu jalankan lagi bila kamu tetap ingin memprosesnya.', 'err'); setStatus(9, 3); recordHist('dikeluarkan');
    } else if (verdict === 'fail') { msg(9, 'File tidak layak menurut kriteria, tetapi dilanjutkan atas pilihanmu. Baca hasilnya dengan sangat hati-hati.', 'warn'); setStatus(9, 2); }
    else if (verdict === 'warn') { msg(9, 'Layak dengan catatan: ' + reasons.join('; ') + '.', 'warn'); setStatus(9, 2); }
    else { msg(9, 'Data layak dianalisis.', 'ok'); setStatus(9, 2); }
  } catch (e) { msg(9, 'Galat: ' + e.message, 'err'); setStatus(9, 3); log('Galat kontrol kualitas: ' + e.message); }
  lock(false);
}

/* ---------- TAHAP 11: rekap per pasien (satu file = satu pasien) ---------- */
var HIST = [], HKEY = 'mi_rekap_v1';
function histLoad() { try { var v = JSON.parse(localStorage.getItem(HKEY) || '[]'); HIST = Array.isArray(v) ? v : []; } catch (e) { HIST = []; } }
function histSave() { try { localStorage.setItem(HKEY, JSON.stringify(HIST)); } catch (e) { /* penyimpanan tidak tersedia: rekap hanya hidup selama jendela terbuka */ } }
function patientId(name) { var m = /sub-?(\d+)/i.exec(name || ''); return m ? 'sub-' + (m[1].length < 2 ? '0' + m[1] : m[1]) : String(name || '').replace(/\.[^.]+$/, ''); }
function recordHist(status) {
  if (S.isSim || !S.srcName) return;
  var E = S.ev, A = S.c34, Q = S.qc;
  var e = { file: S.srcName, id: patientId(S.srcName), status: status, qc: Q ? Q.verdict : null, qcNote: Q ? Q.reasons.join('; ') : '', nEp: S.kept ? S.kept.length : 0, nTot: S.epochs ? S.epochs.length : 0, nCh: S.good.length, nChTot: S.inc.length,
    acc: E ? E.acc : null, sd: E ? E.sd : null, thr: E ? E.thr : null, lk: E ? E.lk : null, c34: E ? E.c34 : null,
    nMatch: A ? A.nMatch : null, nSig: A ? A.nSig : null, sigMatch: A ? A.sigMatch : null, sigWrong: A ? A.sigWrong : null, nRows: A ? A.rows.length : null, when: Date.now() };
  var i = -1; HIST.forEach(function (x, k) { if (x.file === e.file) i = k; });
  if (i >= 0) HIST[i] = e; else HIST.push(e);
  histSave(); if (cur === 10) renderRekap();
}
function rekTags(h) {
  if (h.status !== 'dianalisis') return h.qcNote || 'dikeluarkan';
  var t = [];
  if (h.nEp < 30) t.push('epoch sedikit');
  if (h.nCh < h.nChTot * .8) t.push('kanal rusak');
  if (h.lk !== null && h.lk - h.acc >= .15) t.push('selisih leakage besar (overfitting)');
  if (h.c34 !== null && h.c34 > h.acc + .1) t.push('C3/C4 saja lebih baik dari CSP');
  if (h.sigMatch !== null && h.sigMatch === 0) t.push('tanpa ERD kontralateral signifikan');
  if (h.acc >= h.thr) t.unshift('di atas ambang acak');
  return t.join('; ') || '–';
}
function tOne(a, mu) { var n = a.length; if (n < 3) return null; var m = mean(a), s = sd(a); if (!(s > 0)) return null; var t = (m - mu) / (s / Math.sqrt(n)), df = n - 1; return { t: t, df: df, p: ibeta(df / 2, .5, df / (df + t * t)) }; }
function rekRows() { return HIST.slice().sort(function (a, b) { return a.id.localeCompare(b.id, undefined, { numeric: true }); }); }
function rekSummary(rows) {
  var an = rows.filter(function (h) { return h.status === 'dianalisis' && h.acc !== null; }), ex = rows.length - an.length, accs = an.map(function (h) { return h.acc; });
  var above = an.filter(function (h) { return h.acc >= h.thr; }).length, items = [];
  if (!an.length) return { an: an, ex: ex, above: 0, items: ['Belum ada pasien yang selesai dianalisis.'] };
  var mn = mean(accs), s = an.length > 1 ? sd(accs) : 0, med = accs.slice().sort(function (a, b) { return a - b; })[Math.floor((accs.length - 1) / 2)];
  items.push(an.length + ' pasien dianalisis' + (ex ? ', ' + ex + ' dikeluarkan di kontrol kualitas' : '') + '. Akurasi rata-rata ' + pct(mn) + (an.length > 1 ? ' (simpangan baku ' + fmt(s * 100, 1) + ' poin, median ' + pct(med) + ')' : '') + '.');
  items.push(above + ' dari ' + an.length + ' pasien melewati ambang tebakan acak masing-masing. Pada ambang 5%, sekitar ' + fmt(an.length * .05, 1) + ' pasien diperkirakan lolos hanya karena kebetulan, jadi ' + (above <= Math.ceil(an.length * .05) ? 'jumlah itu tidak lebih banyak dari yang diharapkan secara kebetulan.' : 'jumlah yang lolos lebih banyak dari kebetulan saja, tetapi tetap periksa pasien satu per satu.'));
  var t1 = tOne(accs, .5); if (t1) items.push('Uji t satu sampel, rata-rata akurasi antar pasien vs 50%: t = ' + fmt(t1.t, 2) + ', p ' + (t1.p < 0.001 ? '< 0,001' : '= ' + fmt(t1.p, 3)) + '. ' + (t1.p < .05 ? 'Rata-rata kelompok berbeda dari tebakan acak.' : 'Rata-rata kelompok tidak dapat dibedakan dari tebakan acak.'));
  var g1 = an.filter(function (h) { return h.sigMatch !== null && h.sigMatch >= 1; }), g0 = an.filter(function (h) { return h.sigMatch !== null && h.sigMatch === 0; });
  if (g1.length >= 3 && g0.length >= 3) items.push('Pasien dengan tanda ERD kontralateral signifikan di C3/C4 (n = ' + g1.length + ') rata-rata ' + pct(mean(g1.map(function (h) { return h.acc; }))) + ', sedangkan yang tanpa tanda itu (n = ' + g0.length + ') ' + pct(mean(g0.map(function (h) { return h.acc; }))) + '. ' + (mean(g1.map(function (h) { return h.acc; })) > mean(g0.map(function (h) { return h.acc; })) + .03 ? 'Ini sejalan dengan dugaan bahwa akurasi tinggi bergantung pada ERD yang jelas.' : 'Perbedaannya kecil, jadi ERD yang terukur di C3/C4 belum menjelaskan akurasi pada kelompok ini.') + ' Jumlah pasien kecil, anggap ini petunjuk.');
  var lks = an.filter(function (h) { return h.lk !== null; }); if (lks.length) items.push('Akurasi dengan data leakage rata-rata ' + pct(mean(lks.map(function (h) { return h.lk; }))) + ' vs ' + pct(mean(lks.map(function (h) { return h.acc; }))) + ' untuk cross-validation yang benar. Selisih ini adalah gelembung dari evaluasi yang curang.');
  items.push(mn > .6 ? 'Akurasi rata-rata cukup tinggi: kemungkinan ERD kontralateral jelas pada banyak pasien.' : (mn > .55 ? 'Akurasi rata-rata sedikit di atas acak: sebagian pasien mungkin punya sinyal yang bisa dipakai, sebagian besar tidak.' : 'Akurasi rata-rata mendekati acak: pada kelompok ini imajinasi kiri dan kanan belum dapat dibedakan secara andal. Dugaan penyebab (tidak diuji di sini): lesi stroke mengubah atau menggeser ERD, imajinasi pasien akut tidak konsisten, dan hanya sekitar 40 epoch per pasien.'));
  return { an: an, ex: ex, above: above, mn: mn, s: s, items: items };
}
function renderRekap() {
  var rows = rekRows(), R = rekSummary(rows);
  stats(10, [['File tercatat', String(rows.length)], ['Dianalisis / dikeluarkan', R.an.length + ' / ' + R.ex], ['Akurasi rata-rata', R.an.length ? pct(R.mn) : '–'], ['Di atas ambang acak', R.an.length ? R.above + ' dari ' + R.an.length : '–']]);
  var svg = $('gRek'), tb = $('tbRek'), tx = $('rekTxt'); clear(svg); clear(tb); clear(tx);
  if (!rows.length) { msg(10, 'Rekap masih kosong. Proses satu file sampai tahap Evaluasi (atau sampai dikeluarkan di Kontrol kualitas), hasilnya otomatis tercatat di sini. Data simulasi tidak dicatat.', 'info'); setStatus(10, 0); return; }
  msg(10, '', ''); setStatus(10, 2);
  var rh = 22, Y0 = 26, X0 = 84, W = 520; function X(a) { return X0 + a * W; }
  svg.setAttribute('viewBox', '0 0 680 ' + (Y0 + rows.length * rh + 26));
  sv('line', { x1: X(.5), x2: X(.5), y1: Y0 - 6, y2: Y0 + rows.length * rh, class: 'ref' }, null, svg); sv('text', { x: X(.5), y: 12, 'text-anchor': 'middle' }, '50%', svg);
  [0, 1].forEach(function (a) { sv('text', { x: X(a), y: 12, 'text-anchor': 'middle' }, Math.round(a * 100) + '%', svg); });
  rows.forEach(function (h, i) {
    var y = Y0 + i * rh; sv('text', { x: X0 - 8, y: y + 13, 'text-anchor': 'end', class: 'b' }, h.id, svg);
    if (h.status !== 'dianalisis' || h.acc === null) { sv('text', { x: X0 + 4, y: y + 13 }, 'dikeluarkan (kontrol kualitas)', svg); return; }
    sv('rect', { x: X0, y: y, width: Math.max(1, h.acc * W).toFixed(1), height: 15, rx: 3, class: 'bar ' + (h.acc >= h.thr ? 'g' : (h.acc > .5 ? '' : 'e')) }, null, svg);
    sv('line', { x1: X(h.thr), x2: X(h.thr), y1: y - 2, y2: y + 17, class: 'thr' }, null, svg);
    sv('text', { x: X(Math.max(h.acc, h.thr)) + 8, y: y + 13 }, pct(h.acc), svg);
  });
  var tab = el('table', 'dt'), hd = el('tr'); ['Pasien', 'Kontrol kualitas', 'Epoch', 'Akurasi CV', '± fold', 'Ambang', 'Hasil', 'C3/C4 sesuai teori', 'Leakage', 'Catatan'].forEach(function (x) { hd.appendChild(el('th', '', x)); }); tab.appendChild(hd);
  rows.forEach(function (h) {
    var tr = el('tr'), ok = h.status === 'dianalisis' && h.acc !== null, hasil = !ok ? 'Dikeluarkan' : (h.acc >= h.thr ? 'Di atas ambang' : 'Belum melewati');
    [h.id, h.qc ? QCNAME[h.qc] : '–', ok ? h.nEp + ' / ' + h.nTot : '–', ok ? pct(h.acc) : '–', ok ? fmt(h.sd * 100, 1) : '–', ok ? pct(h.thr, 0) : '–'].forEach(function (x) { tr.appendChild(el('td', '', x)); });
    tr.appendChild(el('td', !ok ? 'fail' : (h.acc >= h.thr ? 'yes' : 'no'), hasil));
    [ok && h.nRows ? h.nMatch + ' dari ' + h.nRows : '–', ok && h.lk !== null ? pct(h.lk) : '–', rekTags(h)].forEach(function (x) { tr.appendChild(el('td', '', x)); }); tab.appendChild(tr);
  });
  var wrap = el('div'); wrap.style.overflowX = 'auto'; wrap.appendChild(tab); tb.appendChild(wrap);
  var ul = el('ul'); R.items.forEach(function (t) { ul.appendChild(el('li', '', t)); }); tx.appendChild(ul);
}
async function run10() { renderRekap(); }
function csvCell(v) { var s = v === null || v === undefined ? '' : String(v); return /[",\n;]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s; }
function rekCsv() {
  var head = ['file', 'pasien', 'status', 'kontrol_kualitas', 'epoch_dipakai', 'epoch_total', 'kanal_layak', 'kanal_total', 'akurasi_cv', 'sd_fold', 'ambang_acak', 'di_atas_ambang', 'akurasi_leakage', 'akurasi_c3c4_saja', 'c3c4_sesuai_teori', 'c3c4_signifikan', 'catatan'];
  var lines = [head.join(',')]; rekRows().forEach(function (h) { var ok = h.status === 'dianalisis' && h.acc !== null; lines.push([h.file, h.id, h.status, h.qc || '', h.nEp, h.nTot, h.nCh, h.nChTot, ok ? h.acc.toFixed(4) : '', ok ? h.sd.toFixed(4) : '', ok ? h.thr.toFixed(4) : '', ok ? (h.acc >= h.thr ? 1 : 0) : '', ok && h.lk !== null ? h.lk.toFixed(4) : '', ok && h.c34 !== null ? h.c34.toFixed(4) : '', h.nMatch === null ? '' : h.nMatch, h.nSig === null ? '' : h.nSig, rekTags(h)].map(csvCell).join(',')); });
  return lines.join('\r\n');
}
function rekSave() { if (!HIST.length) { msg(10, 'Rekap masih kosong.', 'warn'); return; } var b = new Blob(['﻿' + rekCsv()], { type: 'text/csv;charset=utf-8' }), a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = 'rekap_per_pasien.csv'; document.body.appendChild(a); a.click(); document.body.removeChild(a); setTimeout(function () { URL.revokeObjectURL(a.href); }, 2000); }
function rekCopy() {
  if (!HIST.length) { msg(10, 'Rekap masih kosong.', 'warn'); return; } var R = rekSummary(rekRows()), txt = 'REKAP PER PASIEN\n' + R.items.map(function (t) { return '- ' + t; }).join('\n') + '\n';
  function fb() { var ta = document.createElement('textarea'); ta.value = txt; document.body.appendChild(ta); ta.select(); try { document.execCommand('copy'); msg(10, 'Ringkasan disalin.', 'ok'); } catch (e) { msg(10, 'Gagal menyalin.', 'err'); } document.body.removeChild(ta); }
  if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(txt).then(function () { msg(10, 'Ringkasan disalin.', 'ok'); }, fb); else fb();
}
function rekClear() { if (!HIST.length) return; if (!window.confirm('Hapus semua rekap pasien? Tindakan ini tidak bisa dibatalkan.')) return; HIST = []; histSave(); renderRekap(); }
histLoad();

/* ---------- jalankan semua ---------- */
async function runAll() {
  if (busy) return; if (!S.sig) { go(0); msg(0, 'Unggah berkas atau pakai data simulasi dulu, lalu jalankan semua tahap.', 'warn'); return; }
  var fns = [null, run1, run2, run3, function () { return run4(false); }, run5, run6, run7, run8, run9, run10];
  for (var q = 1; q < ORDER.length; q++) { var i = ORDER[q]; go(i); await fns[i](); if (S.status[i] !== 2) return; await sleep(500); }
}
function resetAll() { if (busy) return; EV = { text: null, name: '' }; evInfo(); fresh(); ['g1', 'g2a', 'g2b', 'g2c', 'g3a', 'g3b', 'g4a', 'g4b', 'g4c', 'g5a', 'cm5', 'g6a', 'g6b', 'cm6', 'gPsd', 'gErd', 'tbC34', 'gCvMap', 'tbQc', 'concl', 'k0', 'k1', 'k2', 'k3', 'k4', 'k5', 'k6', 'k8', 'k9'].forEach(function (id) { clear($(id)); }); $('conclCard').style.display = 'none'; $('chCard').style.display = 'none'; $('viewCard').style.display = 'none'; for (var i = 0; i < NST; i++) { msg(i, '', ''); prog(i, 0, i ? 'Belum dijalankan' : 'Menunggu data'); } $('n6').textContent = ''; $('log').textContent = ''; go(0); summary(); }

/* ---------- pasang kejadian ---------- */
$('fileIn').addEventListener('change', function (e) { handleFiles(Array.prototype.slice.call(e.target.files)); e.target.value = ''; });
var dz = $('drop'); ['dragenter', 'dragover'].forEach(function (n) { dz.addEventListener(n, function (e) { e.preventDefault(); dz.classList.add('over'); }); }); ['dragleave', 'drop'].forEach(function (n) { dz.addEventListener(n, function (e) { e.preventDefault(); dz.classList.remove('over'); }); });
dz.addEventListener('drop', function (e) { handleFiles(Array.prototype.slice.call(e.dataTransfer.files)); });
window.addEventListener('dragover', function (e) { e.preventDefault(); }); window.addEventListener('drop', function (e) { e.preventDefault(); });
$('bSim').addEventListener('click', useSim);
$('simErd').addEventListener('input', function () { $('simErdV').textContent = this.value; }); $('simNoise').addEventListener('input', function () { $('simNoiseV').textContent = this.value; });
['selA', 'selB'].forEach(function (id) { $(id).addEventListener('change', drawRaw); });
$('tStart').addEventListener('input', function () { $('tStartV').textContent = this.value; drawRaw(); });
$('selP').addEventListener('change', function () { drawPair(); drawPsd(); }); $('tStart2').addEventListener('input', function () { $('tStart2V').textContent = this.value; drawPair(); });
$('pTest').addEventListener('input', function () { $('pTestV').textContent = this.value; });
$('r9').addEventListener('click', run9); $('rCsv').addEventListener('click', rekSave); $('rCopy').addEventListener('click', rekCopy); $('rClear').addEventListener('click', rekClear); $('pCode').addEventListener('input', evInfo); $('pMap').addEventListener('change', evInfo);
$('r8').addEventListener('click', run8); $('r6').addEventListener('click', run6); $('r7').addEventListener('click', run7); $('cCopy').addEventListener('click', copyConcl); $('cSave').addEventListener('click', saveConcl);
$('r1').addEventListener('click', run1); $('r2').addEventListener('click', run2); $('r3').addEventListener('click', run3); $('r4').addEventListener('click', function () { run4(false); }); $('r4b').addEventListener('click', function () { run4(true); }); $('r5').addEventListener('click', run5);
$('runAll').addEventListener('click', runAll); $('reset').addEventListener('click', resetAll);
$('pMode').addEventListener('change', function () { if (S.cspAll) { var hs = $('g4c'); clear(hs); var arr = $('pMode').value === 'A' ? S.cspAll.csp.A : S.cspAll.csp.W, N = S.N; drawHead(hs, 170, 160, 100, Array.from(arr[0]), S.names, 'Komponen pertama (kuat saat kanan)'); drawHead(hs, 510, 160, 100, Array.from(arr[N - 1]), S.names, 'Komponen terakhir (kuat saat kiri)'); } });
[['n0', 1], ['n1', 2], ['n2', 9], ['n9', 6], ['nAn', 3], ['nKs', 10], ['n3', 4], ['n4', 8], ['nCv', 5], ['nEv', 7]].forEach(function (x) { $(x[0]).addEventListener('click', function () { go(x[1]); }); });
[['b1', 0], ['b2', 1], ['b9', 2], ['b6', 9], ['bRk', 7], ['b3', 6], ['b4', 3], ['b8', 4], ['b5', 8], ['b7', 5]].forEach(function (x) { $(x[0]).addEventListener('click', function () { go(x[1]); }); });
renderSteps(); summary();

/* untuk pengujian */
window.__app = { S: function () { return S; }, handleBuf: function (buf, name) { afterLoad(C.parseEdf(buf), name); }, handleEvents: function (t, n) { EV.text = t; EV.name = n; evInfo(); if (S.sig) $('pSrc').value = 'file'; }, useSim: useSim, run: [null, run1, run2, run3, function () { return run4(false); }, run5, run6, run7, run8, run9, run10], hist: function () { return HIST; }, rekCsv: rekCsv, runAll: runAll, welchT: welchT, concl: function () { return S.conclText; }, isBusy: function () { return busy; } };
})();
</script>
</body>
</html>
