   10 REM KEYBOARD
   20 REM Electron Introductory Cassette
   30 REM Authors P.H. and B.B.
   40 ONERRORRUN
   50 IFM%=1234THEN60ELSEIFM%=5678THEN70ELSEMODE5:VDU19,3,4;0;:COLOUR2:PRINTTAB(0,5)"Does your cassette"''"recorder have motor"''"control (Y/N)?";:IF(GETAND&DF)=ASC"Y"THENM%=5678:GOTO70ELSEM%=1234
   60 SOUND1,-15,121,60:MODE5:VDU19,3,4;0;:COLOUR1:PRINTTAB(8,9)"STOP";:COLOUR3:PRINTTAB(6,13)"the tape":COLOUR2:PRINTTAB(4,25)"Press SPACE"TAB(4,27)"to continue":REPEATUNTILGET=32:SOUND&11,0,0,0
   70 ONERRORCLEAR:GOTO80
   80 DIM BLOCK 8
   90 MODE4:PROCcursor_off
  100 PROCDBL("Keyboard",-1,12):N%=INKEY500
  110 ON ERROR GOTO 420
  120 PROCinitialise
  130 MODE6
  140 PROCinfo
  150 MODE4
  160 PROCset_windows
  170 PROCblank_keys
  180 FOR part%=1 TO 6
  190   REPEAT
  200     PROCsheet(part%)
  210     ANSWER$=FNrepeat(part%)
  220   UNTIL ANSWER$="NEXT"
  230 NEXTpart%
  240 REPEAT
  250   MODE4
  260   ANSWER%=FNagain: IF ANSWER%=-1 THEN 310
  270   CLS
  280   PROCset_windows
  290   PROCblank_keys
  300   PROCsheet(ANSWER%)
  310 UNTIL ANSWER%=-1
  320 CLEAR
  330 PROCcleanup
  340 MODE4
  350 PRINTTAB(8,12)"Do you want to go on to"
  360 PRINTTAB(8,13)"the next program (Y/N)? ";
  370 REPEATG$=GET$:UNTILINSTR("YyNn",G$)
  380 VDU ASC(G$),8
  390 IF INSTR("Nn",G$) THEN RUN
  400 PRINT''"Play tape"'
  405 *FX202,32
  410 CHAIN""
  420 IF ERR=17 THEN 320
  430 REPORT: PRINT" at line ";ERL
  440 END
  450 
  460 DEF PROCcleanup
  470 *FX4
  480 *FX225,1
  490 *FX226,1
  500 *FX227,1
  510 ENDPROC
  520 
  530 DEF PROCsheet(part%)
  540 CLS
  550 caps_lock=(part%<=3)
  560 PROCwrite_on_keys(part%)
  570 PROCcaps_led(caps_lock)
  580 PROCtext(part%)
  590 PROCquestions(part%,caps_lock)
  600 PROCwrite_on_keys(part%)
  610 ENDPROC
  620 
  630 DEF PROCcaps_led(caps_lock)
  640 VDU5
  650 IF caps_lock THEN led=250 ELSE led=32
  660 MOVE15,Ymax-197
  670 GCOL0,0: VDU250,8
  680 GCOL0,1: VDU led
  690 VDU4
  700 ENDPROC
  710 
  720 DEF PROCwrite_on_keys(part%)
  730 VDU5
  740 GCOL3,1
  750 ON part% GOTO 760,830,760,870,940,1000
  760 REM CAPS + unshifted keys
  770 K$(1)=R$(1)+"-"
  780 K$(2)=SR$(2)
  790 K$(3)=SR$(3)+RR$(3)
  800 K$(4)=SR$(4)+RR$(4)
  810 PROCcursor_keys
  820 GOTO 1050
  830 REM 2. non-CAPS + shifted keys
  840 K$(1)=SR$(1)+SRR$(1)
  850 FORi=2TO4: K$(i)=R$(i)+SRR$(i): NEXT
  860 GOTO 1050
  870 REM unshifted keys
  880 K$(1)=R$(1)+"-"
  890 K$(2)=R$(2)
  900 K$(3)=R$(3)+RR$(3)
  910 K$(4)=R$(4)+RR$(4)
  920 PROCcursor_keys
  930 GOTO 1050
  940 REM control keys
  950 K$(1)="~\"
  960 K$(2)="{}]"
  970 K$(3)=""
  980 K$(4)=""
  990 PROCcontrol_keys: GOTO1210
 1000 REM softkey/keyword mnemonics
 1010 K$(1)=R$(1)
 1020 K$(2)=SR$(2)
 1030 K$(3)=SR$(3)
 1040 K$(4)=SR$(4)+SRR$(4)
 1050 FORI%=1TOLENK$(1)
 1060   MOVE30+I%*84,Ymax-108
 1070   PRINTMID$(K$(1),I%,1)
 1080 NEXTI%
 1090 FORI%=1TOLENK$(2)
 1100   MOVE72+I%*84,Ymax-203
 1110   PRINTMID$(K$(2),I%,1)
 1120 NEXTI%
 1130 FORI%=1TOLENK$(3)
 1140   MOVE114+I%*84,Ymax-299
 1150   PRINTMID$(K$(3),I%,1)
 1160 NEXTI%
 1170 FORI%=1TOLENK$(4)
 1180   MOVE156+I%*84,Ymax-393
 1190   PRINTMID$(K$(4),I%,1)
 1200 NEXTI%
 1210 PROCsmall_letters
 1220 GCOL0,1
 1230 VDU4
 1240 ENDPROC
 1250 
 1260 DEF PROCset_questions(part%)
 1270 ON part% GOTO 1280,1320,1350,1350,1320,1400
 1280 REM Display + cursor keys
 1290 Q$(1)=R$(1)+RR$(1)
 1300 FORi=2TO4: Q$(i)=SR$(i)+RR$(i): NEXT
 1310 GOTO 1450
 1320 REM Same as display
 1330 FORi=1TO4:Q$(i)=K$(i):NEXT
 1340 GOTO 1450
 1350 REM Unshifted or shifted.
 1360 FORi=1TO4
 1370   Q$(i)=R$(i)+RR$(i)+SR$(i)+SRR$(i)
 1380 NEXT
 1390 GOTO 1450
 1400 REM Softkeys/keywords
 1410 PROCtranslate(1,R$(1))
 1420 PROCtranslate(2,SR$(2))
 1430 PROCtranslate(3,SR$(3))
 1440 PROCtranslate(4,SR$(4)+SRR$(4))
 1450 ENDPROC
 1460 
 1470 DEF PROCtranslate(i,S$)
 1480 Q$(i)=""
 1490 FORx=1TO LEN S$
 1500   n=INSTR(func_base$,MID$(S$,x,1),1)
 1510   Q$(i)=Q$(i)+CHR$(n+127)
 1520 NEXT
 1530 ENDPROC
 1540 
 1550 DEF PROCblank_keys
 1560 PROCcursor_off
 1570 VDU5
 1580 GCOL0,1
 1590 FORI%=0TO14
 1600   PROCblock(10+I%*84,Ymax-140)
 1610 NEXTI%
 1620 FORI%=0TO13
 1630   PROCblock(52+I%*84,Ymax-235)
 1640 NEXTI%
 1650 FORI%=0TO11
 1660   PROCblock(94+I%*84,Ymax-329)
 1670 NEXTI%
 1680 PROCdoublekey(1100,Ymax-329)
 1690 PROCdoublekey(94,Ymax-424)
 1700 FORI%=0TO9
 1710   PROCblock(220+I%*84,Ymax-424)
 1720 NEXTI%
 1730 PROCdoublekey(1060,Ymax-424)
 1740 PROCblock(1188,Ymax-424)
 1750 PROCspacebar
 1760 VDU4
 1770 ENDPROC
 1780 
 1790 DEF PROCblock(X%,Y%)
 1800 MOVEX%,Y%
 1810 MOVEX%+72,Y%
 1820 PLOT85,X%,Y%+44
 1830 PLOT85,X%+72,Y%+44
 1840 ENDPROC
 1850 
 1860 DEF PROCdoublekey(X%,Y%)
 1870 MOVEX%,Y%
 1880 MOVEX%+116,Y%
 1890 PLOT85,X%,Y%+44
 1900 PLOT85,X%+116,Y%+44
 1910 ENDPROC
 1920 
 1930 DEF PROCinitialise
 1940 *FX4,2
 1950 *FX225,128
 1960 *FX226,144
 1970 *FX227,160
 1980 left$=CHR$140: right$=CHR$141
 1990 down$=CHR$142: up$=CHR$143
 2000 copy$=CHR$139
 2010 csr_vals$=left$+right$+up$+down$+copy$
 2020 csr_chrs$=CHR$242+CHR$243+CHR$245+CHR$244+"COPY"
 2030 DIM R$(4),RR$(4),SR$(4),SRR$(4)
 2040 DIM K$(4),Q$(4),FUNC_keys$(48)
 2050 REM CT RL FU NC SH IF T ES C BR K
 2060 VDU23,224;0;&EE,&84,&84,&84,&E4
 2070 VDU23,225;0;&C8,&A8,&C8,&A8,&AE
 2080 VDU23,226;0;&EA,&8A,&CA,&8A,&8E
 2090 VDU23,227;0;&97,&D4,&B4,&94,&97
 2100 VDU23,228;0;&EA,&8A,&EE,&2A,&EA
 2110 VDU23,229;0;&BB,&A1,&B1,&A1,&A1
 2120 VDU23,230;0;&80,0;0;
 2130 VDU23,231;0;&EE,&88,&CE,&82,&EE
 2140 VDU23,232;0;&E0,&80,&80,&80,&E0
 2150 VDU23,233;0;&CC,&AA,&CC,&AA,&CA
 2160 VDU23,234;0;&90,&A0,&C0,&A0,&90
 2170 REM DE L RE TU RN CO PY < > ^ V
 2180 VDU23,235;0;&CE,&A8,&AC,&A8,&CE
 2190 VDU23,236;0;&80,&80,&80,&80,&E0
 2200 VDU23,237;0;&CE,&A8,&CC,&A8,&AE
 2210 VDU23,238;0;&EA,&4A,&4A,&4A,&4E
 2220 VDU23,239;0;&C9,&AD,&CB,&A9,&A9
 2230 VDU23,240;0;&EE,&8A,&8A,&8A,&EE
 2240 VDU23,241;0;&EA,&AA,&E4,&84,&84
 2250 VDU23,242;&20,&60,&FF,&60,&20;0
 2260 VDU23,243;&04,&06,&FF,&06,&04;0
 2270 VDU23,245,&10,&38,&7C,&10,&10,&10,&10,&10
 2280 VDU23,244,&10,&10,&10,&10,&10,&7C,&38,&10
 2290 REM SP AC E return caps_led
 2300 VDU23,246;0;&EE,&8A,&EE,&28,&E8
 2310 VDU23,247;0;&EE,&A8,&E8,&A8,&AE
 2320 VDU23,248;0;&E0,&80,&C0,&80,&E0
 2330 VDU23,249,4,4,4,4,4,&44,&FC,&40
 2340 VDU23,250,0;&18,&3C,&3C,&18,0;
 2350 Ymax=1023
 2360 R$(1)="1234567890":RR$(1)="-"+left$+right$
 2370 R$(2)="qwertyuiop":RR$(2)=up$+down$+copy$
 2380 R$(3)="asdfghjkl":RR$(3)=";:"
 2390 R$(4)="zxcvbnm":RR$(4)=",./"
 2400 SR$(1)="!""#$%&'()@":SRR$(1)="=^|"
 2410 SR$(2)="QWERTYUIOP":SRR$(2)="`_["
 2420 SR$(3)="ASDFGHJKL":SRR$(3)="+*"
 2430 SR$(4)="ZXCVBNM":SRR$(4)="<>?"
 2440 lower$="": upper$=""
 2450 FORi=1TO4
 2460   lower$=lower$+R$(i)+RR$(i)
 2470   upper$=upper$+SR$(i)+SRR$(i)
 2480 NEXT
 2490 azAZ$="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
 2500 func_base$="0123456789"+CHR$255+copy$+left$+right$+down$+up$+"ABCDEFGHIJKLMNOPQRSTUVWXYZ:;<->?"
 2510 FOR i=1 TO 48
 2520   READ FUNC_keys$(i)
 2530 NEXT i
 2540 FUNC_keys$(13)=CHR$242
 2550 FUNC_keys$(14)=CHR$243
 2560 FUNC_keys$(15)=CHR$244
 2570 FUNC_keys$(16)=CHR$245
 2580 FUNC_keys$(31)="OLD"+CHR$249
 2590 FUNC_keys$(34)="RUN"+CHR$249
 2600 ENDPROC
 2610 
 2620 DATAf0,f1,f2,f3,f4,f5,f6,f7,f8,f9
 2630 DATA"",COPY,"","","",""
 2640 DATAAUTO,RENUM,COLOUR,DRAW,ELSE
 2650 DATAFOR,GOTO,DEG,INPUT,RAD,CHAIN
 2660 DATALIST,MODE,NEXT,"",PLOT,LOCAL
 2670 DATA"",STEP,THEN,UNTIL,VDU
 2680 DATARESTOR,PROC,REPEAT,END
 2690 DATAFUNC-:,FUNC-;,LOAD,FUNC--,SAVE,PRINT
 2700 
 2710 DEF PROCcursor_keys
 2720 MOVE1038,Ymax-108: VDU242
 2730 MOVE1122,Ymax-108: VDU243
 2740 MOVE1080,Ymax-203: VDU244
 2750 MOVE998,Ymax-203: VDU245
 2760 MOVE1152,Ymax-195: VDU240,241
 2770 ENDPROC
 2780 
 2790 DEF PROCsmall_letters
 2800 MOVE26,Ymax-100: VDU231,232
 2810 MOVE56,Ymax-195: VDU226,227
 2820 MOVE102,Ymax-289: VDU224,225
 2830 MOVE118,Ymax-384: VDU228,229,230
 2840 MOVE1202,Ymax-100: VDU233,234
 2850 MOVE1114,Ymax-289: VDU237,238,239
 2860 MOVE1088,Ymax-384: VDU228,229,230
 2870 MOVE1204,Ymax-384: VDU235,236
 2880 MOVE632,Ymax-471: VDU246,247,248
 2890 ENDPROC
 2900 
 2910 DEF PROCspacebar
 2920 MOVE324,Ymax-514
 2930 MOVE996,Ymax-514
 2940 PLOT85,324,Ymax-464
 2950 PLOT85,996,Ymax-464
 2960 ENDPROC
 2970 
 2980 DEF PROCinfo
 2990 PROCcursor_off
 3000 PRINT''''" Using this program should help you get"
 3010 PRINT"used to the keyboard, and show you how"
 3020 PRINT"to get all of the functions of each key.";
 3030 PRINT'" The computer will display a character"
 3040 PRINT"and wait for you to find it and press it";
 3050 PRINT"on the keyboard."
 3060 PRINT'" When you have done so,the computer will";
 3070 PRINT"tell you the time taken and your average";
 3080 PRINT"time so far."
 3090 PRINT'" Pressing the ESCAPE key will take you"
 3100 PRINT"to the end of the program."
 3110 PRINTTAB(7,23);"Press SPACE to continue"
 3120 REPEATUNTILINKEY(-99)
 3130 CLS
 3140 PRINT'" The character produced when you press a";
 3150 PRINT"key depends on two things:"
 3160 PRINT'" 1. Which other keys you are pressing;"
 3170 PRINT"    SHIFT,CTRL and FUNC keys change the"
 3180 PRINT"    character produced."
 3190 PRINT'" 2. Whether CAPS LOCK is ON or OFF."
 3200 PRINT'" CAPS LOCK can be toggled ON/OFF by"
 3210 PRINT"holding down one of the SHIFT keys, and"
 3220 PRINT"pressing the key marked CAPS LK/FUNC."
 3230 PRINT"The small light to the left of the"
 3240 PRINT"CAPS LK/FUNC key indicates that CAPS"
 3250 PRINT"LOCK is ON."
 3260 PRINT'"  Try it now....."'
 3270 PRINTTAB(12);"CAPS LOCK is now"
 3280 PRINTTAB(0,23);"Press SPACE when you want to continue";
 3290 NOW=TIME:REPEATUNTILTIME-NOW>50
 3300 REPEAT
 3310   A%=202:X%=0:Y%=48
 3320   IF (USR(&FFF4)AND&1000)=&1000 THEN CP$="OFF" ELSE CP$="ON "
 3330   PRINTTAB(19,21);CP$
 3340 UNTILINKEY(-99)
 3350 ENDPROC
 3360 
 3370 DEF PROCcursor_off
 3380 VDU23,1,0;0;0;0;
 3390 ENDPROC
 3400 
 3410 DEF PROCset_windows
 3420 VDU28;31,39,17
 3430 VDU24;500,1279,1023
 3440 ENDPROC
 3450 
 3460 DEF PROCset_caps_lock(caps_lock)
 3470 IF caps_lock THEN 3500
 3480 *FX202,16,239
 3490 GOTO3510
 3500 *FX202,128,111
 3510 ENDPROC
 3520 
 3530 DEF PROCquestions(part%,caps_lock)
 3540 PROCset_questions(part%)
 3550 total=0: right%=0
 3560 IF part%=5 THEN Nquestions%=5 ELSE Nquestions%=10
 3570 FOR question%=1 TO Nquestions%
 3580   CLS
 3590   REPEATrow%=RND(4):UNTILQ$(row%)<>""
 3600   choice=RND(LENQ$(row%))
 3610   char=ASC MID$(Q$(row%),choice,1)
 3620   shift=(INSTR(upper$,CHR$char)<>0)
 3630   IF INSTR(azAZ$,CHR$char) AND caps_lock THEN shift=NOTshift
 3640   REM Locate char on the screen.
 3650   us=LEN(SR$(row%)+SRR$(row%))
 3660   IF choice<=us key%=choice ELSE key%=choice-us
 3670   x%=row%*42+84*key%-32
 3680   IF part%=5 x%=x%+11*84: IF row%=2 x%=x%-84
 3690   y%=Ymax-45-95*row%
 3700   NOW=TIME:REPEATUNTILTIME-NOW>50
 3710   lit=FALSE
 3720   PROCDBL("Find "+FNlegend(char),14,1)
 3730   *FX15,0
 3740   Tquestion=TIME
 3750   REPEAT
 3760     PROCset_caps_lock(caps_lock)
 3770     user=INKEY(0)
 3780     delay%=TIME-Tquestion
 3790     IF (delay%>250) AND NOT lit PROChighlight(x%,y%,shift): lit=TRUE
 3800   UNTILuser<>-1
 3810   IF user=char PROCcorrect ELSE PROCwrong
 3820   @%=&90A
 3830   PRINTTAB(8,13);"Press SPACE to continue"
 3840   REPEATUNTILINKEY(-99)
 3850   IF lit THEN PROChighlight(x%,y%,shift)
 3860   PROCcursor_off
 3870 NEXTquestion%
 3880 ENDPROC
 3890 
 3900 DEF FNlegend(c)
 3910 IF c=13 THEN ="RETURN"
 3920 IF c=127 THEN ="DELETE"
 3930 IF c<32 THEN ="CTRL-"+CHR$(c+&40)
 3940 IF c<128 THEN =CHR$c
 3950 =FUNC_keys$(c-127)
 3960 
 3970 DEF FNrepeat(part%)
 3980 CLS
 3990 PROCcursor_off
 4000 PROCDBL(" End of part "+STR$part%,-1,1)
 4010 PRINT''''"You got ";right%;" out of ";Nquestions%;" correct."
 4020 PRINT''"Press   A    to repeat this test."
 4030 PRINT'"Press SPACE to go on to next part."
 4040 IF INKEY(-99) THEN ="NEXT"
 4050 IF INKEY(-66) THEN ="AGAIN"
 4060 GOTO 4040
 4070 
 4080 DEF PROCtext(part%)
 4090 PROCcursor_off
 4100 PROCbigpart
 4110 ON part% GOTO 4120,4210,4310,4450,4540,4630
 4120 PRINT'''" CAPS LOCK will be on in this part."
 4130 PRINT'" This means that the letter keys will"
 4140 PRINT"produce capitals (""upper case""), and"
 4150 PRINT"the other keys will produce the lower"
 4160 PRINT"of the 2 or 3 symbols on the key."
 4170 PRINT'" This part tests only the keys shown"
 4180 PRINT"above."
 4190 PROCstart
 4200 GOTO 4690
 4210 PRINT'''" CAPS LOCK will also be on in this part."
 4220 PRINT" While CAPS LOCK is on, you can obtain"
 4230 PRINT"small (""lower case"") letters by holding"
 4240 PRINT"down SHIFT. SHIFT with the other keys"
 4250 PRINT"will produce the symbol on the top, or"
 4260 PRINT"top left of the key."
 4270 PRINT" This part tests the 'shifted' keys"
 4280 PRINT"shown above."
 4290 PROCstart
 4300 GOTO 4690
 4310 PRINT'''"CAPS LOCK will still be on in this part."
 4320 PRINT" Now all the keys from parts 1 and 2"
 4330 PRINT"will be tested."
 4340 PRINT'" The 'unshifted' keys are shown above."
 4350 PRINT"Press and hold a SHIFT key to see the"
 4360 PRINT"'shifted' keys."
 4370 PRINTTAB(4,13);"Press SPACE to begin the test"
 4380 shifted=FALSE
 4390 REPEAT
 4400   IF INKEY(-1) AND NOT shifted THEN PROCwrite_on_keys(3):PROCwrite_on_keys(2): shifted=TRUE
 4410   IF shifted AND NOT INKEY(-1) THEN PROCwrite_on_keys(2):PROCwrite_on_keys(3): shifted=FALSE
 4420   PROCcursor_off
 4430 UNTIL INKEY(-99) AND NOT shifted
 4440 GOTO 4690
 4450 PRINT'''" Now CAPS LOCK will be turned off."
 4460 PRINT'" The letter keys now produce capital"
 4470 PRINT"letters when pressed with the SHIFT"
 4480 PRINT"key and small letters otherwise.Other"
 4490 PRINT"keys are as in the previous parts."
 4500 PRINT'" This part tests both 'shifted' and"
 4510 PRINT"'unshifted' keys."
 4520 PROCstart
 4530 GOTO 4690
 4540 PRINT'''" A few characters are obtained by using"
 4550 PRINT"the CTRL key in the same way as the"
 4560 PRINT"SHIFT key."
 4570 PRINT'" The characters are printed on the top"
 4580 PRINT"right of some keys and are also shown"
 4590 PRINT"above."
 4600 PRINT'"This part tests these 'control' keys."
 4610 PROCstart
 4620 GOTO 4690
 4630 PRINT'''"f0-f9 and BASIC keywords are obtained"
 4640 PRINT"by using the FUNC key in the same way"
 4650 PRINT"as either the SHIFT or CTRL key."
 4660 PRINT'" The keywords are printed in light brown"
 4670 PRINT"on the front of some keys."
 4680 PROCstart
 4690 ENDPROC
 4700 
 4710 DEF PROCbigpart
 4720 PROCDBL("Part "+STR$part%,-1,0)
 4730 ENDPROC
 4740 
 4750 DEF PROCstart
 4760 PRINTTAB(4,13);"Press SPACE to begin the test"
 4770 REPEATUNTILINKEY(-99)
 4780 ENDPROC
 4790 
 4800 DEF PROCcontrol_keys
 4810 GCOL3,1
 4820 FORI%=11TO12
 4830   MOVE114+I%*84,Ymax-108
 4840   PRINTMID$("~\",I%-10,1)
 4850 NEXTI%
 4860 FORI%=10TO12
 4870   MOVE156+I%*84,Ymax-203
 4880   PRINTMID$("{}]",I%-9,1)
 4890 NEXTI%
 4900 ENDPROC
 4910 
 4920 DEF PROChighlight(x%,y%,shift)
 4930 VDU5
 4940 GCOL4,0
 4950 IF shift THEN PROCinvert(94,Ymax-424,116):PROCinvert(1060,Ymax-424,116)
 4960 IF part%=5 THEN PROCinvert(94,Ymax-329,72)
 4970 IF part%=6 THEN PROCinvert(52,Ymax-235,72)
 4980 PROCinvert(x%,y%,72)
 4990 GCOL0,1
 5000 VDU4
 5010 PROCcursor_off
 5020 ENDPROC
 5030 
 5040 DEF PROCinvert(x%,y%,length%)
 5050 FORline%=y%+4 TO y%+40 STEP4
 5060   MOVEx%+4,line%: DRAWx%+(length%-4),line%
 5070 NEXT
 5080 ENDPROC
 5090 
 5100 DEF PROCcorrect
 5110 PROCDBL("Correct!",-1,4)
 5120 @%=&223
 5130 PRINTTAB(0,7)"You took     ";delay%/100;" seconds."
 5140 total=total+delay%/100
 5150 total=INT(total*100)/100
 5160 right%=right%+1
 5170 PRINTTAB(0,9)"Average time ";total/right%;" seconds."
 5180 ENDPROC
 5190 
 5200 DEF PROCwrong
 5210 IF NOT lit THEN PROChighlight(x%,y%,shift): lit=TRUE
 5220 PROCDBL("You typed "+FNlegend(user),-1,3)
 5230 IF FNconfused THEN PROCconfused_mess: GOTO5260
 5240 PRINTTAB(0,7)"You should have pressed ";FNkey_press(char)
 5250 PRINT'"instead of ";FNkey_press(user)
 5260 ENDPROC
 5270 
 5280 DEF FNconfused
 5290 confusion$="l1:|-_O0"
 5300 p1=INSTR(confusion$,CHR$user)
 5310 p2=INSTR(confusion$,CHR$char)
 5320 IF p1<p2 THEN min=p1 ELSE min=p2
 5330 =(ABS(p1-p2)=1)AND((min MOD 2)=1)
 5340 
 5350 DEF PROCconfused_mess
 5360 IF INSTR("l1",CHR$user) THEN 5420
 5370 IF INSTR(":|",CHR$user) THEN 5450
 5380 IF INSTR("-_",CHR$user) THEN 5480
 5390 PRINTTAB(0,7);"You have confused the letter ""O"" with"
 5400 PRINT'"the number ""0""."
 5410 GOTO 5500
 5420 PRINTTAB(0,7);"You have confused the letter ""l"" with"
 5430 PRINT'"the number ""1""."
 5440 GOTO 5500
 5450 PRINTTAB(0,7);"You have confused the colon "":"" with"
 5460 PRINT'"the vertical bar character ""|""."
 5470 GOTO 5500
 5480 PRINTTAB(0,7);"You have confused the minus ""-"" with"
 5490 PRINT'"the underline ""_""."
 5500 ENDPROC
 5510 
 5520 DEF FNkey_press(c)
 5530 IF c=13 THEN ="RETURN"
 5540 IF c=32 THEN ="SPACE"
 5550 IF c=127 THEN ="DELETE"
 5560 IF c<32 THEN ="CTRL with "+CHR$(c+&40)
 5570 i=INSTR("~\{}]",CHR$c)
 5580 IF i THEN ="CTRL with "+FNlegend(ASC MID$(csr_vals$,i,1))
 5590 IF NOT caps_lock THEN 5630
 5600 i=INSTR(azAZ$,CHR$c)
 5610 IF i=0 THEN 5630
 5620 IF i<=26 THEN ="SHIFT with "+CHR$(c-&20) ELSE =CHR$c
 5630 IF INSTR(lower$,CHR$c) THEN =FNlegend(c)
 5640 i=INSTR(upper$,CHR$c)
 5650 IF i THEN ="SHIFT with "+FNlegend(ASC MID$(lower$,i,1))
 5660 ="FUNC with "+MID$(func_base$,c-127,1)
 5670 
 5680 DEF FNagain
 5690 PRINT'''" You have completed all the parts."
 5700 PRINT'"You can now repeat any of the parts, or"
 5710 PRINT'"go to the End of the program."
 5720 PRINT''"CAPS LOCK ON"
 5730 PRINT'"  1. Unshifted keys"
 5740 PRINT'"  2. Shifted keys"
 5750 PRINT'"  3. Unshifted & shifted keys"
 5760 PRINT'"CAPS LOCK OFF"
 5770 PRINT'"  4. Unshifted & shifted keys"
 5780 PRINT'"  5. CTRL keys"
 5790 PRINT'"  6. FUNC keys"
 5800 PRINT''"  E. Go to the end of the program."
 5810 *FX15,0
 5820 PRINT''"Your choice ? ";
 5830 REPEAT
 5840   ANSWER$=INKEY$(0)
 5850 UNTIL INSTR(" 123456Ee",ANSWER$) > 1
 5860 IF INSTR("Ee",ANSWER$) THEN =-1
 5870 =VAL(ANSWER$)
 5880 
 5890 DEF PROCDBL(A$,x%,y%)
 5900 IFx%<0THENPRINTTAB((38-LENA$)/2,y%);ELSEPRINTTAB(x%,y%);
 5910 FORCH%=1TOLENA$
 5920   K%=FNCHAR(ASCMID$(A$,CH%,1))
 5930   VDU254,10,8,255,11
 5940 NEXT
 5950 ENDPROC
 5960 
 5970 DEF FNCHAR(C%)
 5980 ?BLOCK=C%: A%=10: X%=BLOCK: Y%=BLOCK DIV 256: CALL&FFF1
 5990 FORJ%=0TO1
 6000   VDU23,J%+254
 6010   FORI%=2TO9
 6020     VDUBLOCK?(J%*4+I%DIV2)
 6030   NEXT,
 6040   =0
