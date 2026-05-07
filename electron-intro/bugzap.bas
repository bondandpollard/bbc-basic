   10 REM BUGZAP
   20 REM Electron Introductory Cassette
   30 REM AuthorS J.M. and B.B.
   40 
   50 ONERRORRUN
   60 IFM%=1234THEN70ELSEIFM%=5678THEN80ELSEMODE5:VDU19,3,4;0;:COLOUR2:PRINTTAB(0,5)"Does your cassette"''"recorder have motor"''"control (Y/N)?";:IF(GETAND&DF)=ASC"Y"THENM%=5678:GOTO80ELSEM%=1234
   70 SOUND1,-15,121,60:MODE5:VDU19,3,4;0;:COLOUR1:PRINTTAB(8,9)"STOP";:COLOUR3:PRINTTAB(6,13)"the tape":COLOUR2:PRINTTAB(4,25)"Press SPACE"TAB(4,27)"to continue":REPEATUNTILGET=32:SOUND&11,0,0,0
   80 ON ERROR GOTO370
   90 MODE4
  100 *FX4,1
  110 PROCinit
  120 PROCDBL("Bugzap",12): dummy=INKEY(300)
  130 PROCinfo
  140 CLS
  150 *FX15,0
  160 score%=0
  170 laserX=0
  180 PRINT TAB(laserX,31);CHR$laser_ch;
  190 PROCnew_bug
  200 REPEAT
  210   PROClower_bug
  220   PROCfire
  230   REPEAT
  240     IF INKEY(right) AND laserX<38 THEN PROCmove_right
  250     IF INKEY(left ) AND laserX>0  THEN PROCmove_left
  260     PROCbomb_update
  270     IF (TIME-last_move)>D% THEN PROCmove_bug
  280   UNTIL INKEY(fire) OR FNdead
  290 UNTIL FNdead
  300 PROCscore
  310 D%=120
  320 IF FNagain THEN 140
  330 IF FNrepeat THEN 90
  340 *FX4
  350 PRINT'"Play tape"'
  360 CHAIN ""
  370 IF ERR=17 THEN 330
  380 REPORT: PRINT" at line ";ERL
  390 END
  400 
  410 DEF PROCinit
  420 PROCcursor_off
  430 laser_ch=224: VDU23,224,24,24,24,24,24,255,255,255
  440 bug_ch  =225: VDU23,225,24,60,126,219,126,36,66,129
  450 bomb_ch =226: VDU23,226,20,28,8,8,28,28,28,8
  460 ENVELOPE 1,1,-10,-10,-45,100,100,100,50,0,-100,-127,126,0
  470 ENVELOPE 2,1,-26,-36,-45,255,100,200,127,0,-1,-1,126,0
  480 DIM BLOCK 8
  490 osword=&FFF1
  500 left = -98: REM Z
  510 right= -67: REM X
  520 fire = -99: REM SPACE BAR
  530 high_score%=0
  540 D%=120
  550 ENDPROC
  560 
  570 DEF PROCcursor_off VDU23,1,0;0;0;0;: ENDPROC
  580 
  590 DEF PROCinfo
  600 CLS:PROCDBL("Bugzap",1)
  610 PRINT'''''"Welcome to the game of Bugzap!"'''
  620 PRINT"The object of the game is to use your"
  630 PRINT"laser gun to zap the descending bug"
  640 PRINT"before it lands or bombs you."
  650 PRINT'"Your score increases every time you"
  660 PRINT"zap the bug, with more points being"
  670 PRINT"given the lower the bug is; it will be"
  680 PRINT"displayed when you are killed."
  690 PRINT'"The controls are:"'
  700 PRINT"Z     =  left"
  710 PRINT"X     =  right"
  720 PRINT"SPACE =  fire"
  730 PRINT''"Pressing the ESCAPE key will take you"
  740 PRINT"to the end of the program."
  750 PRINTTAB(5,31)"Press SPACE to start the game";
  760 REPEAT: UNTIL GET$=" "
  770 ENDPROC
  780 
  790 DEF PROCmove_right
  800 REM Move laser right one character position.
  810 PRINT TAB(laserX,31);" ";
  820 laserX=laserX+1
  830 PRINT TAB(laserX,31);CHR$laser_ch;
  840 ENDPROC
  850 
  860 DEF PROCmove_left
  870 REM Move laser left one character position.
  880 PRINT TAB(laserX,31);" ";
  890 laserX=laserX-1
  900 PRINT TAB(laserX,31);CHR$laser_ch;
  910 ENDPROC
  920 
  930 DEF PROCmove_bug
  940 REM Move bug to new random position.
  950 SOUND 1,-15,4*bugY,4
  960 PRINT TAB(bugX,bugY);" ";
  970 bugX=RND(39)-1
  980 PRINT TAB(bugX,bugY);CHR$bug_ch;
  990 last_move=TIME
 1000 ENDPROC
 1010 
 1020 DEF PROClower_bug
 1030 PRINT TAB(bugX,bugY);" ";
 1040 bugY=bugY+1
 1050 PRINT TAB(bugX,bugY);CHR$bug_ch;
 1060 ENDPROC
 1070 
 1080 DEF PROCbomb_update
 1090 REM Move or create a bomb.
 1100 IF bomb ELSE IF RND(D%)<3 PROCnew_bomb: GOTO 1140 ELSE GOTO 1150
 1110 PRINT TAB(bombX,bombY);" ";
 1120 IF bombY=31 THEN bomb=FALSE: GOTO 1150
 1130 bombY=bombY+1
 1140 PRINT TAB(bombX,bombY);CHR$bomb_ch;
 1150 ENDPROC
 1160 
 1170 DEF PROCnew_bomb
 1180 bomb=TRUE
 1190 bombX=bugX: bombY=bugY+1
 1200 ENDPROC
 1210 
 1220 DEF PROCfire
 1230 REM Fire laser.
 1240 SOUND 0,-15,4,1
 1250 laser_base=32*laserX+16
 1260 MOVE laser_base,40
 1270 DRAW laser_base,32*(31-bugY)
 1280 PLOT7,laser_base,40
 1290 IF bomb THEN IF laserX=bombX THEN PROCbomb_zapped
 1300 IF laserX=bugX  THEN PROCbug_zapped
 1310 ENDPROC
 1320 
 1330 DEF PROCbomb_zapped
 1340 bomb=FALSE
 1350 PRINT TAB(bombX,bombY);" "
 1360 ENDPROC
 1370 
 1380 DEF PROCbug_zapped
 1390 PRINT TAB(bugX,bugY);" "
 1400 IF bomb THEN PRINT TAB(bombX,bombY);" ";
 1410 SOUND 2,1,255,20
 1420 score%=score%+bugY*100/D%
 1430 IF D%>45 THEN D%=D%-5
 1440 PROCnew_bug
 1450 ENDPROC
 1460 
 1470 DEF PROCnew_bug
 1480 bugX=RND(38): bugY=1
 1490 bomb=FALSE
 1500 last_move=TIME
 1510 ENDPROC
 1520 
 1530 DEF FNdead
 1540 result=(bugY=31)
 1550 IF bomb THEN result=result OR ((bombX=laserX)AND(bombY=31))
 1560 =result
 1570 
 1580 DEF PROCscore
 1590 @%=10
 1600 PRINTTAB(0,10);"ZAPPED again!"
 1610 PRINT'"Your score is ";score%*10;
 1620 best=(score%>high_score%)
 1630 IF best THEN high_score%=score%
 1640 IF best THEN PRINT" = NEW HIGH SCORE" ELSE PRINT''"High Score = ";high_score%*10
 1650 SOUND 3,2,100,80
 1660 ENDPROC
 1670 
 1680 DEF FNagain
 1690 PRINTTAB(0,20);"Do you want to play again (Y/N)? ";
 1700 REPEAT G$=GET$: UNTIL INSTR("YyNn",G$)
 1710 =(INSTR("Yy",G$)<>0)
 1720 
 1730 DEF FNrepeat
 1740 CLS
 1750 PRINTTAB(8,12)"Do you want to go on to"
 1760 PRINTTAB(8,13)"the next program (Y/N)? ";
 1770 REPEAT G$=GET$: UNTIL INSTR("YyNn",G$)
 1780 =(INSTR("Nn",G$)<>0)
 1790 
 1800 DEF PROCDBL(A$,y%)
 1810 PRINTTAB((38-LEN A$)/2,y%);
 1820 FOR ch%=1 TO LEN A$
 1830   K%=FNchar(ASC MID$(A$,ch%,1))
 1840   VDU 254,10,8,255,11
 1850 NEXT
 1860 ENDPROC
 1870 
 1880 DEF FNchar(C%)
 1890 ?BLOCK=C%: A%=10: X%=BLOCK: Y%=BLOCK DIV 256: CALL osword
 1900 FOR j%=0 TO 1
 1910   VDU 23,254+j%
 1920   FOR i%=2 TO 9
 1930     VDU BLOCK?(j%*4+i%DIV2)
 1940   NEXT,
 1950   =0
