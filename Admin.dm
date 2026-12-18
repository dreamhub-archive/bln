//#define WORLD_SAVEV 1
var
	combatant1
	combatant2
	combatant3
	tournamentregis=0
	threeway=0
	loserdelcared=0
	tmp
		list
			boots = list()
	list
		Captains = list()
		tournamentfighters = list()
		tournamentfighters2 = list()
		enforcers=list()
		honoraries=list()
		afkpeople=list()
		bannednames=list("Menos Grande","Wandering Soul","Shinigami","Captain","Lieutenant","Rogue Shinigami","Gillian Arrancar","Ajuuca Arrancar","Vasterode Arrancar",".","/",":",";","<",">","BUSTER","K.O.","k.o.","k.O.","K.o.","HISHIMA","KYOURYUU","DICK","SUCKS","Shinobu","Sensui","Yoruichi","Shinji","Hirako","Genkai","Yusuke","Koenma","Genbu","Byakko","Sei4","Suzaku","Naruto","Sasuke","Sakura","Amagai","Rangiku","Matsumoto","Orihime","Inoue","Itachi","Uchiha","Neji","Hyuuga","Hyuga","Rock Lee","Gaara","Kankuro","Baki","Destroyer","Sajin","Komamura","sajin","komamura","Omega","Obliterator","Slayer","Soul Reaper","Shinigami","Ichigo","Renji","Byakuya","Ichimaru","Kuchiki","Kurosaki","Kenpachi","Zaraki","Chocobo","Kenshin","Yahiko","Vash","Knives","Legato","Sado","Yasutora","Uryuu","Ishida","Ryuuken","Souken","Master","Masters","Hitsugaya","Toushirou","Shunsui","Kyouraku","Ukitake","Jyuushirou","Grimjaw","Grimjow","Grimmjow","Grimmjaw","Ulquiorra","Illfort","Aizen","Sousuke","Kaname","Tousen","Yamamoto","Genryuusai","Shiba","Kaien","Ganju","Reaper","Rem","Betrayal","Kill","Cool","Best","Hollow","icy","dragon","ball","balls","Goku","Vegeta","Trunks","Kakarot","Kakarotto","Kakkarot","Bardock","Knight","Dark","Light","Broly","Brolly","Broli","Brolli","Inuyasha","Sesshoumaru","Sesshomaru","Ryukotsusei","Koga","Fuck","Bitch","Asshole","Ass","Assassin","Asasin","Assasin","Asassin","Killer","Die","Death","Darkness","Black","White","Madarame","Ikkaku","Ayasegawa","Yumichika","Kakashi","Hatake")
