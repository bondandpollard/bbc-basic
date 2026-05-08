10 REM * MESSAGE *
20 REM * I. A. Bond *
30 REM * Programs for the Electron *
40 MODE 5
50 VDU 23,1,0;0;0;0;
60 PRINT TAB(6,15);"MESSAGE1"
70 FOR I=0 TO 5000:NEXT
80 MODE 1
90 COLOUR 135:CLS:COLOUR 0
100 PRINT TAB(5,10)"You have now come to the end of"TAB(1,12)"these programs."
110 PRINT TAB(5,14)"I hope that you have enjoyed the"TAB(1,16)"games."
120 PRINT TAB(5,20)"(c)I.Bond 1984"
130 PRINT TAB(5,30)"Press SPACE when ready...."
140 REPEAT:UNTIL GET$=" "
150 MODE 6:CHAIN""