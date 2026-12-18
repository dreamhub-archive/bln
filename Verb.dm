/*
-----Table of Contents-----
----Communication
-Say
-OOC
-RP
-GOOC
-Who
----Wielded
-Sword
-Bat
-Cane
-Rockets
-Soccerball
-Eyepatch
----Guild
-Create
-Invite
-Boot
-Leave
-Promote
-Demote
-Insignia
-Check
----Techniques
-Settings
-Release
-Supress
-Gigai
----Verbs
-Toggle
-Invest
-Watch
-Balance
-Forum
-Help
-Story
-Stream
-Skill
-Lovenote
----Hidden
-Stuff
----Procs
-Breaks
-Caps
-Names
-Unbrowse
----Misc
-Fairies
-Stuff
*/
//---Communication---
mob/standard/verb/Say(msg as text)
	set name = "Say"
	set category=null
	set desc = "Say something to the people in your view"
	if(usr.muted)
		var
			mhour=round(src.mutetime/3600)
			mmin=round((src.mutetime%3600)/60)
			msec=((src.mutetime%60)%60)
		usr<<"You are still muted for ([mhour?"[mhour]hr":""][(mhour&&mmin||mhour&&msec)?", ":""][mmin?"[mmin]min":""][mmin&&msec?", ":""][msec?"[msec]sec":""])."
		return
	if(!length(msg)) return
	if(length(msg)>=400) msg=copytext(msg,1,395) +"....."
	if(usr.joinedctf&&(usr.redteam||usr.blueteam))
		for(var/mob/M in players) if(M.joinedctf)
			if(M.redteam&&usr.redteam) M<<output("<font face=tahoma><font color=silver>{<font color=red><b>Red</b><font color=silver>}[usr.redflag?"<font color=red>(F)":""][usr.blueflag?"<font color=blue>(F)":""]<font color=#87ceeb>[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
			if(M.blueteam&&usr.blueteam) M<<output("<font face=tahoma><font color=silver>{<font color=blue><b>Blue</b><font color=silver>}[usr.redflag?"<font color=red>(F)":""][usr.blueflag?"<font color=blue>(F)":""]<font color=#87ceeb>[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
	else
		for(var/mob/M in players) if((usr.name in M.ignores)==0)
			if(usr.onphonewith==M)
				if(M.realworld&&usr.realworld) M<<output("<font face=tahoma><font color=silver>{<font color=green>Phone<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
				else
					usr.onphonewith=null
					M.onphonewith=null
					usr<<"Call disconnected."
					M<<"Call disconnected."
		if(!usr.whispering) for(var/mob/B in view(usr)) if(B.realplayer&&B in players)
			if((usr.invisibility&&B.see_invisible)||!usr.invisibility) B<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((B.dyslexic&&B!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
		else for(var/mob/V in view(1,usr)) if(V.realplayer&&V in players)
			if((usr.invisibility&&V.see_invisible)||!usr.invisibility) V<<output("<font face=tahoma><font color=silver>{<font color=blue>Whisper<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((V.dyslexic&&V!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
		for(var/mob/N in players) if(N.realplayer&&N.spySay)
			if(!N.whispering) N<<"<font color=#b0c4de>(Spy)-[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((N.dyslexic&&N!=usr?(dyslexia(msg)):(msg))))))]"
			else N<<"<font color=#b0c4de>(Whisper Spy)-[usr] says: <font color=#b0c4de>[cursefilter(capsfilter(html_encode(removeBreaks((N.dyslexic&&N!=usr?(dyslexia(msg)):(msg))))))]"
		if(usr.died&&!usr.ISshinigami&&!usr.ISquincy&&!usr.IShollow&&!usr.ISsado&&!usr.ISinoue&&!usr.ISweaponist)
			var
				count2=0
				count3=0
			for(var/mob/NPCs/ShinigamiTeacher/S in get_step(usr,usr.dir))
				count2++
				break
			if(count2)
				var/list/L
				switch(usr.talkedtoshinigamiteacher)
					if(0) L=list("hey","hi","yo","hello","hola","sup")
					if(1) L=list("make me shinigami","make me death god","shinify me capt'n","train me","teach me")
					if(2) L=list("yes","yea","yeah","of course","sure")
					if(3) L=list("shut","fuck","bitch","slut","cracker","nigger","loser")
				for(var/H in L)
					if(findtext(msg,H))
						count3++
						break
				if(count3) spawn(20)
					if(usr)
						switch(usr.talkedtoshinigamiteacher)
							if(0) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Shinigami Teacher says: <font color=#b0c4de>Hello.", "OutputPane.battleoutput")
							if(1) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Shinigami Teacher says: <font color=#b0c4de>Do you wish to become a Shinigami, [usr]?", "OutputPane.battleoutput")
							if(2)
								view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Shinigami Teacher says: <font color=#b0c4de>Let the Shinigami training commense!", "OutputPane.battleoutput")
								usr.ISshinigami=1
								usr.race_identity="Shinigami"
								usr.died=0
								usr.Position="Shinigami Trainee"
								usr.hasclothes["trainee"]=1
								usr.shinified=1
								usr.shikaiexpected=rand(250,400)
								usr.bankaiexpected=rand(1000,1200)
								if(usr.icon=='DEAD Base.dmi') usr.icon='Shinigami Base.dmi'
								if(usr.icon=='DEAD Base Tan.dmi') usr.icon='Shinigami Base Tan.dmi'
								if(usr.icon=='DEAD Base Black.dmi') usr.icon='Shinigami Base Black.dmi'
								if(usr.icon=='Shinigami Base.dmi'&&usr.gender=="female") usr.icon='ShinigamiFem Base.dmi'
								if(usr.icon=='Shinigami Base Tan.dmi'&&usr.gender=="female") usr.icon='ShinigamiFem Tan.dmi'
								if(usr.icon=='Shinigami Base Black.dmi'&&usr.gender=="female") usr.icon='ShinigamiFem Black.dmi'
								spawn(20) if(usr) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Shinigami Teacher says: <font color=#b0c4de>You are now a Shinigami academy student, [usr].", "OutputPane.battleoutput")
							if(3) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Shinigami Teacher says: <font color=#b0c4de>Tu madre.", "OutputPane.battleoutput")
						if(usr.talkedtoshinigamiteacher<3) usr.talkedtoshinigamiteacher++
//-----------------------------------------
mob/standard/verb/OOC(msg as text)
	set name = "OOC"
	set category=null
	set desc = "Say something to everyone in the game"
	if(usr.talkdelay||usr.reportafk) return
	if(!usr.OOC&&!checking)
		usr<<"You do not have OOC turned on!"
		return
	if(!chat&&!checking)
		usr<<"An admin has turned off world chat."
		return
	if(usr.muted&&!checking)
		var
			mhour=round(src.mutetime/3600)
			mmin=round((src.mutetime%3600)/60)
			msec=((src.mutetime%60)%60)
		usr<<"You are still muted for ([mhour?"[mhour]hr":""][(mhour&&mmin||mhour&&msec)?", ":""][mmin?"[mmin]min":""][mmin&&msec?", ":""][msec?"[msec]sec":""])."
		return
	if(!length(msg)) return
	if(length(msg)>=400) msg=copytext(msg,1,395) +"....."
	usr.talkdelay=1
	spawn(10) if(usr) usr.talkdelay=0
	if(checking)
		usr<<output("<b><font face=palatino linotype color=#4682b4>(<font color=[usr.guildcolor]>[usr.inguild?"[usr.guildname]":"[usr.oocname]"]<font color=#4682b4>)- [oocbold?"":"</b>"]<font face=[oocface] size=[oocsize] color=[ooccolor]>[usr]:<font color=[ooccolor2]> [cursefilter(capsfilter(html_encode(removeBreaks(msg))))]", "OutputPane.battleoutput")
		if(usr.afk)
			usr<<"You are now verified as active."
			usr.afk=0
		else usr<<"You've already been verified as active."
	else
		if(usr.ninjamute) usr<<output("<b><font face=palatino linotype color=#4682b4>(<font color=[usr.guildcolor]>[usr.inguild?"[usr.guildname]":"[usr.oocname]"]<font color=#4682b4>)- [oocbold?"":"</b>"]<font face=[oocface] size=[oocsize] color=[ooccolor]>[usr]:<font color=[ooccolor2]> [cursefilter(capsfilter(html_encode(removeBreaks(msg))))]", "OutputPane.battleoutput")
		else
			for(var/mob/M in players) if(M.OOC&&M.realplayer&&(usr.name in M.ignores)==0)
				M<<output("[oocbold?"<b>":""]<font face=[oocface] size=[oocsize] color=[ooccolor]>(<font color=[usr.guildcolor]>[usr.inguild?"[usr.guildname]":"[usr.oocname]"]<font color=[ooccolor]>)- [oocbold2?"<b>":"</b>"]<font face=[oocface] size=[oocsize] color=[ooccolor]>[usr]:[oocbold3?"<b>":"</b></b>"]<font color=[ooccolor2]> [cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
//-----------------------------------------
mob/standard/verb/Roleplay(msg as text)
	set category=null
	set desc = "Roleplay with someone"
	if(usr.talkdelay) return
	if(usr.muted)
		var
			mhour=round(src.mutetime/3600)
			mmin=round((src.mutetime%3600)/60)
			msec=((src.mutetime%60)%60)
		usr<<"You are still muted for ([mhour?"[mhour]hr":""][(mhour&&mmin||mhour&&msec)?", ":""][mmin?"[mmin]min":""][mmin&&msec?", ":""][msec?"[msec]sec":""])."
		return
	if(!length(msg)) return
	if(length(msg)>=400) msg=copytext(msg,1,395) +"....."
	usr.talkdelay=1
	spawn(20) usr.talkdelay=0
	for(var/mob/M in view(usr)) if((usr.name in M.ignores)==0&&M.realplayer&&M in players)
		if((usr.invisibility&&M.see_invisible)||!usr.invisibility) M<<output("<font color=red><i>~~~***[usr] [cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]***~~~", "OutputPane.battleoutput")
	for(var/mob/N in players) if(N.spySay) N<<"<font color=yellow><i>~~~***(RP Spy)[usr] [cursefilter(capsfilter(html_encode(removeBreaks((N.dyslexic&&N!=usr?(dyslexia(msg)):(msg))))))]***~~~"
//-----------------------------------------
mob/standard/verb/Guild_OOC(msg as text)
	set category=null
	if(!usr.inguild) return
	if(usr.talkdelay) return
	if(!usr.GOOC)
		usr<<"You do not have Guild OOC turned on!"
		return
	if(usr.muted)
		var
			mhour=round(src.mutetime/3600)
			mmin=round((src.mutetime%3600)/60)
			msec=((src.mutetime%60)%60)
		usr<<"You are still muted for ([mhour?"[mhour]hr":""][(mhour&&mmin||mhour&&msec)?", ":""][mmin?"[mmin]min":""][mmin&&msec?", ":""][msec?"[msec]sec":""])."
		return
	if(!length(msg)) return
	if(length(msg)>=400) msg=copytext(msg,1,395) +"....."
	usr.talkdelay=1
	spawn(10) usr.talkdelay=0
	var/display=(usr.inguild==4?"Co-Leader":usr.inguild==3?"Leader":usr.inguild==2?"Recruiter":usr.inguild==1?"Member":"(Error)")
	for(var/mob/M in players)
		if(M.GOOC&&M.realplayer&&M.guildname==usr.guildname&&findtextEx(M.ignores,usr.name)==0) M<<output("<b><font face=trebuchet ms><font color=green>(<font color=[usr.guildcolor]>[display]<font color=green>)- [usr]:<font color=#a0a0a0> [cursefilter(capsfilter(html_encode(removeBreaks((M.dyslexic&&M!=usr?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
//-----------------------------------------
mob/standard/verb/Who()
	set category=null
	winshow(usr,"newkidouwindow",0)
	winshow(usr,"positionwho",0)
	usr<<output(null,"newkidouwindow.newkidououtput")
	if(usr.squadnum!=""&&usr.inguild) winshow(usr,"whowindowall",2)
	if(usr.squadnum!=""&&!usr.inguild) winshow(usr,"whowindownoguild",2)
	if(usr.squadnum==""&&usr.inguild) winshow(usr,"whowindownosquad",2)
	if(usr.squadnum==""&&!usr.inguild) winshow(usr,"whowindownone",2)
mob/standard/verb/closewhowindow()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
mob/standard/verb/playerwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	for(var/mob/M in players)
		if(M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)[M.inguild?"(<font color=red>[M.guildname]<font color=blue>)":""]","newkidouwindow.newkidououtput")
	usr<<output("[C] Players Online!","newkidouwindow.newkidououtput")
mob/standard/verb/adminwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	for(var/mob/M in players)
		if(M.realplayer&&M.gm&&M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)(<font color=red>[M.oocname]<font color=blue>)","newkidouwindow.newkidououtput")
	usr<<output("[C] Admins Online!","newkidouwindow.newkidououtput")
mob/standard/verb/captainwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	for(var/mob/M in players)
		if(M.realplayer&&M.captain&&M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)(<font color=red>[M.squadnum]<font color=blue>)","newkidouwindow.newkidououtput")
	usr<<output("[C] Captains Online!","newkidouwindow.newkidououtput")
mob/standard/verb/classwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	usr<<output(null,"positionwho.shinigamiwho")
	usr<<output(null,"positionwho.hollowwho")
	usr<<output(null,"positionwho.vaizardwho")
	usr<<output(null,"positionwho.sadowho")
	usr<<output(null,"positionwho.quincywho")
	usr<<output(null,"positionwho.inouewho")
	usr<<output(null,"positionwho.weaponistwho")
	usr<<output(null,"positionwho.nonewho")
	usr<<output(null,"positionwho.shinigamiamount")
	usr<<output(null,"positionwho.hollowamount")
	usr<<output(null,"positionwho.vaizardamount")
	usr<<output(null,"positionwho.sadoamount")
	usr<<output(null,"positionwho.quincyamount")
	usr<<output(null,"positionwho.inoueamount")
	usr<<output(null,"positionwho.weaponistamount")
	usr<<output(null,"positionwho.noneamount")
	usr<<output(null,"positionwho.positionamount")
	winshow(usr,"positionwho",2)
	var/tmp/amount1=0
	var/tmp/amount2=0
	var/tmp/amount3=0
	var/tmp/amount4=0
	var/tmp/amount5=0
	var/tmp/amount6=0
	var/tmp/amount7=0
	var/tmp/amount8=0
	for(var/mob/M in players) if(M.realplayer&&M.ckey!="heinetank")
		if(M.ISshinigami&&!M.representative)
			amount1+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.shinigamiwho")
		if(M.representative)
			amount2+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.vaizardwho")
		if(M.IShollow)
			amount3+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.hollowwho")
		if(M.ISsado)
			amount4+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.sadowho")
		if(M.ISinoue)
			amount5+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.inouewho")
		if(M.ISweaponist)
			amount6+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.weaponistwho")
		if(M.ISquincy)
			amount7+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.quincywho")
		if(!M.ISshinigami&&!M.representative&&!M.IShollow&&!M.ISsado&&!M.ISinoue&&!M.ISweaponist&&!M.ISquincy)
			amount8+=1
			usr<<output("<font color=blue>[M.name](<font color=red>[M.viewkey]<font color=blue>)</font>","positionwho.nonewho")
	usr<<output("[amount1]","positionwho.shinigamiamount")
	usr<<output("[amount2]","positionwho.vaizardamount")
	usr<<output("[amount3]","positionwho.hollowamount")
	usr<<output("[amount4]","positionwho.sadoamount")
	usr<<output("[amount5]","positionwho.inoueamount")
	usr<<output("[amount6]","positionwho.weaponistamount")
	usr<<output("[amount7]","positionwho.quincyamount")
	usr<<output("[amount8]","positionwho.noneamount")
	usr<<output("[amount1+amount2+amount3+amount4+amount5+amount6+amount7+amount8]","positionwho.positionamount")
mob/standard/verb/espadawho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	for(var/mob/M in players)
		if(M.realplayer&&M.espadarank!=""&&M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)(<font color=red>[M.espadarank]<font color=blue>)","newkidouwindow.newkidououtput")
	usr<<output("[C] Espadas Online!","newkidouwindow.newkidououtput")
mob/standard/verb/guildwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	usr<<output("<b><font color=[usr.guildcolor] size=2><center>[usr.guildname]</center></font></b>","newkidouwindow.newkidououtput")
	for(var/mob/M in players)
		if(M.realplayer&&M.guildname==usr.guildname&&M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)(<font color=red>[M.inguild==3?"Leader":""][M.inguild==2?"Recruiter":""][M.inguild==1?"Member":""][M.inguild==4?"Co-Leader":""]<font color=blue>)","newkidouwindow.newkidououtput")
	usr<<output("[C] Guild Members Online!","newkidouwindow.newkidououtput")
mob/standard/verb/squadwho()
	set hidden=1
	winshow(usr,"whowindowall",0)
	winshow(usr,"whowindownoguild",0)
	winshow(usr,"whowindownosquad",0)
	winshow(usr,"whowindownone",0)
	var/tmp/C=0
	winshow(usr,"newkidouwindow",2)
	for(var/mob/M in players)
		if(M.realplayer&&M.squadnum==usr.squadnum&&M.ckey!="heinetank")
			C+=1
			usr<<output("<font color=blue>[M.name] (Key: <font color=red>[M.viewkey]<font color=blue>)(<font color=red>[M.Seat]<font color=blue>)","newkidouwindow.newkidououtput")
	usr<<output("[C] Squad Members Online!","newkidouwindow.newkidououtput")
//---Wielded---
mob/standard/verb/wieldsword()
	set hidden=1
	if(usr.hougpower||usr.goingshikai||usr.goingbankai) return
	if(usr.cansave)
		if(usr.hasclothes["zanpakutouzangetsu"]==1)
			if(!usr.inbankai&&!usr.inshikai&&!usr.resting&&!usr.inshunkou&&!usr.doing&&!usr.shikaicool&&!usr.doing)
				if(usr.wieldingsword)
					usr.wieldingsword=0
					usr.attackspeed=11
					usr.icon_state=""
					usr.underlays=list()
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-=/obj/Z_Zangetsu
					usr << "You sheath [usr.swordname]."
					usr.overlays+=/obj/Z_ZangetsuSheath
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
					if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.reiryokuupgrade=0
					if(usr.invaizard&&usr.vaiboosted)
						if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
						if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
						if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
						if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
					usr.doing=1
					spawn(40) if(usr) usr.doing=0
				else
					usr.wieldingsword=1
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays+=/obj/Z_Zangetsu
					usr.strength+=round((usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:usr.power==0?1.3:1.3))-usr.Mstrength)
					usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiatsu)
					if(!usr.canbuff)
						if(usr.squadnum=="10"&&usr.reiryoku<=usr.Mreiryoku)
							usr.reiryoku+=round(usr.Mreiryoku/5)
							usr.canbuff=1
						if(usr.squadnum=="13"&&usr.stam<=usr.Mstam)
							usr.stam+=round(usr.Mstam/6)
							usr.canbuff=1
						if(usr.squadnum=="9"&&usr.fatigue>0)
							usr.fatigue-=20
							usr.canbuff=1
							if(usr.fatigue<0) usr.fatigue=0
						spawn(600) if(usr) usr.canbuff=0
					if(usr.speed==1) usr.attackspeed=10
					if(usr.speed==2) usr.attackspeed=9
					if(usr.speed==3) usr.attackspeed=8
					usr << "You unsheath [usr.swordname]."
			else usr<<"Not now."
		if(usr.hasclothes["zanpakutou"]==1)
			if(usr.reiatsutraining)
				usr<<"Not while reiatsu training."
				return
			if(!usr.inbankai&&!usr.inshikai&&!usr.inscatter&&!usr.resting&&!usr.goingshikai&&!usr.inshunkou)
				if(usr.wieldingsword)
					usr.wieldingsword=0
					usr.icon_state=""
					if(usr.isarrancar&&usr.arrancartype=="destructive")
						usr.strength-=round((usr.Mstrength*1.3)-usr.Mstrength)
						usr.defense-=round((usr.Mdefense*1.3)-usr.Mdefense)
					if(usr.strength<usr.Mstrength) usr.strength=usr.Mstrength
					usr.overlays -= 'Z_Kenpachi.dmi'
					usr.overlays -= 'Z_Kenpachi.dmi'
					usr.overlays -= 'Zanpaktou.dmi'
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays -= 'Zanpaktou.dmi'
					usr.overlays -= 'Z_Wabasuke.dmi'
					usr.overlays -= /obj/Z_Zabimaru
					usr.overlays-=/obj/Bankai/Toushiback
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-=/obj/Bankai/Toushiback
					usr.underlays=list()
					usr.overlays-='Z_Tobiume.dmi'
					usr.overlays-='Zanpaktou.dmi'
					usr << "You sheath [usr.swordname]."
				else
					usr.wieldingsword=1
					if(usr.isarrancar&&usr.arrancartype=="destructive")
						usr.strength+=round((usr.Mstrength*1.3)-usr.Mstrength)
						usr.defense+=round((usr.Mdefense*1.3)-usr.Mdefense)
					usr.overlays -= 'Zanpaktou.dmi'
					usr.overlays -= 'Zanpaktou.dmi'
					usr.overlays -= 'Z_Kenpachi.dmi'
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_ZangetsuSheath
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-=/obj/Z_Zangetsu
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays-='ZanpaktouL.dmi'
					usr.overlays -= 'Z_Kenpachi.dmi'
					if(!usr.kenpachi)
						usr.overlays+='Zanpaktou.dmi'
						if(usr.ukitake||usr.shunsui) usr.overlays+='ZanpaktouL.dmi'
					else usr.overlays+='Z_Kenpachi.dmi'
					usr << "You unsheath [usr.swordname]."
					if(usr.inscatter)
						for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
						for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==usr) del(A)
						usr.inscatter=0
						usr.inbankai=0
						usr.usingsenkei=0
						usr.playback=0
						usr.inkageyoshi=0
						usr.shikaicool=1
						spawn(50) if(usr) usr.shikaicool=0
			else usr<<"Not now."
		if(usr.hasclothes["zanpakutounnoitora"]==1)
			if(!usr.animating&&!usr.inshikai&&!usr.doing)
				if(usr.wieldingsword)
					if(usr.isarrancar&&usr.arrancartype=="destructive")
						usr.strength-=round((usr.Mstrength*1.3)-usr.Mstrength)
						usr.defense-=round((usr.Mdefense*1.3)-usr.Mdefense)
					if(usr.strength<usr.Mstrength) usr.strength=usr.Mstrength
					usr.wieldingsword=0
					usr.attackspeed=11
					usr.icon_state=""
					usr.underlays=list()
					usr.overlays-=/obj/nnoitoraswordunsheath
					usr<<"You sheath the [usr.swordname]."
					usr.overlays+=/obj/nnoitoraswordsheath
					usr.doing=1
					spawn(40) if(usr) usr.doing=0
				else
					usr.wieldingsword=1
					usr.overlays-=/obj/nnoitoraswordsheath
					usr.overlays+=/obj/nnoitoraswordunsheath
					if(usr.isarrancar&&usr.arrancartype=="destructive")
						usr.strength+=round((usr.Mstrength*1.3)-usr.Mstrength)
						usr.defense+=round((usr.Mdefense*1.3)-usr.Mdefense)
					usr << "You unsheath the [usr.swordname]."
			else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldgloves()
	set hidden=1
mob/weaponist/verb/wieldgloves2()
	set name="Wield Fighting Gloves"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["fightinggloves"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(usr.hasclothes["fightinggloves"]==1)
			if(!usr.resting)
				usr.attackspeed=11
				usr.icon_state=""
				usr.wieldingsword=0
				if(!usr.inshikai)
					usr.strength=usr.Mstrength
					usr.reiatsu=usr.Mreiatsu
					usr.defense=usr.Mdefense
					usr.reiryokuupgrade=0
				if(usr.wearingclothes["soccerball"]==1)
					usr<<"You unequip the soccerball."
					usr.wearingclothes["soccerball"]=0
					usr.overlays-='soccerball.dmi'
					for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
				if(usr.wearingclothes["ururugun"]==1)
					usr<<"You unequip the rocket launcher."
					usr.wearingclothes["ururugun"]=0
					usr.overlays-='ururugun.dmi'
				if(usr.wearingclothes["kanonjicane"]==1)
					usr<<"You unequip the kanonji cane."
					usr.wearingclothes["kanonjicane"]=0
					usr.overlays-='kanonjicane.dmi'
				if(usr.wearingclothes["jintabat"]==1)
					usr<<"You unequip the jinta bat."
					usr.wearingclothes["jintabat"]=0
					usr.overlays-='jintabat.dmi'
				if(usr.wearingclothes["kendo"]==1)
					usr<<"You unequip the kendo sword."
					usr.wearingclothes["kendo"]=0
					usr.overlays-='kendosword.dmi'
				if(usr.wearingclothes["fightinggloves"]==1)
					usr<<"You unequip the fighting gloves."
					usr.wearingclothes["fightinggloves"]=0
					usr.overlays-='boxinggloves.dmi'
				else
					if(usr.reiryoku<25)
						usr<<"To unleash another weapon you require 25 reiryoku."
						return
					usr.reiryoku-=25
					usr.equipdelay=1
					spawn(25) if(usr) usr.equipdelay=0
					usr.wearingclothes["fightinggloves"]=1
					usr.overlays += 'boxinggloves.dmi'
					usr<<"You equip the Fighting Gloves."
					if(!usr.inshikai)
						usr.strength=round(usr.Mstrength*(usr.power==3?1.3:usr.power==2?1.2:usr.power==1?1.1:1.05))
						usr.defense=round(usr.Mdefense*(usr.speed==3?1.3:usr.speed==2?1.2:usr.speed==1?1.1:1.01))
					usr.attackspeed=(usr.speed==3?5:usr.speed==2?6:usr.speed==1?7:8)
			else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldkendo()
	set hidden=1
mob/weaponist/verb/wieldkendo2()
	set name="Wield Kendo Sword"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["kendo"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(usr.hasclothes["kendo"]==1)
			if(!usr.resting)
				usr.icon_state=""
				usr.wieldingsword=0
				if(!usr.inshikai)
					usr.strength=usr.Mstrength
					usr.reiatsu=usr.Mreiatsu
					usr.defense=usr.Mdefense
					usr.reiryokuupgrade=0
				if(usr.wearingclothes["soccerball"]==1)
					usr<<"You unequip the soccerball."
					usr.wearingclothes["soccerball"]=0
					usr.overlays-='soccerball.dmi'
					for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
				if(usr.wearingclothes["ururugun"]==1)
					usr<<"You unequip the rocket launcher."
					usr.wearingclothes["ururugun"]=0
					usr.overlays-='ururugun.dmi'
				if(usr.wearingclothes["kanonjicane"]==1)
					usr<<"You unequip the kanonji cane."
					usr.wearingclothes["kanonjicane"]=0
					usr.overlays-='kanonjicane.dmi'
				if(usr.wearingclothes["jintabat"]==1)
					usr<<"You unequip the jinta bat."
					usr.wearingclothes["jintabat"]=0
					usr.overlays-='jintabat.dmi'
				if(usr.wearingclothes["kendo"]==1)
					usr<<"You unequip the kendo sword."
					usr.wearingclothes["kendo"]=0
					usr.overlays-='kendosword.dmi'
				if(usr.wearingclothes["fightinggloves"]==1)
					usr<<"You unequip the fighting gloves."
					usr.wearingclothes["fightinggloves"]=0
					usr.overlays-='boxinggloves.dmi'
				if(usr.reiryoku<25)
					usr<<"To unleash another weapon you require 25 reiryoku."
					return
				usr.reiryoku-=25
				usr.equipdelay=1
				spawn(25) if(usr) usr.equipdelay=0
				usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
				usr.wieldingsword=1
				usr.wearingclothes["kendo"]=1
				usr.icon_state="Sword Stance"
				usr.overlays += 'kendosword.dmi'
				usr<<"You equip the kendo sword."
				if(!usr.inshikai)
					usr.strength=round(usr.Mstrength*(usr.power==3?1.3:usr.power==2?1.2:usr.power==1?1.1:1.05))
					usr.reiryokuupgrade=round((usr.Mreiryoku*(usr.ability==3?1.3:usr.ability==2?1.2:usr.ability==1?1.1:1.05))-usr.reiryoku)
			else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldbat()
	set hidden=1
mob/weaponist/verb/wieldbat2()
	set name="Wield Slugger Bat"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["jintabat"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(!usr.resting)
			usr.icon_state=""
			usr.wieldingsword=0
			if(!usr.inshikai)
				usr.strength=usr.Mstrength
				usr.reiatsu=usr.Mreiatsu
				usr.defense=usr.Mdefense
				usr.reiryokuupgrade=0
			if(usr.wearingclothes["soccerball"]==1)
				usr<<"You unequip the soccerball."
				usr.wearingclothes["soccerball"]=0
				usr.overlays-='soccerball.dmi'
				for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
			if(usr.wearingclothes["ururugun"]==1)
				usr<<"You unequip the rocket launcher."
				usr.wearingclothes["ururugun"]=0
				usr.overlays-='ururugun.dmi'
			if(usr.wearingclothes["kanonjicane"]==1)
				usr<<"You unequip the kanonji cane."
				usr.wearingclothes["kanonjicane"]=0
				usr.overlays-='kanonjicane.dmi'
			if(usr.wearingclothes["jintabat"]==1)
				usr<<"You unequip the jinta bat."
				usr.wearingclothes["jintabat"]=0
				usr.overlays-='jintabat.dmi'
			if(usr.wearingclothes["kendo"]==1)
				usr<<"You unequip the kendo sword."
				usr.wearingclothes["kendo"]=0
				usr.overlays-='kendosword.dmi'
			if(usr.wearingclothes["fightinggloves"]==1)
				usr<<"You unequip the fighting gloves."
				usr.wearingclothes["fightinggloves"]=0
				usr.overlays-='boxinggloves.dmi'
			if(usr.reiryoku<25)
				usr<<"To unleash another weapon you require 25 reiryoku."
				return
			usr.reiryoku-=25
			usr.equipdelay=1
			spawn(25) if(usr) usr.equipdelay=0
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
			usr.wieldingsword=1
			usr.wearingclothes["jintabat"]=1
			if(!usr.inshikai) usr.strength=round(usr.Mstrength*(usr.power==3?1.6:usr.power==2?1.5:usr.power==1?1.4:1.3))
			usr.overlays += 'jintabat.dmi'
			usr << "You equip the jinta bat."
		else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldstaff()
	set hidden=1
mob/weaponist/verb/wieldstaff2()
	set name="Wield Kanonji Staff"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["kanonjicane"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(usr.hasclothes["kanonjicane"]==1)
			if(!usr.resting)
				usr.attackspeed=11
				usr.icon_state=""
				usr.wieldingsword=0
				if(!usr.inshikai)
					usr.strength=usr.Mstrength
					usr.reiatsu=usr.Mreiatsu
					usr.defense=usr.Mdefense
					usr.reiryokuupgrade=0
				if(usr.wearingclothes["soccerball"]==1)
					usr<<"You unequip the soccerball."
					usr.wearingclothes["soccerball"]=0
					usr.overlays-='soccerball.dmi'
					for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
				if(usr.wearingclothes["ururugun"]==1)
					usr<<"You unequip the rocket launcher."
					usr.wearingclothes["ururugun"]=0
					usr.overlays-='ururugun.dmi'
				if(usr.wearingclothes["kanonjicane"]==1)
					usr<<"You unequip the kanonji cane."
					usr.wearingclothes["kanonjicane"]=0
					usr.overlays-='kanonjicane.dmi'
				if(usr.wearingclothes["jintabat"]==1)
					usr<<"You unequip the jinta bat."
					usr.wearingclothes["jintabat"]=0
					usr.overlays-='jintabat.dmi'
				if(usr.wearingclothes["kendo"]==1)
					usr<<"You unequip the kendo sword."
					usr.wearingclothes["kendo"]=0
					usr.overlays-='kendosword.dmi'
				if(usr.wearingclothes["fightinggloves"]==1)
					usr<<"You unequip the fighting gloves."
					usr.wearingclothes["fightinggloves"]=0
					usr.overlays-='boxinggloves.dmi'
				if(usr.reiryoku<25)
					usr<<"To unleash another weapon you require 25 reiryoku."
					return
				usr.reiryoku-=25
				usr.equipdelay=1
				spawn(25) if(usr) usr.equipdelay=0
				usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
				usr.wieldingsword=1
				usr.wearingclothes["kanonjicane"]=1
				usr.overlays += 'kanonjicane.dmi'
				usr << "You equip the cane."
				if(!usr.inshikai)
					usr.strength=round(usr.Mstrength*(usr.power==3?1.3:usr.power==2?1.2:usr.power==1?1.1:1.05))
					usr.reiatsu=round(usr.Mreiatsu*(usr.power==3?1.3:usr.power==2?1.2:usr.power==1?1.1:1.05))
			else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldlauncher()
	set hidden=1
mob/weaponist/verb/wieldlauncher2()
	set name="Wield Rocket Launcher"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["ururugun"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(!usr.resting)
			usr.attackspeed=11
			usr.icon_state=""
			usr.wieldingsword=0
			if(!usr.inshikai)
				usr.strength=usr.Mstrength
				usr.reiatsu=usr.Mreiatsu
				usr.defense=usr.Mdefense
				usr.reiryokuupgrade=0
			if(usr.wearingclothes["soccerball"]==1)
				usr<<"You unequip the soccerball."
				usr.wearingclothes["soccerball"]=0
				usr.overlays-='soccerball.dmi'
				for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
			if(usr.wearingclothes["ururugun"]==1)
				usr<<"You unequip the rocket launcher."
				usr.wearingclothes["ururugun"]=0
				usr.overlays-='ururugun.dmi'
			if(usr.wearingclothes["kanonjicane"]==1)
				usr<<"You unequip the kanonji cane."
				usr.wearingclothes["kanonjicane"]=0
				usr.overlays-='kanonjicane.dmi'
			if(usr.wearingclothes["jintabat"]==1)
				usr<<"You unequip the jinta bat."
				usr.wearingclothes["jintabat"]=0
				usr.overlays-='jintabat.dmi'
			if(usr.wearingclothes["kendo"]==1)
				usr<<"You unequip the kendo sword."
				usr.wearingclothes["kendo"]=0
				usr.overlays-='kendosword.dmi'
			if(usr.wearingclothes["fightinggloves"]==1)
				usr<<"You unequip the fighting gloves."
				usr.wearingclothes["fightinggloves"]=0
				usr.overlays-='boxinggloves.dmi'
			if(usr.reiryoku<25)
				usr<<"To unleash another weapon you require 25 reiryoku."
				return
			usr.reiryoku-=25
			usr.equipdelay=1
			spawn(25) if(usr) usr.equipdelay=0
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
			usr.wearingclothes["ururugun"]=1
			usr.overlays += 'ururugun.dmi'
			usr << "You equip the [src.name]."
			if(!usr.inshikai)
				usr.reiatsu=round(usr.Mreiatsu*(usr.power==3?1.4:usr.power==2?1.3:usr.power==1?1.2:1.1))
				usr.reiryokuupgrade=round((usr.Mreiryoku*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:1.1))-usr.reiryoku)
		else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/wieldball()
	set hidden=1
mob/weaponist/verb/wieldball2()
	set name="Wield Soccer Ball"
	if(usr.hougpower) return
	if(usr.cansave)
		if(usr.hasclothes["soccerball"]==0||usr.soccerfiring||usr.Frozen||usr.stunned||usr.equipdelay) return
		if(!usr.resting)
			usr.attackspeed=11
			usr.icon_state=""
			usr.wieldingsword=0
			if(!usr.inshikai)
				usr.strength=usr.Mstrength
				usr.reiatsu=usr.Mreiatsu
				usr.defense=usr.Mdefense
				usr.reiryokuupgrade=0
			if(usr.wearingclothes["soccerball"]==1)
				usr<<"You unequip the soccerball."
				usr.wearingclothes["soccerball"]=0
				usr.overlays-='soccerball.dmi'
				for(var/obj/karin/Soccerballfire/S in world) if(S.owner==usr) del(S)
			if(usr.wearingclothes["ururugun"]==1)
				usr<<"You unequip the rocket launcher."
				usr.wearingclothes["ururugun"]=0
				usr.overlays-='ururugun.dmi'
			if(usr.wearingclothes["kanonjicane"]==1)
				usr<<"You unequip the kanonji cane."
				usr.wearingclothes["kanonjicane"]=0
				usr.overlays-='kanonjicane.dmi'
			if(usr.wearingclothes["jintabat"]==1)
				usr<<"You unequip the jinta bat."
				usr.wearingclothes["jintabat"]=0
				usr.overlays-='jintabat.dmi'
			if(usr.wearingclothes["kendo"]==1)
				usr<<"You unequip the kendo sword."
				usr.wearingclothes["kendo"]=0
				usr.overlays-='kendosword.dmi'
			if(usr.wearingclothes["fightinggloves"]==1)
				usr<<"You unequip the fighting gloves."
				usr.wearingclothes["fightinggloves"]=0
				usr.overlays-='boxinggloves.dmi'
			if(usr.reiryoku<25)
				usr<<"To unleash another weapon you require 25 reiryoku."
				return
			usr.reiryoku-=25
			usr.equipdelay=1
			spawn(25) if(usr) usr.equipdelay=0
			usr.attackspeed=(usr.speed==3?8:usr.speed==2?9:usr.speed==1?10:11)
			usr.wearingclothes["soccerball"]=1
			usr.overlays += 'soccerball.dmi'
			usr<<"You equip the soccerball."
		else usr<<"Not now."
//-----------------------------------------
mob/standard/verb/eyepatch()
	set hidden=1
	if(!usr.kenpachi) return
	if(usr.hougpower) return
	if(usr.wearingclothes["eyepatch"]==1)
		if(usr.momentum>=70&&usr.hasBankai)
			if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.bankaicool) return
			if(!usr.wieldingsword)
				usr<<"You must unsheath your Zanpakutou."
				return
			if(usr.resting)
				usr<<"Not while resting."
				return
			if(usr.shikaicool||usr.animating)
				usr<<"You cannot use this just yet. Wait."
				return
			if(usr.doing) return
			if(usr.reiryoku<=100)
				usr<<"Not enough reiryoku."
				return
			if(!usr.inbankai)
				usr.wearingclothes["eyepatch"]=0
				usr.bankaiM=100
				usr.overlays -= 'eyepatch.dmi'
				usr.overlays -= 'eyepatch.dmi'
				usr.overlays -= 'eyepatch.dmi'
				usr.overlays -= 'eyepatch.dmi'
				usr << "You remove the eyepatch."
				for(var/mob/M in view(usr)) if(M.realplayer&&M in players&&usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr]'s Reiatsu flows out unimaginably!", "OutputPane.battleoutput")
				spawn() for(var/mob/M in oview(3,usr)) if(M!=usr&&!M.insurvival&&!M.insantaevent&&M.realplayer&&M in players)
					if(M&&usr&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
						usr<<"Your reiatsu stuns [M]."
						M<<"You are stunned by [usr]'s reiatsu."
						M.Move_Delay=6.5
						spawn(200) if(M&&usr)
							M.Move_Delay=2
							usr<<"[M]'s stun has worn off."
				if(usr)
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
					if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
					if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.reiryokuupgrade=0
					usr.inshikai=0
					usr.Move_Delay=2
					usr.underlays-='kenpachiaura.dmi'
					usr.underlays-='kenpachiaura.dmi'
					usr.underlays-='kenpachiaura.dmi'
					usr.inbankai=1
					var/obj/kenpachi/AuraBottomMiddle/K = new()
					usr.underlays+=K
					del(K)
					if(!usr.intournament||(usr.intournament&&!usr.tournamentstam))
						if(usr.intournament) usr.tournamentstam=1
						usr.stam+=rand((usr.ability==3?4000:usr.ability==2?3000:usr.ability==1?2000:usr.ability==0?1000:1000),(usr.ability==3?5000:usr.ability==2?4000:usr.ability==1?3000:usr.ability==0?2000:2000))
					if(usr.representative)
						usr.strength+=round((usr.Mstrength*(usr.power==3?1.65:usr.power==2?1.55:usr.power==1?1.45:usr.power==0?1.35:1.35))-usr.Mstrength)
						usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.4:usr.ability==2?1.3:usr.ability==1?1.2:usr.ability==0?1.1:1.1))-usr.Mreiatsu)
					else
						usr.strength+=round((usr.Mstrength*(usr.power==3?1.75:usr.power==2?1.65:usr.power==1?1.55:usr.power==0?1.45:1.45))-usr.Mstrength)
						usr.reiatsu+=round((usr.Mreiatsu*(usr.ability==3?1.5:usr.ability==2?1.4:usr.ability==1?1.3:usr.ability==0?1.2:1.2))-usr.Mreiatsu)
					if(usr.squadnum=="8") usr.reiryokuupgrade+=((usr.Mreiryoku*(usr.ability==3?1.1:usr.ability==2?1.075:usr.ability==1?1.05:1.025))-usr.Mreiryoku)
					usr.attackspeed=(usr.speed==3?7:usr.speed==2?8:usr.speed==1?9:usr.speed==0?10:11)
					usr.momentum=1
					usr.reiryoku=usr.Mreiryoku
					if(usr.invaizard&&usr.vaiboosted)
						if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
						if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
						if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
						if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
					spawn while(usr&&usr.inbankai)
						if(usr.reiryoku<=41)
							if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
							if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
							if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
							if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
							if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
							usr.reiryokuupgrade=0
							if(usr.invaizard&&usr.vaiboosted)
								if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
								if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
								if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
								if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
							usr.inbankai=0
							usr.underlays=list()
							usr.Move_Delay=2
							usr.shikaicool=1
							spawn(300) if(usr) usr.shikaicool=0
							if(usr.hasBankai)
								usr.bankaicool=1
								spawn(3000) if(usr) usr.bankaicool=0
							usr<<"You have run out of reiatsu."
							break
						else
							if(usr.ability==0) usr.reiryoku-=rand(16,20)
							if(usr.ability==1) usr.reiryoku-=rand(12,16)
							if(usr.ability==2) usr.reiryoku-=rand(8,12)
							if(usr.ability==3) usr.reiryoku-=rand(4,8)
							sleep(10)
	else
		usr.wearingclothes["eyepatch"]=1
		usr.overlays+='eyepatch.dmi'
		usr << "You wear the eyepatch."
		if(usr&&usr.inbankai)
			if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
			if(usr.reiatsu>usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
			if(usr.defense>usr.Mdefense) usr.defense=usr.Mdefense
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.reiryokuupgrade=0
			if(usr.invaizard&&usr.vaiboosted)
				if(usr.mask==1) usr.strength+=round(((usr.Mstrength*1.1)-usr.Mstrength))
				if(usr.mask==2) usr.defense+=round(((usr.Mdefense*1.1)-usr.Mdefense))
				if(usr.mask==3) usr.reiatsu+=round(((usr.Mreiatsu*1.1)-usr.Mreiatsu))
				if(usr.mask==4) usr.reiryokuupgrade+=round(((usr.Mreiryoku*1.1)-usr.Mreiryoku))
			usr.inshikai=0
			usr.inbankai=0
			usr.Move_Delay=2
			usr<<"You end your release."
			usr.underlays=list()
			usr.doing=1
			usr.shikaicool=1
			spawn(300) if(usr) usr.shikaicool=0
			if(usr.hasBankai)
				usr.bankaicool=1
				spawn(3000) if(usr) usr.bankaicool=0
			sleep(40)
			if(usr) usr.doing=0
//----Techniques----
mob/pressure/verb/Aura_Color()
	set category=null
	set name="Settings"
	if(usr.colorizing)return
	if(usr.releasingreiatsu)
		usr<<"Stop releasing to change the color."
		return
	if(holdinghougyoku=="[usr.name]"||usr.joinedctf||usr.inhouse||usr.knockedout||usr.intournament||usr.ininvasion||usr.defender||inrukiafight=="[usr.name]"||inginfight=="[usr.name]"||inikkakufight=="[usr.name]"||inkenpachifight=="[usr.name]"||inbyakuyafight=="[usr.name]"||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrenjifight=="[usr.name]"||usr.insadochallenge||inhinamorifight=="[usr.name]"||inkirafight=="[usr.name]"||intoushiroufight=="[usr.name]"||inukitakefight=="[usr.name]"||usr.died) return
	if(usr.ISsado&&!usr.inrelease)
		switch(alert(usr,"Wish to recolor your arm? Hit No to skip to coloring your aura.",,"Yes","No"))if("Yes")
			usr.colorizing=1
			var/color = input(usr) as color
			ASSERT(usr)
			usr.color_arm = color
			usr.colorizing=0
			return
	if(usr.ISquincy&&!usr.bowwield)
		switch(alert(usr,"Wish to recolor your bow? Hit No to skip to coloring your aura.",,"Yes","No"))if("Yes")
			usr.colorizing=1
			var/color = input(usr) as color
			ASSERT(usr)
			usr.color_bow = color
			usr.colorizing=0
			return
	if(!usr.popup&&(usr.ISshinigami&&usr.gottonshikai)||(usr.isarrancar&&usr.hasShikai)) switch(alert(usr,"Wish to redo your sword call/name? Hit No to skip to coloring your aura.",,"Yes","No"))if("Yes")
		usr.popup=1
		naming1
			var/Name = input(usr,"What do you want your zanpakutou's name to be?","Name",usr.swordname)
			removeBreaks(Name)
			var/list/L
			L = list("size=","<big","</",".",";","+","`","~","!","@","$","%","^","&","*","(",")")
			for(var/H in L) if(findtextEx(Name,H))
				alert("No obscene characters (ascii included)!")
				goto naming1
			if(length(Name) >= 2&&length(Name) <= 10000) usr.swordname = Name
			else
				alert("The length needs to change.")
				goto naming1
		naming2
			var/Name1 = input(usr,"What do you want your zanpakutou's cry to be? ---EXAMPLE---: The Howl in Howl, Zabimaru, Is the sword cry. No profanity allowed.","Name",usr.swordcry)
			removeBreaks(Name1)
			var/list/L
			L = list("size=","<big","</",".",";","+","`","~","!","@","$","%","^","&","*","(",")")
			for(var/H in L) if(findtextEx(Name1,H))
				alert("No obscene characters (ascii included)!")
				goto naming2
			if(length(Name1) >= 2&&length(Name1) <= 10000) usr.swordcry = Name1
			else
				alert("The length needs to change.")
				goto naming2
		usr.popup=0
	if(usr.skillpoints>=5||usr.freepass==1) switch(alert(usr,"Do you wish to change your name [usr.freepass?"":"for five skillpoints?"]?",,"Yes","No"))if("Yes")
		retry
		var/Name=input(usr,"What would you like to be named?","Rename",usr.name) as text
		if(Name=="None"||Name=="Special") goto retry
		if(!namesfilter(Name))
			alert(usr,"Your name cannot contain anything other than letters, numbers, spaces, or underlines.")
			goto retry
		if(length(Name)<2||length(Name)>21)
			alert(usr,"Your name has to be within 2-21 letters.")
			goto retry
		if(UsedName(Name)||allowednames(Name))
			alert("That name is defective or used, choose another.")
			goto retry
		var/count83=0
		for(var/mob/M in players) if(M.name==Name) count83++
		if(count83)
			alert("That name is used, choose another.")
			goto retry
		if(usr.skillpoints<5&&!usr.freepass)
			usr<<"For some reason you don't have 5 skillpoints anymorE.? Very suspicious.."
			return
		if(!usr.canrename)
			usr<<"Your ability to rename has been disabled."
			return
		var/N="[copytext(Name,1,2)]"
		if(N==lowertext(N)) N=uppertext(N)
		Name="[N][copytext(Name,2,length(Name)+1)]"
		usr<<"You've renamed from ([usr.name]) to ([Name])."
		for(var/mob/M in players) if(M.spySay) M<<"<font color=yellow>(Spy)-<u>[usr.name]</u> has renamed to <u>[Name]</u>."
		if(!usr.freepass) usr.skillpoints-=5
		usr.freepass=0
		DeleteName(usr.name)
		StoreName(Name)
		usr.name=Name
	switch(alert(usr,"Wish to recolor your aura?",,"Yes","No"))if("Yes")
		usr.colorizing=1
		var/color = input(usr) as color
		ASSERT(usr)
		usr.color_aura = color
		usr.colorizing=0
	usr.colorizing=1
	switch(alert(usr,"Change your spawn point?","Settings","Yes","No"))
		if("Yes")
			switch(alert(usr,"Earth, Soul Society, and Hueco Mundo have different spawns","Settings","Earth","Soul Society","Hueco Mundo"))
				if("Earth")
					new /obj/maps/city(client)
					new /obj/maps/warps/citywest(client)
					new /obj/maps/warps/cityeast(client)
					new /obj/maps/warps/citysouth(client)
					if(usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==1)
						var/obj/maps/pointers/marker/C=new(usr.client)
						C.screen_loc="1:[round((round((usr.spawnedE[1]*480)/100)/world.maxx)*100)-16],1:[round((round((usr.spawnedE[2]*480)/100)/world.maxx)*100)]"
				if("Soul Society")
					new /obj/maps/rukongai(client)
					if(usr.ISshinigami&&!usr.representative) new /obj/maps/warps/southss(usr.client)
					if(usr.spawnedSS&&usr.spawnedSS.len&&usr.spawnedSS[3]==5)
						var/obj/maps/pointers/marker/C=new(usr.client)
						C.screen_loc="1:[round((round((usr.spawnedSS[1]*480)/100)/world.maxx)*100)-16],1:[round((round((usr.spawnedSS[2]*480)/100)/world.maxx)*100)]"
				if("Hueco Mundo")
					new /obj/maps/huecomundo(client)
					if(usr.spawnedHM&&usr.spawnedHM.len)
						var/obj/maps/pointers/marker/C=new(usr.client)
						C.screen_loc="1:[round((round((usr.spawnedHM[1]*480)/100)/world.maxx)*100)-16],1:[round((round((usr.spawnedHM[2]*480)/100)/world.maxx)*100)]"
			new /obj/maps/warps/exit(usr.client)
		if("No") usr.colorizing=0

obj/fullRR
	icon='newreirrelease.dmi'
	layer=MOB_LAYER+99
//-----------------------------------------
mob/pressure/verb/ReleasePressure()
	set category=null
	set name = "Reiryoku Release"
	if(usr.colorizing) return
	if(usr.reiryoku>=usr.Mreiryoku)
		usr<<"Reiryoku doesn't need to be released."
		return
	if(usr.chargingblast)
		usr<<"Cannot do this while charging a blast."
		return
	if(usr.releasingreiatsu)
		usr.overlays-='Floor Effect.dmi'
		usr.usedP=1
		var/obj/fullRR/A2=new()
		A2.icon+="[usr.color_aura]"
		usr.overlays-=A2
		del(A2)
		if(usr.shunsui&&(usr.inbankai||usr.inshikai))
			var/obj/shikai/ShunsuiMiddle/S = new()
			usr.underlays+=S
			del(S)
		usr.releasingreiatsu=0
		spawn(700) usr.usedP=0
	if(src.IShollow&&!src.isarrancar)
		usr<<"Non-Arrancar hollows can't do this."
		return
	if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.fatigue>=99||usr.knockedout) return
	if(usr.usedP)
		usr << "You must wait before using this."
		return
	if(usr.surpressing)
		usr<<"Stop surpressing first."
		return
	if(!usr.releasingreiatsu)
		usr.overlays+='Floor Effect.dmi'
		usr.releasingreiatsu=1
		if(usr.Mreiryoku>=500)
			if(usr.reiryoku<0) usr.reiryoku=1
			var/obj/fullRR/A1=new()
			A1.icon+="[usr.color_aura]"
			usr.overlays+=A1
			del(A1)
		var/rate=80
		if((usr.ISquincy||usr.ISsado||usr.ISinoue||usr.ISweaponist||usr.representative)&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9)||(usr.IShollow&&(usr.z==2||usr.z==8&&usr.inlasnoches||!purity&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9))||usr.ISshinigami&&(usr.z==3||usr.z==5||usr.z==8&&usr.x>=79&&usr.y<=68&&usr.x<=118&&usr.y>=31||purity&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9))))
			if(usr.IShollow) usr<<"<font color=purple><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
			if(usr.ISshinigami&&!usr.representative) usr<<"<font color=blue><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
			if(!usr.IShollow&&!usr.ISshinigami||usr.representative) usr<<"<font color=green><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
		rate=70
		while(usr.releasingreiatsu)
			if(usr.reiryoku>=usr.Mreiryoku||usr.fatigue>=99)
				usr.overlays-='Floor Effect.dmi'
				usr.usedP=1
				var/obj/fullRR/A3=new()
				A3.icon+="[usr.color_aura]"
				usr.overlays-=A3
				del(A3)
				if(usr.shunsui&&(usr.inbankai||usr.inshikai))
					var/obj/shikai/ShunsuiMiddle/S = new()
					usr.underlays+=S
					del(S)
				spawn(700) if(usr) usr.usedP=0
				usr.releasingreiatsu=0
				break
			else
				usr.reiryoku+=usr.Mreiryoku/rate
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				if(usr.ISquincy||usr.ISinoue||usr.ISweaponist||usr.ISsado) switch(rand(1,2)) if(1) if(usr.fatigue<100) usr.fatigue+=rand(1,2)
				else switch(rand(1,2)) if(1) if(usr.fatigue<100) usr.fatigue+=rand(1,3)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			sleep(10)
//-----------------------------------------
mob/pressure/verb/ReiatsuSurpress()
	set category=null
	set name = "Reiryoku Compress"
	if(usr.surpressing)
		usr.surpressing=0
		usr.overlays-='Floor Effect.dmi'
		usr.overlays-='Floor Effect.dmi'
		usr.usedP=1
		spawn(600) usr.usedP=0
		return
	if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.fatigue>=95) return
	if(usr.usedP)
		usr << "You must wait before using this."
		return
	if(usr.releasingreiatsu)
		usr<<"Stop releasing first."
		return
	if(usr.certify1)
		if(!usr.releasingreiatsu)
			usr.surpressing=1
			usr.overlays+='Floor Effect.dmi'
			var/rate=1
			if((usr.ISquincy||usr.ISsado||usr.ISinoue||usr.ISweaponist||usr.representative)&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9)||(usr.IShollow&&(usr.z==2||usr.z==8&&usr.inlasnoches||!purity&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9))||usr.ISshinigami&&(usr.z==3||usr.z==5||usr.z==8&&usr.x>=79&&usr.y<=68&&usr.x<=118&&usr.y>=31||purity&&(usr.z==1||usr.z==11||usr.z==4||usr.z==9))))
				if(usr.IShollow) usr<<"<font color=purple><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
				if(usr.ISshinigami&&!usr.representative) usr<<"<font color=blue><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
				if(!usr.IShollow&&!usr.ISshinigami||usr.representative) usr<<"<font color=green><font face=courier new><font size=2>You have your home world advantage, you release and compress reiryoku faster."
				rate=2
			spawn while(usr.surpressing)
				usr.fatigue+=1
				usr.wound-=rate
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				if(usr.fatigue>=95||usr.wound<=0)
					usr.overlays-='Floor Effect.dmi'
					usr.overlays-='Floor Effect.dmi'
					if(usr.wound<0)usr.wound=0
					usr.usedP=1
					spawn(600) usr.usedP=0
					usr.surpressing=0
					break
				sleep(100)
	else usr<<"Certify one required."
