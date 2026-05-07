   10 REM COCKPIT
   20 REM By Ian Bond
   30 REM 1985
   40 MODE 4
   50 PROCpanel
   60 END
   70 DEF PROCpanel
   80 LET n=2*PI:s=PI/10
   90 PROCdial(150,400,150)
  100 PROCdial(450,450,100)
  110 PROCdial(750,400,150)
  120 PROCdial(100,100,100)
  130 PROCdial(450,150,150)
  140 PROCdial(800,100,100)
  150 ENDPROC
  160 DEF PROCdial(X,Y,radius)
  170 GCOL 0,7
  180 MOVE X,Y+radius
  190 FOR l=0 TO n STEP s
  200   DRAW SIN(l)*radius+X,COS(l)*radius+Y
  210 NEXT
  220 MOVE X,Y+(radius-16)
  230 FOR l=0 TO n STEP (s/3)*5
  240   PLOT 69,SIN(l)*(radius-16)+X,COS(l)*(radius-16)+Y
  250 NEXT
  260 ENDPROC
