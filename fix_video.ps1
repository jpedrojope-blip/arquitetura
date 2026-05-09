$path = 'c:\Users\Pichau\OneDrive\Desktop\portifolio1\index.html'
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$pattern = 'src="data:video/mp4;base64,[^"]*"'
$replacement = 'src="./house-build.mp4"'

$newContent = [regex]::Replace($content, $pattern, $replacement)

if ($content -eq $newContent) {
    Write-Host 'PATTERN NOT FOUND with double quotes'
} else {
    $changed = ($content.Length - $newContent.Length)
    Write-Host "Replaced! Reduced by $changed bytes"
    [System.IO.File]::WriteAllText($path, $newContent, [System.Text.Encoding]::UTF8)
    Write-Host 'Saved!'
}
