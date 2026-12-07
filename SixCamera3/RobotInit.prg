Function SetRobotSpeed(PowerMode As Integer, MySpeed As Integer)
	Motor On ' 上电
	
	If PowerMode = 1 Then
		Power High
	Else
		Power Low
	EndIf
	
	If MySpeed >= 100 Then
		MySpeed = 100
		
		'控制go速度 
		Speed MySpeed
		Accel MySpeed, MySpeed
		
		'控制Move速度
		SpeedS 2000 / 100 * MySpeed
		AccelS 15000 / 100 * MySpeed, 15000 / 100 * MySpeed
	EndIf
Fend
