   10 REM DODGEMS
   20 REM Electron Introductory Cassette
   30 REM Authors J.G. and T.D.
   40 
   50 ONERRORRUN
   60 HIMEM=&3000
   70 FORI%=0TO&3FFSTEP4:I%!&3000=I%!(PAGE+&1100):NEXT
   80 IFM%=1234THEN90ELSEIFM%=5678THEN100ELSEMODE5:VDU19,3,4;0;:COLOUR2:PRINTTAB(0,5)"Does your cassette"''"recorder have motor"''"control (Y/N)?";:IF(GETAND&DF)=ASC"Y"THENM%=5678:GOTO100ELSEM%=1234
   90 SOUND1,-15,121,60:MODE5:VDU19,3,4;0;:COLOUR1:PRINTTAB(8,9)"STOP";:COLOUR3:PRINTTAB(6,13)"the tape":COLOUR2:PRINTTAB(4,25)"Press SPACE"TAB(4,27)"to continue":REPEATUNTILGET=32:SOUND&11,0,0,0
  100 !&8C=!&20E
  110 ON ERROR GOTO 120
  120 CLEAR
  130 DIMd%(3),e%(3),K%19,MAP 255,BLOCK 8
  140 osword=&FFF1
  150 PROCINITDBL
  160 ON ERROR GOTO 780
  170 MODE4:PROCOFF:PROCDBL("Dodgems",12):N%=INKEY500
  180 MODE4:PROCOFF:PRINT
  190 PRINT"    You  are  in  control  of  a red"
  200 PRINT"    car  driving  through  a maze of"
  210 PRINT"    roads  which  each contain a row"
  220 PRINT"    of  dots.  You  must drive along"
  230 PRINT"    every road and clear the dots on"
  240 PRINT"    them to score the maximum number"
  250 PRINT"    of points."'
  260 PRINT"    Unfortunately, there's a magenta"
  270 PRINT"    computer  car  coming  the other"
  280 PRINT"    way  whose  sole purpose in life"
  290 PRINT"    is to crash into you !"'
  300 PRINT"    You  control  the  car with five"
  310 PRINT"    keys, as follows:-"'
  320 PRINT"      Z - LEFT         X - RIGHT"
  330 PRINT"      / - DOWN         : - UP"'
  340 PRINT"           SPACE - Go faster"'
  350 PRINT"    While  you  are holding down the"
  360 PRINT"    space bar,  you  can only change"
  370 PRINT"    one  lane  at a time, but if you"
  380 PRINT"    slow  down  you can change up to"
  390 PRINT"    two lanes at a time."
  400 PRINT"    If  you  crash, press any key to"
  410 PRINT"    continue."'
  420 PRINTTAB(6)"Press the SPACE BAR to start";
  430 *FX15,1
  440 REPEATUNTILGET=32
  450 FORI%=0TO3:READd%(I%),e%(I%):NEXT
  460 wrch=&30BF
  470 ?&75=0:!&20E=(!&8C AND &FFFF0000)ORwrch
  480 ENVELOPE1,1,0,0,0,0,0,0,126,-126,0,0,126,0
  490 D%=60:B%=0:A%=96:E%=80:F%=0:A=2:REPEATG%=0:MODE5:PROCOFF:VDU19,3,2;0;19,2,5;0;:N%=20:FORI%=0TO19:K%?I%=TRUE:NEXT:L%=1208:H%=992:i%=36:h%=40:Y%=520:g%=648:FORI%=0TO5:Z%=7+2*(I%=0ORI%=5):J%=I%*A%+h%:Q%=I%*E%+i%:MOVEJ%,Q%
  500     DRAWJ%,H%-Q%:DRAWL%-J%,H%-Q%:DRAWL%-J%,Q%:DRAWJ%,Q%:MOVEJ%,438:PLOTZ%,J%,548:MOVE536,Q%:PLOTZ%,664,Q%:MOVEL%-J%,438:PLOTZ%,L%-J%,548:MOVE536,H%-Q%:PLOTZ%,664,H%-Q%:NEXT:FORI%=h%TOh%+5*A%STEP48:FORJ%=i%TOi%+5*E%STEPh%:PLOT69,I%,J%:PLOT69,I%+g%,J%
  510       PLOT69,I%,J%+Y%:PLOT69,I%+g%,J%:PLOT69,I%+g%,J%+Y%:NEXT,:c%=550:m%=620:O%=104:P%=O%:H%=0:R%=0:S%=2:B=2.5:PRINTTAB(9,16);A-1:T%=0:U%=0:V%=0:PROCI:REPEATPLOT224+R%,c%,O%-12
  520       PLOT228+S%,m%,P%-12:W%=R%AND1:X%=c%:q%=O%:r%=m%:s%=P%:t%=S%:c%=c%+d%(R%)*B:O%=O%+e%(R%)*B:x%=d%(S%)*A:m%=m%+x%:y%=e%(S%)*A:P%=P%+y%:H%=1+H%AND1:V%=-INKEY-99:B=(1+V%)*2.5:IFABS(c%-600)>29PROCS:GOTO550
  530       C%=TRUE:IFINKEY-73Q%=(O%>500)*2+1:PROCR:IFQ%O%=O%+E%
  540       IFINKEY-105Q%=(O%<500)*2+1:PROCR:IFQ%O%=O%-E%
  550       IFABS(O%-512)>19PROCQ:GOTO580
  560       o%=TRUE:IFINKEY-67Q%=(c%>500)*2+1:PROCR:IFQ%c%=c%+A%
  570       IFINKEY-98Q%=(c%<500)*2+1:PROCR:IFQ%c%=c%-A%
  580       IFb%PROCC
  590       Z%=104+T%*E%:Y%=946-T%*E%:f%=64+T%*A%:g%=1100-T%*A%:IFc%<f%PROCZ:c%=f%ELSEIFc%>g%PROCZ:c%=g%ELSEIFO%<Z%PROCZ:O%=Z%ELSEIFO%>Y%PROCZ:O%=Y%
  600       IFABS(m%-600)<ABSx%DIV2F%=SGN(U%-T%):U%=U%-F%:P%=((P%<500)*2+1)*F%*E%+P%
  610       IFABS(P%-500)<ABSy%DIV2F%=SGN(U%-T%):U%=U%-F%:m%=((m%<601)*2+1)*F%*A%+m%
  620       Z%=104+U%*E%:Y%=946-U%*E%:f%=64+U%*A%:g%=1100-U%*A%:IFm%<f%PROCV:m%=f%ELSEIFm%>g%PROCV:m%=g%ELSEIFP%<Z%PROCV:P%=Z%ELSEIFP%>Y%PROCV:P%=Y%
  630       IFG%=0THEN650ELSEVDU19,0,11;0;:SOUND0,-15,4,20:N%=TIME:REPEATA%=INKEY-1:UNTILTIME-N%>=100:*FX15,1
  640       A%=GET:UNTILTRUE:UNTILTRUE:GOTO490
  650   IFABS(c%+32-m%)<D%IFABS(O%-16-P%)<D%/2:G%=TRUE
  660   PLOT228+t%,r%,s%-12:PLOT232+W%,X%,q%-12:UNTILN%=b%:A=A+1:UNTILFALSE
  670 DATA-12,0,0,8,12,0,0,-8
  680 DEFPROCR T%=T%+Q%:IFT%<0T%=0:Q%=0 ELSEIFT%>4T%=4:Q%=0
  690 DEFPROCC IFH%ORV%B%=B%+1:PRINTCHR$30'B%:SOUND17,1,200,1
  700 DEFPROCI o%=FALSE:C%=FALSE:I%=T%*4+R%:IFK%?I%b%=TRUE:N%=N%-1:K%?I%=FALSE ELSEb%=FALSE
  710 DEFPROCQ IFo%PROCI
  720 DEFPROCS IFC%PROCI
  730 DEFPROCV S%=S%-1AND3
  740 DEFPROCZ R%=1+R%AND3
  750 ENDPROC
  760 
  770 REM Error handler
  780 !&20E=!&8C
  790 IF ERR<>17 REPORT:PRINT" at line ";ERL:END
  800 MODE4:PROCCEN("Do you want to go on to",12):PROCCEN("the next program (Y/N)?",13):PROCYN
  810 IFY%=0THEN120
  820 PRINT'"Play tape"'
  830 CHAIN""
  840 
  850 DEFPROCYN
  860 Y%=-1
  870 X%=GET
  880 X%=X%AND&DF:IFX%<>78ANDX%<>89THEN870
  890 Y%=1:IFX%=78THENY%=0
  900 VDUX%,8:ENDPROC
  910 
  920 DEFPROCOFF VDU23,1,0;0;0;0;:ENDPROC
  930 
  940 DEFPROCCEN(A$,Y%) PRINTTAB(19-LENA$/2,Y%)A$;:ENDPROC
  950 
  960 DEFPROCINITDBL $MAP=STRING$(255,CHR$0):MAP?255=0:CHARPTR=224:ENDPROC
  970 
  980 DEFPROCDBL(A$,y%)LOCALK%:B$="":C$="":FORCH%=1TOLENA$:K%=FNCHAR(ASCMID$(A$,CH%,1)):B$=B$+CHR$K%:C$=C$+CHR$(K%+1):NEXT:K%=19-LENA$/2
  990 DBL$=CHR$31+CHR$K%+CHR$y%+B$+CHR$31+CHR$K%+CHR$(y%+1)+C$:PRINTDBL$;:ENDPROC
 1000 
 1010 DEFFNCHAR(C%)IFMAP?C%THEN=MAP?C%ELSEIFCHARPTR>=256STOP ELSEMAP?C%=CHARPTR:?BLOCK=C%:A%=10:X%=BLOCK:Y%=BLOCK DIV 256:CALLosword
 1020 FORJ%=0TO1:VDU23,CHARPTR+J%:FORI%=2TO9:VDUBLOCK?(J%*4+I%DIV2):NEXT,:CHARPTR=CHARPTR+2:=MAP?C%