//-Enforcer-
mob/enforcer/verb
	Strike(mob/M in players)
		set category=null
		ASSERT(M)
		if(M.key&&M.realplayer&&M!=usr&&!M.beingpunished&&M.ckey!="Itachi Slayer"&&M.ckey!="Jonnp"&&M.ckey!="Carzy for blood"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
			if(M.gm<usr.gm||usr.gm==5)
				var/reason=input(usr,"Enter the reason for why [M] is being striked","Strike","(Cancel)") as text
				if(lowertext(reason)=="(cancel)") return
				M.strikes++
				usr<<"[M] has been striked totaling [M.strikes] time[M.strikes>1?"s":""] for [reason][M.strikes%3==0&&!M.muted&&M.strikes<10?", thusly muted":""][M.strikes>=10?", thusly banned":""]."
				M<<"You have recieved a strike from [usr] for [reason], totaling [M.strikes][M.strikes%3==0&&!M.muted&&M.strikes<10?", thusly muted":""][M.strikes>=10?", thusly banned":""]."
				for(var/mob/P in players) if(P.realplayer&&P.gm) P<<"<b><font color=yellow>[M] has been striked totaling [M.strikes] time[M.strikes>1?"s":""] by [usr] for [reason][M.strikes%3==0&&!M.muted&&M.strikes<10?", thusly muted":""][M.strikes>=10?", thusly banned":""].</b></font>"
				if(M.strikes%3==0)
					M.muted=1
					M.mutetime+=round(M.strikes*3600)
					if(!M.muted)
						spawn() if(M) M.mutetimer()
				if(M.strikes>=10)
					reason="[reason](10 strikes)"
					new /automatic(M.key,M.client.address,M.client.computer_id,(world.realtime+(864000*31)),reason,0)
					BanSave()
					M.Logout()
			else usr<<"[M] is of the rank [M.gm==5?"Owner":M.gm==4?"Admin":M.gm==3?"Moderator":M.gm==2?"Enforcer":M.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."

	AFKTeleport(mob/M in afkpeople)
		set category=null
		ASSERT(M)
		afkpeople.Remove(M)
		usr<<"You teleport next to [M]"
		usr.loc=locate(M.x,M.y-1,M.z)
		M.reportafk=0
		M.overlays-='afk.dmi'
		M.overlays-='afk.dmi'

	AFKCHECK()
		set category=null
		set name="AFK Check"
		for(var/mob/M in players) M.afk=1
		checking = 1
		usr.host=1
		world<<"<font color = red><font size = 4>You have 30 seconds to respond in OOC, otherwise you will be registered AFK."
		usr<<"Note: This feature has been changed, use the AFKTeleport verb to check and unfreeze everyone."
		sleep(250)
		world<<"<font color = red><font size = 4>5"
		sleep(10)
		world<<"<font color = red><font size = 4>4"
		sleep(10)
		world<<"<font color = red><font size = 4>3"
		sleep(10)
		world<<"<font color = red><font size = 4>2"
		sleep(10)
		world<<"<font color = red><font size = 4>1"
		sleep(10)
		world<<"<font color = red><font size = 4>Duration time has passed, thank you for waiting."
		for(var/mob/M in players) if(M.realplayer)
			if(M.afk&&!M.host&&!M.gm&&!M.joinedctf&&!M.intournament&&!M.allowedtogo&&M.client.inactivity<10000)
				M.reportafk=1
				M.overlays+='afk.dmi'
				M<<"You have been reported AFK, wait until a GM can check you."
				afkpeople.Add(M)
		checking = 0

	Tracker()
		set category=null
		switch(alert("Select which log you'd like to access","Tracker","Current","Cancel","Old"))
			if("Current")
				switch(alert("Select which log you'd like to access","Tracker","Login","Cancel","Ban"))
					if("Login")
						winshow(usr,"browsewindow",2)
						var/info=file2text("logins.html")
						src<<browse("[Style](Date - Key - IP - ID - Original ID)</center></center>[info]")
					if("Cancel")return
					if("Ban")
						winshow(usr,"browsewindow",2)
						var/info=file2text("banlog.html")
						src<<browse("[Style](Date - Key - ID - IP)</center></center>[info]")
			if("Cancel")return
			if("Old")
				var/a=input("Which log?") as null|anything in flist("logs/")
				if(!a)return
				winshow(usr,"browsewindow",2)
				src<<browse("[Style](Date - Key - IP - ID - Original ID)</center></center>[file2text(file("logs/[a]"))]")

	Banned_Names()
		set category=null
		switch(input("Would you like to add or remove a banned name?") in list("Add","Remove","Cancel"))
			if("Add")
				var/bannedname = input(usr,"Type the exact name you want banned.","Name Banning","Type a name to ban.")
				if(bannedname in bannednames) usr<<"They're already some sort of higher status."
				else
					bannednames+=bannedname
					for(var/mob/M in players) if(M.gm) M<<"<font color=green><b><font face=tahoma><font size=1><i>GM OOC: The name | [bannedname] | has been added to the banned names list."
					BanSave()
			if("Remove")
				if(bannednames.len>=1)
					var/M = input("What name do you wish to remove?","Banned Name Removal") in bannednames + list("Cancel")
					if(M!="Cancel")
						bannednames-=M
						BanSave()
						for(var/mob/A in world) if(A.gm) A<<"<font color=green><b><font face=tahoma><font size=1><i>GM OOC: The name | [M] | has been removed from the banned names list."
				else usr<<"You have no banned names in this list."

	OOC_Spy()
		set category=null
		usr.spySay=!usr.spySay
		usr<<"Say Spy: [usr.spySay?"On":"Off"]"

	GMooc(msg as text)
		set category=null
		set name = "GM OOC"
		for(var/mob/M in players) if(M.gm||M.oocname=="Tester")
			M<<output("<b><font size=1><font color=#daa520>{GM OOC}[usr]:<font color=yellow> [msg]","OutputPane.battleoutput")

	ForceNewName(mob/M in players)
		set name = "Force New Name"
		set category=null
		if(M.realplayer)
			GotoName
			var/varOldName = M:name
			var/varNewName = input(M,"[src:name] has asked you to change your name","New Name","[M:name]") as text
			if(varNewName == varOldName)
				M << "Can't have your old name!"
				goto GotoName
			if(length(varNewName) < 3 || length(varNewName) > 25)
				M << "Invalid length!"
				goto GotoName
			if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
				M << "[src] disapproves"
				goto GotoName
			M<<"One moment, deleting your hub score so the new name doesn't create another ranking."
			usr<<"One moment, deleting [M]'s hub score so the new name doesn't create another ranking."
			spawn() world.SetScores("[M.key]", "")
			M.name = varNewName
			world << "[varOldName] is now [varNewName]"
		else usr<<"This doesn't work on NPCs."

	Rename(mob/M in world, ID as text)
		set category=null
		set desc="Change A Mob's ID"
		if(length(ID) >= 21) usr<<"<font color = red> Their name has to be under 21 characters!"
		if(length(ID) <= 2) usr<<"<font color = red> Their name must be longer then 2 characters!"
		else
			usr<<"One moment, deleting [M]'s hub score so the new name doesn't create another ranking."
			spawn() world.SetScores("[M.key]", "")
			usr<<"[M]'s name is now [ID]"
			M.name=ID

	Mute(mob/M in players)
		set category=null
		set name = "Mute"
		if(M)
			if(M.ckey!="Itachi Slayer"&&M.ckey!="Jonnp"&&M.ckey!="sven90"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
				if(M.gm<usr.gm||usr.gm==5)
					if(!M.muted)
						var/a=input(usr,"How long will they be muted for (in minutes)","Mute",0) as num
						if(!a) return
						if(M)
							M.muted=1
							M.mutetime=round(a*60)
							spawn() if(M) M.mutetimer()
						else usr<<"Target has logged out."
					else
						M.muted=0
						M.mutetime=0
					if(usr.ckey=="heinetank") usr<<"<font color = red>You've secretly [!M.muted?"un":""]muted [M]"
					else world << "[usr] [!M.muted?"un":""]mutes [M]!"
				else usr<<"[M] is of the rank [M.gm==5?"Owner":M.gm==4?"Admin":M.gm==3?"Moderator":M.gm==2?"Enforcer":M.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."

	Announce(txt as text)
		set name = "Announce In Game"
		set category=null
		world <<"<font color=gray><font face=times new roman><font size=2><center>[usr] announces:<center><font color=red>[txt]"

	Check_Certification(mob/M in world)
		set category=null
		usr<<"Certify Level 1 - [M.certify1]"
		usr<<"Certify Level 2 - [M.certify2]"

	Boot(mob/M in world)
		set category=null
		if(M)
			if(M.ckey!="Itachi Slayer"&&M.ckey!="Jonnp"&&M.ckey!="sven90"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
				if(M == usr)
					usr<<"You cant boot yourself."
					return
				switch(input("Are you sure you want to boot [M]?") in list ("Yes","No"))
					if("Yes")
						if(M.gm<usr.gm||usr.gm==5)
							world<<"[M] has been kicked off the game!"
							if(M.realplayer) M.Logout()
							else del(M)
						else usr<<"[M] is of the rank [M.gm==5?"Owner":M.gm==4?"Admin":M.gm==3?"Moderator":M.gm==2?"Enforcer":M.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."

	Teleport(mob/M in world)
		set popup_menu = 0
		set category=null
		set desc = "Teleport to an obj or mob"
		if(usr.inhouse||M.inhouse)return
		if((M.name=="BLN"||M.name=="|NPC| Hyren"||M.name=="Spirit of BLN")&&!M.realplayer) return
		if(src.ckey!="heinetank") M<<"GM [usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Summon(mob/M in world)
		set name = "Summon"
		set category=null
		if(usr.inhouse)return
		if((M.name=="BLN"||M.name==""||M.name=="Spirit of BLN")&&!M.realplayer) return
		if(!M.allowedtogo)
			if(M.name=="BLN"&&!M.realplayer) return
			if(istype(M,/mob/enemies)&&M.NPC)
				usr<<"This NPC is inactive, wait for it to respawn."
				return
			M.summonedloc=M.loc
			M.loc=locate(usr.x,usr.y-1,usr.z)
			if(src.ckey!="heinetank") M<<"You have been summoned by [usr.name]"
		else usr<<"Nope, they're serving their death penalty."

	Unsummon(mob/M in world)
		set name = "Unsummon"
		set category=null
		if(M.summonedloc)
			M.loc=M.summonedloc
			if(src.ckey!="heinetank") M<<"You have been unsummoned by [usr.name]"
			M.summonedloc=null
		else usr<<"[M] hasn't been summoned, so they cannot be unsummoned."

	Create_Dense_Object()
		set category=null
		new /obj/densify(usr.loc)

	DeleteSomething(M as mob|obj|turf in world)
		set name = "Delete"
		set category=null
		if(istype(M,/mob/))
			var/mob/N=M
			var/confirm=input(usr,"Delete a mob?","Sure?") in list("Yes","No")
			if(N.gm<usr.gm||usr.gm==5)
				switch(confirm)
					if("Yes")
						if(survival_players.Find(N)) survival_players-=N
						del(N)
			else usr<<"[N] is of the rank [N.gm==5?"Owner":N.gm==4?"Admin":N.gm==3?"Moderator":N.gm==2?"Enforcer":N.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."
		else del(M)

	World_Mute()
		set category=null
		set name = "World Mute"
		chat=!chat
		world<<"<font color=[chat?"green":"red"]><font size=3>World has been [chat?"un":""]muted."
//-Moderator-
mob/moderator/verb
	Filter()
		oocfiltered=!oocfiltered
		world<<"<b><font face='palatino linotype' color=silver size=1>[usr] has <font color=[oocfiltered?"green>enabled":"red>disabled"] <font color=silver>the OOC Filter."

	Whos_Winning()
		set category=null
		usr<<"Anyone But Shinigami and Hollows are at [quincykilling] hollow kills."
		usr<<"Shinigami are at [shinigamikilling] hollow kills."

	Browser_URL_Announce(mob/M in players)
		set category=null
		var/msg=input("Force someone to popup their browser and go to a website of your choosing.","http://") as text
		if(msg)
			winshow(M,"browsewindow",2)
			M<<browse_link("[msg]",M)

	Browser_Text_Announce(msg as text)
		set category=null
		for(var/mob/M in players) if(msg)
			winshow(M,"browsewindow",2)
			M<<browse("[msg]",M)

	Force_Step(mob/M in world)
		set category=null
		step(M,M.dir)

	Force_Turn(mob/M in world)
		set category=null
		M.dir=turn(M.dir,90)


	Ishida_Challenge()
		set name="World Status"
		usr<<"Ishida challenge:"
		usr<<"[ishidachallenger]: [hollowchallengekills] vs. [ishidakills]"
		usr<<"----------"
		usr<<"Sado challenge:"
		usr<<"[sadochallenger]: [sadokills]/200"
		usr<<"----------"
		usr<<"Inoue challenge: [orihimechallenger]"
		usr<<"----------"
		usr<<"Yoruichi challenge: [yoruichichallenger]"
		usr<<"----------"
		usr<<"Hougyoku is under possession of [holdinghougyoku]"
		usr<<"----------"
		usr<<"Past Battles -"
		if(inrukiafight!="") usr<<"[inrukiafight] is fighting Rukia currently."
		if(inhinamorifight!="") usr<<"[inhinamorifight] is fighting Hinamori currently."
		if(inrenjifight!="") usr<<"[inrenjifight] is fighting Renji currently."
		if(inkirafight!="") usr<<"[inkirafight] is fighting Kira currently."
		if(inikkakufight!="") usr<<"[inikkakufight] is fighting Ikkaku currently."
		if(intoushiroufight!="") usr<<"[intoushiroufight] is fighting Toushirou currently."
		if(inginfight!="") usr<<"[inginfight] is fighting Gin currently."
		if(inbyakuyafight!="") usr<<"[inbyakuyafight] is fighting Byakuya currently."
		if(inukitakefight!="") usr<<"[inukitakefight] is fighting Ukitake currently."
		if(inkenpachifight!="") usr<<"[inkenpachifight] is fighting Kenpachi currently."
		usr<<"----------"
		usr<<"Minigame: [minigameyen]"
		usr<<"----------"
		var/idefn=0
		var/idefm=""
		var/iinvan=0
		var/iinvam=""
		for(var/mob/M in players) if(M.realplayer&&M.cansave)
			if(M.defender)
				idefn++
				idefm+="<br>[M]"
			if(M.ininvasion)
				iinvan++
				iinvam+="<br>[M]"
		usr<<"Events(E/R): T-[tournament?"(A)":""][tournamentregis?"(R)":""]||SI-[seireiteiinvasion?"(A)":""][(invasionregis&&!lasnochesinvasion)?"(R)":""]||HI-[lasnochesinvasion?"(A)":""][(invasionregis&&!seireiteiinvasion)?"(R)":""]||C-[ctf?"(A)":""][ctfregis?"(R)":""]||S-[survival?"(A)":""][survivalregis?"(R)":""]||I-[santaevent?"(A)":""][santaregis?"(R)":""]"
		usr<<"----------"
		usr<<"Tournament: Waiting([length(tournamentfighters)])"
		for(var/mob/M in tournamentfighters) usr<<"[M]"
		usr<<"Tournament: Faught([length(tournamentfighters2)])"
		for(var/mob/M in tournamentfighters2) usr<<"[M]"
		usr<<"----------"
		usr<<"Survival: [length(survival_players)]"
		for(var/mob/M in survival_players) usr<<"[M]"
		usr<<"----------"
		usr<<"Invaders: ([invadercount])-([iinvan])[iinvam]"
		usr<<"----------"
		usr<<"Defenders: ([defendercount])-([idefn])[idefm]"
		usr<<"----------"
		if(ctf)
			var/bluelevel=0
			var/redlevel=0
			for(var/mob/M in players) if(M.blueteam) bluelevel+=M.level
			for(var/mob/M in players) if(M.redteam) redlevel+=M.level
			usr<<"Blue team's overall level is: [bluelevel]"
			usr<<"Red team's overall level is: [redlevel]"
			usr<<"----------"
		usr<<"AFK list:"
		for(var/mob/M in afkpeople) usr<<"[M]"

	Check_Verbs(mob/M in players)
		set category=null
		if(M)
			usr<<output(null,"newkidouwindow.newkidououtput")
			if(!M.realplayer)return
			winshow(usr,"newkidouwindow",2)
			for(var/a in M.verbs) usr<<output("[a]","newkidouwindow.newkidououtput")

	ChangeOOC()
		set category=null
		usr<<"---------------<br>Bold(Brackets): [oocbold?"On":"Off"]<br>Bold(Name): [oocbold2?"On":"Off"]<br>Bold(Message): [oocbold3?"On":"Off"]<br>Face: [oocface]<br>Size: [oocsize]<br>Color(Name): [ooccolor]<br>Color(Message): [ooccolor2]<br>---------------"
		switch(input("Which part of OOC?","Edit OOC") in list("Bold","Face","Size","Color","(Cancel)"))
			if("Bold")
				switch(alert("Which part?","Edit Bold","Brackets","Name","Message"))
					if("Brackets") oocbold=!oocbold
					if("Name") oocbold2=!oocbold2
					if("Message") oocbold3=!oocbold3
			if("Face")
				switch(alert("Change to what?","Edit Face","Change","Cancel","Default"))
					if("Change")
						var/F=input(usr,"Enter the style","Style",oocface) as text
						oocface="[F]"
					if("Cancel") return
					if("Default") oocface="trebuchet ms"
			if("Size")
				switch(alert("Change to what?","Edit Size","Change","Cancel","Default"))
					if("Change")
						var/S=input(usr,"Enter the size","Size",oocsize) as num
						oocsize="[S]"
					if("Cancel") return
					if("Default") oocsize=1
			if("Color")
				switch(alert("Which part?","Edit Color","Name","Cancel","Message"))
					if("Name")
						switch(alert("Change to what?","Edit Color","Change","Cancel","Default"))
							if("Change")
								var/C=input(usr,"Enter the color","Color",ooccolor2) as color
								ooccolor=C
							if("Cancel") return
							if("Default") ooccolor="#4682b4"
					if("Cancel") return
					if("Message")
						switch(alert("Change to what?","Edit Color","Change","Cancel","Default"))
							if("Change")
								var/C2=input(usr,"Enter the color","Color",ooccolor2) as color
								ooccolor2=C2
							if("Cancel") return
							if("Default") ooccolor2="silver"
			if("(Cancel)") return

	World_Save()
		set category=null
		if(!saved)
			BanSave()
			World_Save1()
		else usr<<"The world has been saved recently, theres a minute rest."

	Narrate(msg as message)
		set category=null
		world<<"[msg]"

	Add_Overlay(mob/M in world, arg as icon)
		set category=null
		M.overlays += arg

	Remove_Overlay(mob/M in world, arg as icon)
		set category=null
		M.overlays -= arg

	Remove_Overlays(mob/M in world)
		set category=null
		M.overlays=list()

	Certify_Block(mob/M in world)
		set category=null
		if(M.certifyblock)
			usr<<"You have allowed them to become certified."
			M.certifyblock=0
			for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has lifted the certify block on [M]."
		else
			usr<<"You have stripped their rights to certifications."
			for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has stripped [M] of their certifications and implanted a certify block."
			M.certifyblock=1
			M.certify1=0
			M.certify2=0

	Certify(mob/M in world)
		set category=null
		ASSERT(M)
		if(!M.certifyblock)
			switch(input("Give or take certification?.","Certification") in list ("Level 1 Certify","Level 2 Certify","Strip Certification","Strip Guild Creation Ability","Cancel"))
				if("Level 1 Certify")
					ASSERT(M)
					M.certify1=1
					for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has given a certify level one to [M]."
					text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has given a certify level one to [M]/[M.key]/[M.client.address]<BR>","certifies.txt")
				if("Level 2 Certify")
					ASSERT(M)
					if(M.certify1)
						M.certify2=1
						for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has given a certify level two to [M]."
						text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has given a certify level two to [M]/[M.key]/[M.client.address]<BR>","certifies.txt")
					else usr<<"Can't dish out a level two for someone who doesn't even have level one."
				if("Strip Certification")
					ASSERT(M)
					M.certify1=0
					M.certify2=0
					for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has stripped [M] of their certifications."
					text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has stripped the certifies of [M]/[M.key]/[M.client.address]<BR>","certifies.txt")
				if("Strip Guild Creation Ability")
					ASSERT(M)
					if(M.allowed2createguild)
						if(M.inguild==3)
							for(var/mob/N in players) if(N.guildname==M.guildname&&N!=M)
								N.inguild=0
								N.guildname=""
								N.guildcolor="#87cefa"
								N.mouse_over_pointer='mouse.dmi'
								N<<"[M] has disbanded '[M.guildname]'."
							for(var/guild/x in guilds) if(x.name==usr.guildname)
								guilds-=x
								break
						M.inguild=0
						M.guildname=""
						M.guildcolor="#87cefa"
						M.mouse_over_pointer='mouse.dmi'
						M.allowed2createguild=0
						for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has stripped [M] of their guild creation ability."
						text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has stripped the guild abilities of [M]/[M.key]/[M.client.address]<BR>","certifies.txt")
					else
						M.allowed2createguild=1
						for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has given [M] their guild creation ability."
						text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has given guild abilities to [M]/[M.key]/[M.client.address]<BR>","certifies.txt")
		else
			for(var/mob/A in world) if(A.gm) A<<"<b><font color=yellow>GM OOC: [usr] has attempted to alter the guild abilities of [M]."
			text2file("[time2text(world.realtime)] --- [usr]/[usr.key]/[usr.client.address] has attempted to alter the certifications of the certify blocked [M]/[M.key]/[M.client.address]<BR>","certifies.txt")

	Change_Sword_Cry(mob/M in world, SC as text)
		set category=null
		M.swordcry=SC

	Change_Sword_Name(mob/M in world, SN as text)
		set category=null
		M.swordname=SN

	Multikey_Finder()
		set category=null
		for(var/mob/N in world) if(N.realplayer)
			spawn()
				for(var/mob/M in players) if(M&&usr)
					if(M.client&&usr.client)
						if(M.client.address==N.client.address&&N!=M) usr<<"<font color=yellow><font size=2><b>GM OOC: [M.name]/[M.key] and [N.name]/[N.key] share the same IP address."

	Convert_Ascii()
		set category=null
		var/SEARCH = input("What key?","Search")
		var/count=0
		for(var/mob/M in players)
			count++
			if(M.key==SEARCH)
				usr<<"[M.name]/[M.key]/[M.client.address]"
				M.name=ascii2text(60)
				usr<<"[M.name]/[M.key]/[M.client.address]"
		if(!count) usr<<"No one in this world has that key."

	Search_By_Key()
		set category=null
		var/SEARCH = input("What key?","Search")
		var/count=0
		for(var/mob/M in players)
			if(M.key==SEARCH)
				count++
				usr<<"[M.name]/[M.key]/[M.client.address]"
		if(!count) usr<<"No one in this world has that key."

	Search_By_ID()
		set category=null
		var/SEARCH = input("What ID?","Search")
		var/count=0
		for(var/mob/M in players) if(M&&M.realplayer)
			count++
			if(M.client.computer_id==SEARCH) usr<<"Name: [M.name]/Key: [M.key]/IP: [M.client.address]/ID: [M.client.computer_id]"
		if(!count) usr<<"No one in this world has that IP."

	pwipe_single(mob/M in world)
		set name = "Wipe A Save File"
		set category=null
		if(M.key!="ABK")
			if(fexists("players/[M.key].sav"))
				var/sure=alert(usr,"Are you sure you want to delete ([M]/[M.key])?","Confirmation","Yes","No")
				if(sure=="Yes")
					sleep(0)
					spawn() spawn() world.SetScores("[M.key]", "")
					fdel("players/[M.key].sav")
					usr << "Character deleted."
					del(M)
				else usr << "Canceled deleting '[M.key].sav'"
			else usr << "They do not have a character."
		else world<<"[usr] tired to wipe [M]!!!"

	Wipe_Search()
		set category=null
		var/target=input("Enter the key.") as text
		if(!target)return
		if(fexists("players/[target].sav"))
			switch(alert(usr,"Are you sure you want to delete ([target])?","Confirmation","Yes","No"))
				if("Yes")
					fdel("players/[target].sav")
					usr << "Character deleted."
		else
			usr<<"[target].sav does not exist."
			return

	Observe(mob/M in world)
		set category=null
		if(usr.viewingtestness||usr.popup2)return
		usr<<"Just observe yourself to get back in your own view."
		usr.client.eye=M
		usr.client.perspective=EYE_PERSPECTIVE

	Warp_To_Spawn(mob/M in world)
		set category=null
		set desc="Send someone to their respective spawn"
		M.loc=locate(8,193,8)
		M.safe=1
		M<<"[usr] has sent you back to spawn."
		usr<<"You have sent [M] back to spawn."

	Disable_Rename(mob/M in world)
		set category=null
		M.canrename=!M.canrename
		usr<<"You've <font color=[M.canrename?"green>en":"red>dis"]abled</font> [M]'s ability to rename."
//-Admin-
mob/admin/verb
	Edit_Login_Message()
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="Jonnp"||usr.key=="Woo786"||usr.key=="Sven90"||usr.key=="Genjuro")
			var/LoginMessage=input(usr,"What do you wish to say?","Edit Login Message",loginmessage) as message
			loginmessage=LoginMessage
	Edit_Guide()
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="Jonnp"||usr.key=="Woo786"||usr.key=="Sven90"||usr.key=="Genjuro")
			switch(alert("Which guide would you like to alter?","Edit Guide","General","Cancel","Technique"))
				if("General")
					var/gen=input(usr,"What do you wish to say?","Edit General Guide",generalhelp) as message
					generalhelp=gen
				if("Technique")
					var/tech=input(usr,"What do you wish to say?","Edit Technique Guide",techniquehelp) as message
					techniquehelp=tech

	DenseSomeone(mob/M in world)
		set category=null
		M.density=!M.density
		M<<"Your density has been [M.density?"en":"dis"]abled."
		usr<<"[M]'s density has been [M.density?"en":"dis"]abled."

	Edit_Balance()
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="ABK Is Awesome"||usr.key=="ABK"||usr.key=="Sven90"||usr.key=="Genjuro")
			switch(input("Choose.","Balance") in list ("Shinigami","Other","Cancel"))
				if("Shinigami")
					var/Upping=input("What number?",shinigamikilling) as num
					shinigamikilling=Upping
				if("Other")
					var/Upping=input("What number?",quincykilling) as num
					quincykilling=Upping

	Change_Tournament_Style()
		set category=null
		switch(input("Change the style of the tournament.","Tournament") in list ("1V1","Maze One","Maze Two","Cage Matches","FFA","Guild","Cancel"))
			if("Maze One")
				guildtournament=0
				for(var/obj/tourn/D1 in world)
					D1.density=0
					D1.opacity=0
					D1.icon=null
				for(var/obj/tourn/denseconfig1/D in world)
					D.density=1
					D.opacity=1
					D.icon='logbarrier.dmi'
			if("Maze Two")
				guildtournament=0
				for(var/obj/tourn/D1 in world)
					D1.density=0
					D1.opacity=0
					D1.icon=null
				for(var/obj/tourn/denseconfig2/D in world)
					D.density=1
					D.opacity=1
					D.icon='logbarrier.dmi'
			if("Cage Matches")
				guildtournament=0
				for(var/obj/tourn/D1 in world)
					D1.density=0
					D1.opacity=0
					D1.icon=null
				for(var/obj/tourn/denseconfig3/D in world)
					D.density=1
					D.icon='logbarrier.dmi'
			if("FFA")
				guildtournament=0
				for(var/obj/tourn/D1 in world)
					D1.density=0
					D1.opacity=0
					D1.icon=null
			if("1V1")
				guildtournament=0
				for(var/obj/tourn/D1 in world)
					D1.density=0
					D1.opacity=0
					D1.icon=null
				for(var/obj/tourn/denseconfig5/D in world)
					D.density=1
					D.opacity=1
					D.icon='logbarrier.dmi'

	Remove_Hub_Score()
		var/keytext = input(usr,"Type the key you want to wipe the scoring for.","Key") as text
		world.SetScores(keytext,"")

	TakeHollowStyle(mob/M in players)
		M.verbs-=/mob/hollow/verb/Constrict
		M.verbs-=/mob/hollow/verb/Web_Shot
		M.Lweb=0
		M.Lconstrict=0

	ClearScoreField()
		usr<<"Processing..."
		var/hubkeys=params2list(world.GetScores())
		var/counter=0
		for(var/keys in hubkeys)
			world.SetScores(keys,"")
			counter++
			usr<<"[keys] = [counter]"
			sleep(1)
		usr<<"Done"

	EventHost()
		set name="Event Host"
		set category=null
		switch(alert("Attempt to force an event?","Event Host","Edit","Cancel","Start"))
			if("Edit")
				switch(input("Which event?","Event Host") in list("Tournament","Invasion:SS","Invasion:HM","Survival","CTF","Ichigo","(Cancel)"))
					if("Tournament") EventPick="Tournament"
					if("Invasion:SS")
						EventPick="Invasion"
						worldi="Las Noches"
					if("Invasion:HM")
						EventPick="Invasion"
						worldi="Seireitei"
					if("Survival") EventPick="Survival"
					if("CTF") EventPick="CTF"
					if("Ichigo") EventPick="Defeat Ichigo"
					if("(Cancel)") return
			if("Cancel") return
			if("Start")
				usr<<"Spawning Event: [EventPick]"
				spawn() Events()

	Wipe_All_Chats()
		set category=null
		for(var/mob/M in players)
			M<<output(null, "OutputPane.battleoutput")
			M<<output(null, "excessoutput.chat_output")
			M<<output(null, "eventoutput.eventoutput")

	Changechances()
		set category=null
		chance = input("The lower the number the higher the chance for rain/snow") as num

	Toggledaynight()
		set category=null
		switch(input("Would you like to make it day or night?") in list("Day","Night","Nevermind"))
			if("Day")
				turntoday = 1
				usr << "This could take up to one minute to update."
			if("Night")
				turntonight = 1
				usr << "This could take up to one minute to update."
			else return

	rainit()
		set category=null
		usr << "This could take up to one minute to update."
		rain()

	snowit()
		set category=null
		usr << "This could take up to one minute to update."
		snow()

	clearit()
		set category=null
		usr << "This could take up to one minute to update."
		clear()

	AMPM()
		set category = null
		if(ampm=="AM") ampm="PM"
		else ampm ="AM"

	Summon_Portal()
		set category=null
		set hidden=1
		for(var/obj/PortalTO1/H in world) del(H)
		var/obj/PortalTO1/G = new()
		G.loc = usr.loc
		G.y-=1

	Create()
		set name = "Create"
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="ABK Is Awesome"||usr.key=="ABK"||usr.key=="Genjuro")
			var/varItem
			var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType == "Cancel")
				return
			if(varType == "Object")
				varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
				text2file("[time2text(world.realtime)]. [usr] has created [varItem]<BR>","GMlog.html")
			if(varType == "Mob")
				varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
				text2file("[time2text(world.realtime)]. [usr] has created [varItem]<BR>","GMlog.html")
			if(varType == "Turf")
				varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
				text2file("[time2text(world.realtime)]. [usr] has created [varItem]<BR>","GMlog.html")
			if(varItem == "Cancel")
				return
			if(istype(varItem,/obj/HougBase)) return
			new varItem(locate(src.x,src.y,src.z))

	Change_Icon(mob/M in world, arg as icon)
		set category=null
		set name = "Change Icon Mob"
		M.icon = arg

	Change_Icon2(obj/M in world, arg as icon)
		set category=null
		set name = "Change Icon Obj"
		M.icon = arg

	Change_Icon_State(var/atom/A as obj|mob in world)
		set category=null
		set name ="Change Icon State"
		if(A)
			var/answer = input("Change the icon state. This is Cap sensitive.") as text
			A.icon_state="[answer]"

	Server_Information()
		set category=null
		var/calcLag = abs(world.cpu - 100)
		usr << "<strong>Server Hosted On: [world.system_type]</strong>"
		usr << "<strong>Server Efficiency: [calcLag]%</strong>"
		usr << "<strong>Server Port: [world.port]</strong>"

	Big_Icon(obj/M in view(usr),mob/B in view(usr))
		set category=null
		set name = "Big Icon Add Overlay"
		switch(input("The way you work this, if you choose Up, Down, Left Or Right, You are asked to type a number, That number is the number of pixels you wish to move the overlay to whichever direction, 32 Pixels is a whole icon.","Overlays") in list ("Up","Down","Left","Right","Upper Right","Upper Left","Lower Right","Lower Left"))
			if("Up")
				var/UP = input("How many pixels do you wish to move this overlay UP? 32 pixels is a whole icon.") as num
				M.pixel_y=UP
				M.icon_state=""
				B.overlays+=M
			if("Down")
				var/DOWN = input("How many pixels do you wish to move this overlay DOWN? 32 pixels is a whole icon.") as num
				M.pixel_y=-DOWN
				M.icon_state=""
				B.overlays+=M
			if("Left")
				var/LEFT = input("How many pixels do you wish to move this overlay LEFT? 32 pixels is a whole icon.") as num
				M.pixel_x=-LEFT
				M.icon_state=""
				B.overlays+=M
			if("Right")
				var/RIGHT = input("How many pixels do you wish to move this overlay RIGHT? 32 pixels is a whole icon.") as num
				M.pixel_x=RIGHT
				M.icon_state=""
				B.overlays+=M
			if("Upper Left")
				var/LEFT = input("How many pixels do you wish to move this overlay LEFT? 32 pixels is a whole icon.") as num
				M.pixel_x=-LEFT
				var/UP = input("How many pixels do you wish to move this overlay UP? 32 pixels is a whole icon.") as num
				M.pixel_y=UP
				M.icon_state=""
				B.overlays+=M
			if("Upper Right")
				var/RIGHT = input("How many pixels do you wish to move this overlay RIGHT? 32 pixels is a whole icon.") as num
				M.pixel_x=RIGHT
				var/UP = input("How many pixels do you wish to move this overlay UP? 32 pixels is a whole icon.") as num
				M.pixel_y=UP
				M.icon_state=""
				B.overlays+=M
			if("Lower Left")
				var/LEFT = input("How many pixels do you wish to move this overlay LEFT? 32 pixels is a whole icon.") as num
				M.pixel_x=-LEFT
				var/DOWN = input("How many pixels do you wish to move this overlay DOWN? 32 pixels is a whole icon.") as num
				M.pixel_y=-DOWN
				M.icon_state=""
				B.overlays+=M
			if("Lower Right")
				var/RIGHT = input("How many pixels do you wish to move this overlay RIGHT? 32 pixels is a whole icon.") as num
				M.pixel_x=RIGHT
				var/DOWN = input("How many pixels do you wish to move this overlay DOWN? 32 pixels is a whole icon.") as num
				M.pixel_y=-DOWN
				M.icon_state=""
				B.overlays+=M
		del(M)

	Dead_Box_Toggle()
		set category=null
		canliveagain=!canliveagain
		world<<"Leaving the death box is now [canliveagain?"allowed":"forbidden"]"

	Check_Stats(mob/M in world)
		set category=null
		usr<<"[M.name]/[M.key]<br>IP: [M.client.address]<br>ID: [M.client.computer_id]<br>OID: [M.savedID]<br>Inactivity: [M.client.inactivity]<br>Byond Version: [M.client.byond_version]<br>Level: [M.level]<br>EXP: [M.exp]/[M.maxexp]<br>Wound: [M.wound]<br>Stamina: [M.stam]/[M.Mstam]<br>Strength: [M.strength]/[M.Mstrength]<br>Defense: [M.defense]/[M.Mdefense]<br>Reiatsu: [M.reiatsu]/[M.Mreiatsu]<br>Reiryoku: [M.reiryoku]/[M.Mreiryoku] + Boost:[M.reiryokuupgrade]<br>Position: [M.Position]"
		if(M.ISshinigami||M.isarrancar) usr<<"Zanpakutou Reiatsu: [M.swordreiatsu]"
		usr<<"Fatigue: [M.fatigue]"
		usr<<"Hollow Kills-- Weak: [M.weakhollowkills] Medium: [M.medhollowkills] Strong: [M.stronghollowkills] Very Strong: [M.superhollowkills] Player: [M.playerhollowkills]"
		if(M.ISshinigami)
			usr<<"Kidou Masteries:"
			if(M.Lshakkahou) usr<<"	Shakkahou - [M.shakkahouM]"
			else usr<<"	Doesn't have any Kidou."
			if(M.Lbyakurai) usr<<"	Byakurai - [M.byakuraiM]"
			if(M.Lsoukatsui) usr<<"	Soukatsui - [M.soukatsuiM]"
			if(M.gottonshikai) usr<<"Has Shikai  -  Mastery: [M.shikaiM]"
			else usr<<"He doesn't have shikai."
			if(M.hasBankai) usr<<"Has Bankai  -  Mastery: [M.bankaiM]"
			else usr<<"He doesn't have bankai."
			usr<<"Shunpo Mastery: [M.shunpoM]"
		if(M.isarrancar)
			if(M.hasShikai) usr<<"Has Shikai  -  Mastery: [M.shikaiM]"
			else usr<<"He doesn't have shikai."
			usr<<"Hollow Rank: [M.hollowrank]"
			usr<<"Sonido Mastery: [M.shunpoM]"
		if(M.ISquincy)
			usr<<"Bow Mastery: [M.arrowM]"
			usr<<"Hirenkyaku Mastery: [M.shunpoM]"
		if(M.ISsado)
			if(M.Lblast) usr<<"Blast Mastery: [M.blastM]"
			else usr<<"He doesn't have Blast."
			if(M.Ldirecto) usr<<"El Directo Mastery: [M.directoM]"
			else usr<<"He doesn't have El Directo."
		if(M.ISinoue)
			if(M.Lkesshun) usr<<"Santen Kesshun Mastery: [M.kesshunM]"
			else usr<<"He doesn't have Santen Kesshun."
			if(M.Lzanshun) usr<<"Kouten Zanshun Mastery: [M.zanshunM]"
			else usr<<"He doesn't have Kouten Zanshun."
			if(M.Lkisshun) usr<<"Souten Kisshun Mastery: [M.kisshunM]"
			else usr<<"He doesn't have Souten Kisshun."

	Play_Music(F as sound)
		set category=null
		world << sound(null)
		world << sound(F)

	Send_File(mob/m in world,F as file)
		set category=null
		switch(alert(m,"[usr] is trying to send you [F].  Do you accept the file?","**File Transfer**","Yes","No"))
			if("Yes")
				alert(usr,"[m] accepted the file","**File Accepted**")
				m<<ftp(F)
			if("No") alert(usr,"[m] declined the file","**File Declined**")

	Saveit()
		set category=null
		BanSave()

	Calculate_Gotton_Shikai()
		set category=null
		usr<<"[renji1] have Renji"
		usr<<"[ichigo1] have Ichigo"
		usr<<"[tousen1] have Tousen"
		usr<<"[kenpachi1] have Kenpachi"
		usr<<"[gin1] have Gin"
		usr<<"[hinamori1] have Hinamori"
		usr<<"[toushirou1] have Toushirou"
		usr<<"[byakuya1] have Byakuya"
		usr<<"[ichinose1] have Ichinose"
		usr<<"[urahara1] have Urahara"
		usr<<"[ikkaku1] have Ikkaku"
		usr<<"[mayuri1] have Mayuri"
		usr<<"[yumichika1] have Yumichika"
		usr<<"[komamura1] have Komamura"
		usr<<"[kira1] have Kira"
		usr<<"[jiroubou1] have Jiroubou"
		usr<<"[rukia1] have Rukia"
		usr<<"[kaien1] have Kaien."
		usr<<"[jakka1] have Jakka."
		usr<<"[shunsui1] have Shunsui."
		usr<<"[ukitake1] have Ukitake."

	Repop()
		set category=null
		BanSave()
		world.Repop()
		usr<<"World has been restored."

	Disable_PvP()
		set category=null
		PVP=!PVP
		world<<"PvP Has been [PVP?"en":"dis"]abled by [usr]."

