$commits = Invoke-RestMethod -Uri 'https://api.github.com/repos/bn5pb67gk9-ship-it/resume/commits' -Headers @{'User-Agent'='PowerShell'}
foreach ($c in $commits) {
    Write-Output "=== Commit: $($c.sha) | Date: $($c.commit.committer.date) | Message: $($c.commit.message) ==="
    $detail = Invoke-RestMethod -Uri "https://api.github.com/repos/bn5pb67gk9-ship-it/resume/commits/$($c.sha)" -Headers @{'User-Agent'='PowerShell'}
    foreach ($f in $detail.files) {
        Write-Output "   $($f.filename) ($($f.status))"
    }
}
