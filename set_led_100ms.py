"""
打开串口 COM10，发送 led_interval 100 命令设置 LED 闪烁为 100ms
"""
import serial
import time

PORT = "COM10"
BAUD = 115200

try:
    ser = serial.Serial(PORT, BAUD, timeout=2)
    print(f"已打开 {PORT} ({BAUD} baud)")

    # 等一会让板子启动完成
    time.sleep(1)

    # 发送命令
    cmd = "led_interval 10000\r\n"
    ser.write(cmd.encode())
    print(f"已发送: {cmd.strip()}")

    # 读取返回信息
    time.sleep(0.5)
    while ser.in_waiting:
        line = ser.readline().decode(errors='ignore').strip()
        if line:
            print(f"  <- {line}")

    ser.close()
    print("完成")

except serial.SerialException as e:
    print(f"错误: {e}")
    print("请检查：")
    print("  1. COM10 是否正确（可在设备管理器中查看）")
    print("  2. 串口是否被其他程序占用")
    print("  3. 波特率是否为 115200")
except Exception as e:
    print(f"错误: {e}")
