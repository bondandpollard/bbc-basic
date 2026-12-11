   10 REM M-TEXTURT
   20 REM Model B version, optimised for space.
   30 REM Stephen Goudge, October 1982
   40 
   50 DIM direction%(7,2),dirname$(7),world% 600
   60 MODE 4
   70 PROCinitialise
   80 PROCsetup
   90 END
  100 
  110 
  120 DEFPROCinitialise
  130 LOCAL cns%,cnt%
  140 REM Character definitions
  150 VDU 23,224,16,56,84,146,146,16,16,16
  160 VDU 23,225,16,16,16,146,146,84,56,16
  170 VDU 23,226,24,32,64,255,64,32,24,0
  180 VDU 23,227,24,4,2,255,2,4,24,0
  190 VDU 23,228,252,192,160,144,136,132,2,1
  200 VDU 23,229,128,64,33,17,9,5,3,63
  210 VDU 23,230,63,3,5,9,17,33,64,128
  220 VDU 23,231,1,2,132,136,144,160,192,252
  230 VDU 23,232,24,60,126,255,24,24,24,24
  240 VDU 23,233,24,24,24,24,255,126,60,24
  250 VDU 23,234,16,48,112,255,255,112,48,16
  260 VDU 23,235,8,12,14,255,255,14,12,8
  270 VDU 23,236,124,248,240,248,204,134,3,1
  280 VDU 23,237,128,192,97,51,31,15,31,62
  290 VDU 23,238,62,31,15,31,51,97,192,128
  300 VDU 23,239,1,3,134,204,248,240,248,124
  310 VDU 23,240,255,255,255,255,255,255,255,255
  330 xoffset%=0:yoffset%=21
  340 maxx%=30:maxy%=20
  350 xmax%=33:xmin%=2:ymax%=24:ymin%=3
  360 FOR cnt%=0 TO 7
  370   READ direction%(cnt%,0),direction%(cnt%,1),direction%(cnt%,2)
  380   READ dirname$(cnt%)
  390 NEXT cnt%
  400 ENDPROC
  410 
  420 DATA 23,224,232,"North     "
  430 DATA 33,230,238,"North East"
  440 DATA 32,227,235,"East      "
  450 DATA 31,229,237,"South East"
  460 DATA 21,225,233,"South     "
  470 DATA 11,231,239,"South West"
  480 DATA 12,226,234,"West      "
  490 DATA 13,228,236,"North West"
  500 
  510 DEFPROCsetup
  520 LOCAL cnt%
  530 MOVE 40,948
  540 DRAW 1104,948:DRAW 1104,200
  550 DRAW 40,200:DRAW 40,948
  560 MOVE 88,904
  570 DRAW 1056,904:DRAW 1056,248
  580 DRAW 88,248:DRAW 88,904
  590 DRAW 40,948
  600 MOVE 1056,904:DRAW 1104,948
  610 MOVE 1056,248:DRAW 1104,200
  620 MOVE 88,248:DRAW 40,200
  630 VDU 5
  640 REM Draw in numeric scale.
  650 MOVE 96,940
  660 FOR cnt%=1 TO 30:PRINT;cnt% MOD 10;:NEXT cnt%
  670 MOVE 96,240
  680 FOR cnt%=1 TO 30:PRINT;cnt% MOD 10;:NEXT cnt%
  690 MOVE 48,280
  700 FOR cnt%=1 TO 20
  710   PRINT;cnt% MOD 10;CHR$(8);CHR$(11);
  720 NEXT cnt%
  730 MOVE 1064,280
  740 FOR cnt%=1 TO 20
  750   PRINT;cnt% MOD 10;CHR$(8);CHR$(11);
  760 NEXT cnt%
  770 VDU 4
  780 PRINTTAB(0,26);"Dir:           Pos:        Paint:' '.";
  790 PROCCLEARSCREEN
  800 ENDPROC
  810 
  820 DEFPROCCLEARSCREEN
  830 LOCAL cnt%
  840 PROCNOERROR
  850 dir%=0:xpos%=1:ypos%=1
  860 xstart%=-1:ystart%=-1:xfin%=-1:yfin%=-1
  870 pen%=2:paint$="*"
  880 FOR cnt%=0 TO 600
  890   world%?cnt%=32
  900 NEXT cnt%
  910 xtext%=POS:ytext%=VPOS
  920 VDU 28,xmin%+1,ymax%-1,xmax%-1,ymin%+1
  930 CLS
  940 PROCwritepaint
  950 PROCwriteturtle
  960 PROCwritedir
  970 PROCwritepos
  980 CLS
  990 ENDPROC
 1000 
 1010 DEFPROCtext
 1020 VDU 28,0,30,39,27
 1030 PRINTTAB(xtext%,ytext%);
 1040 ENDPROC
 1050 
 1060 DEFPROCdata
 1070 xtext%=POS
 1080 ytext%=VPOS
 1090 VDU 28,0,26,39,26
 1100 ENDPROC
 1110 
 1120 DEFPROCplay
 1130 xtext%=POS
 1140 ytext%=VPOS
 1150 VDU 28,xmin%,ymax%,xmax%,ymin%
 1160 ENDPROC
 1170 
 1180 DEFPROCwritedir
 1190 PROCdata
 1200 PRINTTAB(4,0);dirname$(dir%);
 1210 PROCtext
 1220 ENDPROC
 1230 
 1240 DEFPROCwritepos
 1250 PROCdata
 1260 PRINTTAB(19,0);"       ";
 1270 PRINTTAB(19,0);"(";xpos%;",";ypos%;")";
 1280 PROCtext
 1290 ENDPROC
 1300 
 1310 DEFPROCwriteturtle
 1320 PROCplay
 1330 PRINTTAB(xoffset%+xpos%,yoffset%-ypos%);CHR$(direction%(dir%,pen%));
 1340 PROCtext
 1350 ENDPROC
 1360 
 1370 DEFPROCwritepaint
 1380 PROCdata
 1390 PRINTTAB(34,0);paint$;
 1400 PROCtext
 1410 ENDPROC
 1420 
 1430 DEFPROCmove
 1440 LOCAL ny%,nx%
 1450 nx%=xpos%+INT(direction%(dir%,0)/10)-2
 1460 ny%=ypos%+direction%(dir%,0) MOD 10-2
 1470 IF(nx%<1)OR(ny%<1)OR(nx%>maxx%)OR(ny%>maxy%) THEN PROCerror(9):ENDPROC
 1480 IF pen%=2 THEN world%?((xpos%-1)*20+ypos%)=ASC(paint$)
 1490 PROCplay
 1500 PRINTTAB(xoffset%+xpos%,yoffset%-ypos%);CHR$(world%?((xpos%-1)*20+ypos%))
 1510 xpos%=nx%:ypos%=ny%
 1520 PROCtext
 1530 PROCwriteturtle
 1540 PROCwritepos
 1550 ENDPROC
 1560 
 1570 DEFPROCJUMPTO(x%,y%)
 1580 IF error% THEN ENDPROC
 1590 IF(x%<1)OR(y%<1)OR(x%>maxx%)OR(y%>maxy%)THEN PROCerror(10):ENDPROC
 1600 PROCplay
 1610 PRINTTAB(xoffset%+xpos%,yoffset%-ypos%);CHR$(world%?((xpos%-1)*20+ypos%))
 1620 xpos%=x%:ypos%=y%
 1630 PROCtext
 1640 PROCwriteturtle
 1650 PROCwritepos
 1660 ENDPROC
 1670 
 1680 DEFPROCDRAWTO(x1%,y1%)
 1690 LOCAL x,y,dx,dy,xt%,yt%,length%
 1700 IF error% THEN ENDPROC
 1710 length%=ABS(x1%-xpos%)
 1720 IF ABS(y1%-ypos%)>length% THEN length%=ABS(y1%-ypos%)
 1730 dx=(x1%-xpos%)/length%:dy=(y1%-ypos%)/length%
 1740 x=xpos%+0.5:y=ypos%+0.5
 1750 IF length%=0 THEN ENDPROC
 1760 REPEAT
 1770   length%=length%-1
 1780   xt%=INT(x):yt%=INT(y)
 1790   IF (xt%>maxx%)OR(xt%<1)OR(yt%>maxy%)OR(yt%<1) THEN PROCerror(1):ENDPROC
 1800   IF pen%=2 THEN world%?((xpos%-1)*20+ypos%)=ASC(paint$)
 1810   PROCplay
 1820   PRINTTAB(xoffset%+xpos%,yoffset%-ypos%);CHR$(world%?((xpos%-1)*20+ypos%));
 1830   x=x+dx:y=y+dy
 1840   xpos%=xt%:ypos%=yt%
 1850   PROCtext:PROCwriteturtle:PROCwritepos
 1860 UNTIL error% OR (length%<0)
 1870 IF pen%=2 THEN world%?((xpos%-1)*20+ypos%)=ASC(paint$)
 1880 ENDPROC
 1890 
 1900 DEFPROCFORWARD(num%)
 1910 IF error% THEN ENDPROC
 1920 IF num%<1 THEN PROCerror(2):ENDPROC
 1930 REPEAT
 1940   num%=num%-1:PROCmove
 1950 UNTIL error% OR (num%<1)
 1960 ENDPROC
 1970 
 1980 DEFPROCturnleft
 1990 IF error% THEN ENDPROC
 2000 dir%=(dir%+7) MOD 8
 2010 PROCwriteturtle:PROCwritedir
 2020 ENDPROC
 2030 
 2040 DEFPROCturnright
 2050 IF error% THEN ENDPROC
 2060 dir%=(dir%+17) MOD 8
 2070 PROCwriteturtle:PROCwritedir
 2080 ENDPROC
 2090 
 2100 DEFPROCLEFT(degrees%)
 2110 LOCAL deg%
 2120 IF error% THEN ENDPROC
 2130 deg%=degrees% DIV 45
 2140 IF (degrees%<>deg%*45)OR(degrees%<=0) THEN PROCerror(3):ENDPROC
 2150 REPEAT
 2160   PROCturnleft
 2170   deg%=deg%-1
 2180 UNTIL (deg%=0)OR error%
 2190 ENDPROC
 2200 
 2210 DEFPROCRIGHT(degrees%)
 2220 LOCAL deg%
 2230 IF error% THEN ENDPROC
 2240 deg%=degrees% DIV 45
 2250 IF (degrees%<>deg%*45)OR(degrees%<=0) THEN PROCerror(4):ENDPROC
 2260 REPEAT
 2270   PROCturnright
 2280   deg%=deg%-1
 2290 UNTIL (deg%=0)OR error%
 2300 ENDPROC
 2310 
 2320 DEFPROCPENUP
 2330 IF error% THEN ENDPROC
 2340 pen%=1:PROCwriteturtle
 2350 ENDPROC
 2360 
 2370 DEFPROCPENDOWN
 2380 IF error% THEN ENDPROC
 2390 pen%=2:PROCwriteturtle
 2400 ENDPROC
 2410 
 2420 DEFPROCCHANGEPAINT(newp$)
 2430 IF error% THEN ENDPROC
 2440 IF LEN(newp$)>1 THEN PROCerror(5):ENDPROC
 2450 IF ASC(newp$)<32 THEN PROCerror(6):ENDPROC
 2460 paint$=newp$
 2470 PROCwritepaint
 2480 ENDPROC
 2490 
 2500 DEFFNAHEAD
 2510 LOCAL x%,y%
 2520 x%=xpos%+INT(direction%(dir%,0)/10)-2
 2530 y%=ypos%+direction%(dir%,0) MOD 10 -2
 2540 IF (x%<1)OR(y%<1)OR(x%>maxx%)OR(y%>maxy%)THEN =CHR$(0) ELSE =CHR$(world%?((x%-1)*20+y%))
 2550 
 2560 DEFFNUNDER
 2570 =CHR$(world%?((xpos%-1)*20+ypos%))
 2580 
 2590 DEFFNXPOS=xpos%
 2600 
 2610 DEFFNYPOS=ypos%
 2620 
 2630 DEFPROCNOERROR
 2640 error%=FALSE
 2650 ENDPROC
 2660 
 2670 DEFPROCerror(num%)
 2680 PROCtext
 2690 error%=TRUE
 2700 IF num%=1 THEN PRINT "I'VE HIT A MAZE WALL"
 2710 IF num%=2 THEN PRINT "I CAN NOT GO FORWARD LIKE THAT"
 2720 IF num%=3 THEN PRINT "I CAN NOT TURN LEFT LIKE THAT"
 2730 IF num%=4 THEN PRINT "I CAN NOT TURN RIGHT LIKE THAT"
 2740 IF num%=5 THEN PRINT "ONE CHARACTER ONLY FOR A PAINT"
 2750 IF num%=6 THEN PRINT "NON-PRINTING PAINTS NOT ALLOWED"
 2760 IF num%=8 THEN PRINT "NO SUCH MAZE"
 2770 IF num%=9 THEN PRINT "I'VE HIT THE EDGE OF THE WORLD"
 2780 IF num%=10 THEN PRINT "I CAN'T JUMP THERE"
 2790 PROCNOERROR:END
 2800 ENDPROC
 2810 
 2820 REM Short-form names
 2830 DEFPROCFD(X%):PROCFORWARD(X%):ENDPROC
 2840 DEFPROCRT(X%):PROCRIGHT(X%):ENDPROC
 2850 DEFPROCLT(X%):PROCLEFT(X%):ENDPROC
 2860 DEFPROCPU:PROCPENUP:ENDPROC
 2870 DEFPROCPD:PROCPENDOWN:ENDPROC
 2880 DEFPROCCP(X$):PROCCHANGEPAINT(X$):ENDPROC
 2890 DEFPROCCS:PROCCLEARSCREEN:ENDPROC
 2900 DEFPROCDR(X%,Y%): PROCDRAWTO(X%,Y%): ENDPROC
 2910 DEFPROCJP(X%,Y%):PROCJUMPTO(X%,Y%):ENDPROC
 2920 DEFFNHEADING=dir%*45
 2930 DEFFNHE=dir%*45
 2940 DEFFNAH=FNAHEAD
 2950 DEFFNUN=FNUNDER
 2960 DEFFNXP=FNXPOS
 2970 DEFFNYP=FNYPOS
