# 基于 VisionMaster 的爱普生六轴机器人双相机十二点标定与视觉引导取放系统

本工程由 VisionMaster 视觉方案和 Epson RC+ 机器人控制工程组成，包含上、下相机的十二点自动标定，以及爱普生六轴机械臂的视觉引导取放流程。机器人通过 TCP 向 VisionMaster 发送拍照指令，并根据视觉端返回的 X、Y 和 U（旋转角）执行取料和放置补偿。

## 工作流程

- **双相机标定**：上、下相机分别采集 12 组机器人位姿。前 9 组覆盖 X/Y 平面的 3×3 网格，后 3 组在中心位置采集不同的 U 角度。机器人分别以 `C1` 和 `C2` 触发上、下相机，并随指令发送当前 X、Y、U。
- **上相机定位取料**：输送带传感器检测到物料后，机器人发送 `T1`。上相机定位工件，机器人使用返回的位姿进行真空抓取。
- **下相机校正放置**：取料后，机器人到达下相机拍照位。调试暂停恢复后发送 `T2`，并根据视觉端返回的 X、Y、U 偏差调整放置位姿。

## 工程文件

| 文件 | 用途 |
| --- | --- |
| [六轴实操_V4.4.0.sol](六轴实操_V4.4.0.sol) | VisionMaster 工程，包含双相机、标定、定位及通信流程 |
| [SixCamera3/SixCamera3.sprj](SixCamera3/SixCamera3.sprj) | Epson RC+ 机器人工程入口 |
| [SixCamera3/Main.prg](SixCamera3/Main.prg) | 运行模式、输送带检测及取放流程 |
| [SixCamera3/CalibInit.prg](SixCamera3/CalibInit.prg) | 上、下相机的十二点采集程序 |
| [SixCamera3/TcpIpInit.prg](SixCamera3/TcpIpInit.prg) | TCP 客户端、拍照触发及返回数据解析 |
| [SixCamera3/RobotInit.prg](SixCamera3/RobotInit.prg) | 机器人上电、功率及速度初始化 |
| [SixCamera3/robot1.pts](SixCamera3/robot1.pts) · [SixCamera3/IOLabels.dat](SixCamera3/IOLabels.dat) | 机器人示教点位及 I/O 标签 |

## 调试与运行

1. 在 VisionMaster 中打开 `.sol` 文件，在 Epson RC+ 中打开 `SixCamera3.sprj`。`.prg` 文件中的中文注释使用 GBK 编码。
2. 根据设备配置核对相机绑定、TCP 服务地址和端口，以及机器人示教点位、输送带传感器和真空吸盘 I/O。示教点位和运动参数需按实际工位核对，先在模拟器或低速示教模式下验证路径。
3. 在 `Main.prg` 中将 `RunMode` 分别设为 `1` 和 `2` 运行上、下相机标定。两个模式共用采集计数 `cnt`，每次标定应从计数为 `0` 的状态启动。
4. 将 `RunMode` 设为 `3` 调试视觉取放。当前版本在取料后、触发下相机前保留了 `Pause`，恢复程序后继续拍照和放置。视觉端返回 `NG` 时，机器人程序也会暂停。
