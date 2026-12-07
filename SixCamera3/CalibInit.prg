Real cnt
Function AutoUpCalib
	Real MyX, MyY, MyU
	TempPos = BiaoDing
	
	If cnt < 12 Then
		cnt = cnt + 1
		Select cnt
			Case 1
				MyX = 20; MyY = 20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 2
				MyX = 20; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 3
				MyX = 20; MyY = -20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 4
				MyX = 0; MyY = -20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 5
				MyX = 0; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 6
				MyX = 0; MyY = 20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 7
				MyX = -20; MyY = 20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 8
				MyX = -20; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 9
				MyX = -20; MyY = -20; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 10
				MyX = 0; MyY = 0; MyU = -20
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 11
				MyX = 0; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
			Case 12
				MyX = 0; MyY = 0; MyU = 20
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerUpPhoto
		Send
		
	EndIf
Fend
Function AutoDownCalib
	Real MyX, MyY, MyU
	TempPos = photo
	
	If cnt < 12 Then
		cnt = cnt + 1
		Select cnt
			Case 1
				MyX = 15; MyY = 15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 2
				MyX = 15; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 3
				MyX = 15; MyY = -15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 4
				MyX = 0; MyY = -15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 5
				MyX = 0; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 6
				MyX = 0; MyY = 15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 7
				MyX = -15; MyY = 15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 8
				MyX = -15; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 9
				MyX = -15; MyY = -15; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 10
				MyX = 0; MyY = 0; MyU = -15
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 11
				MyX = 0; MyY = 0; MyU = 0
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
			Case 12
				MyX = 0; MyY = 0; MyU = 15
				Go TempPos +X(MyX) +Y(MyY) +U(MyU)
				TriggerDownPhoto
				
		Send
		
	EndIf
Fend
