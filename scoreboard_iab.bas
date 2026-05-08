   10 REM ***************
   20 REM *             *
   30 REM * SCORE BOARD *
   40 REM *             *
   50 REM ***************
   60 REM (c) I. Bond 1985
   70 MODE 1
   80 *FX11,0
   90 PROCintro
  100 REPEAT
  110   PROCask
  120 UNTIL FALSE
  130 END
  140 DEF PROCintro
  150 COLOUR 131:CLS:COLOUR 1
  160 PRINT TAB(14,2);"SCORE BOARD"
  170 PRINT TAB(14,3);"~~~~~~~~~~~"
  180 PRINT TAB(5,8)"Welcome to 'SCORE BOARD' by I.Bond."
  190 PRINT TAB(1,10)"This program allows you to keep track"
  200 PRINT TAB(1,12)"of the number of frames played and who"
  210 PRINT TAB(1,14)"has won them ,in snooker, singles or"
  220 PRINT TAB(1,16)"doubles matches."
  230 PRINT TAB(5,18)"At the end of each match the result"
  240 PRINT TAB(1,20)"will be printed out by the computer."
  250 PRINT TAB(5,29)"Press SPACE to continue...."
  260 REPEAT:UNTIL GET=32
  270 ENDPROC
  280 DEF PROCask
  290 CLS:PRINT TAB(16,5)"SNOOKER":PRINT TAB(16,6)"~~~~~~~"
  300 INPUT TAB(6,15)"Singles or Doubles (S/D)";A$
  310 IF A$="S" OR A$="s" THEN PROCsingles:PROCwinner:PROCnew_game
  320 IF A$="D" OR A$="d" THEN PROCdoubles:PROCwinners:PROCnew_game ELSE PROCask
  330 ENDPROC
  340 DEF PROCsingles
  350 CLS
  360 PRINT TAB(27,10)"............"
  370 INPUT TAB(1,10)"Player 1,what is your name";NAMEa$
  380 VDU 7
  390 PRINT TAB(27,10)"............"
  400 INPUT TAB(1,10)"Player 2,what is your name";NAMEb$
  410 VDU 7
  420 CLS:GCOL0,0:MOVE 640,0:DRAW 640,1024
  430 PRINT TAB(3,2);NAMEa$:PRINT TAB(23,2);NAMEb$
  440 INPUT TAB(11,30)"How many frames";A%
  450 A%=(A%/2)+1
  460 PRINT TAB(11,30)"First to ";A%;" frames!"
  470 REPEAT
  480   INPUT TAB(3,10)"FRAMES: "B%
  490   INPUT TAB(23,10)"FRAMES: "C%
  500 UNTIL B%=A% OR C%=A%
  510 ENDPROC
  520 DEF PROCdoubles
  530 CLS
  540 PRINT TAB(27,10)"............"
  550 PRINT TAB(1,8)"TEAM 1"
  560 INPUT TAB(1,10)"Player 1,what is your name";NAMEa$:VDU 7
  570 PRINT TAB(27,10)"............"
  580 INPUT TAB(1,10)"Player 2,what is your name";NAMEb$:VDU 7
  590 PRINT TAB(1,8)"TEAM 2"
  600 PRINT TAB(27,10)"............":INPUT TAB(1,10)"Player 3,what is your name";NAMEc$:VDU 7
  610 PRINT TAB(27,10)"............":INPUT TAB(1,10)"Player 4,what is your name";NAMEd$:VDU 7
  620 CLS:GCOL0,0:MOVE 640,0:DRAW 640,1024
  630 PRINT TAB(3,2)"TEAM 1":PRINT TAB(3,3)"~~~~~~":PRINT TAB(3,4);NAMEa$:PRINT TAB(23,2)"TEAM 2":PRINT TAB(23,3)"~~~~~~":PRINT TAB(23,4);NAMEc$:PRINT TAB(3,5);NAMEb$:PRINT TAB(23,5);NAMEd$
  640 INPUT TAB(11,30)"How many frames";A%
  650 A%=(A%/2)+1
  660 PRINT TAB(11,30)"First to ";A%;" frames!"
  670 REPEAT
  680   INPUT TAB(3,10)"FRAMES: "B%
  690   INPUT TAB(23,10)"FRAMES: "C%
  700 UNTIL B%=A% OR C%=A%
  710 ENDPROC
  720 DEF PROCwinner
  730 SOUND1,2,4,100
  740 ENVELOPE 2,2,6,0,0,255,0,0,126,0,0,-126,126,126
  750 IF B%=A% THEN PRINT TAB(4,30);NAMEa$;" has won the match !!!  "
  760 IF C%=A% THEN PRINT TAB(4,30);NAMEb$;" has won the match !!!  "
  770 ENDPROC
  780 DEF PROCwinners
  790 SOUND1,2,4,100
  800 ENVELOPE 2,2,6,0,0,255,0,0,126,0,0,-126,126,126
  810 IF B%=A% THEN PRINT TAB(4,30)"TEAM 1 have won the match !!!  "
  820 IF C%=A% THEN PRINT TAB(4,30)"TEAM 2 have won the match !!!  "
  830 ENDPROC
  840 DEF PROCnew_game
  850 FOR W=0 TO 5000:NEXT
  860 PRINT TAB(4,30)"Press SPACE for a new match......"
  870 REPEAT:UNTIL GET=32
  880 ENDPROC
