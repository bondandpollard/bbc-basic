   10 MODE 4
   20 PROCpanel
   30 END
   40 DEF PROCpanel
   50 LET n=2*PI:s=PI/10
   60 PROCdial(150,400,150)
   70 PROCdial(450,450,100)
   80 PROCdial(750,400,150)
   90 PROCdial(100,100,100)
  100 PROCdial(450,150,150)
  110 PROCdial(800,100,100)
  120 ENDPROC
  130 DEF PROCdial(X,Y,radius)
  140 GCOL 0,7
  150 MOVE X,Y+radius
  160 FOR l=0 TO n STEP s
  170   DRAW SIN(l)*radius+X,COS(l)*radius+Y
  180 NEXT
  190 MOVE X,Y+(radius-16)
  200 FOR l=0 TO n STEP (s/3)*5
  210   PLOT 69,SIN(l)*(radius-16)+X,COS(l)*(radius-16)+Y
  220 NEXT
  230 ENDPROC
