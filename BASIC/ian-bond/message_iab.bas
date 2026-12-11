10 REM * MESSAGE *
20 REM * I. A. Bond *
30 REM * Programs for the Electron *
40 MODE 5
50 VDU 23,1,0;0;0;0;
60 PRINT TAB(6,15);"MESSAGE1"
70 FOR I=0 TO 5000:NEXT
80 MODE 1
90 COLOUR 135:CLS:COLOUR 0
100 PRINT TAB(5,10)"You have now come to the end of"TAB(1,12)"side 1."
110 PRINT TAB(5,14)"Please turn the cassette over"TAB(1,16)"and rewind tape to continue on side 2."
120 PRINT TAB(5,30)"Press SPACE when ready...."
130 REPEAT:UNTIL GET$=" "
140 MODE 6:CHAIN""