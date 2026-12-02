Add-Type -AssemblyName System.Windows.Forms

$now = Get-Date -Format "HH:mm"

if ($now -eq "12:00") {
    $title = "お昼休憩のお知らせ"
    $message = "12:00になりました。お昼ごはんを食べてしっかりリフレッシュしましょう！"
}
else {
    $title = "休憩タイムのお知らせ"
    $message = "作業お疲れさまです！`n少し休憩してリフレッシュしましょう。"
}

[System.Windows.Forms.MessageBox]::Show($message, $title, "OK", "Information")