   10 REM * E.P.C. 1 Inroduction * (DATASPLAY) **
   20 REM * Ian Bond *
   30 MODE 1
   35 VDU 23,1,0;0;0;0;: *FX 11,0
   50 CLS
   60 PROCintro
   70 PROCmenu
   80 PROCask
  100 PROCpage(A%)
  110 PROCprint(A%):REPEAT UNTIL GET$=" ":GOTO 70:END
  120 DEF PROCintro
  130 COLOUR 1:COLOUR 131:CLS
  140 PRINT TAB(7,2)"PROGRAMS FOR THE ELECTRON";TAB(12,5)"INTRODUCTION"
  145 S$="~":T$=STRING$(25,S$):PRINT TAB(7,3);T$:U$=STRING$(12,S$):PRINT TAB(12,6);U$
  150 PRINT TAB(10,10)"Welcome to the 'PROGRAMS ";TAB(1,12);"for the ELECTRON' cassette.";TAB(10,14)"You will find a list of 20";TAB(1,16);"exciting programs on the next page.";TAB(5,25);"Press SPACE to continue...."
  160 REPEAT:UNTIL GET$=" "
  165 CLS
  170 ENDPROC
  190 DEF PROCmenu
  200 VDU 28,0,25,39,0:COLOUR 1:COLOUR 131:CLS
  210 PRINT TAB(15,1)"* M E N U *"
  220 PRINT TAB(15,2)"~~~~~~~~~~~"
  230 FOR Z%=1 TO 21
  240   PRINT TAB(5,Z%+3);"PAGE: ";Z%
  250 NEXT Z%
  260 PRINT TAB(15,4)"GOLF"TAB(15,5)"RALLY"TAB(15,6)"POSITRON"TAB(15,7)"GOMOKU"TAB(15,8)"MARSLANDER"TAB(15,9)"POSITRON INVADERS";TAB(15,10)"STAR FIGHTER";TAB(15,11)"SKETCH";TAB(15,12)"MESSAGE1";TAB(15,13)"SWOOP"
  270 PRINT TAB(15,14)"CHUCKIE EGG";TAB(15,15)"DARE DEVIL DENIS";TAB(15,16)"CYBERTRON MISSION";TAB(15,17)"MESSAGE2";TAB(15,18)"BLAGGER";TAB(15,19)"KILLER GORILLA";TAB(15,20)"MESSAGE3";TAB(15,21)"PEDRO";TAB(15,22)"E.M.B.A"
  280 PRINT TAB(15,23)"BYE!!"
  290 VDU 19,2,11,0,0,0:COLOUR 2:PRINT TAB(15,24);"(LOADS NEXT PROGRAM)"
  300 ENDPROC
  310 DEF PROCask
  320 VDU 28,0,30,39,25
  330 COLOUR 7:COLOUR 129
  350 REPEAT:CLS:INPUT TAB(10,2)"Which page (1-21)";A%;:UNTIL A%>0 AND A%<22
  355 IF A%=21 THEN CLS:CLEAR:PRINT "PLAY TAPE":CHAIN"" ELSE ENDPROC
  370 DEF PROCpage(A%)
  380 VDU 26:COLOUR 1:COLOUR 131:CLS
  390 PRINT TAB(5,1);"PAGE ";A%
  395 PRINT TAB(4,2);"~~~~~~~~~"
  400 ENDPROC
  410 DEF PROCprint(A%)
  420 RESTORE (A%+500)
  430 READ A$,B$,C$,D$,E$
  440 PRINT''"NAME: ";A$;''"TAPE: ";B$;''"SIDE: ";C$;''"BLOCK: ";D$;''"INFORMATION: ";E$;'''"Press SPACE to see MENU....":ENDPROC
  501 DATA GOLF,1,1,16-30,An excellent game with 18 holes for up to 5 players.
  502 DATA RALLY,1,1,38-47,You are a rally driver in a fast moving simulation game.
  503 DATA POSITRON,1,1,55-63,Can you save the world in an action-packed Space Invader game for 1 player?
  504 DATA GOMOKU,1,1,72-93,Pit your wits against the computer in a modern version of an ancient game.
  505 DATA MARSLANDER,1,1,101-119,Can you land your spaceship on the craggy surface of hostile Mars?
  506 DATA POSITRON INVADERS,1,1,130-166,All of your nerve is needed in this arcade-style game(My highest score is 197210).
  507 DATA STAR FIGHTER,1,1,173-200,Pilot your fighter through space shooting down the enemy ships in an exciting 3D game.
  508 DATA SKETCH,1,1,210-224,Become an artist in this colourful drawing program.
  509 DATA MESSAGE1,1,1,240-242,This program reminds you to turn the tape over to side 2.
  510 DATA SWOOP,1,2,00-48,Defend your base by shooting down the fast swooping Birdmen.
  511 DATA CHUCKIE EGG,1,2,58-90,How well can you defend your crops from the hungry Chickens?
  512 DATA DARE DEVIL DENIS,1,2,100-154,Will you complete all your stunts or will the director fire you?
  513 DATA CYBERTRON MISSION,1,2,164-222,Fight your way through a complicated maze collecting treasure.
  514 DATA MESSAGE2,1,2,234-235,Reminds you to turn the tape over and continue on tape 2(Side 3).
  515 DATA BLAGGER,2,3,00-70,Can you steal the keys and crack open the safe?
  516 DATA KILLER GORILLA,2,3,80-138,Rescue the maiden from the clutches of the gorilla in this sensational game.
  517 DATA MESSAGE3,2,3,148-151,Reminds you to turn the tape over and continue on side 4.
  518 DATA PEDRO,2,4,00-86,Stop the rodents stealing your seeds in this fast moving all action game.The graphics are second to none.
  519 DATA ESCAPE FROM MOONBASE ALPHA,2,4,94-150,Pick your way through a complicated maze of rooms finding gold as you go.Can you find The Doctor and escape?
  520 DATA BYE!!,2,4,160-163,A farewell message telling you that you have reached the end of the cassette!
