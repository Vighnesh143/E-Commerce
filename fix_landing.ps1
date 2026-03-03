$filePath = "c:/Users/Vighnesh/OneDrive/Documents/CT-Support/crescenttechnoservee/crescenttechnoservee/src/LandingPage.jsx"
$content = Get-Content $filePath -Raw

# Replace the pattern: </div></div><div>{/* Review Modal 
# with: </div>{/* Review Modal 
$pattern = '(</div>\s*</div>\s*<div>\s*\{\{/\* Review Modal)'
$replacement = '</div>' + "`n" + '        {/* Review Modal}'
$content = $content -replace $pattern, $replacement

Set-Content $filePath -Value $content -NoNewline -Encoding UTF8
Write-Host "Fixed!"
