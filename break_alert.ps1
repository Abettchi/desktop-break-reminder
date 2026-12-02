Add-Type -AssemblyName System.Windows.Forms

$hour = (Get-Date).Hour

if ($hour -eq 10) {
    $title = "10:00 午前の休憩タイム"
    $message = "10時になりました！`n一旦手を止めて、背伸びや水分補給をしましょう。"
} elseif ($hour -eq 12) {
    $title = "12:00 お昼休憩のお知らせ"
    $message = "12時になりました！`n午前中の作業はここまでにして、しっかりお昼ご飯を食べましょう。"
} elseif ($hour -eq 15) {
    $title = "15:00 午後の休憩タイム"
    $message = "15時になりました！`n脳のメモリをリフレッシュするため、10分間目を閉じて休憩しましょう。"
} else {
    $title = "休憩タイムのお知らせ"
    $message = "作業お疲れさまです！`n少し休憩してリフレッシュしましょう。"
}

[System.Windows.Forms.MessageBox]::Show(
    $message,
    $title,
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information,
    [System.Windows.Forms.MessageBoxDefaultButton]::Button1,
    [System.Windows.Forms.MessageBoxOptions]::DefaultDesktopOnly
)