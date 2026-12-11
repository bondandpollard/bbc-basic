   40 PROCinitialise
   50 MODE 2
   60 PROCinstructions
   70 PROCset_variables
   80 FOR hole=1TO18
   90   PROCdraw_hole
  100   PROCplay_hole
  110 NEXT hole
  120 PROCscores
  130 PROCgame_over
  140 END
  160 DEF PROCdraw_hole
  170 PROCcourse
  180 PROCtrees
  190 PROCfairway
  200 PROCbunkers
  210 IF RND(2)=1 THEN PROClake
  220 COLOUR 131:COLOUR 0
  230 PRINT TAB(17,33-(j DIV 32))+CHR$ 226;
  240 COLOUR1
  250 PRINT CHR$224
  260 COLOUR7:COLOUR 128
  270 PRINT TAB(7,0);"HOLE";hole
  280 SOUND 1,-15,100,10
  290 ENDPROC
  310 DEF PROCcourse
  320 COLOUR 130
  330 PRINT TAB(0,1); SPC (240);SPC (100)
  340 ENDPROC
  360 DEF PROCtrees
  370 COLOUR 5
  380 FOR i=1TO25
  390   PRINT TAB(RND(19),1+RND(16));"*"
  400 NEXTi
  410 ENDPROC
  430 DEF PROCfairway
  440 GCOL 0,3
  450 j=832
  460 MOVE 0,832:MOVE 0,650
  470 FOR i=64 TO 1216 STEP 64
  480   j=j+RND(30)*(j>490)-RND(30)*(j<900)
  490   PLOT 85,i,j
  500   PLOT 85,i+32,j-160
  510 NEXT i
  520 ENDPROC
  540 DEF PROCbunkers
  550 VDU 5
  560 GCOL 0,7
  570 FOR i=1TO5
  580   MOVE 200+RND(800),650+RND(200)
  590   PRINT CHR$ 225
  600 NEXT i
  610 VDU4
  620 ENDPROC
  640 DEF PROClake
  650 VDU 5
  660 GCOL0,4
  670 MOVE 200+RND(800),700+RND(200)
  680 VDU 227,228,8,8,10,229,230
  690 VDU4
  700 ENDPROC
  720 DEF PROCplay_hole
  730 GCOL 3,8
  740 x%=32:y%=800
  750 FOR i=1TO players
  760   position(i,1)=x%
  770   position(i,2)=y%
  780   PLOT 69,x%,y%
  790   holed(i)=FALSE
  800   in_hazard(i)=FALSE
  810   y%=y%-32
  820 NEXT i
  830 REPEAT
  840   FORn=1TO players
  850     IF NOT holed(n) THEN PROCshot : shots(n)=shots(n)+1
  860   NEXT n
  870 UNTIL FNall_holed
  880 ENDPROC
  900 DEF PROCshot
  910 x%=position(n,1)
  920 y%=position(n,2)
  930 PRINT TAB(0,20);"player";n;" shots:";shots(n);SPC (180);
  940 PROCinput_direction
  950 PROCinput_distance
  960 PROCcalculate_point
  970 PROChit_ball
  980 position(n,1)=x%
  990 position(n,2)=y%
 1000 ENDPROC
 1020 DEF PROCinput_direction
 1030 REPEAT
 1040   *FX21,0
 1050   PRINT TAB(0,22);"Direction       "
 1060   PRINT '" 1 2 3"''" 4 ";CHR$231;" 5"''" 6 7 8"
 1070   INPUT TAB(10,22);direction%
 1080 UNTIL direction%>0 AND direction%<9
 1090 PRINT TAB(11,22);direction%
 1100 PRINT 'SPC (100)
 1110 ENDPROC
 1130 DEF PROCinput_distance
 1140 REPEAT
 1150   *FX 21,0
 1160   PRINT TAB(0,24);"Distance    "
 1170   PRINT '"(1-1000)"
 1180   INPUT,TAB(10,24);distance%
 1190 UNTIL distance%>0 AND distance%<1001
 1200 PRINT 'SPC(9)
 1210 distance%=2*distance%
 1220 IF in_hazard(n) THEN distance%=RND(distance%) : in_hazard(n)=FALSE
 1230 ENDPROC
 1250 DEFPROCcalculate_point
 1260 ON direction% GOTO 1270,1280,1290,1300,1310,1320,1330,1340
 1270 nx%=x%-(2*distance%)DIV 3:ny%=ny%+(2*distance%)DIV 3:ENDPROC
 1280 ny%=y%+distance%:nx%=x%:ENDPROC
 1290 nx%=x%+(2*distance%) DIV3:ny%=y%+(2*distance%) DIV 3:ENDPROC
 1300 nx%=x%-distance%:ny%=y%:ENDPROC
 1310 nx%=x%+distance%:ny%=y%:ENDPROC
 1320 nx%=x%-(2*distance%) DIV 3:ny%=y%-(2*distance%) DIV 3:ENDPROC
 1330 ny%=y%-distance%:nx%=x%:ENDPROC
 1340 nx%=x%+(2*distance%) DIV 3 :ny%=y%-(2*distance%) DIV 3: ENDPROC
 1360 DEF PROChit_ball
 1370 SOUND 0,15,4,1
 1380 PLOT 69,x%,y%
 1390 GCOL 3,7
 1400 DRAW nx%,ny%
 1410 PROCpause (100)
 1420 MOVE x%,y%
 1430 DRAW nx%,ny%
 1440 PROCcheck_position
 1450 IF NOT lost_ball THEN x%=nx%:y%=ny%
 1460 GCOL 3,8
 1470 IF NOT holed(n) THEN PLOT 69,x%,y%
 1480 ENDPROC
 1500 DEF PROCcheck_position
 1510 COLOUR 6
 1520 lost_ball=FALSE
 1530 point=POINT(nx%,ny%)
 1540 IF point = 4 THEN PRINT "Lost ball in lake!";
 1550 IF point =2 THEN PRINT "Ball in rough ";
 1560 IF point =7 THEN PRINT "Ball in bunker!";
 1570 IF point = 5 THEN PRINT "Lost ballin tree!";
 1580 IF point=0 THEN holed(n)=TRUE : SOUND 1,1,100,20 :PRINT "** WELL DONE ! ** "; :PROCpause(500)
 1590 IFpoint = -1 PRINT "Out of bounds";
 1600 IF point=4 OR point=5 OR point=-1 THEN SOUND 1,-15,0,20 :PROCpause(500) :lost_ball=TRUE
 1610 IF point=2 OR point=7 THEN SOUND 1,-15,20,20 :PROCpause(500) :in_hazard(n)=TRUE
 1620 COLOUR 7
 1630 ENDPROC
 1650 DEF FNall_holed
 1660 number=0
 1670 FOR i =1 TO players
 1680   IF holed(i) THEN number=number+1
 1690 NEXT i
 1700 IF number=players THEN =TRUE
 1710 IF number<players THEN =FALSE
 1730 DEF PROCset_variables
 1740 VDU 19,6,9,0,0,0
 1750 VDU 23,1,0;0;0;0;
 1760 VDU 24,0;448;1279;992;
 1770 FOR i=9TO 13
 1780   VDU 19,i,8,0,0,0
 1790 NEXT i
 1800 COLOUR7
 1810 PRINT ''''"How many players ? "
 1820 PRINT "Press 1 to 5"
 1830 REPEAT
 1840   players=GET-48
 1850 UNTIL players > 0 AND players<6
 1860 CLS
 1870 DIM holed(players)
 1880 DIM shots(players)
 1890 DIM position(players,2)
 1900 DIM in_hazard(players)
 1910 ENDPROC
 1930 DEF PROCpause(delay)
 1940 TIME=0
 1950 REPEAT
 1960 UNTIL TIME>delay
 1970 ENDPROC
 1990 DEF PROCinitialise
 2000 VDU 23,224,32,96,224,32,32,32,32,0
 2010 VDU 23,225,24,62,127,63,126,248,224,192
 2020 VDU 23,226,0,0,0,0,7,7,7,7
 2030 VDU 23,227,24,62,127,255,255,127,63,127
 2040 VDU 23,228,12,30,191,255,254,252,248,248
 2050 VDU 23,229,255,255,127,63,63,127,63,31
 2060 VDU 23,230,252,252,254,254,252,240,192,0
 2070 VDU 23,231,146,84,56,254,56,84,146,0
 2080 ENVELOPE 1,1,-1,0,0,100,0,0,126,0,0,-126,126,126
 2090 *KEY10 "OLD|M RUN|M"
 2100 *FX 4,1
 2110 *FX 11,0
 2120 *FX229,1
 2130 ENDPROC
 2150 DEF PROCscores
 2160 VDU 26 :CLS
 2170 COLOUR 6
 2180 PRINT ''"SCORES"
 2190 COLOUR 5
 2200 PRINT "_______"
 2210 PRINT '"AFTER 18 HOLES..."'
 2220 COLOUR 3
 2230 FOR n=1TOplayers
 2240   PRINT '"Player ";n;": ";shots(n);" shots"
 2250 NEXT n
 2260 PRINT ''
 2270 ENDPROC
 2290 DEF PROCgame_over
 2300 *FX 4,0
 2310 *FX 12,0
 2320 *FX 229,0
 2330 VDU 23,1,1;0;0;0;
 2340 REPEAT
 2341   PRINT "Another game (Y/N)?"
 2342   INPUT A$
 2343   IF A$="Y" OR A$="y" THEN RUN
 2344   IF A$="N"OR A$="n" THEN GOTO 2641 ELSE GOTO 2345
 2345 UNTIL A$="Y"OR A$="y"OR A$="N"OR A$="n"
 2360 DEF PROCinstructions
 2370 PRINT 'TAB(7);"GOLF"
 2380 PRINT TAB(6);"______"'
 2390 COLOUR 2
 2391 PRINT "    BY IAN BOND"
 2392 COLOUR 3
 2395 PRINT ""
 2400 PRINT "Golf can be played"
 2410 PRINT '"by up to 5 players."''
 2420 COLOUR 6
 2430 PRINT '"Go round the 18 hole"
 2440 PRINT '"course using as few "
 2450 PRINT '"strokes as possible."'
 2460 COLOUR 5
 2470 PRINT '"Avoid the bunkers"
 2480 PRINT '"and the rough,they "
 2490 PRINT '"can be hard to get"
 2500 PRINT '"out of."'
 2510 COLOUR 2
 2520 PRINT '"Press space...";
 2530 SOUND 1,-15,100,5
 2540 REPEAT
 2550 UNTIL GET$=" "
 2560 CLS:COLOUR 7
 2570 COLOUR 130:PRINT TAB(0,2);SPC (2); : COLOUR 128 : PRINT " =rough"
 2580 COLOUR 130:PRINT TAB(0,2);SPC (2);:COLOUR128:PRINT " =fairway"
 2590 COLOUR 4:PRINT TAB(0,6); :VDU 227,228,8,8,10,229,230,11 :COLOUR 7 : PRINT " =lake"''
 2600 VDU 225:PRINT " =bunker"
 2610 COLOUR 5:PRINT '"*";:COLOUR 7:PRINT " =tree"
 2620 COLOUR 8:PRINT '".";:COLOUR 7:PRINT " =ball"
 2630 SOUND 1,-15,100,5
 2640 ENDPROC
 2641 CLS:CHAIN""