//-----------------------------------------
mob/gigaii/verb/Gigai_Use()
	set category=null
	set hidden=1
	return
	if(usr.shadowsparring)
		usr<<"Not while using your Gigai."
		return
	if(usr.realworld)
		if(usr.inshikai||usr.inbankai||usr.gigaidoing||usr.invaizard)
			usr<<"Not while in shikai or bankai or any other release. Or you have done this recently."
			return
		else
			if(!usr.gigai)
				usr.gigai=1
				usr.wieldingsword=0
				usr.overlays-='shinigamisuit.dmi'
				usr.overlays-='shinigamisuit1.dmi'
				usr.overlays-='shinigamisuitfem.dmi'
				usr.overlays-='shinigamisuitfem2.dmi'
				usr.overlays-='captainsuit.dmi'
				usr.overlays-='captainsuit2.dmi'
				usr.overlays-='captainsuit3.dmi'
				usr.overlays-='CaptainSuit Sleeved.dmi'
				usr.overlays-=/obj/Z_ZangetsuSheath
				usr.overlays-=/obj/Z_ZangetsuSheath
				usr.overlays-=/obj/Z_Zangetsu
				usr.overlays-=/obj/Z_Zangetsu
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='Zanpaktou.dmi'
				usr.overlays-='toush.dmi'
				usr.overlays-='fong.dmi'
				usr.overlays-='reg.dmi'
				spawn() usr.LevelUp()
				usr.gigaidoing=1
				spawn(600) usr.gigaidoing=0
			else
				usr.overlays+='Floor Effect.dmi'
				spawn(40) usr.overlays-='Floor Effect.dmi'
				usr.gigai=0
				usr.invisibility=1
				spawn() usr.LevelUp()
				usr.gigaidoing=1
				spawn(600) usr.gigaidoing=0
	else
		if(usr.gigai)
			usr.overlays+='Floor Effect.dmi'
			usr.gigai=0
			spawn(40) usr.overlays-='Floor Effect.dmi'
			spawn() usr.LevelUp()
			usr.gigaidoing=1
			spawn(600) usr.gigaidoing=0
		else usr<<"Can only be done in the real world."
