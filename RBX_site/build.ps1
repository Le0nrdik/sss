# build.ps1 — генерит Memories.html из всех картинок в .\img
$imgDir = Join-Path $PSScriptRoot 'img'
$files = Get-ChildItem -Path $imgDir -Include *.jpg,*.jpeg,*.png,*.webp,*.gif -File -Recurse |
         Sort-Object Name  # или LastWriteTime, если хочешь по дате

$cards = foreach ($f in $files) {
  $rel = 'img/' + ($f.FullName.Substring($imgDir.Length + 1) -replace '\\','/')
  "<div class='card'><img src='$rel' alt='' loading='lazy'></div>"
}

$html = @"
<!doctype html>
<html lang="ru">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>RBX — лента воспоминаний</title>
<style>
  :root{
    --bg1:#1a2a6c; --bg2:#b21f1f; --bg3:#fdbb2d;
    --pink:#ff6fb2; --pink2:#ff9fd0; --shadow:rgba(0,0,0,.25);
  }
  html,body{height:100%}
  body{
    margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Inter,Arial;
    background: linear-gradient(180deg,var(--bg1),var(--bg2),var(--bg3)) fixed;
    background-attachment: fixed;
    color:#fff;
  }
  header{
    position:sticky; top:0; z-index:5;
    backdrop-filter:saturate(140%) blur(6px);
    background:linear-gradient(90deg,rgba(0,0,0,.35),rgba(0,0,0,.15));
    border-bottom:1px solid rgba(255,255,255,.15);
  }
  h1{margin:0; padding:16px 20px; font-size:clamp(18px,2.6vw,28px); letter-spacing:.4px}
  main{
    padding:22px clamp(10px,4vw,28px) 60px;
    display:grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap:18px;
  }
  .card{
    background: linear-gradient(180deg,rgba(255,255,255,.06),rgba(255,255,255,.02));
    border-radius:16px; padding:10px;
    box-shadow:0 10px 20px var(--shadow), inset 0 0 0 2px rgba(255,255,255,.06);
    border:2px solid transparent;
    background-image:
      linear-gradient(#0000,#0000),
      linear-gradient(135deg,var(--pink),var(--pink2));
    background-origin: border-box;
    background-clip: padding-box, border-box;
    transition:transform .15s ease, box-shadow .2s ease;
  }
  .card:hover{ transform:translateY(-4px); box-shadow:0 16px 28px var(--shadow) }
  .card img{
    width:100%; height:auto; display:block;
    border-radius:12px; aspect-ratio: 1 / 1; object-fit: cover;
    box-shadow: inset 0 0 0 1px rgba(255,255,255,.08);
    user-select:none;
  }
  @media (min-width:1200px){ main{ gap:22px } }
</style>
</head>
<body>
<header><h1>RBX — лента воспоминаний</h1></header>
<main>
$($cards -join "`n")
</main>
</body>
</html>
"@

Set-Content -Path (Join-Path $PSScriptRoot 'Memories.html') -Value $html -Encoding UTF8
Write-Host "Готово: Memories.html создан." -ForegroundColor Green