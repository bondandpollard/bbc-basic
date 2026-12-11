   10 REM AIRCRAFT LOG
   20 REM   DATABASE
   30 REM (C) I. BOND 1985
   40 MODE 1
   50 PROCinit
   60 PROCinstruct
   70 REPEAT
   80   PROCask
   90 UNTIL FALSE
  100 END
  110 DEF PROCinit
  120 VDU 23,1,0;0;0;0;
  130 *FX 11,0
  140 VDU 19,2,4;0;
  150 *KEY 1"FILE"
  160 *KEY 10"OLD|MRUN|M"
  170 ON ERROR RUN
  180 ENDPROC
  190 DEF PROCload
  200 VDU 26:COLOUR 130:CLS
  210 VDU 28,0,31,39,27:COLOUR 131:CLS
  220 PRINT''TAB(9)"<SHIFT> for next page"
  230 VDU 28,0,4,39,0:CLS
  240 INPUT TAB(12,1)"File name: "Name$
  250 COLOUR 1:PRINT TAB(14,3)"PLAY TAPE"
  260 A=OPENIN Name$
  270 CLS
  280 INPUT #A,date$,loc$,time$
  290 PRINT TAB(14,1)"Date: ":PRINT TAB(10,2)"Location: ":PRINT TAB(14,3)"Time: "
  300 COLOUR 2:PRINT TAB(20,1)date$:PRINT TAB(20,2)loc$:PRINT TAB(20,3)time$
  310 VDU 28,0,26,39,5:COLOUR 130:CLS:COLOUR 3
  320 LET H=0
  330 REPEAT
  340   H=H+1
  350   IF H>20 THEN REPEAT:UNTIL INKEY(-1):CLS:H=1
  360   INPUT #A,reg$,op$,type$
  370   PRINT TAB(2,H)reg$ TAB(17,H)op$ TAB(32,H)type$
  380 UNTIL EOF#A
  390 CLOSE #A
  400 ENDPROC
  410 DEF PROCcreate
  420 VDU 26:COLOUR 130:CLS
  430 VDU 28,0,31,39,27:COLOUR 131:CLS
  440 VDU 28,0,4,39,0:CLS
  450 INPUT TAB(0,1)"File name: "Name$
  460 COLOUR 1:PRINT:A=OPENOUT Name$:CLS
  470 COLOUR 0:INPUT TAB(10,1)"Enter date: "date$
  480 INPUT TAB(6,2)"Enter location: "loc$:INPUT TAB(10,3)"Enter time: "time$
  490 PRINT #A,date$,loc$,time$
  500 VDU 28,0,26,39,5:COLOUR 130:CLS:COLOUR 3
  510 LET N=0
  520 REPEAT
  530   N=N+1
  540   PRINT TAB(13,1)"ENTRY No.: ";N
  550   PRINT TAB(2,7)"Enter" TAB(17,7)"Enter" TAB(32,7)"Enter"
  560   PRINT TAB(2,9)"reg." TAB(17,9)"op." TAB(32,9)"type."
  570   INPUT TAB(2,12);reg$:INPUT TAB(17,12);op$:INPUT TAB(32,12);type$
  580   PRINT #A,reg$,op$,type$
  590   CLS:UNTIL reg$ = ""
  600 CLOSE #A
  610 VDU 7:PRINT TAB(15,9)"STOP TAPE" TAB(14,11)"File SAVE'd"
  620 ENDPROC
  630 DEF PROCask
  640 VDU 28,0,31,39,27
  650 COLOUR 131:CLS:COLOUR 1
  660 PRINT TAB(10,1)"<L>":COLOUR 2:PRINT TAB(14,1)"= Load log"
  670 COLOUR 1:PRINT TAB(10,3)"<C>":COLOUR 2:PRINT TAB(14,3)"= Create log"
  680 KEY = GET:VDU 7
  690 IF KEY = 76 THEN PROCload:ENDPROC
  700 IF KEY = 67 THEN PROCcreate:ENDPROC
  710 GOTO 680:ENDPROC
  720 DEF PROCinstruct
  730 COLOUR 129:CLS:COLOUR 131
  740 VDU 28,4,5,35,1,12
  750 COLOUR 2:PRINT''TAB(5)"AIRCRAFT LOG DATABASE"
  760 VDU 26,28,1,30,38,7,12
  770 COLOUR 0:INPUT TAB(7,2)"See instructions (Y/N)";ask$
  780 IF ask$="N" OR ask$="n" THEN GOTO 980
  790 CLS:COLOUR 1
  800 PRINT TAB(11,1)"CREATING A LOG"
  810 COLOUR 2:PRINT TAB(3,4)"This part of the program enables"TAB(1,6)"the user to store registration logs"TAB(1,8)"on tape."
  820 PRINT TAB(3,10)"First of all the computer will ask"TAB(1,12)"you for the file name. Call each log"TAB(1,14)"'FILE' (You will find this on the f1"TAB(1,16)"key) followed by the appropriate"TAB(1,18)"number in the sequence, eg. FILE1,"
  830 PRINT TAB(1,20)"FILE2 etc."
  840 PROChitkey:COLOUR 2
  850 PRINT TAB(3,2)"Record your logs on the 'FILE'"TAB(1,4)"cassette included, and make a note of"TAB(1,6)"where each log is in the table also"TAB(1,8)"provided."
  860 PRINT TAB(3,10)"The computer asks for the date on"TAB(1,12)"which the log was taken, the location"TAB(1,14)"and the times between which the air-"TAB(1,16)"craft were seen."
  870 PRINT TAB(3,18)"After typing in this information,"TAB(1,20)"you will then be asked to enter the"
  880 PROChitkey:COLOUR 2
  890 PRINT TAB(1,2)"registration, operator and type of"TAB(1,4)"each aircraft in turn."
  900 PRINT TAB(3,6)"To terminate input press <RETURN>"TAB(1,8)"three times when asked to enter the"TAB(1,10)"next 'reg., op. and type'."
  910 PROChitkey:COLOUR 1
  920 PRINT TAB(10,1)"LOADING A LOG"
  930 COLOUR 2:PRINT TAB(3,4)"The computer will ask you for the"TAB(1,6)"name of the log to be loaded, eg."TAB(1,8)"FILE1. Refer to your table for the"TAB(1,10)"position of the log on the file"TAB(1,12)"cassette. Align the tape and press"
  940 PRINT TAB(1,14)"'PLAY' on the tape recorder."
  950 PRINT TAB(3,16)"Note that a log may load in several"TAB(1,18)"parts according to its length."
  960 COLOUR 0:INPUT TAB(3,22)"See instructions again (Y/N)";ans$
  970 IF ans$="Y" OR ans$="y" THEN GOTO 790
  980 CLS:COLOUR 1:PRINT TAB(9,2)"<L>"TAB(9,4)"<C>":COLOUR 2:PRINT TAB(13,2)"= Load log"TAB(13,4)"= Create log"
  990 KEY = GET:VDU 7
 1000 IF KEY = 76 THEN PROCload:ENDPROC
 1010 IF KEY = 67 THEN PROCcreate:ENDPROC
 1020 GOTO 990:ENDPROC
 1030 DEF PROChitkey
 1040 COLOUR 0
 1050 PRINT TAB(12,22)"Hit a key ...."
 1060 G = GET:SOUND 1,-15,40,5
 1070 CLS
 1080 ENDPROC
