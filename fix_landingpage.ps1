$filePath = "c:/Users/Vighnesh/OneDrive/Documents/CT-Support/crescenttechnoservee/crescenttechnoservee/src/LandingPage.jsx"
$content = Get-Content $filePath -Raw
$content = $content -replace '(</div>\s*</div>\s*\n\s*\{\{/\* Review Modal)', ('</div>' + "`n" + '        {/* Review Modal}')
Set-Content $filePath -Value $content -NoNewline
Write-Host "File fixed"
