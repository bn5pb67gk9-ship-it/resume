$url = "https://bn5pb67gk9-ship-it.github.io/resume/"
try {
    $r = Invoke-WebRequest -Uri $url -UseBasicParsing
    Write-Output "Status: $($r.StatusCode)"
    Write-Output "Length: $($r.Content.Length)"
    Write-Output "has widget js: $($r.Content.Contains('ai-avatar-widget.js'))"
    Write-Output "has widget css: $($r.Content.Contains('ai-avatar-widget.css'))"
} catch {
    Write-Output "Error: $_"
}

$cssUrl = "https://bn5pb67gk9-ship-it.github.io/resume/ai-avatar-widget.css"
try {
    $rcss = Invoke-WebRequest -Uri $cssUrl -UseBasicParsing
    Write-Output "CSS Status: $($rcss.StatusCode)"
} catch {
    Write-Output "CSS Error: $_"
}

$jsUrl = "https://bn5pb67gk9-ship-it.github.io/resume/ai-avatar-widget.js"
try {
    $rjs = Invoke-WebRequest -Uri $jsUrl -UseBasicParsing
    Write-Output "JS Status: $($rjs.StatusCode)"
} catch {
    Write-Output "JS Error: $_"
}
