//Notes: = ; ' cant be macroed.
//------------------------------------------------
mob/var/macroreset=0
mob/var/list
	keyboard=list(macroTILDE="parent=macro;name=`+REP;command=defaultmacro",macro1="parent=macro;name=1+REP;command=defaultmacro",macro2="parent=macro;name=2+REP;command=defaultmacro",macro3="parent=macro;name=3+REP;command=defaultmacro",macro4="parent=macro;name=4+REP;command=defaultmacro",macro5="parent=macro;name=5+REP;command=defaultmacro",macro6="parent=macro;name=6+REP;command=defaultmacro",macro7="parent=macro;name=7+REP;command=defaultmacro",macro8="parent=macro;name=8+REP;command=defaultmacro",macro9="parent=macro;name=9+REP;command=defaultmacro",macro0="parent=macro;name=0+REP;command=defaultmacro",macroDASH="parent=macro;name=-+REP;command=defaultmacro",
		macroQ="parent=macro;name=Q+REP;command=defaultmacro",macroW="parent=macro;name=W+REP;command=defaultmacro",macroE="parent=macro;name=E+REP;command=defaultmacro",macroR="parent=macro;name=R+REP;command=defaultmacro",macroT="parent=macro;name=T+REP;command=defaultmacro",macroY="parent=macro;name=Y+REP;command=defaultmacro",macroU="parent=macro;name=U+REP;command=defaultmacro",macroI="parent=macro;name=I+REP;command=defaultmacro",macroO="parent=macro;name=O+REP;command=defaultmacro",macroP="parent=macro;name=P+REP;command=defaultmacro",macroLBRACE="parent=macro;name=\[+REP;command=defaultmacro",macroRBRACE="parent=macro;name=]+REP;command=defaultmacro",
		macroA="parent=macro;name=A+REP;command=defaultmacro",macroS="parent=macro;name=S+REP;command=defaultmacro",macroD="parent=macro;name=D+REP;command=defaultmacro",macroF="parent=macro;name=F+REP;command=defaultmacro",macroG="parent=macro;name=G+REP;command=defaultmacro",macroH="parent=macro;name=H+REP;command=defaultmacro",macroJ="parent=macro;name=J+REP;command=defaultmacro",macroK="parent=macro;name=K+REP;command=defaultmacro",macroL="parent=macro;name=L+REP;command=defaultmacro",
		macroZ="parent=macro;name=Z+REP;command=defaultmacro",macroX="parent=macro;name=X+REP;command=defaultmacro",macroC="parent=macro;name=C+REP;command=defaultmacro",macroV="parent=macro;name=V+REP;command=defaultmacro",macroB="parent=macro;name=B+REP;command=defaultmacro",macroN="parent=macro;name=N+REP;command=defaultmacro",macroM="parent=macro;name=M+REP;command=defaultmacro",macroCOMMA="parent=macro;name=,+REP;command=defaultmacro",macroPERIOD="parent=macro;name=.+REP;command=defaultmacro",macroSLASH="parent=macro;name=/+REP;command=defaultmacro",macroSPACE="parent=macro;name=Space+REP;command=defaultmacro",
		macroNum0="parent=macro;name=NUMPAD0+REP;command=defaultmacro",macroNum1="parent=macro;name=NUMPAD1+REP;command=defaultmacro",macroNum2="parent=macro;name=NUMPAD2+REP;command=defaultmacro",macroNum3="parent=macro;name=NUMPAD3+REP;command=defaultmacro",macroNum4="parent=macro;name=NUMPAD4+REP;command=defaultmacro",macroNum5="parent=macro;name=NUMPAD5+REP;command=defaultmacro",macroNum6="parent=macro;name=NUMPAD6+REP;command=defaultmacro",macroNum7="parent=macro;name=NUMPAD7+REP;command=defaultmacro",macroNum8="parent=macro;name=NUMPAD8+REP;command=defaultmacro",macroNum9="parent=macro;name=NUMPAD9+REP;command=defaultmacro")
//------------------------------------------------
mob/standard/verb
	defaultmacro()
		set category=null
		set hidden=1
		usr<<"This macro is currently blank."
//------------------------------------------------
	macrowinspawn()
		set category=null
		set hidden=1
		if(!usr.cansave) return
		winshow(usr,"macroswindow1",2)
		usr.refreshmacros()
//------------------------------------------------
	closemacrowin()
		set category=null
		set hidden=1
		usr<<output(null,"macroswindow1.macrowinout2")
		winshow(usr,"macroswindow1",0)