mob/standard/verb/secretturnness()
	set category=null
	set name="Shift"
	if(usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.resting||usr.viewing||usr.tubehit||usr.turndelay) return
	usr.turndelay=1
	spawn(5) if(usr) usr.turndelay=0
	usr.dir=turn(usr.dir,90)
//----Verbs----
mob/standard/verb/OOC_Toggle()
	set category=null
	set hidden=1
	if(!usr.cansave) return
	switch(input("Which feature to toggle?","Toggle Options") in list("World OOC","Guild OOC","Whisper(Say)","Permissions","Invites","Cancel"))
		if("World OOC")
			usr.OOC=!usr.OOC
			usr<<"You've [usr.OOC?"<font color=green>enabled":"<font color=red>disabled"]</font> OOC."
		if("Guild OOC")
			usr.GOOC=!usr.GOOC
			usr<<"You've [usr.GOOC?"<font color=green>enabled":"<font color=red>disabled"]</font> Guild OOC."
		if("Whisper(Say)")
			usr.whispering=!usr.whispering
			usr<<"You've [usr.whispering?"<font color=green>enabled":"<font color=red>disabled"]</font> whispering."
		if("Permissions") switch(input("Would you like to add or remove an ignored individual?") in list("Add","Remove","Cancel"))
			if("Add")
				var/list/people=list()
				for(var/mob/A in players) people+=A
				var/mob/M = input("Who do you want to ignore?","Permissions") in people + list("Cancel")
				if(M=="Cancel") return
				if(M)
					if(!M.gm)
						if(M.name in usr.ignores) usr<<"They're already ignored."
						else usr.ignores+=M.name
					else usr<<"We advise you don't ignore the staff."
				else usr<<"They've logged out."
			if("Remove")
				if(usr.ignores.len>=1)
					var/M=input("Who do you want to unignore?","Permissions") in usr.ignores + list("Cancel")
					usr.ignores-=M
				else usr<<"You have no one ignored."
		if("Invites")
			usr.invitetoggle=!usr.invitetoggle
			usr<<"You've [usr.invitetoggle?"<font color=green>enabled":"<font color=red>disabled"]</font> guild invites."
		if("Cancel")
			return
