$filePath = "c:/Users/Vighnesh/OneDrive/Documents/CT-Support/crescenttechnoservee/crescenttechnoservee/src/LandingPage.jsx"
$content = Get-Content $filePath -Raw

# Replace 3 closing divs with 2 before {/* Review Modal */}
$pattern = '\s*</div>\s*</div>\s*</div>\s*\n\s*\{\{/\* Review Modal'
$replacement = '        </div>' + "`n" + '        {/* Review Modal}'
$content = $content -replace $pattern, $replacement

Set-Content $filePath -Value $content -NoNewline -Encoding UTF8
Write-Host "Fixed successfully!"
