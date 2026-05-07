   10REM MARSLANDER
   20REM Electron Introductory Cassette
   30REM Author J.M.
   40 
   50ONERRORRUN
   60IFM%=1234THEN70ELSEIFM%=5678THEN80ELSEMODE5:VDU19,3,4;0;:COLOUR2:PRINTTAB(0,5)"Does your cassette"''"recorder have motor"''"control (Y/N)?";:IF(GETAND&DF)=ASC"Y"THENM%=5678:GOTO80ELSEM%=1234
   70SOUND1,-15,121,60:MODE5:VDU19,3,4;0;:COLOUR1:PRINTTAB(8,9)"STOP";:COLOUR3:PRINTTAB(6,13)"the tape":COLOUR2:PRINTTAB(4,25)"Press SPACE"TAB(4,27)"to continue":REPEATUNTILGET=32:SOUND&11,0,0,0
   80ONERRORCLEAR:GOTO90
   90DIM MAP 255,BLOCK 8
  100osword=&FFF1
  110PROCINITDBL
  120MODE4:PROCOFF:PROCDBL("Mars Lander",12):PROCWAIT
  130MODE4:PROCOFF:PROCinstructions
  140CLEAR
  150MODE 1
  160PROCdefine
  170REM All definitions
  180ON ERROR GOTO 1890
  190PROCmars
  200REM Draw surface of Mars
  210REPEAT
  220IF airbourne% THEN PROCrotate
  230REM Check the rotate keys (Z and X)
  240PROCspaceship(X%,Y,Z%)
  250REM Plot new position of spacecraft
  260IF airbourne% THEN IF POINT(X%+8,Y-30)=1 OR POINT(X%+24,Y-30)=1 THEN PROCland
  270REM Touchdown on Mars (when feet go red)
  280IF INKEY(-99) THEN PROCrocket(Z%)
  290REM Fire rocket-motor when space-bar is pressed
  300PROCposition
  310REM Calculate position of spacecraft
  320UNTIL X%<0 OR X%>1270
  330REM Prevent spacecraft from going off screen
  340IF X%<0 THEN X%=1270 ELSE X%=0
  350GOTO 210
  360 
  370DEF PROCdefine
  380REM Turn off auto-repeat. Define text window, characters, and variables
  390*FX11,0
  400VDU28,0,18,36,6
  410VDU23,224,8,20,62,34,34,62,8,20
  420VDU23,225,0,0,60,166,69,166,60,0
  430VDU23,226,20,8,62,34,34,62,20,8
  440VDU23,227,0,0,60,101,162,101,60,0
  450VDU23,228,255,255,255,255,255,255,255,255
  460VDU23,229,0,0,0,0,0,66,102,255
  470VDU5
  480X%=RND(1100)+90:Y=RND(500)+460:Z%=RND(4):VY%=RND(100)-50:VX%=(RND(33)-17)*15:fuel%=100:score%=0:site%=0:newsite%=0:airbourne%=TRUE:roll%=FALSE
  490ENDPROC
  500 
  510DEF PROCmars
  520REM Draw a random Martian surface
  530GCOL0,1
  540LOCAL x%,y%
  550REPEAT
  560x%=x%+RND(100):y%=RND(300)
  570PLOT85,x%,y%:PLOT85,x%,0
  580x%=x%+RND(60)
  590PLOT85,x%,y%:PLOT85,x%,0
  600UNTIL x%>1280
  610ENDPROC
  620 
  630DEF PROCposition
  640REM Calculate new position of spacecraft
  650IF airbourne% THEN VY%=VY%+2 ELSE IF POINT(X%+8,Y-30)=0 AND POINT(X%+24,Y-30)=0 THEN airbourne%=TRUE
  660X%=X%+VX%/5:Y=Y-VY%/5
  670IF Y<25 THEN PROCspaceship(X%,30,Z%):PROCland
  680ENDPROC
  690 
  700DEF PROCrotate
  710REM If X has been pressed then turn 90 degrees clockwise
  720REM If Z has been pressed then turn 90 degrees anti-clockwise
  730left_right$=CHR$(&DF AND INKEY0)
  740IF left_right$="X" THEN Z%=Z% MOD 4 +1 ELSE IF left_right$="Z" THEN Z%=(Z%+2) MOD 4 +1
  750IF roll% THEN Z%=RND(4)
  760ENDPROC
  770 
  780DEF PROCspaceship(range%,height,direction%)
  790REM Delete spacecraft at old position and plot it at new one
  800GCOL2,1
  810VDU8,228
  820MOVE range%,height
  830GCOL1,2
  840VDU(223+direction%)
  850ENDPROC
  860 
  870DEF PROCrocket(direction%)
  880REM If there is any fuel then fire rocket-motor and make sound
  890IF fuel% THEN fuel%=fuel%-1 ELSE ENDPROC
  900IF fuel%=29 THEN SOUND 1,-1,60,10 ELSE SOUND 0,-1,4,6
  910ON direction% GOTO 920,930,940,950
  920VY%=VY%-10:ENDPROC
  930VX%=VX%+15:ENDPROC
  940VY%=VY%+20:ENDPROC
  950VX%=VX%-15:ENDPROC
  960 
  970DEF PROCland
  980REM Test for flat surface, attitude, and speed on landing
  990REM If these are all good then set a distance for next landing
 1000speed%=SQR(VX%^2+VY%^2)
 1010IF POINT(X%+8,Y-30) EOR POINT(X%+24,Y-30) THEN PROCroll:ENDPROC
 1020VDU4
 1030IF roll% OR Z%>1 OR Y<25 THEN PROCcrash
 1040IF speed%<10 THEN PRINT"PERFECT LANDING"''ELSE IF speed%<30 THEN PRINT"SAFE LANDING"''ELSE IF speed%<50 THEN PRINT"BUMPY LANDING"''ELSE PROCcrash
 1050IF ABS(X%-site%)<newsite% OR X%-site%+1280<newsite% OR site%-X%+1280<newsite% THEN PRINT"but not far enough !!!!!!"':GOTO 1070
 1060fuel%=fuel%+30:newsite%=RND(400)+50:score%=score%+INT(50/(speed%+.1))*10
 1070IF fuel% THEN VX%=0:VY%=0:site%=X%:airbourne%=FALSE ELSE PRINT"and you ran out of fuel"':PROCWAIT:GOTO140
 1080PRINT"You must now fly to another"'"landing site at least"'"this far ";
 1090PRINT STRING$(newsite%/30,"_");
 1100PRINT" away"''"Your fuel load is ";fuel%;'"Your score is ";score%
 1110IF INKEY(-99) THEN GOTO 1110 ELSE REPEAT UNTIL INKEY(-99)
 1120CLS:VDU5
 1130ENDPROC
 1140 
 1150DEF PROCroll
 1160REM Topple the spacecraft and make sound
 1170IF NOT roll% THEN roll%=TRUE:fuel%=0:*FX21,4
 1180SOUND 0,-1,5,3
 1190IF POINT(X%+8,Y-30) THEN Z%=Z% MOD 4 +1:VX%=speed%/2 ELSE Z%=(Z%+2) MOD 4 +1:VX%=-speed%/2
 1200ENDPROC
 1210 
 1220DEF PROCcrash
 1230REM Print score and details of  crash; make sound and re-run program
 1240*FX21,4
 1250SOUND0,-10,6,20
 1260VDU5,127,229,4
 1270PRINT"You score ";score%''"You hit the ground at ";speed%;"m/s"''
 1280PROCWAIT
 1290GOTO140
 1300ENDPROC
 1310 
 1320DEF PROCinstructions
 1330PRINT''''SPC3"The  object  of  this game is to"
 1340PRINTSPC3"land your spaceship successfully"
 1350PRINTSPC3"on a flat section  of the planet"
 1360PRINTSPC3"Mars."'
 1370PRINTSPC3"To control your ship, use:-"'
 1380PRINTSPC10"Z - Rotate left"
 1390PRINTSPC10"X - Rotate right"
 1400PRINTSPC6"SPACE - Thrust"'
 1410PRINTSPC3"Your  speed  on  landing must be"
 1420PRINTSPC3"below  50m/s  to avoid  a crash,"
 1430PRINTSPC3"and your fuel is limited."'
 1440PRINTSPC3"A  note  will sound when you are"
 1450PRINTSPC3"about to run out."'
 1460PRINTSPC3"If  you  land  successfully, you"
 1470PRINTSPC3"will  be  asked  to take off and"
 1480PRINTSPC3"land  again,  a certain distance"
 1490PRINTSPC3"away."'
 1500PROCSPACE
 1510ENDPROC
 1520 
 1530DEFPROCWAIT
 1540*FX15,1
 1550NOW=TIME
 1560REPEAT
 1570A%=INKEY0
 1580UNTIL(A%<>-1 AND A%<>ASC" ")OR TIME-NOW>500
 1590ENDPROC
 1600 
 1610DEFPROCSPACE
 1620PROCCEN("Press SPACE BAR to continue",30)
 1630*FX15,1
 1640REPEATUNTILGET=32
 1650ENDPROC
 1660 
 1670DEFPROCCEN(A$,y%) PRINTTAB(19-LENA$/2,y%)A$;:ENDPROC
 1680 
 1690DEFPROCOFF VDU23,1,0;0;0;0;:ENDPROC
 1700 
 1710DEFFNYN
 1720Y%=FALSE
 1730X%=GET
 1740X%=X%AND&DF:IF INSTR("YN",CHR$X%)=0 THEN 1730
 1750ANS%=(X%=ASC"Y")
 1760Y%=TRUE
 1770VDU X%,8
 1780=ANS%
 1790 
 1800DEFPROCINITDBL $MAP=STRING$(255,CHR$0):MAP?255=0:CHARPTR=224:ENDPROC
 1810 
 1820DEFPROCDBL(A$,y%)B$="":C$="":FORCH%=1TOLENA$:K%=FNCHAR(ASCMID$(A$,CH%,1)):B$=B$+CHR$K%:C$=C$+CHR$(K%+1):NEXT:K%=19-LENA$/2
 1830DBL$=CHR$31+CHR$K%+CHR$y%+B$+CHR$31+CHR$K%+CHR$(y%+1)+C$:PRINTDBL$;:ENDPROC
 1840 
 1850DEFFNCHAR(C%)IFMAP?C%THEN=MAP?C%ELSEIFCHARPTR>=256STOP ELSEMAP?C%=CHARPTR:?BLOCK=C%:A%=10:X%=BLOCK:Y%=BLOCK DIV256:CALLosword
 1860FORJ%=0TO1:VDU23,CHARPTR+J%:FORI%=2TO9:VDUBLOCK?(J%*4+I%DIV2):NEXT,:CHARPTR=CHARPTR+2:=MAP?C%
 1870 
 1880REM Error Handler
 1890IF ERR<>17 MODE7:REPORT:PRINT" at line ";ERL:END
 1900MODE4:PROCCEN("Do you want to go on to",12):PROCCEN("the next program (Y/N)?",13)
 1910IF NOTFNYN CLEAR:GOTO90
 1920PRINT'"Play tape"'
 1930*FX12
 1940CHAIN""