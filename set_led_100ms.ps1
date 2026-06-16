# 打开串口 COM10，发送 led_interval 100 命令
$port = new-Object System.IO.Ports.SerialPort "COM10", 115200, None, 8, One
$port.Open()
Write-Host "已打开 COM10 (115200 baud)"
Start-Sleep -Milliseconds 1000

$port.WriteLine("led_interval 100")
Write-Host "已发送: led_interval 100"
Start-Sleep -Milliseconds 500

# 读取返回
$data = $port.ReadExisting()
if ($data) { Write-Host "  <- $data" }

$port.Close()
Write-Host "完成"
