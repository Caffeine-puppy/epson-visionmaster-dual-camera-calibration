' TCP配置初始化
Function ConfigTcpIp
	SetNet #201, "192.168.0.254", 5000, CRLF, NONE, 0
	OpenNet #201 As Client
	WaitNet #201
	Print "Connect OK"  '验证通讯
Fend
' 发送数据给VM
Function SendDataToCamera(data$ As String)
	Print #201, data$
Fend
Global String Result$
Global Real NowX, NowY, NowU

' 接收相机数据
Function RecieveDataFormCamera
	String Tocks$(9)
	String Data$
	Print "等待接收"
	Do
		If ChkNet(201) > 0 Then
			Read #201, data$, ChkNet(201)
			Print "查看接收数据 = ", data$
			ParseStr data$, Tocks$(), ","
			Result$ = Tocks$(0)       ' 数组第0位标志拍照是否OK
			
			If Result$ = "NG" Then
				Print "拍照异常"
				Pause
			Else
				NowX = Val(Tocks$(1))  '机器人坐标X
				NowY = Val(Tocks$(2))
				NowU = Val(Tocks$(3))
				Print "NowX =", NowX, "NowY =", NowY, "NowU =", NowU
			EndIf
		Exit Do
		EndIf
	Loop
Fend
' 触发上视觉拍照
Function TriggerUpPhoto
	String data$
	data$ = "C1" + "," + Str$(CX(Here)) + "," + Str$(CY(Here)) + "," + Str$(CU(Here)) + ","
	SendDataToCamera(data$)
	RecieveDataFormCamera
Fend
' 触发下视觉拍照
Function TriggerDownPhoto
	String data$
	data$ = "C2" + "," + Str$(CX(Here)) + "," + Str$(CY(Here)) + "," + Str$(CU(Here)) + ","
	SendDataToCamera(data$)
	RecieveDataFormCamera
Fend