//-----------------------------------------
mob/standard/verb/Experience_Invest()
	set category=null
	set hidden=1
	set name ="Stat Allocate"
	if(usr.roaring||usr.inrelease||usr.inshikai||usr.inbankai||usr.goingshikai||usr.goingbankai||usr.animating) return
	winshow(usr,"allocatewin2",2)
	usr<<output(null,"allocatewin2.allocateoutput")
	usr<<output("Experience Levels: [usr.battlelevel]","allocatewin2.allocateoutput")
	usr<<output("Stat cap for level [usr.level]: [2*(usr.powerups*10)+10]","allocatewin2.allocateoutput")
	usr<<output("---------------------------","allocatewin2.allocateoutput")
	var/TOTAL=usr.Mstrength+usr.Mdefense+usr.Mreiatsu+usr.Mreiryoku+usr.battlelevel
	var/strpercent=round(usr.Mstrength*100/TOTAL)
	winset(src,"strbar","value=[strpercent]")
	var/defpercent=round(usr.Mdefense*100/TOTAL)
	winset(src,"defbar","value=[defpercent]")
	var/reapercent=round(usr.Mreiatsu*100/TOTAL)
	winset(src,"reabar","value=[reapercent]")
	var/rerpercent=round(usr.Mreiryoku*100/TOTAL)
	winset(src,"rerbar","value=[rerpercent]")
	var/explvlpercent=round(usr.battlelevel*100/TOTAL)
	winset(src,"explvlbar","value=[explvlpercent]")
	usr<<output("<font color=yellow>Experience Points(EXP): [round(explvlpercent)]%","allocatewin2.allocateoutput")
	usr<<output("<font color=red>Strength(STR): [round(strpercent)]%","allocatewin2.allocateoutput")
	usr<<output("<font color=green>Defense(DEF): [round(defpercent)]%","allocatewin2.allocateoutput")
	usr<<output("<font color=#483d8b>Reiatsu(REA): [round(reapercent)]%","allocatewin2.allocateoutput")
	usr<<output("<font color=#1e90ff>Reiryoku(RER): [round(rerpercent)]%","allocatewin2.allocateoutput")
	winset(src,"distributionbar","value=[round((usr.Mstrength+usr.Mdefense)*100/(TOTAL-usr.battlelevel))]")
