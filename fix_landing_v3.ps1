$filePath = "c:/Users/Vighnesh/OneDrive/Documents/CT-Support/crescenttechnoservee/crescenttechnoservee/src/LandingPage.jsx"
$lines = Get-Content $filePath

# Find the line with {/* Review Modal */}
$modalLineIndex = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '\{\{/\* Review Modal') {
        $modalLineIndex = $i
        break
    }
}

if ($modalLineIndex -gt 0) {
    # Find the line just before the comment
    $prevLine = $lines[$modalLineIndex - 1].Trim()
    
    # If the previous line is </div>, keep it; otherwise add it
    if ($prevLine -ne '</div>') {
        # We need to add one </div> before the comment
        $lines[$modalLineIndex - 1] = '        </div>'
    }
    
    # Now check if we have too many </div> before this
    # Count consecutive </div> lines before the comment
    $divCount = 0
    for ($i = $modalLineIndex - 1; $i -ge 0; $i--) {
        if ($lines[$i].Trim() -eq '</div>') {
            $divCount++
        } else {
            break
        }
    }
    
    # If we have more than 1 </div>, remove extras
    if ($divCount -gt 1) {
        # Keep only 1 </div>
        $newPrevLines = @()
        for ($i = 0; $i -lt $modalLineIndex - 1; $i++) {
            $newPrevLines += $lines[$i]
        }
        $newPrevLines += '        </div>'
        for ($i = $modalLineIndex; $i -lt $lines.Count; $i++) {
            $newPrevLines += $lines[$i]
        }
        $lines = $newPrevLines
    }
}

Set-Content $filePath -Value $lines -NoNewline -Encoding UTF8
Write-Host "Fixed! Modal line: $modalLineIndex"