//------------------------------------------------
	clearmacros()
		set category=null
		set hidden=1
		switch(alert(usr,"Are you sure you want to clear your macros?","Confirmation","Yes","No"))
			if("Yes")
				usr.keyboard=list(macroTILDE="parent=macro;name=`+REP;command=defaultmacro",macro1="parent=macro;name=1+REP;command=defaultmacro",macro2="parent=macro;name=2+REP;command=defaultmacro",macro3="parent=macro;name=3+REP;command=defaultmacro",macro4="parent=macro;name=4+REP;command=defaultmacro",macro5="parent=macro;name=5+REP;command=defaultmacro",macro6="parent=macro;name=6+REP;command=defaultmacro",macro7="parent=macro;name=7+REP;command=defaultmacro",macro8="parent=macro;name=8+REP;command=defaultmacro",macro9="parent=macro;name=9+REP;command=defaultmacro",macro0="parent=macro;name=0+REP;command=defaultmacro",macroDASH="parent=macro;name=-+REP;command=defaultmacro",
					macroQ="parent=macro;name=Q+REP;command=defaultmacro",macroW="parent=macro;name=W+REP;command=defaultmacro",macroE="parent=macro;name=E+REP;command=defaultmacro",macroR="parent=macro;name=R+REP;command=defaultmacro",macroT="parent=macro;name=T+REP;command=defaultmacro",macroY="parent=macro;name=Y+REP;command=defaultmacro",macroU="parent=macro;name=U+REP;command=defaultmacro",macroI="parent=macro;name=I+REP;command=defaultmacro",macroO="parent=macro;name=O+REP;command=defaultmacro",macroP="parent=macro;name=P+REP;command=defaultmacro",macroLBRACE="parent=macro;name=\[+REP;command=defaultmacro",macroRBRACE="parent=macro;name=]+REP;command=defaultmacro",
					macroA="parent=macro;name=A+REP;command=defaultmacro",macroS="parent=macro;name=S+REP;command=defaultmacro",macroD="parent=macro;name=D+REP;command=defaultmacro",macroF="parent=macro;name=F+REP;command=defaultmacro",macroG="parent=macro;name=G+REP;command=defaultmacro",macroH="parent=macro;name=H+REP;command=defaultmacro",macroJ="parent=macro;name=J+REP;command=defaultmacro",macroK="parent=macro;name=K+REP;command=defaultmacro",macroL="parent=macro;name=L+REP;command=defaultmacro",
					macroZ="parent=macro;name=Z+REP;command=defaultmacro",macroX="parent=macro;name=X+REP;command=defaultmacro",macroC="parent=macro;name=C+REP;command=defaultmacro",macroV="parent=macro;name=V+REP;command=defaultmacro",macroB="parent=macro;name=B+REP;command=defaultmacro",macroN="parent=macro;name=N+REP;command=defaultmacro",macroM="parent=macro;name=M+REP;command=defaultmacro",macroCOMMA="parent=macro;name=,+REP;command=defaultmacro",macroPERIOD="parent=macro;name=.+REP;command=defaultmacro",macroSLASH="parent=macro;name=/+REP;command=defaultmacro",macroSPACE="parent=macro;name=Space+REP;command=defaultmacro",
					macroNum0="parent=macro;name=NUMPAD0+REP;command=defaultmacro",macroNum1="parent=macro;name=NUMPAD1+REP;command=defaultmacro",macroNum2="parent=macro;name=NUMPAD2+REP;command=defaultmacro",macroNum3="parent=macro;name=NUMPAD3+REP;command=defaultmacro",macroNum4="parent=macro;name=NUMPAD4+REP;command=defaultmacro",macroNum5="parent=macro;name=NUMPAD5+REP;command=defaultmacro",macroNum6="parent=macro;name=NUMPAD6+REP;command=defaultmacro",macroNum7="parent=macro;name=NUMPAD7+REP;command=defaultmacro",macroNum8="parent=macro;name=NUMPAD8+REP;command=defaultmacro",macroNum9="parent=macro;name=NUMPAD9+REP;command=defaultmacro")
				for(var/x in usr.keyboard) winset(usr,"macro.[x]","[usr.keyboard["[x]"]]")
				usr.refreshmacros()
//------------------------------------------------
	keyboardmacros(var/a as text)
		set category=null
		set hidden=1
		if(!a)return
		var/MacroName=copytext(usr.keyboard["[a]"],1,(a=="macroSPACE"?37:a=="macroNum1"?39:a=="macroNum2"?39:a=="macroNum3"?39:a=="macroNum4"?39:a=="macroNum5"?39:a=="macroNum6"?39:a=="macroNum7"?39:a=="macroNum8"?39:a=="macroNum9"?39:33))
		var/MacroCommand=input(usr,"Enter the command.","Macros",copytext(usr.keyboard["[a]"],(a=="macroSPACE"?37:a=="macroNum0"?39:a=="macroNum1"?39:a=="macroNum2"?39:a=="macroNum3"?39:a=="macroNum4"?39:a=="macroNum5"?39:a=="macroNum6"?39:a=="macroNum7"?39:a=="macroNum8"?39:a=="macroNum9"?39:33))) as text
		usr.keyboard["[a]"]="[MacroName][MacroCommand]"
		winset(usr,"macro.[a]","[usr.keyboard["[a]"]]")
		usr.refreshmacros()
//------------------------------------------------
mob/proc/refreshmacros()
	src<<output(null,"macroswindow1.macrowinout2")
	var
		meow=0
		purr=length(src.keyboard)
		hiss=""
		roar=""
	for(var/x in src.keyboard)
		meow++
		hiss="[copytext(x,6)]"
		roar+="([hiss=="TILDE"?"`":hiss=="DASH"?"-":hiss=="LBRACE"?"\[":hiss=="RBRACE"?"\]":hiss=="COMMA"?",":hiss=="PERIOD"?".":hiss=="SLASH"?"/":hiss=="SPACE"?"Space":"[hiss]"]: [copytext(src.keyboard["[x]"],(findtextEx(hiss,"SPACE")?37:findtextEx(hiss,"Num")?39:33))])[purr!=meow?"<br>":""]"
		if(meow==12||meow==24||meow==33||meow==44) roar+="----------------------------------<br>"
	src<<output("[roar]","macroswindow1.macrowinout2")