mob/standard/verb/STRAllocate()
	set category=null
	set hidden=1
	if(usr.clickedinvest||usr.invaizard||usr.gigai) return
	usr.clickedinvest=1
	if(usr.battlelevel>=1)
		var/investing = input("How many experience levels do you wish to contribute? Decimals will be rounded before any calculation.") as num
		investing=round(investing)
		if(investing<=usr.battlelevel&&investing>0)
			if(2*(usr.powerups*10)+10>=usr.Mstrength+investing)
				usr<<"You have increased your strength by [investing]!"
				usr.battlelevel-=investing
				usr.Mstrength+=investing
				usr.strength+=investing
				usr.clickedinvest=0
				var/mob/standard/M = usr
				M.Experience_Invest()
			else usr<<"Allocating that much into strength will pass its stat cap. Your stat cap is [2*(usr.powerups*10)+10].";usr.clickedinvest=0
		else
			usr<<"Greater than zero and not more than your experience levels."
			usr.clickedinvest=0
	else
		usr<<"You need experience levels."
		usr.clickedinvest=0
mob/standard/verb/DEFAllocate()
	set category=null
	set hidden=1
	if(usr.clickedinvest||usr.invaizard||usr.gigai) return
	usr.clickedinvest=1
	if(usr.battlelevel>=1)
		var/investing = input("How many experience levels do you wish to contribute? Decimals will be rounded before any calculation.") as num
		investing=round(investing)
		if(investing<=usr.battlelevel&&investing>0)
			if(2*(usr.powerups*10)+10>=usr.Mdefense+investing)
				usr<<"You have increased your defense by [investing]!"
				usr.battlelevel-=investing
				usr.Mdefense+=investing
				usr.defense+=investing
				usr.clickedinvest=0
				usr.Mstam=round(1000+usr.Mdefense+(usr.powerups*130))
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				var/mob/standard/M = usr
				M.Experience_Invest()
			else usr<<"Allocating that much into defense will pass its stat cap. Your stat cap is [2*(usr.powerups*10)+10].";usr.clickedinvest=0
		else
			usr<<"Greater than zero and not more than your experience levels."
			usr.clickedinvest=0
	else
		usr<<"You need experience levels."
		usr.clickedinvest=0
mob/standard/verb/REAAllocate()
	set category=null
	set hidden=1
	if(usr.clickedinvest||usr.invaizard||usr.gigai) return
	usr.clickedinvest=1
	if(usr.battlelevel>=1)
		var/investing = input("How many experience levels do you wish to contribute? Decimals will be rounded before any calculation.") as num
		investing=round(investing)
		if(investing<=usr.battlelevel&&investing>0)
			if(2*(usr.powerups*10)+10>=usr.Mreiatsu+investing)
				usr<<"You have increased your reiatsu by [investing]!"
				usr.battlelevel-=investing
				usr.Mreiatsu+=investing
				usr.reiatsu+=investing
				usr.clickedinvest=0
				var/mob/standard/M = usr
				M.Experience_Invest()
			else usr<<"Allocating that much into reiatsu will pass its stat cap. Your stat cap is [2*(usr.powerups*10)+10].";usr.clickedinvest=0
		else
			usr<<"Greater than zero and not more than your experience levels."
			usr.clickedinvest=0
	else
		usr<<"You need experience levels."
		usr.clickedinvest=0
mob/standard/verb/RERAllocate()
	set category=null
	set hidden=1
	if(usr.clickedinvest||usr.invaizard||usr.gigai) return
	usr.clickedinvest=1
	if(usr.battlelevel>=1)
		var/investing = input("How many experience levels do you wish to contribute? Decimals will be rounded before any calculation.") as num
		investing=round(investing)
		if(investing<=usr.battlelevel&&investing>0)
			if(2*(usr.powerups*10)+10>=usr.Mreiryoku+investing)
				usr<<"You have increased your reiryoku by [investing]!"
				usr.battlelevel-=investing
				usr.Mreiryoku+=investing
				usr.reiryoku+=investing
				usr.clickedinvest=0
				var/mob/standard/M = usr
				M.Experience_Invest()
			else usr<<"Allocating that much into reiryoku will pass its stat cap. Your stat cap is [2*(usr.powerups*10)+10].";usr.clickedinvest=0
		else
			usr<<"Greater than zero and not more than your experience levels."
			usr.clickedinvest=0
	else
		usr<<"You need experience levels."
		usr.clickedinvest=0
