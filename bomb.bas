   10 REM Bomb by Ian Bond 1985
   20 MODE 4
   30 *FX 9,5
   40 *FX 10,5
   50 LET n=PI*2:s=PI/10
   60 PROCdial(640,512,500)
   70 FOR a=0 TO 354 STEP 6
   80   PROCneedle(640,512,500,a)
   90   SOUND &11,-15,4,1
  100 NEXT a
  110 VDU 19,0,9,0,0,0
  120 SOUND &0,-15,4,20
  130 PROCdelay(50)
  140 MODE 6
  150 PRINT'"bet that scared you !";
  160 END
  170 DEF PROCdial(X,Y,radius)
  180 GCOL 0,1
  190 MOVE X,Y+radius
  200 FOR l=0 TO n STEP s
  210   DRAW SIN(l)*radius+X,COS(l)*radius+Y
  220 NEXT
  230 MOVE X,Y+(radius-16)
  240 FOR l=0 TO n STEP (s/3)*5
  250   PLOT 69,SIN(l)*(radius-16)+X,COS(l)*(radius-16)+Y
  260 NEXT
  270 ENDPROC
  280 DEF PROCneedle(X,Y,radius,a)
  290 LET theta=RAD(a)
  300 GCOL 3,1
  310 FOR l=0 TO 1
  320   MOVE X,Y
  330   DRAW SIN(theta)*(radius-20)+X,COS(theta)*(radius-20)+Y
  340   PROCdelay(5)
  350 NEXT l
  360 ENDPROC
  370 DEF PROCdelay(delay%)
  380 TIME=0
  390 REPEAT
  400 UNTIL TIME > delay%
  410 ENDPROC
