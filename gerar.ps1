# Gera o user.css do tema Frutiger Aero: junta o user.base.css com o wallpaper
# da pasta assets embutido em base64 (o Spicetify não copia a pasta assets
# para dentro do Spotify, então um url("assets/...") não funcionaria).
# O JPEG é embutido como está: use um arquivo de até ~750 KB para o user.css
# não ficar pesado.
#
# Para trocar o wallpaper: substitua assets\wallpaper.jpg e rode:
#   powershell -File gerar.ps1 ; spicetify apply
$t = $PSScriptRoot
$b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$t\assets\wallpaper.jpg"))

$out = [IO.File]::ReadAllText("$t\user.base.css", [Text.Encoding]::UTF8)
$out += "`n/* ===== Wallpaper embutido (gerado pelo gerar.ps1, não editar) ===== */`n"
$out += ":root {`n  --fa-wallpaper: url(`"data:image/jpeg;base64,$b64`");`n}`n"
[IO.File]::WriteAllText("$t\user.css", $out, (New-Object Text.UTF8Encoding $false))
"user.css gerado ($([math]::Round((Get-Item "$t\user.css").Length/1KB)) KB)"
