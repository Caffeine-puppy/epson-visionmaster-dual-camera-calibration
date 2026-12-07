Function main
	
	SetRobotSpeed(0, 50)
	ConfigTcpIp
	Go Photo '下视觉拍照位为待机位	
	
	Real RunMode
	RunMode = 3        '测试时修改
	Do
		Select RunMode  'RunMode = 1 上视觉自动标定，RunMode = 2 下视觉自动标定，RunMode = 3 自动运行程序
			Case 1
				AutoUpCalib
			Case 2
				AutoDownCalib
			Case 3
				AutoShop
		Send
	Loop
Fend
Function AutoShop
	On Line_Find_Next, 0.2    '打开传送带
	Wait Sw(CNV_Sensor) = On  '等待感应信号
	
	SendDataToCamera("T1")    '感应到物料后触发上相机拍照
	Flag:
	RecieveDataFormCamera     '解析相机返回的数据
	
	If Result$ = "T1" Then
		' 取料动作
		PickHigh = XY(NowX, NowY, CZ(PickHigh), NowU, 0, 180)
		Pick = XY(NowX, NowY, CZ(Pick), NowU, 0, 180)
		Go PickHigh
		On Suc 'open真空
        Move Pick
        Move PickHigh +Z(-35)
		Move PickHigh
		Go Photo
		Pause
		SendDataToCamera("T2")
		GoTo Flag
	ElseIf Result$ = "T2" Then
		Go PlaceHigh +X(NowX) +Y(NowY) +U(NowU)
		Move PlaceHigh +X(NowX) +Y(NowY) +U(NowU) +Z(-45)
		Off Suc '关闭真空
		Move PlaceHigh +X(NowX) +Y(NowY) +U(NowU)
		Go Photo
		On Suc
	EndIf
Fend