mob/standard/verb/purchaseskills(var/a as text)
	set category=null
	set hidden=1
	if(usr.clickedinvest||usr.invaizard||usr.gigai||usr.inshikai||usr.inbankai||usr.inrelease) return
	switch(a)
		if("buypower")
			switch(alert(usr,"Would you like to purchase: (Power Tree)-(250sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=250)
						if(!usr.purchasepower)
							usr.skillpoints-=250
							usr.purchasepower=1
							usr<<"You've purchased the skill tree: Power."
						else usr<<"You already have the skill tree: Power."
					else usr<<"You require 250 skillpoints."
				if("No") return
		if("power1")
			switch(alert(usr,"Would you like to purchase: (Lvl.1 Power)-(25sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=25)
						if(usr.purchasepower)
							if(usr.power==0)
								usr.skillpoints-=25
								usr.power=1
								usr<<"You've purchased the skill: Lvl.[usr.power] Power."
							else usr<<"You currently have the skill: Lvl.[usr.power] Power."
						else usr<<"You must first purchase the skill tree: Power."
					else usr<<"You require 25 skillpoints."
				if("No") return
		if("power2")
			switch(alert(usr,"Would you like to purchase: (Lvl.2 Power)-(60sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=60)
						if(usr.purchasepower)
							if(usr.power==1)
								usr.skillpoints-=60
								usr.power=2
								usr<<"You've purchased the skill: Lvl.[usr.power] Power."
							else usr<<"You currently have the skill: Lvl.[usr.power] Power."
						else usr<<"You must first purchase the skill tree: Power."
					else usr<<"You require 60 skillpoints."
				if("No") return
		if("power3")
			switch(alert(usr,"Would you like to purchase: (Lvl.3 Power)-(120sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=120)
						if(usr.purchasepower)
							if(usr.power==2)
								usr.skillpoints-=120
								usr.power=3
								usr<<"You've purchased the skill: Lvl.[usr.power] Power."
							else usr<<"You currently have the skill: Lvl.[usr.power] Power."
						else usr<<"You must first purchase the skill tree: Power."
					else usr<<"You require 120 skillpoints."
				if("No") return
		if("buyspeed")
			switch(alert(usr,"Would you like to purchase: (Speed Tree)-(250sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=250)
						if(!usr.purchasespeed)
							usr.skillpoints-=250
							usr.purchasespeed=1
							usr<<"You've purchased the skill tree: Speed."
						else usr<<"You already have the skill tree: Speed."
					else usr<<"You require 250 skillpoints."
				if("No") return
		if("speed1")
			switch(alert(usr,"Would you like to purchase: (Lvl.1 Speed)-(25sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=25)
						if(usr.purchasespeed)
							if(usr.speed==0)
								usr.skillpoints-=25
								usr.speed=1
								usr<<"You've purchased the skill: Lvl.[usr.speed] Speed."
							else usr<<"You currently have the skill: Lvl.[usr.speed] Speed."
						else usr<<"You must first purchase the skill tree: Speed."
					else usr<<"You require 25 skillpoints."
				if("No") return
		if("speed2")
			switch(alert(usr,"Would you like to purchase: (Lvl.2 Speed)-(60sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=60)
						if(usr.purchasespeed)
							if(usr.speed==1)
								usr.skillpoints-=60
								usr.speed=2
								usr<<"You've purchased the skill: Lvl.[usr.speed] Speed."
							else usr<<"You currently have the skill: Lvl.[usr.speed] Speed."
						else usr<<"You must first purchase the skill tree: Speed."
					else usr<<"You require 60 skillpoints."
				if("No") return
		if("speed3")
			switch(alert(usr,"Would you like to purchase: (Lvl.3 Speed)-(120sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=120)
						if(usr.purchasespeed)
							if(usr.speed==2)
								usr.skillpoints-=120
								usr.speed=3
								usr<<"You've purchased the skill: Lvl.[usr.speed] Speed."
							else usr<<"You currently have the skill: Lvl.[usr.speed] Speed."
						else usr<<"You must first purchase the skill tree: Speed."
					else usr<<"You require 120 skillpoints."
				if("No") return
		if("buyability")
			switch(alert(usr,"Would you like to purchase: (Ability Tree)-(250sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=250)
						if(!usr.purchaseability)
							usr.skillpoints-=250
							usr.purchaseability=1
							usr<<"You've purchased the skill tree: Ability."
						else usr<<"You already have the skill tree: Ability."
					else usr<<"You require 250 skillpoints."
				if("No") return
		if("ability1")
			switch(alert(usr,"Would you like to purchase: (Lvl.1 Ability)-(25sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=25)
						if(usr.purchaseability)
							if(usr.ability==0)
								usr.skillpoints-=25
								usr.ability=1
								usr<<"You've purchased the skill: Lvl.[usr.ability] Ability."
							else usr<<"You currently have the skill: Lvl.[usr.ability] Ability."
						else usr<<"You must first purchase the skill tree: Ability."
					else usr<<"You require 25 skillpoints."
				if("No") return
		if("ability2")
			switch(alert(usr,"Would you like to purchase: (Lvl.2 Ability)-(60sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=60)
						if(usr.purchaseability)
							if(usr.ability==1)
								usr.skillpoints-=60
								usr.ability=2
								usr<<"You've purchased the skill: Lvl.[usr.ability] Ability."
							else usr<<"You currently have the skill: Lvl.[usr.ability] Ability."
						else usr<<"You must first purchase the skill tree: Ability."
					else usr<<"You require 60 skillpoints."
				if("No") return
		if("ability3")
			switch(alert(usr,"Would you like to purchase: (Lvl.3 Ability)-(120sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=120)
						if(usr.purchaseability)
							if(usr.ability==2)
								usr.skillpoints-=120
								usr.ability=3
								usr<<"You've purchased the skill: Lvl.[usr.ability] Ability."
							else usr<<"You currently have the skill: Lvl.[usr.ability] Ability."
						else usr<<"You must first purchase the skill tree: Ability."
					else usr<<"You require 120 skillpoints."
				if("No") return
		if("buycritical")
			switch(alert(usr,"Would you like to purchase: (Critical Tree)-(250sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=250)
						if(!usr.purchasecritical)
							usr.skillpoints-=250
							usr.purchasecritical=1
							usr<<"You've purchased the skill tree: Critical."
						else usr<<"You already have the skill tree: Critical."
					else usr<<"You require 250 skillpoints."
				if("No") return
		if("critical1")
			switch(alert(usr,"Would you like to purchase: (Lvl.1 Critical)-(25sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=25)
						if(usr.purchasecritical)
							if(usr.critical==0)
								usr.skillpoints-=25
								usr.critical=1
								usr<<"You've purchased the skill: Lvl.[usr.critical] Critical."
							else usr<<"You currently have the skill: Lvl.[usr.critical] Critical."
						else usr<<"You must first purchase the skill tree: Critical."
					else usr<<"You require 25 skillpoints."
				if("No") return
		if("critical2")
			switch(alert(usr,"Would you like to purchase: (Lvl.2 Critical)-(60sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=60)
						if(usr.purchasecritical)
							if(usr.critical==1)
								usr.skillpoints-=60
								usr.critical=2
								usr<<"You've purchased the skill: Lvl.[usr.critical] Critical."
							else usr<<"You currently have the skill: Lvl.[usr.critical] Critical."
						else usr<<"You must first purchase the skill tree: Critical."
					else usr<<"You require 60 skillpoints."
				if("No") return
		if("critical3")
			switch(alert(usr,"Would you like to purchase: (Lvl.3 Critical)-(120sp)?","Skill Trees","Yes","No"))
				if("Yes")
					if(usr.skillpoints>=120)
						if(usr.purchasecritical)
							if(usr.critical==2)
								usr.skillpoints-=120
								usr.critical=3
								usr<<"You've purchased the skill: Lvl.3 Critical."
							else usr<<"You currently have the skill: Lvl.[usr.critical] Critical."
						else usr<<"You must first purchase the skill tree: Critical."
					else usr<<"You require 120 skillpoints."
				if("No") return
//-----------------------------------------
mob/standard/verb/Watch()
	set category=null
	set hidden=1
	if(usr.viewingtestness||usr.popup2)return
	if(!usr.watching&&!usr.infight&&!usr.defender&&!usr.ininvasion&&!joinedctf&&!usr.insurvival&&!usr.insantaevent)
		if(!tournament&&!seireiteiinvasion&&!lasnochesinvasion&&!ctf&&!survival&&!survivalregis&&!santaevent&&!santaregis&&!ctfregis&&!invasionregis&&!tournamentregis) usr<<"There are currently no event's, the next one will be: [EventPick=="Invasion"?"[worldi=="Seireitei"?"Invasion: Las Noches":"Invasion: Seireitei"]":EventPick=="Survival"?"[EventPick]: [survivalmap]":"[EventPick]"]"
		else
			if(tournamentregis||invasionregis||survivalregis||ctfregis||santaregis)
				if(tournamentregis) usr<<"Event: Tournament([minimumpeople]-[maximumpeople]) hasn't started yet, there are currently [length(tournamentfighters+tournamentfighters2)] people registered."
				else usr<<"Event: [(invasionregis&&!lasnochesinvasion)?"Soul Society Invasion":""][(invasionregis&&!seireiteiinvasion)?"Hueco Mundo Invasion":""][ctfregis?"CTF":""][survivalregis?"Survival":""][santaregis?"Defeat Santa Claus":""] hasn't started yet."
				return
			if(tournament)
				var/mob/M=input("Who do you want to watch?","Watch") in tournamentfighters + tournamentfighters2 + list("Cancel")
				if(M=="Cancel") return
				if(M.infight) usr.client.eye=M
				else usr<<"They aren't fighting at this moment."
			if(seireiteiinvasion)
				if(yamamotolife)
					for(var/mob/NPCs/Captain_Commander/C in world)
						usr.client.eye=C
						break
				else return
			if(lasnochesinvasion)
				if(aizenlife)
					for(var/mob/NPCs/Aizen/A in world)
						usr.client.eye=A
						break
				else return
			if(survival)
				var/mob/M=input("Who do you want to watch?","Watch") in survival_players + list("Cancel")
				if(M=="Cancel") return
				if(M.insurvival) usr.client.eye=M
				else usr<<"They aren't in survival anymore."
			if(ctf)
				var/mob/M=input("Who do you want to watch?","Watch") in ctfjoined + list("Cancel")
				if(!M||M=="Cancel") return
				if(M.redflag||M.blueflag)
					usr<<"Unable to currently watch [M]!"
					return
				if(M.joinedctf) usr.client.eye=M
				else usr<<"They aren't in CTF anymore."
			if(santaevent)
				if(santaevent)
					for(var/mob/enemies/Ichigo/I in world)
						usr.client.eye=I
						break
				else return
			if(usr.client.eye!=usr)
				usr.client.perspective=EYE_PERSPECTIVE
				usr.watching=1
				usr.overlays+='watching.dmi'
				usr<<"Notice: Hitting this again will allow you back to your own view."
	else if(usr.watching)
		usr.watching=0
		usr.overlays-='watching.dmi'
		usr.client.eye=usr
		usr.client.perspective=EYE_PERSPECTIVE
//-----------------------------------------
mob/standard/verb/EarthBalance()
	set hidden=1
	usr<<"<br>[shinigamikilling] purified hollow kills."
	usr<<"[quincykilling] unpurified hollow kills.<br>"
	usr<<"Be notified if the unpurified kills exceed the purified ones, more hollows will appear on earth, and eventually if untreated, Menos will appear. It's up to Shinigami to save the Human world, as the Humans, ruin it. Those who aren't hollows get 2 Skill Points every 200 Hollow kills done on Earth. Hollows gain 2 Skill Points for every 20 soul devours they do on Earth."
//-----------------------------------------
mob/standard/verb/Forum()
	set category=null
	set hidden=1
	winshow(usr,"browsewindow",2)
	src<<browse_link("http://bln.flagrun.net",usr)
//-----------------------------------------
mob/standard/verb/Help()
	set category=null
	set hidden=1
	switch(alert("General guide or Technique guide?","Help","General","Technique","Map"))
		if("General")
			winshow(usr,"browsewindow",2)
			src<<browse("<center>[Style][generalhelp]</center>")
		if("Technique")
			winshow(usr,"browsewindow",2)
			src<<browse("[Style]</center></center>[techniquehelp]")
		if("Map")
			winshow(usr,"browsewindow",2)
			var/mob/standard/M = usr
			M.blnmap()
//-----------------------------------------
mob/standard/verb/View_Story()
	set hidden=1
	set category=null
	if(fexists("BLN.sav"))
		if(!usr.viewingstory)
			var/hougyokutext="[holdinghougyoku] is currently holding the Hougyoku."
			usr << browse("[Style2]<hr><font size=2>([GH2delay?"C":GH2Raiders?"R":"O"])Earth GH: [GH2Owners]<br>([GH3delay?"C":GH3Raiders?"R":"O"])Soul Society GH: [GH3Owners]<br>([GH1delay?"C":GH1Raiders?"R":"O"])Hueco Mundo GH: [GH1Owners]<hr>[hougyokutext]<hr><font size=3><center>~Hougyoku is in possession of [hougyoku]~</center><font size=2>[storytext] Whoever returns the Hougyoku to their team instantly earns a certification, and a hefty experience reward.<hr>Hougyoku: [hougyokucaptured?"Closed":"Open"]<hr>Urahara Portal: [portalopen?"Open":"Closed"]<br>Seireitei Portal: [ssportalopen?"Open":"Closed"]<br>Garganta: [garganta?"Open":"Closed"]<hr>[shinigamikilling] purified hollow kills.<br>[quincykilling] unpurified hollow kills.<hr>If the unpurified kills exceeds the purified, hollows will spawn on Earth faster depending on the amount of more unpurified.<hr>Shinigami and Vaizards count for purified, everything else is unpurified. Devouring counts as two unpurified.<hr>","window=menu;titlebar=0;can_close=0;can_minimize=0;size=500x400")
			usr.viewingstory=1
		else
			usr.viewingstory=0
			Unbrowse(src)
	else usr<<"There isn't a story currently."
//-----------------------------------------
mob/standard/verb/Stream()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"browsewindow",2)
	src<<browse("[Style][updatetext]")
	usr.streaming=1
//-----------------------------------------http://www.byond.com/games/hubmedal/98.png
mob/standard/verb/viewmedals()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	if(usr.shopping) return
	usr.shopping=1
	var/medalinfo={"
	<HTML>
	<STYLE>BODY {background: black;  color: silver}</STYLE></body>
	<h1><center>-Medals-</center></h1>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	<table border="1" width="100%">
	<tr>
	  <th>Medal</th>
	  <th>Information</th>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.cert1medal?"a":"b"]98.png"><br><b><font color=[usr.cert1medal?"white":"silver"]>Certified for combat</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.cert1medal?"white":"silver"]>Achieve your first certification.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.cert2medal?"a":"b"]99.png"><br><b><font color=[usr.cert2medal?"white":"silver"]>Certified for war</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.cert2medal?"white":"silver"]>Achieve your second certification.</font></td>
	</tr>"}
	if(usr.ISshinigami)
		medalinfo+={"
		<tr>
		  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.dayworkmedal?"a":"b"]101.png"><br><b><font color=[usr.dayworkmedal?"white":"silver"]>All in a days work</font></b></P></td>
		  <td><P ALIGN=CENTER><font color=[usr.dayworkmedal?"white":"silver"]>Soul bury 1,000 souls.</font></td>
		</tr>"}
	if(usr.IShollow)
		medalinfo+={"
		<tr>
		  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.dayfillmedal?"a":"b"]102.png"><br><b><font color=[usr.dayfillmedal?"white":"silver"]>All in a days fill</font></b></P></td>
		  <td><P ALIGN=CENTER><font color=[usr.dayfillmedal?"white":"silver"]>Soul devour 1,000 souls.</font></td>
		</tr>"}
	if(usr.ISsado||usr.ISinoue||usr.ISweaponist)
		medalinfo+={"
		<tr>
		  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.fasttoomedal?"a":"b"]103.png"><br><b><font color=[usr.fasttoomedal?"white":"silver"]>We can be fast too</font></b></P></td>
		  <td><P ALIGN=CENTER><font color=[usr.fasttoomedal?"white":"silver"]>Achieve and master Shunpo as a Weaponist, Sado type, or Orihime type.</font></td>
		</tr>"}
	if(usr.ISquincy)
		medalinfo+={"
		<tr>
		  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.oceanpowermedal?"a":"b"]104.png"><br><b><font color=[usr.oceanpowermedal?"white":"silver"]>An ocean of power</font></b></P></td>
		  <td><P ALIGN=CENTER><font color=[usr.oceanpowermedal?"white":"silver"]>Unleash the power of the Sanrei glove five times.</font></td>
		</tr>"}
	medalinfo+={"
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.purge1medal?"a":"b"]300.png"><br><b><font color=[usr.purge1medal?"white":"silver"]>Hollow Purge 1</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.purge1medal?"white":"silver"]>Weed out the weak, destroy 5,000 weak hollows.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.purge2medal?"a":"b"]301.png"><br><b><font color=[usr.purge2medal?"white":"silver"]>Hollow Purge 2</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.purge2medal?"white":"silver"]>Show them who's boss, destroy 5,000 medium hollows.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.purge3medal?"a":"b"]302.png"><br><b><font color=[usr.purge3medal?"white":"silver"]>Hollow Purge 3</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.purge3medal?"white":"silver"]>Don't back down, destroy 5,000 strong hollows.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.purge4medal?"a":"b"]303.png"><br><b><font color=[usr.purge4medal?"white":"silver"]>Hollow Purge 4</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.purge4medal?"white":"silver"]>All is not lost, destroy 5,000 menos grande.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.childplaymedal?"a":"b"]305.png"><br><b><font color=[usr.childplaymedal?"white":"silver"]>Child's play</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.childplaymedal?"white":"silver"]>Attain level 250.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.hardworkmedal?"a":"b"]306.png"><br><b><font color=[usr.hardworkmedal?"white":"silver"]>Hard work</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.hardworkmedal?"white":"silver"]>Attain level 500.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami//[usr.determinationmedal?"a":"b"]307.png"><br><b><font color=[usr.determinationmedal?"white":"silver"]>Determination</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.determinationmedal?"white":"silver"]>Attain level 750.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.topworldmedal?"a":"b"]308.png"><br><b><font color=[usr.topworldmedal?"white":"silver"]>On top of the world</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.topworldmedal?"white":"silver"]>Attain level 1000.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.godimagemedal?"a":"b"]310.png"><br><b><font color=[usr.godimagemedal?"white":"silver"]>God's Image</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.godimagemedal?"white":"silver"]>Attain level 1,400.</font></td>
	</tr>
	<tr>
	  <td><P ALIGN=CENTER><img src="http://i338.photobucket.com/albums/n425/HiameratsuLetsuami/[usr.spiritmedal?"a":"b"]spiritmedal.png"><br><b><font color=[usr.spiritmedal?"white":"silver"]>Unstoppable Force</font></b></P></td>
	  <td><P ALIGN=CENTER><font color=[usr.spiritmedal?"white":"silver"]>Defeat the Spirit of BLN, and let it's soul rest in peace.</font></td>
	</tr>
	</table>
	<td><center>(<a href=byond://?src=\ref[src];action=exitshop>Exit</a>)</center></td>
	</HTML>"}
	usr<<browse(medalinfo,"window=viewmedal;titlebar=0;can_close=0;can_minimize=0;size=650x450")
//-----------------------------------------
mob/standard/verb/Skill_View()
	set category=null
	set hidden=1
	if(usr.cansave)
		usr.viewingtree=!usr.viewingtree
		if(usr.viewingtree) winshow(usr,"buyskills",2)
		else winshow(usr,"buyskills",0)
//-----------------------------------------
mob/valentines/verb/Love_Note()
	set category=null
	if(!usr.goingshikai)
		sleep(0)
		usr.overlays+='Zanpaktou.dmi'
		usr.goingshikai=1
		flick("Scatter",usr)
		sleep(20)
		flick("Scatter",usr)
		sleep(20)
		usr.overlays-='Zanpaktou.dmi'
		var/obj/shikai/byakuya2/I=new(locate(usr.x-7,usr.y-1,usr.z))
		walk(I,SOUTH,1)//I
		sleep(4)
		walk(I,0)
		I.loc=locate(usr.x-5,usr.y-1,usr.z)//L
		walk(I,SOUTH,1)
		sleep(4)
		walk(I,0)
		step(I,EAST)
		I.loc=locate(usr.x-2,usr.y-2,usr.z)//O
		step(I,SOUTHEAST);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,SOUTHWEST);sleep(1)
		step(I,NORTHWEST);sleep(1)
		step(I,NORTH);sleep(1)
		step(I,NORTHEAST);sleep(1)
		I.loc=locate(usr.x,usr.y-1,usr.z)//V
		step(I,SOUTH);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,SOUTHEAST);sleep(1)
		step(I,NORTHEAST);sleep(1)
		step(I,NORTH);sleep(1)
		step(I,NORTH);sleep(1)
		I.loc=locate(usr.x+3,usr.y-1,usr.z)//E
		step(I,SOUTH);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,SOUTH);sleep(1)
		step(I,EAST);sleep(1)
		I.loc=locate(usr.x+3,usr.y-2,usr.z)
		step(I,EAST);sleep(1)
		I.loc=locate(usr.x+3,usr.y-4,usr.z)
		step(I,EAST)
		for(var/obj/shikai/byakuya3/B in I.loc) B.pixel_y=16
		I.loc=locate(usr.x+5,usr.y-1,usr.z)//U
		step(I,SOUTH)
		sleep(1)
		for(var/obj/shikai/byakuya3/B in I.loc) B.pixel_x=16
		step(I,SOUTH)
		sleep(1)
		for(var/obj/shikai/byakuya3/B in I.loc) B.pixel_x=16
		step(I,SOUTH)
		sleep(1)
		for(var/obj/shikai/byakuya3/B in I.loc) B.pixel_x=16
		step(I,SOUTH)
		sleep(1)
		for(var/obj/shikai/byakuya3/B in I.loc) B.pixel_x=16
		walk(I,0)
		step(I,EAST);sleep(1)
		step(I,EAST);sleep(1)
		walk(I,NORTH,1)
		sleep(3)
		walk(I,0)
		spawn(600) usr.goingshikai=0
//----Hidden----
mob/standard/verb/closepositionwho()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"positionwho",0)
	usr<<output(null,"positionwho.shinigamowho")
	usr<<output(null,"positionwho.hollowwho")
	usr<<output(null,"positionwho.vaizardwho")
	usr<<output(null,"positionwho.sadowho")
	usr<<output(null,"positionwho.quincywho")
	usr<<output(null,"positionwho.inouewho")
	usr<<output(null,"positionwho.weaponistwho")
	usr<<output(null,"positionwho.nonewho")
	usr<<output(null,"positionwho.shinigamiamount")
	usr<<output(null,"positionwho.hollowamount")
	usr<<output(null,"positionwho.vaizardamount")
	usr<<output(null,"positionwho.sadoamount")
	usr<<output(null,"positionwho.quincyamount")
	usr<<output(null,"positionwho.inoueamount")
	usr<<output(null,"positionwho.weaponistamount")
	usr<<output(null,"positionwho.positionamount")
	usr<<output(null,"positionwho.noneamount")
//-----------------------------------------
mob/standard/verb/byond()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	src<<browse_link("http://www.byond.com",usr)

mob/standard/verb/blnweb()
	set hidden=1
	winshow(usr,"browsewindow",2)
	src<<browse_link("http://www.byond.com/games/SeireiteiProductions.BleachLasNoches",usr)

mob/standard/verb/skipintro()
	set hidden=1
	if(!usr.loginskip)
		usr.loginskip=1
		usr<<"Your client will now skip right to the game."
	else
		usr<<"Your client will now show an intro screen."
		usr.loginskip=0

mob/standard/verb/byondinfo()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	src<<browse_link("http://bln.flagrun.net",usr)

mob/standard/verb/credits()
	winshow(usr,"browsewindow",2)
	usr<<browse("[Style]</center></center>[credits]")

mob/standard/verb/blnmap()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	src<<browse('BLNmap.PNG',usr)

mob/standard/verb/blncoord()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	src<<browse_link("http://bln.flagrun.net",usr)
//-----------------------------------------
mob/standard/verb/yourpage()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"browserwindow",2)
	usr.streaming=1
	src<<browse_link("http://www.byond.com/people/[usr.ckey]",usr)
//-----------------------------------------
mob/standard/verb/default()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	avatarurl="<IMG SRC='http://www.byond.com/members//files/default2.bmp' align='left'></IMG>"
	info="<b><i><u>About me:</b></i></u> -insert text-.<br><br><hr><b><i><u>My interests:</b></i></u> -insert text-."
	profilestyle={"<center><style>A:hover{color: gold} A:link{color: gold} A:visited{color: rgb(153,153,0)} a:hover{color: rgb(0,0,200)} Body{scrollbar-3dlight-color: gold;scrollbar-arrow-color: #b8860b;scrollbar-base-color: #ffd700;scrollbar-darkshadow-color: #b8860b;scrollbar-face-color: #ffd700;scrollbar-highlight-color: #b8860b;scrollbar-shadow-color: #b8860b;cursor: crosshair;border: 10px ridge gold;border-width: 10;font-family: Verdana;font-size: 8pt;color: gold;background: black}</style>"}
//-----------------------------------------
mob/standard/verb/closewho()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"whowindow",0)
//-----------------------------------------
mob/standard/verb/techguide()
	winshow(src,"browsewindow",2)
	src<<browse("[Style]</center></center>[techniquehelp]")
//-----------------------------------------
mob/standard/verb/northwest()
	set hidden=1
	usr.client.Northwest()

mob/standard/verb/northeast()
	set hidden=1
	usr.client.Northeast()

mob/standard/verb/southwest()
	set hidden=1
	usr.client.Southwest()

mob/standard/verb/southeast()
	set hidden=1
	usr.client.Southeast()
//-----------------------------------------
mob/standard/verb/statsonly()
	set hidden=1
	if(usr.cansave)
		usr.viewstat=1
		if(!usr.statdly) usr.Stats2()

mob/standard/verb/masteriesonly()
	set hidden=1
	if(usr.cansave)
		usr.viewstat=2
		if(!usr.statdly) usr.Stats2()

mob/standard/verb/killsonly()
	set hidden=1
	if(usr.cansave)
		usr.viewstat=3
		if(!usr.statdly) usr.Stats2()

mob/standard/verb/allstats()
	set hidden=1
	if(usr.cansave)
		usr.viewstat=4
		if(!usr.statdly) usr.Stats2()

mob/standard/verb/inventory()
	set hidden=1
	if(usr.cansave)
		usr.viewstat=5
		if(!usr.statdly) usr.Stats2()
//-----------------------------------------
mob/standard/verb/wipechats()
	set hidden=1
	if(usr.cansave)
		src<<output(null, "OutputPane.battleoutput")
		src<<output(null, "excessoutput.chat_output")
		src<<output(null, "eventoutput.eventoutput")
//-----------------------------------------
mob/standard/verb/refresh()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
	hasarrowlefthud=0
	hasarrowrighthud=0
	hasthrowhud=0
	hasraikouhouhud=0
	hasrikujoukourouhud=0
	hashaienhud=0
	hasshikaihud=0
	hassparhud=0
	hasresthud=0
	hasinvesthud=0
	hasreihud=0
	hasshikai1hud=0
	hasshikai2hud=0
	hasshunpohud=0
	hasmuertehud=0
	hasdirectohud=0
	haskurohitsugihud=0
	hassorensoukatsuihud=0
	hasbankaihud=0
	hasbankai1hud=0
	hasbankai2hud=0
	hasarrowhud=0
	hasstrafehud=0
	hasshieldhud=0
	haszanshunhud=0
	hasburialhud=0
	hashealhud=0
	hascerohud=0
	hasroarhud=0
	hasworldgotohud=0
	hasbalahud=0
	hasarrmaskremovehud=0
	hasdevourhud=0
	hasgoneshikai=0
	hasgigaihud=0
	hasrightarmhud=0
	hasblasthud=0
	hasblast2hud=0
	hasdiablohud=0
	hasmaskhud=0
	hassoukatsuihud=0
	hasbyakuraihud=0
	hasshakkahouhud=0
	hasfairyhud=0
	haslocationhud=0
	hasauracolorhud=0
	hassurpresshud=0
	hasreiatsureleasehud=0
	hasattackhud=0
	usr.LevelUp()
//-----------------------------------------

//----Procs----
proc/removeBreaks(string)
	var/breakpos = findtextEx(string,"\n")
	while(breakpos)
		string=copytext(string, 1, breakpos) + copytext(string, breakpos+1)
		breakpos=findtextEx(string, "\n")
	return string
//-----------------------------------------
proc/capsfilter(string)
	var/msglen=length(string)
	if(msglen>6)
		var/caps=0
		var/tmsg=""
		for(var/i=1,i<=msglen,i++)
			tmsg=copytext(string,i,i+1)
			if(tmsg==uppertext(tmsg)) caps++
		var/equation=(caps/msglen)
		if(msglen>=15)
			if(equation>=0.6) string=lowertext(string)
		else
			if(equation>=0.8) string=lowertext(string)
	return string
//-----------------------------------------
proc/namesfilter(string)
	var/char=text2ascii(string,1)
	switch(char)
		if(0x30 to 0x3A,0x41 to 0x5A,0x61 to 0x7A)
			for(var/i=2,i<length(string),++i)
				char=text2ascii(string,i)
				switch(char)
					if(0x00 to 0x1F,0x2F,0x5C,0x3A,0x2A,0x3F,0x22,0x3c,0x3e,0x27,0x7F) return 0
					else continue
			char=text2ascii(string,length(string))
			switch(char)
				if(0x3A to 0x39, 0x41 to 0x5A, 0x61 to 0x7A) return 1
				else return 0
		else return 0
//-----------------------------------------
proc/cursefilter(string)
	if(oocfiltered)
		var
			loc
			cl
		for(var/i = 1,i < curselist.len + 1,i++)
			loc = findtext(string,curselist[i])
			while(loc)
				cl = length(curselist[i])
				string = copytext(string,1,loc) + cursereplace(curselist[i]) + copytext(string,loc+cl)
				loc = findtext(string,curselist[i])
	return string
proc/cursereplace(string)
	var/a=""
	switch(string)
		if("beaner") a="mexican american"
		if("bitch") a="female dog"
		if("bastard") a="illegitimate child"
		if("chink") a="asian"
		if("cracker") a="white american"
		if("coon") a="african american"
		if("cunt") a="vagina"
		if("fag") a="homosexual"
		if("fuck") a="fornicate"
		if("gay") a="homosexual"
		if("gook") a="chinese"
		if("hoe") a="woman"
		if("honkey") a="white american"
		if("nigger") a="african american"
		if("queer") a="homosexual"
		if("shit") a="poop"
		if("skank") a="dirty girl"
		if("slut") a="sexually popular woman"
		if("spick") a="mexican american"
		if("spook") a="white american"
		if("twat") a="female genitals"
		if("wetback") a="mexican american"
		if("whore") a="sexually popular woman"
	return a
//-----------------------------------------
proc/dyslexia(string)
	var
		pos=length(string)
		tmsg=""
	while(pos)
		if(!pos)break
		tmsg+=copytext(string,max(1,pos),max(2,pos+1))
		pos--
	return (tmsg)
//-----------------------------------------
proc/Unbrowse(mob/M)
	M << browse(null ,"window=menu")
	M << browse(null ,"window=notes")
	M << browse(null ,"window=stream")

var
	list/curselist=list("beaner","bitch","bastard","chink","coon","cracker","cunt","fag","fuck","gay","gook","hoe","honkey","nigger","queer","shit","skank","slut","spick","spook","twat","wetback","whore")
	oocfiltered=0
//----Misc----
mob/standard/verb/ftoggle1()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=400)
			usr.fairyrange=1
			usr.fairystam=0
			usr.fairystrength=0
			usr.fairyreiatsu=0
			usr.fairytracking=0
			usr.fairyshield=0
			usr<<"Activated passive ability, Fairy Throw Range."
			var/increase
			if(usr.power==0)
				increase=usr.Mstrength*1.3
				usr.strmult=1.3
			if(usr.power==1)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.power==2)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.power==3)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			usr.strength=round(increase)
			if(usr.speed==1) usr.attackspeed=9
			if(usr.speed==2) usr.attackspeed=8
			if(usr.speed==3) usr.attackspeed=7
		else usr<<"Level 400 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/ftoggle2()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=500)
			if(usr.kesshundoing)
				usr<<"Your shield has been destroyed recently, you'll have to wait before this is usable."
				return
			if(!usr.randomhit||usr.usingkesshun)return
			usr.randomhit=2
			usr.fairyrange=0
			usr.fairystam=0
			usr.fairystrength=0
			usr.fairyreiatsu=0
			usr.fairytracking=0
			usr.fairyshield=1
			usr<<"Activated passive ability, Automatic Santen Kesshun."
			var/increase
			if(usr.power==0)
				increase=usr.Mstrength*1.3
				usr.strmult=1.3
			if(usr.power==1)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.power==2)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.power==3)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			usr.strength=round(increase)
			if(usr.speed==1) usr.attackspeed=9
			if(usr.speed==2) usr.attackspeed=8
			if(usr.speed==3) usr.attackspeed=7
		else usr<<"Level 500 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/ftoggle3()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=600)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			winshow(usr,"newkidouwindow",2)
			usr<<output(null,"newkidouwindow.newkidououtput")
			usr<<output("People near you:<br><br><hr>","newkidouwindow.newkidououtput")
			for(var/mob/M in players) if(M.realplayer&&M.z==usr.z)
				usr<<output("Name: [M.name]","newkidouwindow.newkidououtput")
				usr<<output("Location: [M.x],[M.y]","newkidouwindow.newkidououtput")
				if(usr.reiryoku>M.reiatsu) usr<<output("[M]'s spiritual pressure is lower than yours.","newkidouwindow.newkidououtput")
				else usr<<output("[M]'s spiritual pressure is higher than yours.","newkidouwindow.newkidououtput")
				usr<<output("----------","newkidouwindow.newkidououtput")
		else usr<<"Level 600 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/ftoggle4()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=700)
			usr.fairyrange=0
			usr.fairystam=0
			usr.fairystrength=0
			usr.fairyreiatsu=1
			usr.fairytracking=0
			usr.fairyshield=0
			var/increase
			if(usr.power==0)
				increase=usr.Mstrength*1.3
				usr.strmult=1.3
			if(usr.power==1)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.power==2)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.power==3)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			usr.strength=round(increase)
			if(usr.speed==1) usr.attackspeed=9
			if(usr.speed==2) usr.attackspeed=8
			if(usr.speed==3) usr.attackspeed=7
			usr<<"Activated passive ability, Faster Reiryoku Regeneration."
		else usr<<"Level 700 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/ftoggle5()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=800)
			usr.fairyrange=0
			usr.fairystam=1
			usr.fairystrength=0
			usr.fairyreiatsu=0
			usr.fairytracking=0
			usr.fairyshield=0
			var/increase
			if(usr.power==0)
				increase=usr.Mstrength*1.3
				usr.strmult=1.3
			if(usr.power==1)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.power==2)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.power==3)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			usr.strength=round(increase)
			if(usr.speed==1) usr.attackspeed=9
			if(usr.speed==2) usr.attackspeed=8
			if(usr.speed==3) usr.attackspeed=7
			usr<<"Activated passive ability, Faster Stamina Regeneration."
		else usr<<"Level 800 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/ftoggle6()
	set category=null
	set hidden=1
	if(usr.hougpower) return
	if(usr.ISinoue&&usr.inrelease)
		if(usr.level>=900)
			usr.fairyrange=0
			usr.fairystam=0
			usr.fairystrength=1
			usr.fairyreiatsu=0
			usr.fairytracking=0
			usr.fairyshield=0
			usr<<"Activated passive ability, Shun Shun Rikka Strength."
			var/increase
			if(usr.power==0)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.power==1)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.power==2)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			if(usr.power==3)
				increase=usr.Mstrength*1.7
				usr.strmult=1.7
			usr.strength=round(increase)
			if(usr.speed==1) usr.attackspeed=8
			if(usr.speed==2) usr.attackspeed=7
			if(usr.speed==3) usr.attackspeed=6
		else usr<<"Level 900 required for this passive ability."
	else usr<<"Sorry, F1-F6 is Inoue exlusive."
//-----------------------------------------
mob/standard/verb/unstream()
	set hidden=1
	winshow(usr,"browsewindow",0)
	usr.streaming=0
//-----------------------------------------
mob/standard/verb/Relations()
	set category=null
	set hidden=1
//-----------------------------------------
mob/standard/verb/Set_Profile()
	set hidden=1
	set category=null
	if(!usr.cansave) return
	switch(input("Edit your profile.","Profile") in list ("Edit Information","Edit Avatar","Edit Style","Cancel"))
		if("Edit Information")
			var/msg = input("Here's where you edit your information.<b>Bolds text, </b>ends the bold,<i> Italicizes text, </i>ends the italic,<u>Underlines text,</u> ends the underline,<strike>Strikes a line through text,</strike>ends the strike through text,<br>returns a line, <hr>makes a divider.","Profile",info) as message
			info=msg
		if("Edit Avatar")
			var/msg = input("Here's where you edit your avatar.","Profile",avatarurl) as message
			avatarurl=msg
		if("Edit Style")
			var/msg = input("Here's where you edit the style only if you know what you're doing.","Profile",profilestyle) as message
			profilestyle=msg
//-----------------------------------------
mob/standard/verb/View_Profile(mob/M in view())
	set hidden=1
	set category=null
	if(!usr.cansave) return
	if(M.realplayer)
		winshow(usr,"browsewindow",2)
		src<<browse("[M.profilestyle][M.avatarurl]<font size=3><b>[M.name]'s Profile<font size=1><br><a href=http://www.byond.com/people/[M.ckey]>BYOND Page</a><br><br><br><hr><font size=2>[M.info]")
//-----------------------------------------
mob/standard/verb/Showespada()
	set hidden=1
	set category=null
	return
//-----------------------------------------
mob/standard/verb/Showcaptains()
	set hidden=1
	set category=null
	return
//-----------------------------------------
mob/standard/verb/dock()
	set hidden=1
	winset(usr, "OutputWindow.chatchild","left=space")
	winshow(usr,"OutputWindow",0)
	winset(usr, "mainwin.mainchatchild","left=OutputPane")
mob/standard/verb/undock()
	set hidden=1
	winset(usr, "mainwin.mainchatchild","left=space")
	winset(usr, "OutputWindow.chatchild","left=OutputPane")
	winshow(usr,"OutputWindow",2)
//-----------------------------------------
mob/standard/verb/joingame9876()
	set hidden=1
	if(!usr.cansave)
		usr.loc=locate(68,9,8)
		usr<<output(null, "loginwindow7.loginwindow")
		winshow(usr,"mainwindow2",1)
		winshow(usr,"loginwindow7",0)