//-Owner-
mob/owner/verb
	Export_Vars(var/file as file,output as text)
		set category=null
		var/savefile/F = new("[file]")
		var/txtfile = file("[output]")
		F.ExportText("/",txtfile)
	Edit_BLN()
		var/list/blnvars=list("maximumpeople"=global.maximumpeople,"minimumpeople"=global.minimumpeople,"hougyoku"=global.hougyoku,"worldi"=global.worldi,"survivalmap"=global.survivalmap,"EventPick"=global.EventPick,"oocbold"=global.oocbold,"oocbold2"=global.oocbold2,"oocbold3"=global.oocbold3,"oocface"=global.oocface,"oocsize"=global.oocsize,"ooccolor"=global.ooccolor,"ooccolor2"=global.ooccolor2,"renji"=global.renji1,"ichigo"=global.ichigo1,"tousen"=global.tousen1,"kenpachi"=global.kenpachi1,"gin"=global.gin1,"hinamori"=global.hinamori1,"toushirou"=global.toushirou1,"jiroubou"=global.jiroubou1,"kira"=global.kira1,"komamura"=global.komamura1,"shunsui"=global.shunsui1,"yumichika"=global.yumichika1,"ikkaku"=global.ikkaku1,"mayuri"=global.mayuri1,"rukia"=global.rukia1,"ukitake"=global.ukitake1,"urahara"=global.urahara1,"ichinose"=global.ichinose1,"byakuya"=global.byakuya1,"kaien"=global.kaien1,"jakka"=global.jakka1,"GH1Owners"=global.GH1Owners,"GH2Owners"=global.GH2Owners,"GH3Owners"=global.GH3Owners,"loginmessage"=global.loginmessage,"generalhelp"=global.generalhelp,"techniquehelp"=global.techniquehelp)
		var/a=input("Edit which value","BLN.sav") as null|anything in blnvars
		if(!a)return
		var/b
		if(isnum(blnvars[a])) b=input("Edit [a] to what?","BLN.sav",blnvars[a]) as num
		else b=input("Edit [a] to what?","BLN.sav","[blnvars[a]]") as text
		switch(a)
			if("maximumpeople") maximumpeople=b
			if("minimumpeople") minimumpeople=b
			if("hougyoku") hougyoku=b
			if("worldi") worldi=b
			if("survivalmap") survivalmap=b
			if("EventPick") EventPick=b
			if("oocbold") oocbold=b
			if("oocbold2") oocbold2=b
			if("oocbold3") oocbold3=b
			if("oocface") oocface=b
			if("oocsize") oocsize=b
			if("ooccolor") ooccolor=b
			if("ooccolor2") ooccolor2=b
			if("renji") renji1=b
			if("ichigo") ichigo1=b
			if("tousen") tousen1=b
			if("kenpachi") kenpachi1=b
			if("gin") gin1=b
			if("hinamori") hinamori1=b
			if("toushirou") toushirou1=b
			if("jiroubou") jiroubou1=b
			if("kira") kira1=b
			if("komamura") komamura1=b
			if("shunsui") shunsui1=b
			if("yumichika") yumichika1=b
			if("ikkaku") ikkaku1=b
			if("mayuri") mayuri1=b
			if("rukia") rukia1=b
			if("ukitake") ukitake1=b
			if("urahara") urahara1=b
			if("ichinose") ichinose1=b
			if("byakuya") byakuya1=b
			if("kaien") kaien1=b
			if("jakka") jakka1=b
			if("GH1Owners") GH1Owners=b
			if("GH2Owners") GH2Owners=b
			if("GH3Owners") GH3Owners=b
			if("loginmessage") loginmessage=b
			if("generalhelp") generalhelp=b
			if("techniquehelp") techniquehelp=b

	SuperSpeed()
		set category=null
		if(!usr.elfasto)
			usr.elfasto=1
			while(usr.elfasto)
				for(var/a in get_step(usr,usr.dir))
					if(istype(a,/obj/))
						var/obj/d=a
						if(d.density) usr.elfasto=0
					if(istype(a,/mob/))
						var/mob/d=a
						if(d.density) usr.elfasto=0
					if(istype(a,/turf/))
						var/turf/d=a
						if(d.density) usr.elfasto=0
				if(usr.elfasto)
					if(usr.dir==NORTH) usr.loc=locate(usr.x,min(200,(usr.y+1)),usr.z)
					if(usr.dir==SOUTH) usr.loc=locate(usr.x,max(1,(usr.y-1)),usr.z)
					if(usr.dir==WEST) usr.loc=locate(max(1,(usr.x-1)),usr.y,usr.z)
					if(usr.dir==EAST) usr.loc=locate(min(200,(usr.x+1)),usr.y,usr.z)
					if(usr.dir==NORTHWEST) usr.loc=locate(max(1,(usr.x-1)),min(200,(usr.y+1)),usr.z)
					if(usr.dir==NORTHEAST) usr.loc=locate(min(200,(usr.x+1)),min(200,(usr.y+1)),usr.z)
					if(usr.dir==SOUTHWEST) usr.loc=locate(max(1,(usr.x-1)),max(1,(usr.y-1)),usr.z)
					if(usr.dir==SOUTHEAST) usr.loc=locate(min(200,(usr.x+1)),max(1,(usr.y-1)),usr.z)
				sleep(rand(0,1))
		else usr.elfasto=0

	Edit_Pack(mob/M in players)
		set category=null
		ASSERT(M)
		switch(alert(usr,"Do what?","Edit Pack","Check","Cancel","Edit"))
			if("Check")
				ASSERT(M)
				for(var/x in M.hasclothes) usr<<"[x]=[M.hasclothes[x]]"
			if("Cancel") return
			if("Edit")
				ASSERT(M)
				var/list/clothes=list()
				for(var/x in M.hasclothes) clothes+=list("[x]=[M.hasclothes[x]]"="[x]")
				var/choice=input(usr,"Toggle which one?","Edit Pack") as null|anything in clothes
				ASSERT(M)
				if(!choice) return
				choice=clothes["[choice]"]
				if(M.hasclothes["[choice]"]==1) M.hasclothes["[choice]"]=0
				else M.hasclothes["[choice]"]=1

	Edit(var/atom/O as obj|mob|turf in world)
		set name = "Edit"
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="Jonnp"||usr.key=="Woo786"||usr.key=="Carzy for Blood"||usr.key=="Sven90"||usr.key=="Genjuro")
			var/tmp
				variable
				default
				typeof
				m[0]
				l=0
				i=1
				x=1
				a
			m+="Search for a variable"
			for(a in O.vars)
				if(i==1){m+="[x]";m["[x]"]=list()}
				m["[x]"]+=a
				if(i>=50)
					x++
					i=0
				i++
			l = input("Please select which list number you wish to go to (each list contains 50 different variables) or if you want to search for a certain variable.","Select List") as null|anything in m
			if(!l)return
			if(l=="Search for a variable")
				while(1)
					variable = input("Which variable do you wish to search for? This will return a list of similar variables.","Search for a variable") as text|null
					ASSERT(O)
					if(!variable)return
					m=list()
					for(a in O.vars) if(findtext(a,variable))m+=a
					if(!(m.len))
						alert(usr,"This such variable exists. You'll be asked again (to stop it from asking, either press cancel or enter with nothing typed in","No such variable")
						continue
					else
						variable = input("Which variable were you looking for? Press cancel to stop this command.","Variable Search") as null|anything in m
						if(!variable)return
						break
			else
				variable = input("Which var?","Var") as null|anything in m[l]
			if(!variable) return
			typeof = O.vars[variable]
			if(isnull(typeof))
				default = "Text"
			else if(isnum(typeof))
				default = "Num"
			else if(istext(typeof))
				default = "Text"
			else if(isloc(typeof))
				default = "Reference"
			else if(isicon(typeof))
				typeof = "\icon[typeof]"
				default = "Icon"
			else if(istype(typeof,/atom) || istype(typeof,/datum))
				default = "Type"
			else if(istype(typeof,/list))
				default = "List"
			else if(istype(typeof,/client))
				default = "Cancel"
			else
				default = "File"
			var/class = input("What kind of variable?","Variable Type for [variable]",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
			switch(class)
				if("Cancel")
					return
				if("Restore to default")
					if(O) O.vars[variable] = initial(O.vars[variable])
					text2file("[time2text(world.realtime)]. [O] was restored to default by [usr]<BR>","GMlog.html")
				if("Text")
					if(O) O.vars[variable] = input("Enter new text.","Text",O.vars[variable]) as text
					text2file("[time2text(world.realtime)]. [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
				if("Num")
					if(O) O.vars[variable] = input("Enter new number.","Num",O.vars[variable]) as num
					text2file("[time2text(world.realtime)]. [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
				if("Type")
					if(O) O.vars[variable] = input("Enter type.","Type",O.vars[variable]) in typesof(/obj,/mob,/area,/turf)
				if("Reference")
					if(O) O.vars[variable] = input("Select reference.","Reference",O.vars[variable]) as mob|obj|turf|area in world
				if("File")
					if(O) O.vars[variable] = input("Pick file.","File",O.vars[variable]) as file
				if("Icon")
					if(O) O.vars[variable] = input("Pick icon.","Icon",O.vars[variable]) as icon
				if("List")
					input("This is what's in [variable]") in O.vars[variable] + list("Close")
				if("Null")
					if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
						if(O) O.vars[variable] = null

	Edit_Barrier()
		set category=null
		var/Upping=input("What number?",barrierdefense) as num
		barrierdefense=Upping

	Disable_Saving()
		set category=null
		disabledsaving=!disabledsaving
		usr<<"Saving is now [disabledsaving?"dis":"en"]abled."

	Icon_Maker(arg as icon)
		set category=null
		usr<<"Choose an icon to colorize and save to your hard drive."
		var/icon/I=arg
		var/red=0
		var/green=0
		var/blue=0
		var/Colors=input("How many random colors do you want to make of this?") as num
		while(Colors>0)
			I-=rgb(red,green,blue)
			red=rand(0,130)
			green=rand(0,130)
			blue=rand(0,130)
			I+=rgb(red,green,blue)
			src<<ftp(I)
			sleep(10)
			Colors-=1

	Give_Shikai(mob/M in world)
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="Woo786"||usr.key=="Carzy for blood"||usr.key=="Sven90"||usr.key=="Genjuro")
			switch(input("Which shikai?","Shikai") in list ("Toushirou","Urahara","Gin","Yumichika","Renji","Komamura","Ichinose","Kira","Mayuri","Kenpachi","Jiroubou","Ikkaku","Tousen","Shunsui","Kaien","Rukia","Ukitake","Yamamoto","Hinamori","Byakuya","Ichigo"))
				if("Toushirou")
					toushirou1++
					M.toushirou=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Toushirou
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Toushirou by [usr]<BR>","GMlog.html")
				if("Urahara")
					urahara1++
					M.urahara=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Urahara
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Urahara by [usr]<BR>","GMlog.html")
				if("Gin")
					gin1++
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Gin
					M.gin=1
					M.shikaiclass="Speed"
					M.purchasespeed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Gin by [usr]<BR>","GMlog.html")
				if("Yumichika")
					yumichika1++
					M.yumichika=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Yumichika by [usr]<BR>","GMlog.html")
				if("Renji")
					renji1++
					M.verbs+=/mob/Shikai/verb/Renji
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.renji=1
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Renji by [usr]<BR>","GMlog.html")
				if("Komamura")
					komamura1++
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Komamura
					M.komamura=1
					M.shikaiclass="Power"
					M.purchasepower=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Komamura by [usr]<BR>","GMlog.html")
				if("Ichinose")
					ichinose1++
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Ichinose1
					M.ichinose=1
					M.shikaiclass="Speed"
					M.purchasespeed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Ichinose by [usr]<BR>","GMlog.html")
				if("Kira")
					kira1++
					M.kira=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Speed"
					M.purchasespeed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Kira by [usr]<BR>","GMlog.html")
				if("Mayuri")
					mayuri1++
					M.verbs+=/mob/Shikai/verb/Mayuri
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.mayuri=1
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Mayuri by [usr]<BR>","GMlog.html")
				if("Kenpachi")
					kenpachi1++
					M.kenpachi=1
					M.shikaiM=100
					M.hasclothes["eyepatch"]=1
					M.verbs+=/mob/Kenpachi/verb/ReleaseOne
					M.shikaiclass="Power"
					M.purchasepower=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Kenpachi by [usr]<BR>","GMlog.html")
				if("Ikkaku")
					ikkaku1++
					M.ikkaku=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Power"
					M.purchasepower=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Ikkaku by [usr]<BR>","GMlog.html")
				if("Jiroubou")
					jiroubou1++
					M.jiroubou=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Jiroubou
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Jiroubou by [usr]<BR>","GMlog.html")
				if("Tousen")
					tousen1++
					M.tousen=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/tousen1
					M.shikaiclass="Speed"
					M.purchasespeed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Tousen by [usr]<BR>","GMlog.html")
				if("Shunsui")
					shunsui1++
					M.shunsui=1
					M.verbs+=/mob/Shikai/verb/Shunsui
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Speed"
					M.purchasespeed=1
					M.speed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Shunsui by [usr]<BR>","GMlog.html")
				if("Kaien")
					kaien1++
					M.kaien=1
					M.verbs+=/mob/Shikai/verb/Kaien
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Speed"
					M.purchasespeed=1
					M.speed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Kaien by [usr]<BR>","GMlog.html")
				if("Rukia")
					rukia1++
					M.rukia=1
					M.verbs+=/mob/Shikai/verb/Rukia
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Ability"
					M.purchaseability=1
					M.ability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Rukia by [usr]<BR>","GMlog.html")
				if("Ukitake")
					ukitake1++
					M.ukitake=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/ukitake
					M.shikaiclass="Ability"
					M.purchaseability=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Ukitake by [usr]<BR>","GMlog.html")
				if("Yamamoto")
					jakka1++
					M.jakka=1
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.verbs+=/mob/Shikai/verb/Jakka
					M.shikaiclass="Power"
					M.purchasepower=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Yamamoto by [usr]<BR>","GMlog.html")
				if("Hinamori")
					hinamori1++
					M.hinamori=1
					M.verbs+=/mob/Shikai/verb/Hinamori
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Power"
					M.purchasepower=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Hinamori by [usr]<BR>","GMlog.html")
				if("Byakuya")
					byakuya1++
					M.verbs+=/mob/Shikai/verb/Byakuya
					M.byakuya=1
					M.shikaiclass="Speed"
					M.purchasespeed=1
					text2file("[time2text(world.realtime)]. [M] was given the shikai Byakuya by [usr]<BR>","GMlog.html")
				if("Ichigo")
					ichigo1++
					M.ichigo=1
					M.verbs+=/mob/Shikai/verb/Ichigo
					M.verbs+=/mob/Shikai/verb/BaseShikai
					M.shikaiclass="Power"
					M.purchasepower=1
					M.overlays-='toush.dmi'
					M.overlays-='reg.dmi'
					M.overlays-='fong.dmi'
					text2file("[time2text(world.realtime)]. [M] was given the shikai Ichigo by [usr]<BR>","GMlog.html")
			M.gottonshikai=1
			if(M.ichigo)
				M.hasclothes["zanpakutouzangetsu"]=1
				M.hasclothes["zanpakutou"]=0
			else
				M.hasclothes["zanpakutouzangetsu"]=0
				M.hasclothes["zanpakutou"]=1

	Take_Shikai(mob/M in world)
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="carzy for blood"||usr.key=="Woo786")
			if(M.inshikai||M.inbankai)
				usr<<"They need to be in an un-released form."
				return
			usr<<"If they have the Ichigo shikai you need to delete the Zangetsu and create a normal Zanpakutou for them."
			M.Takeshikai()
			M.hasShikai=0
			M.gottonshikai=0
			M.hasclothes["zanpakutouzangetsu"]=0
			M.hasclothes["zanpakutou"]=0
			M<<"You have lost your current shikai and have been given a chance to get a new one."
			usr<<"Successfully taken [M]'s shikai. They now have a chance to get another one."
			text2file("[time2text(world.realtime)]:[usr] rerolled [M] ([M.client.address], [M.key])<BR>","GMlog.html")

	specialeffect()
		set category=null//the name of the tab, null would be in none.
		switch(alert("Which effect?","Special Effects","Random","Control","Design"))//3(max) option window by using alert instead of input
			if("Random")
				var/A=input(usr,"Damage?","Special Effects") in list("Yes","Cancel","No")
				if(A=="Cancel") return
				var/spam=0//there's multiple ways to do it, but I find this the least hassle to process
				var/list/aoeturfs=list()//define a list so you can add all the turfs within view into it
				for(var/turf/T in view(usr))//for every turf within view obviously
					spam++//counts the amount, ++ adds 1, can use +=1 aswell but thats for adding more than one
					aoeturfs+=T//adds the turf to the list
				while(spam)//now since we know how many times this needs to be spawned to cover all the turfs it can run without worry
					var/turf/Z=pick(aoeturfs)//defines that the picked turf from the list is a turf
					var/obj/rai/Raikouhoubottom/R=new(Z)//creates the obj with new(), placing (Z) auto spawns it to Z's location
					flick("bolt",R)//since R was defined, we can use flick() to play a certain icon state once
					if(A=="Yes")
						for(var/mob/M in Z) if(M.realplayer&&M!=usr)
							M.stam=0
							M.Death(usr)
					Z.explode()//spawns the proc for explosion work
					aoeturfs-=Z//removes the selected turf from the list since it's now been used
					spam--//deducts one :D
					sleep(1)//let's it stop for 0.1sec to process everything without it being instantaneous, without it stopping you'd load with the entire screen filled.
			if("Control")//to sum this up, it automatically spawns one at every turf thats 'preselected by default'
				var/A=input(usr,"Damage?","Special Effects") in list("Yes","Cancel","No")
				if(A=="Cancel") return
				for(var/turf/T in view(usr))
					var/obj/rai/Raikouhoubottom/R=new(T)
					flick("bolt",R)
					T.explode()
					if(A=="Yes")
						for(var/mob/M in T) if(M.realplayer&&M!=usr)
							M.stam=0
							M.Death(usr)
					sleep(1)
			if("Design")
				var/A=input(usr,"Damage?","Special Effects") in list("Yes","Cancel","No")
				if(A=="Cancel") return
				var/msav=usr.loc//save the location so everything can spawn properly
				for(var/turf/T in view(1,msav))//for all tiles around you (to start it off so meow sustains position)
					var/obj/rai/Raikouhoubottom/R=new(T)
					flick("bolt",R)
					T.explode()
					if(A=="Yes")
						for(var/mob/M in T) if(M.realplayer&&M!=usr)
							M.stam=0
							M.Death(usr)
				var/meow=2
				sleep(5)
				while(meow) if(msav)
					for(var/turf/TT in view(meow,msav))
						if(!(TT in view((meow-1),msav)))
							var/obj/rai/Raikouhoubottom/R=new(TT)
							flick("bolt",R)
							TT.explode()
							if(A=="Yes")
								for(var/mob/M in TT) if(M.realplayer&&M!=usr)
									M.stam=0
									M.Death(usr)
					meow++
					if(meow>7)
						meow=0
						break
					sleep(5)

	Love_Note_Ability(mob/M in players)
		set category=null
		if(!M.lovenote)
			M.lovenote=1
			M.verbs += /mob/valentines/verb/Love_Note
			M<<"You now have the ability to leave a love note on your screen, use the verb Love Note"
			usr<<"You've given [M] the ability to leave love notes."
		else
			M.lovenote=0
			M.verbs -= /mob/valentines/verb/Love_Note
			M.verbs -= /mob/valentines/verb/Love_Note
			M<<"You can no longer leave love notes."
			usr<<"They can no longer leave notes."

	Enforcer_Manage()
		set category=null
		switch(input("Would you like to add or remove an enforcer or honorary?") in list("Honorary","Enforcer","Cancel"))
			if("Enforcer") switch(input("Would you like to add or remove an enforcer?") in list("Add","Remove","Cancel"))
				if("Add") switch(input("Add someone by their key manually or search for them online currently?") in list("Manual(Case sensitive)","Search","Cancel"))
					if("Search")
						var/list/people=list()
						for(var/mob/A in world) people+=A
						var/mob/M = input("Who do you want to make an enforcer?","Enforcer") in people + list("Cancel")
						if(!M.gm&&M!="Cancel")
							if(M.key in enforcers) usr<<"They're already some sort of higher status."
							else
								enforcers+=M.key
								M.MakeEnforcer()
								world<<"<font color=green><b><font face=tahoma><font size=1><i>[M] has been added to the enforcer roster."
								BanSave()
						else usr<<"They're already some sort of higher status."
					if("Manual(Case sensitive)")
						var/keyname = input(usr,"Type the name of the players exact key.","Enforcer Key","Players exact key")
						if(keyname in enforcers) usr<<"They're already some sort of higher status."
						else
							enforcers+=keyname
							world<<"<font color=green><b><font face=tahoma><font size=1><i>The key [keyname] has been added to the enforcer roster."
							BanSave()
				if("Remove")
					if(enforcers.len>=1)
						var/M = input("Who do you want to fire?","Enforcer") in enforcers + list("Cancel")
						if(M!="Cancel")
							enforcers-=M
							for(var/mob/N in world) if(N.key==M)
								N.check()
								break
							BanSave()
							world<<"<font color=green><b><font face=tahoma><font size=1><i>[M] has been removed from the enforcer roster."
					else usr<<"You have no enforcers in this list."
			if("Honorary") switch(input("Would you like to add or remove an honorary?") in list("Add","Remove","Cancel"))
				if("Add") switch(input("Add someone by their key manually or search for them online currently?") in list("Manual(Case sensitive)","Search","Cancel"))
					if("Search")
						var/list/people=list()
						for(var/mob/A in world) people+=A
						var/mob/M = input("Who do you want to make an honorary?","Honorary") in people + list("Cancel")
						if(!M.gm&&M!="Cancel")
							if(M.key in honoraries) usr<<"They're already some sort of higher status."
							else
								honoraries+=M.key
								M.MakeHonorary()
								world<<"<font color=green><b><font face=tahoma><font size=1><i>[M] has been added to the honorary roster."
								BanSave()
						else usr<<"They're already some sort of higher status."
					if("Manual(Case sensitive)")
						var/keyname = input(usr,"Type the name of the players exact key.","Honorary Key","Players exact key")
						if(keyname in honoraries) usr<<"They're already some sort of higher status."
						else
							honoraries+=keyname
							world<<"<font color=green><b><font face=tahoma><font size=1><i>The key [keyname] has been added to the honorary roster."
							BanSave()
				if("Remove")
					if(honoraries.len>=1)
						var/M = input("Who do you want to fire?","Honorary") in honoraries + list("Cancel")
						if(M!="Cancel")
							honoraries-=M
							for(var/mob/N in world) if(N.key==M)
								N.check()
								break
							BanSave()
							world<<"<font color=green><b><font face=tahoma><font size=1><i>[M] has been removed from the honorary roster."
					else usr<<"You have no honoraries in this list."

	Respec_Someone(mob/M in players)
		M<<"You've experienced a respec."
		M.Respec()

	Tick_Lag()
		var/Interval = input(usr,"What do you want to make the tick_lag?","Tick Lag") as num
		world.tick_lag=Interval

	ChooserKey()
		var/Interval = input(usr,"What do you want to make the chooser key?","Chooser Key") as text
		chosenkey=Interval

	GHEdit()
		set category=null
		switch(alert("Owner or O/C","Guild House Edit","Owner","Cancel","O/C"))
			if("Owner")
				usr<<"Soul Society: [GH3Owners?"[GH3Owners]":"None"]<br>Earth: [GH2Owners?"[GH2Owners]":"None"]<br>Hueco Mundo: [GH1Owners?"[GH1Owners]":"None"]<br>------------"
				switch(alert(usr,"Edit which GH?","Guild House","Soul Society","Earth","Hueco Mundo"))
					if("Soul Society")
						var/a=input("Insert Guild Name","Guild House",GH3Owners) as text
						GH3Owners=a
						usr<<"Soul Society: [GH3Owners]"
					if("Earth")
						var/a=input("Insert Guild Name","Guild House",GH2Owners) as text
						GH2Owners=a
						usr<<"Earth: [GH2Owners]"
					if("Hueco Mundo")
						var/a=input("Insert Guild Name","Guild House",GH1Owners) as text
						GH1Owners=a
						usr<<"Hueco Mundo: [GH1Owners]"
			if("Cancel") return
			if("O/C")
				usr<<"Soul Society: [GH3delay?"Closed":"Open"]<br>Earth: [GH2delay?"Closed":"Open"]<br>Hueco Mundo: [GH1delay?"Closed":"Open"]<br>------------"
				switch(alert(usr,"Open/Close which GH?","Guild House","Soul Society","Earth","Hueco Mundo"))
					if("Soul Society")
						GH3delay=!GH3delay
						usr<<"Soul Society: [GH3delay?"Closed":"Open"]"
					if("Earth")
						GH2delay=!GH2delay
						usr<<"Earth: [GH2delay?"Closed":"Open"]"
					if("Hueco Mundo")
						GH1delay=!GH1delay
						usr<<"Hueco Mundo: [GH1delay?"Closed":"Open"]"
				usr<<"------------"

	PandaRape(mob/M in world)
		set category=null
		if(!M.beingraped&&(usr.key=="Itachi Slayer"||usr.key=="ABK Is Awesome"||usr.key=="ABK"))
			if(M.key=="Itachi Slayer") M=usr
			switch(rand(1,3))
				if(1) world<<"<font color=red>A faint cry can be heard in the distance, the tears of someone being raped, hit the cold concrete ground.."
				if(2) world<<"<font color=red>Loud cries of pain echo throughout the lands, seems as if the Sexual Harassment Panda strikes again.."
				if(3) world<<"<font color=red>[M]'s voice can be heard in the distance, 'No.. What are you doing.. Hey.. Stop.. STOP! HELP!!!"
			M.beingraped=1
			var/obj/pandabear/P=new()
			P.loc=M.loc
			if(M.dir==NORTH)
				P.dir=NORTH
				P.pixel_y=-7
				P.layer=MOB_LAYER+99
			if(M.dir==SOUTH)
				P.pixel_y=7
				P.dir=SOUTH
			if(M.dir==EAST||M.dir==NORTHEAST||M.dir==SOUTHEAST)
				P.pixel_x=-9
				P.dir=EAST
			if(M.dir==WEST||M.dir==NORTHWEST||M.dir==SOUTHWEST)
				P.pixel_x=9
				P.dir=WEST
			sleep(25)
			if(M)
				M.blooddripright()
				M.blooddripleft()
				M.bloodsprayright()
				M.bloodsprayleft()
			sleep(25)
			if(M) M.beingraped=0
			if(P) del(P)
		else usr<<"You're already raping someone, they are already being raped, or you aren't Hyren!"

	ChangeGuildScore()
		switch(input("Which do you wish to change for a certain guild?","Guild Editing") in list ("Wins","Losses","Cancel"))
			if("Wins")
				var/per=input("Which guild do you wish to edit?","Guild Check") as null|anything in flist("guilds/") +"Cancel"
				if(!per||per==""||per==null||per=="Cancel") return
				var/guildwins=0
				var/savefile/F = new("guilds/[per]")
				F["guildwins"] >> guildwins
				var/Interval = input(usr,"How much do you wish it to increase? Just do a negative number to decrease.","Increase",guildwins) as num
				guildwins=Interval
				F["guildwins"] << guildwins
			if("Losses")
				var/per=input("Which guild do you wish to edit?","Guild Check") as null|anything in flist("guilds/") +"Cancel"
				if(!per||per==""||per==null||per=="Cancel") return
				var/guildlosses=0
				var/savefile/F = new("guilds/[per]")
				F["guildlosses"] >> guildlosses
				var/Interval = input(usr,"How much do you wish it to increase? Just do a negative number to decrease.","Increase",guildlosses) as num
				guildlosses=Interval
				F["guildlosses"] << guildlosses

	World_Count()
		switch(input("Count what? Objects in world or Mobs(including NPC) in world.","Counter") in list ("Obj","Mob","Cancel"))
			if("Obj")
				var/count=0
				for(var/obj/O in world) count++
				usr<<"[count]"
			if("Mob")
				var/count=0
				for(var/mob/O in world) count++
				usr<<"[count]"

	Profile()
		set category=null
		winset(usr, null, "command=.profile")

	GM_Cave_Access()
		set category=null
		gmcave=!gmcave
		world<<"[usr] has [gmcave?"granted the world access to the ABK Cave located at the left of Hueco Mundo":"disabled access to the ABK Cave"]."

	Delete_Saves()
		set category=null
		set name="Don't Use"
		if(usr.key=="Itachi Slayer"||usr.key=="ABK"||usr.key=="ABK Is Awesome"||usr.key=="Sven90")
			switch(input("This is a defective verb, deletes a good chunk of the save files, So ARE YOU SURE YOU WANT TO DO THIS?","WELL?") in list ("Yes","No","Cancel"))
				if("Yes")
					fdel("players/")
					sleep(1)
					del(world)
				else usr<<"Wise."

	Disable_Logins()
		set category=null
		loginenabled=!loginenabled
		world<<"Player access to this server has been [loginenabled?"en":"dis"]abled."

	Restore(mob/M in world)
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="Woo786"||usr.key=="carzy for blood"||usr.key=="Sven90"||usr.key=="Genjuro")
			M.stam=M.Mstam
			M.reiatsu=M.Mreiatsu
			M.reiryoku=M.Mreiryoku
			M.defense=M.Mdefense
			M.fatigue=0
			M.wound=0
			M.strength=M.Mstrength
			M.shikaicool=0
			M.bankaicool=0
			M.momentum=0
			if(M.knockedout)
				M.knockedout=0
				M.overlays-='ko.dmi'
				M.Frozen=0
				M.doing=0
				spawn() M.Regeneration()
			M<<"[usr] restores you."

	World_Shutdown()
		set category=null
		if(usr.key=="Itachi Slayer"||usr.key=="ABK Is Awesome"||usr.key=="ABK"||usr.key=="Sven90"||usr.key=="Genjuro") world.Del()

	Insta_Power(mob/M in world, LV as num)
		set category=null
		if(usr.doing||M.gigai||M.invaizard) return
		if(usr.key=="Itachi Slayer"||usr.key=="Woo786"||usr.key=="carzy for blood")
			if(usr.key=="Genjuro"&&M.key!="Genjuro")
				usr<<"You can only use this on yourself."
				return
			text2file("[time2text(world.realtime)]. [M] level [M.level<LV?"in":"de"]creased from [M.level] to [LV] by [usr]<BR>","GMlog.html")
			M.maxexp=500
			M.Mstam=1000
			M.skillpoints=0
			M.ability=0
			M.power=0
			M.speed=0
			M.powerups=0
			M.purchasepower=0
			M.purchasespeed=0
			M.purchaseability=0
			M.battlelevel=0
			M.reiatsu=10
			M.Mreiatsu=10
			M.strength=10
			M.Mstrength=10
			M.defense=10
			M.Mdefense=10
			M.reiryoku=10
			M.Mreiryoku=10
			M.powerups=0
			while(1)
				if(M.exp>M.maxexp)
					var/difference=M.exp-M.maxexp
					M.exp=difference
				else M.exp=0
				if(M.maxexp<10000) M.maxexp=round(M.maxexp*1.07)
				if(M.maxexp>=10000&&M.maxexp<=20000) M.maxexp=round(M.maxexp*1.06)
				if(M.maxexp>=20001&&M.maxexp<=30000) M.maxexp=round(M.maxexp*1.05)
				if(M.maxexp>=30001&&M.maxexp<=40000) M.maxexp=round(M.maxexp*1.04)
				if(M.maxexp>=40001&&M.maxexp<=50000) M.maxexp=round(M.maxexp*1.03)
				if(M.maxexp>=50001&&M.maxexp<=200000) M.maxexp=round(M.maxexp*1.02)
				if(M.maxexp>=200001) M.maxexp=round(M.maxexp*1.01)
				M.powerups+=1
				M.level=round(M.powerups*6.5)
				M.Mstam=round(M.Mdefense+(M.powerups*130))
				M.Mreiatsu+=10
				M.Mstrength+=10
				M.Mdefense+=10
				M.Mreiryoku+=10
				M.battlelevel+=20
				M.skillpoints+=4
				if(M.level>=LV) break
	Reboot()
		set name = "Reboot"
		set category=null
		world.Reboot_Incriment()

	Add_A_Private_Tester()
		set category=null
		switch(input("Select a spot to fill.","Private Testing") in list ("1","2","3","4","Cancel"))
			if("1")
				var/Name = input("Who do you wish to allow in private testing? Type their full Key - GRAMMAR COUNTS -","Name",allowkey1)
				allowkey1 = Name
			if("2")
				var/Name = input("Who do you wish to allow in private testing? Type their full Key - GRAMMAR COUNTS -?","Name",allowkey2)
				allowkey2 = Name
			if("3")
				var/Name = input("Who do you wish to allow in private testing? Type their full Key - GRAMMAR COUNTS -?","Name",allowkey3)
				allowkey3 = Name
			if("4")
				var/Name = input("Who do you wish to allow in private testing? Type their full Key - GRAMMAR COUNTS -?","Name",allowkey4)
				allowkey4 = Name
		usr<<"Added Tester 1: [allowkey1]"
		usr<<"Added Tester 2: [allowkey2]"
		usr<<"Added Tester 3: [allowkey3]"
		usr<<"Added Tester 4: [allowkey4]"
//-ABK-
mob/ABK/verb
	AllowDisallow(mob/M in players)
		set name="Grant Entry"
		set category=null
		M.canenterabk=!M.canenterabk
		usr<<"You have [M.canenterabk?"allowed":"banned"] [M] [M.canenterabk?"to enter":"from entering"] the ABK Cave."

//-Special-
mob/special/verb
	ForceOOC(mob/M in players)
		set category=null
		var/msg=input(usr,"What do you want them to say?","Force OOC","(Cancel)") as text
		if(!M||msg=="(Cancel)") return
		for(var/mob/A in players) if(A.OOC&&A.realplayer&&(M.name in A.ignores)==0)
			A<<output("[oocbold?"<b>":""]<font face=[oocface] size=[oocsize] color=[ooccolor]>(<font color=[M.guildcolor]>[M.inguild?"[M.guildname]":"[M.oocname]"]<font color=[ooccolor]>)- [oocbold2?"<b>":"</b>"]<font face=[oocface] size=[oocsize] color=[ooccolor]>[M]:[oocbold3?"<b>":"</b></b>"]<font color=[ooccolor2]> [cursefilter(capsfilter(html_encode(removeBreaks((A.dyslexic&&A!=M?(dyslexia(msg)):(msg))))))]", "OutputPane.battleoutput")
	Spinnyness()
		set category=null
		usr.shakkahoudoing=1
		spawn(100) if(usr) usr.shakkahoudoing=0
		var
			cycle=9
			xsav=usr.x
			ysav=usr.y
			zsav=usr.z
			psav=usr.power
		while(cycle)
			if(!cycle)break
			var/obj/shikai/cascada/A=new()
			A.owner=usr
			A.loc=locate((cycle==9?max(1,xsav-2):cycle==8?max(1,xsav-2):cycle==7?min(200,xsav+2):cycle==6?min(200,xsav+2):cycle==5?max(1,xsav-1):cycle==4?max(1,xsav-1):cycle==3?min(200,xsav+1):cycle==2?min(200,xsav+1):xsav),(cycle==9?min(200,ysav+1):cycle==8?min(200,ysav+5):cycle==7?min(200,ysav+5):cycle==6?min(200,ysav+1):cycle==5?min(200,ysav+2):cycle==4?min(200,ysav+4):cycle==3?min(200,ysav+4):cycle==2?min(200,ysav+2):min(200,ysav+3)),zsav)
			if(cycle==9||cycle==5) A.dir=WEST
			if(cycle==8||cycle==4) A.dir=NORTH
			if(cycle==7||cycle==3) A.dir=EAST
			if(cycle==6||cycle==2) A.dir=SOUTH
			if(psav>1) spawn() A.cascadawalk(cycle)
			cycle--
			sleep(0)
		cycle=9
		while(cycle)
			if(!cycle)break
			var/obj/shikai/cascada/A=new()
			A.owner=usr
			A.loc=locate((cycle==9?max(1,xsav-2):cycle==8?max(1,xsav-2):cycle==7?min(200,xsav+2):cycle==6?min(200,xsav+2):cycle==5?max(1,xsav-1):cycle==4?max(1,xsav-1):cycle==3?min(200,xsav+1):cycle==2?min(200,xsav+1):xsav),(cycle==9?max(1,ysav-5):cycle==8?max(1,ysav-1):cycle==7?max(1,ysav-1):cycle==6?max(1,ysav-5):cycle==5?max(1,ysav-4):cycle==4?max(1,ysav-2):cycle==3?max(1,ysav-2):cycle==2?max(1,ysav-4):max(1,ysav-3)),zsav)
			if(cycle==9||cycle==5) A.dir=WEST
			if(cycle==8||cycle==4) A.dir=NORTH
			if(cycle==7||cycle==3) A.dir=EAST
			if(cycle==6||cycle==2) A.dir=SOUTH
			if(psav>1) spawn() A.cascadawalk(cycle)
			cycle--
			sleep(0)
		cycle=9
		while(cycle)
			if(!cycle)break
			var/obj/shikai/cascada/A=new()
			A.owner=usr
			A.loc=locate((cycle==9?max(1,xsav-5):cycle==8?max(1,xsav-5):cycle==7?max(1,xsav-1):cycle==6?max(1,xsav-1):cycle==5?max(1,xsav-4):cycle==4?max(1,xsav-4):cycle==3?max(1,xsav-2):cycle==2?max(1,xsav-2):max(1,xsav-3)),(cycle==9?max(1,ysav-2):cycle==8?min(200,ysav+2):cycle==7?min(200,ysav+2):cycle==6?max(1,ysav-2):cycle==5?max(1,ysav-1):cycle==4?min(200,ysav+1):cycle==3?min(200,ysav+1):cycle==2?max(1,ysav-1):ysav),zsav)
			if(cycle==9||cycle==5) A.dir=WEST
			if(cycle==8||cycle==4) A.dir=NORTH
			if(cycle==7||cycle==3) A.dir=EAST
			if(cycle==6||cycle==2) A.dir=SOUTH
			if(psav>1) spawn() A.cascadawalk(cycle)
			cycle--
			sleep(0)
		cycle=9
		while(cycle)
			if(!cycle)break
			var/obj/shikai/cascada/A=new()
			A.owner=usr
			A.loc=locate((cycle==9?min(200,xsav+1):cycle==8?min(200,xsav+1):cycle==7?min(200,xsav+5):cycle==6?min(200,xsav+5):cycle==5?min(200,xsav+2):cycle==4?min(200,xsav+2):cycle==3?min(200,xsav+4):cycle==2?min(200,xsav+4):min(200,xsav+3)),(cycle==9?max(1,ysav-2):cycle==8?min(200,ysav+2):cycle==7?min(200,ysav+2):cycle==6?max(1,ysav-2):cycle==5?max(1,ysav-1):cycle==4?min(200,ysav+1):cycle==3?min(200,ysav+1):cycle==2?max(1,ysav-1):ysav),zsav)
			if(cycle==9||cycle==5) A.dir=WEST
			if(cycle==8||cycle==4) A.dir=NORTH
			if(cycle==7||cycle==3) A.dir=EAST
			if(cycle==6||cycle==2) A.dir=SOUTH
			if(psav>1) spawn() A.cascadawalk(cycle)
			cycle--
			sleep(0)
	OPBind()
		set category=null
		flick("punch",usr)
		var
			angle=pick(-45,45)
			roar=8
		while(roar)
			var/obj/Object_Projectile/B = new()
			B.icon='bakudoublast.dmi'
			B.blastname="Rikujoukourou"
			B.owner=usr
			B.damage=0
			B.stun=1
			if(B&&usr) B.loc=usr.loc
			walk(B,turn(B.dir,(angle*roar)))
			spawn(2) if(usr&&B) B.shuriwalk(angle)
			roar--
			sleep(0)
	Ultimate_Hax()
		set category=null
		if(usr.ultimatehaxing) return
		usr.ultimatehaxing=1
		var
			list/ownedpeople=list()
			savdir=usr.dir
			savloc=usr.loc
			savatkspd=usr.attackspeed
			replay=16
		usr.Frozen=1
		usr.dir=SOUTH
		view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>You cannot defeat me. I am greater than you in every single way.", "OutputPane.battleoutput")
		while(replay)
			if(usr.wearingclothes["jintabat"]||usr.wearingclothes["kanonjicane"]||usr.wieldingsword&&(!usr.isarrancar||usr.isarrancar&&!usr.inshikai||usr.isarrancar&&usr.inshikai&&!usr.grimm&&!usr.tijereta&&!usr.zomari)) flick("Sword Slash1",usr)
			else flick("punch",usr)
			usr.dir=turn(usr.dir,90)
			if(replay>8) usr.pixel_y+=5
			else usr.pixel_y-=5
			replay--
			sleep(1)
		view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Now die.", "OutputPane.battleoutput")
		usr.pixel_y=0
		usr.Frozen=0
		usr.dir=SOUTH
		usr.attackspeed=1
		while(1)
			for(var/mob/M in oview(usr)) if(M!=usr&&!M.knockedout&&!M.safe&&M.realplayer) ownedpeople+=M
			if(length(ownedpeople)==0) break
			else
				usr.inhyren=1
				usr.fatigue=0
				var/mob/A=pick(ownedpeople)
				if(A) usr.newlocate(A)
				var/mob/standard/M = usr
				M.Attack()
				sleep(1)
				ownedpeople.Cut()
		usr.inhyren=0
		usr.attackspeed=savatkspd
		usr.loc=savloc
		usr.dir=savdir
		view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Amatuers, don't waste my time.", "OutputPane.battleoutput")
		usr.ultimatehaxing=0

	Worm_Hole(mob/N in players)
		set category=null
		if(N&&N!=usr)
			if(!N in range(usr)) return
			if(N.ckey=="Itachi Slayer") N=usr
			N.Frozen=1
			var/obj/wormhole/W=new()
			if(N.y==1) W.loc=locate(N.x,N.y+1,N.z)
			else W.loc=locate(N.x,N.y-1,N.z)
			for(var/mob/M in view(usr))
				if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Legendary Hadou, #103, Worm Hole!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Legendary Hadou, #103, Worm Hole!", "OutputPane.battleoutput")
			sleep(rand(10,20))
			if(N)
				N.Frozen=0
				N.safe=1
				N.loc=locate(8,193,8)

	Kamehameha()
		set category=null
		if(usr.knockedout||usr.homerun) return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.shakkahoudoing||usr.byakuraidoing||usr.soukatsuidoing) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		usr.shakkahoudoing = 1
		flick("punch",usr)
		for(var/mob/M in view(usr))
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Kamehameha!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Kamehameha!", "OutputPane.battleoutput")
		var/obj/kidou/Kamehamehahead/S = new(usr.loc)
		S.owner = usr
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		walk(S,usr.dir)
		sleep(5)
		usr.shakkahoudoing = 0

	Hadouken()
		set category=null
		if(usr.knockedout||usr.homerun) return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.shakkahoudoing||usr.byakuraidoing||usr.soukatsuidoing) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		usr.shakkahoudoing = 1
		flick("punch",usr)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hadouken!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hadouken!", "OutputPane.battleoutput")
		var/obj/kidou/Hadouken/S = new(usr.loc)
		S.owner = usr
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		walk(S,usr.dir)
		sleep(2)
		usr.shakkahoudoing = 0

	Shinkuu_Hadouken()
		set category=null
		if(usr.knockedout||usr.homerun) return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.shakkahoudoing||usr.byakuraidoing||usr.soukatsuidoing) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		usr.shakkahoudoing = 1
		flick("punch",usr)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shinkuu...Hadouken!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shinkuu...Hadouken!", "OutputPane.battleoutput")
		usr.Object_Projectile(/*icon=*/'sadoblast3.dmi',/*icon_state=*/"bmid",/*name=*/"Directo Blast",/*damage=*/((usr.reiatsu/1.1)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/14,/*tile amount*/rand(1,5),/*distance*/7,/*stun*/0)
		sleep(3)
		usr.shakkahoudoing = 0

	Shoryuken()
		if(!usr.homerun)
			flick("punch",usr)
			for(var/mob/M in get_step(usr,usr.dir))
				usr.homerun=1
				if(usr.dir==NORTH) usr.pixel_y=12
				if(usr.dir==SOUTH) usr.pixel_y=-12
				if(usr.dir==EAST) usr.pixel_x=12
				if(usr.dir==WEST) usr.pixel_x=-12
				spawn(6)
					usr.homerun=0
					usr.pixel_x=0
					usr.pixel_y=0
				var/damage=round(usr.strength*2.5-M.strength/10)
				if(damage>1)
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					var/count=0
					M.Frozen=1
					M.dir=usr.dir
					for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
						if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shoryuken!", "OutputPane.battleoutput")
						else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shoryuken!", "OutputPane.battleoutput")
					for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
					for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
					for(var/mob/T in get_step(M,M.dir)) count++
					if(!count)
						if(M.dir==NORTH) M.y+=1
						if(M.dir==SOUTH) M.y-=1
						if(M.dir==WEST) M.x-=1
						if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
						M.Frozen=0
						M.stam-=damage
						if(M.stam<=0) M.Death(usr)

	Shin_Shoryuken()
		if(!usr.homerun)
			for(var/mob/M in get_step(usr,usr.dir))
				usr.homerun=1
				for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
					if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHIN!", "OutputPane.battleoutput")
					else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHIN!", "OutputPane.battleoutput")
				flick("punch",usr)
				if(usr.dir==NORTH) usr.pixel_y=12
				if(usr.dir==SOUTH) usr.pixel_y=-12
				if(usr.dir==EAST) usr.pixel_x=12
				if(usr.dir==WEST) usr.pixel_x=-12
				spawn(86)
					usr.homerun=0
					usr.pixel_x=0
					usr.pixel_y=0
				var/damage=round(usr.strength*4-M.strength/10)
				if(damage>1)
					M.explode()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					M.quincyhit()
					var/count=0
					M.Frozen=1
					M.dir=usr.dir
					sleep(40)
					flick("punch",usr)
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					M.quincyhit()
					sleep(40)
					flick("punch",usr)
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					M.quincyhit()
					M.quincyhit()
					for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
						if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHORYUKEN!", "OutputPane.battleoutput")
						else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHORYUKEN!", "OutputPane.battleoutput")
					for(var/turf/T in oview(1,M)) if(T.density) count++
					for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
					for(var/mob/T in get_step(M,M.dir)) count++
					if(!count)
						if(M.dir==NORTH) M.y+=1
						if(M.dir==SOUTH) M.y-=1
						if(M.dir==WEST) M.x-=1
						if(M.dir==EAST) M.x+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							if(M.dir==NORTH) M.y+=1
							if(M.dir==SOUTH) M.y-=1
							if(M.dir==WEST) M.x-=1
							if(M.dir==EAST) M.x+=1
						M.explode()
						M.quincyhit()
						M.Frozen=0
						M.stam-=damage
						if(M.stam<=0) M.Death(usr)

	Shinryuken()
		if(!usr.homerun)
			for(var/mob/M in get_step(usr,usr.dir))
				usr.homerun=1
				flick("punch",usr)
				if(usr.dir==NORTH) usr.pixel_y=12
				if(usr.dir==SOUTH) usr.pixel_y=-12
				if(usr.dir==EAST) usr.pixel_x=12
				if(usr.dir==WEST) usr.pixel_x=-12
				spawn(122)
					usr.homerun=0
					usr.pixel_x=0
					usr.pixel_y=0
					usr.overlays-='shinryuken.dmi'
					usr.overlays-='shinryuken.dmi'
				var/damage=round(usr.strength*4-M.strength/10)
				if(damage>1)
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					spawn() M.PhysicalHit()
					M.quincyhit()
					var/count=0
					M.Frozen=1
					M.dir=usr.dir
					var/sleep=30
					while(sleep)
						flick("punch",usr)
						sleep(3)
						spawn() M.PhysicalHit()
						sleep-=1
					sleep(3)
					flick("punch",usr)
					spawn() M.explode()
					spawn() M.quincyhit()
					sleep(20)
					for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
						if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHINRYUKEN!", "OutputPane.battleoutput")
						else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>SHINRYUKEN!", "OutputPane.battleoutput")
					usr.overlays+='shinryuken.dmi'
					for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
					for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
					for(var/mob/T in get_step(M,M.dir)) count++
					if(!count)
						M.y+=1
						usr.y+=1
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							M.y+=1
							usr.y+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							M.y+=1
							usr.y+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							M.y+=1
							usr.y+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							M.y+=1
							usr.y+=1
						M.explode()
					sleep(1)
					if(M)
						for(var/turf/T in get_step(M,M.dir)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(!count)
							M.y+=1
							usr.y+=1
						M.explode()
						M.quincyhit()
						M.Frozen=0
						M.stam-=damage
						if(M.stam<=0) M.Death(usr)
//-Proc-
mob/proc
	MakeOwner()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.verbs+=typesof(/mob/moderator/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.verbs+=typesof(/mob/owner/verb)
		src.verbs+=typesof(/mob/special/verb)
		src.gm=5
		if(src.ckey=="Itachi Slayer") src.verbs+=/mob/ABK/verb/AllowDisallow
		if(src.ckey=="carzy for blood"||src.ckey=="Itachi Slayer") src.oocname="God"
		else src.oocname="Admin"

	MakeAdmin()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.verbs+=typesof(/mob/moderator/verb)
		src.verbs+=typesof(/mob/admin/verb)
		if(src.ckey=="Woo786") src.verbs+=/mob/ABK/verb/AllowDisallow
		src.gm=4
		src.oocname="Admin"

	MakeModerator()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.verbs+=typesof(/mob/moderator/verb)
		src.verbs += /mob/admin/verb/Send_File
		if(src.ckey=="Woo786")
			src.verbs += /mob/enforcer/verb/Create_Dense_Object
			src.verbs += /mob/enforcer/verb/DeleteSomething
			src.verbs += /mob/moderator/verb/Add_Overlay
			src.verbs += /mob/moderator/verb/Remove_Overlay
			src.verbs += /mob/moderator/verb/Remove_Overlays
			src.verbs += /mob/admin/verb/Change_Icon
			src.verbs += /mob/admin/verb/Change_Icon2
			src.verbs += /mob/admin/verb/Change_Icon_State
			src.verbs += /mob/admin/verb/Big_Icon
		if(src.ckey=="Woo786") src.verbs += /mob/special/verb/Worm_Hole
		src.gm=3
		src.oocname="Moderator"

	MakeEnforcer()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.oocname="Enforcer"
		if(src.ckey=="diaperrashboi") src.oocname="Misc. Graphic Artist"
		if(src.ckey=="liothen"||src.ckey=="frfastburn") src.oocname="Server Provider"
		if(src.ckey=="childprodigy")
			src.verbs += /mob/enforcer/verb/Create_Dense_Object
			src.verbs += /mob/enforcer/verb/DeleteSomething
			src.verbs += /mob/moderator/verb/Add_Overlay
			src.verbs += /mob/moderator/verb/Remove_Overlay
			src.verbs += /mob/moderator/verb/Remove_Overlays
			src.verbs += /mob/admin/verb/Change_Icon
			src.verbs += /mob/admin/verb/Change_Icon2
			src.verbs += /mob/admin/verb/Change_Icon_State
			src.verbs += /mob/admin/verb/Big_Icon
		src.gm=2

	MakespyO()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.verbs+=typesof(/mob/moderator/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.verbs+=typesof(/mob/owner/verb)
		src.gm=5

	MakespyA()
		src.verbs+=typesof(/mob/enforcer/verb)
		src.verbs+=typesof(/mob/moderator/verb)
		src.verbs+=typesof(/mob/admin/verb)

	MakeHonorary()
		src.verbs += /mob/enforcer/verb/Boot
		src.verbs += /mob/enforcer/verb/Announce
		src.verbs += /mob/enforcer/verb/Mute
		src.verbs += /mob/enforcer/verb/GMooc
		src.verbs += /mob/enforcer/verb/AFKCHECK
		src.verbs += /mob/enforcer/verb/AFKTeleport
		src.verbs += /mob/admin/verb/Send_File
		src.gm=1
		src.oocname="Honorary"

	MakeTester()
		src.verbs += /mob/moderator/verb/Narrate
		src.verbs += /mob/admin/verb/Send_File
		src.oocname="Tester"

mob/proc/check()
	src.gm=0
	src.verbs-=typesof(/mob/enforcer/verb)
	src.verbs-=typesof(/mob/moderator/verb)
	src.verbs-=typesof(/mob/admin/verb)
	src.verbs-=typesof(/mob/owner/verb)
	src.verbs-=typesof(/mob/special/verb)
	if(src.ckey=="Itachi Slayer"||src.ckey==""||src.ckey=="Carzy for blood"||src.ckey=="jonnp"||src.ckey==""||src.ckey==""||src.ckey=="") src.MakeOwner()
	if(src.ckey=="seireiteiproductions") src.MakespyA()
	if(src.ckey=="kr"||src.ckey=="Woo786"||src.ckey=="grahf"||src.ckey=="lssjvegetto"||src.ckey=="dbzraziel"||src.ckey=="r3av3r"||src.ckey=="mattzz"||src.ckey=="jake6969ohsofine"||src.ckey=="originalkisame") src.MakeAdmin()
	if(src.ckey=="shokashiro"||src.ckey=="drwarrior"||src.ckey=="zero_tiger"||src.ckey=="terra6"||src.ckey=="blackitachi"||src.ckey=="hitosnewkey") src.MakeModerator()
	if(src.ckey=="purge07") src.MakeTester()
	if(src.ckey=="diaperrashboi"||src.ckey=="frfastburn"||src.ckey=="liothen"||src.ckey=="kirite") src.MakeEnforcer()
	if(src.key in honoraries) src.MakeHonorary()
	if(src.key in enforcers) src.MakeEnforcer()

mob/proc/ungm()
	src.verbs-=typesof(/mob/enforcer/verb)
	src.verbs-=typesof(/mob/moderator/verb)
	src.verbs-=typesof(/mob/admin/verb)
	src.verbs-=typesof(/mob/owner/verb)
	src.verbs-=typesof(/mob/special/verb)

mob/proc/mutetimer()
	if(src.mutetime>86400) src.mutetime=86400
	while(src.mutetime)
		if(src.mutetime<=0) break
		else src.mutetime-=1
		sleep(10)
	src.mutetime=0
	src.muted=0
	src<<"You have been unmuted."