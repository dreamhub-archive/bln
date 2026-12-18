/*world/IsBanned(key,address)
	. = ..()
	if(istype(.,/list))
		if(key=="Sven90"||key=="Genjuro"||key=="R34V3R"||key=="ABK") world << "[key] has bypassed the pagerban."
		.["Login"] = 1*/
world/New()
	..()
	exit1open=rand(1,3)
	log=file("error.txt")
	spawn(1) BanLoad()
	spawn(3) for(var/area/outside/O in world) spawn() O.daycycle()
	//spawn(0) CheckVersion() <-- keep this disabled unless you want your game to crash.
	spawn(5) Portals()
	spawn(7) StartPortals()
	spawn(9)
		GH1delay=1
		GH2delay=1
		GH3delay=1
		var
			obj/Hougyoku/H=new()
			obj/HougBase/B=new()
		if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
		if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
		if(hougyoku=="Earth") H.loc=locate(194,10,2)
		B.loc=locate(80,184,1)
	spawn(11) FormatCaptain()
	spawn(13) RestoreWorld()
	spawn(15)
		var/mob/enemies/SpiritBLN/G=new()
		spawn() G.spiritwarp()
		for(var/obj/tourn/D1 in world)
			D1.density=0
			D1.opacity=0
			D1.icon=null
		for(var/obj/tourn/denseconfig5/D in world)
			D.density=1
			D.opacity=1
			D.icon='logbarrier.dmi'
		GHStuff()
	spawn(9000)
		hougyokucaptured=0
		world<<"<font color=green><font size=2><b>The Hougyoku is available for capture."
		School()
	spawn(12000)
		GH1delay=0
		GH2delay=0
		GH3delay=0
		world<<"<font color=green><font size=2><b>All guild houses are now available."
	spawn(15000) Events()
	spawn(900000) Reboot_Incriment()
proc
	Events()//Tournament->Invasion(if SS)->Survival->Tournament->Invasion(if HM)->CTF->Repeat.
		set background=1
		if(!tournament&&!seireiteiinvasion&&!lasnochesinvasion&&!ctf&&!survival&&!survivalregis&&!santaevent&&!santaregis&&!ctfregis&&!invasionregis&&!tournamentregis&&!rebootingworld)
			spawn(3000) if(!tournament&&!seireiteiinvasion&&!lasnochesinvasion&&!ctf&&!survival&&!survivalregis&&!santaevent&&!santaregis&&!ctfregis&&!invasionregis&&!tournamentregis&&!rebootingworld)
				if(EventPick=="Tournament")
					EventPick="Invasion"
					Tournament()
				else
					if(EventPick=="Invasion")
						if(worldi=="Las Noches")
							worldi="Seireitei"
							EventPick="Survival"
							SInvasion()
						else
							worldi="Las Noches"
							EventPick="CTF"
							LInvasion()
					else
						if(EventPick=="CTF")
							EventPick="Defeat Ichigo"
							CTF()
						else
							if(EventPick=="Survival")
								EventPick="Defeat Ichigo"
								Survival()
							else
								if(EventPick=="Defeat Ichigo")
									EventPick="Tournament"
									SantaEvent()
	RestoreWorld()
		set background=1
		while(1)
			var
				count=0
				counter1=0
				counter2=0
				counter3=0
				counter4=0
				counter5=0
				counter6=0
				counter7=0
				counter8=0
				counter9=0
				counter10=0
				counter11=0
				counter12=0
			for(var/mob/M in players) if(M.realplayer)
				if(inikkakufight=="[M.name]") counter1++
				if(inrenjifight=="[M.name]") counter2++
				if(inkenpachifight=="[M.name]") counter3++
				if(inbyakuyafight=="[M.name]") counter4++
				if(inginfight=="[M.name]") counter5++
				if(inrukiafight=="[M.name]") counter6++
				if(ishidachallenger=="[M.name]") counter7++
				if(sadochallenger=="[M.name]") counter8++
				if(inhinamorifight=="[M.name]") counter9++
				if(inkirafight=="[M.name]") counter10++
				if(intoushiroufight=="[M.name]") counter11++
				if(inukitakefight=="[M.name]") counter12++
				if(holdinghougyoku=="[M.name]") count++
			if(!count&&holdinghougyoku!="None") spawn() Retrieve()
			if(!counter1) inikkakufight=""
			if(!counter2) inrenjifight=""
			if(!counter3) inkenpachifight=""
			if(!counter4) inbyakuyafight=""
			if(!counter5) inginfight=""
			if(!counter6) inrukiafight=""
			if(!counter7) ishidachallenger=""
			if(!counter8) sadochallenger=""
			if(!counter9) inhinamorifight=""
			if(!counter10) inkirafight=""
			if(!counter11) intoushiroufight=""
			if(!counter12) inukitakefight=""
			exit1open=rand(1,3)
			SeireiteiDoor=2
			for(var/mob/enemies/SpiritBLN/S in world) if(S&&!S.woken)
				S.attacker=null
				S.hasfollowing=null
				spawn() S.spiritwarp()
				break
			for(var/automatic/x in automatics)
				if(x.expire<world.realtime&&!x.perm)
					world<<"<font color=silver>'[x.key]' has been automatically unbanned.</font>"
					automatics-=x
			for(var/eventban/z in eventbans)
				if("TOURNAMENT" in z.bannedevents)
					if(z.bannedevents["TOURNAMENT"]<world.realtime) z.bannedevents-=list("TOURNAMENT")
				if("INVASION" in z.bannedevents)
					if(z.bannedevents["INVASION"]<world.realtime) z.bannedevents-=list("INVASION")
				if("SURVIVAL" in z.bannedevents)
					if(z.bannedevents["SURVIVAL"]<world.realtime) z.bannedevents-=list("SURVIVAL")
				if("CTF" in z.bannedevents)
					if(z.bannedevents["CTF"]<world.realtime) z.bannedevents-=list("CTF")
				if("DEFEAT" in z.bannedevents)
					if(z.bannedevents["DEFEAT"]<world.realtime) z.bannedevents-=list("DEFEAT")
				if(!z.bannedevents.len) eventbans-=z
			world.Repop()
			hougyokuguards=2
			spawn() Make_Espada()
			spawn() Make_Seats()
			BanSave()
			if(hou) if(prob(25))
				world<<"<b><font color=green size=2>The hougyoku has been repaired for usage."
				hou=0
			sleep(9000)

	World_Save1()
		set background=1
		if(!saved)
			saved=1
			spawn(600) saved=0
			world<<"<font size=2 color=red><b>World is now saving.."
			for(var/mob/M in players) if(M.realplayer) M.Savemob()
			world<<"<font size=2 color=green><b>World save has completed."

	StartPortals()
		set background=1
		if(portalopen)
			for(var/obj/PortalIconUra/A in world) spawn()
				flick("Opening",A)
				A.icon_state="Open"
		if(ssportalopen)
			for(var/obj/PortalIconSS/B in world) spawn()
				flick("Opening",B)
				B.icon_state="Open"
			for(var/obj/PortalIconShin/C in world) spawn()
				flick("Opening",C)
				C.icon_state="Open"

	Portals()
		set background=1
		if(hougyoku=="Earth")
			if(!portalopen)
				portalopen=1
				for(var/obj/PortalIconUra/A in world) spawn()
					flick("Opening",A)
					A.icon_state="Open"
				for(var/mob/E in players) if(E&&(E.ISshinigami&&E.representative)||E.ISsado||E.ISinoue||E.ISquincy||E.ISweaponist) E<<"<font size=2><font color=silver>The Urahara dock portal has been opened."
			if((ssportalopen&&garganta)||(!ssportalopen&&!garganta))
				switch(rand(1,2))
					if(1)
						garganta=0
						ssportalopen=1
						for(var/obj/PortalIconSS/B in world) spawn()
							flick("Opening",B)
							B.icon_state="Open"
						for(var/obj/PortalIconShin/C in world) spawn()
							flick("Opening",C)
							C.icon_state="Open"
					if(2)
						ssportalopen=0
						garganta=1
						for(var/obj/PortalIconSS/D in world) spawn()
							flick("Closing",D)
							D.icon_state="Closed"
						for(var/obj/PortalIconShin/E in world) spawn()
							flick("Closing",E)
							E.icon_state="Closed"
			else
				ssportalopen=!ssportalopen
				garganta=!garganta
				if(ssportalopen)
					for(var/obj/PortalIconSS/F in world) spawn()
						flick("Opening",F)
						F.icon_state="Open"
					for(var/obj/PortalIconShin/G in world) spawn()
						flick("Opening",G)
						G.icon_state="Open"
				else
					for(var/obj/PortalIconSS/H in world) spawn()
						flick("Closing",H)
						H.icon_state="Closed"
					for(var/obj/PortalIconShin/I in world) spawn()
						flick("Closing",I)
						I.icon_state="Closed"
			for(var/mob/P in players) if(P)
				if(P.ISshinigami&&!P.representative) P<<"<font size=2><font color=silver>The Seireitei portal has been [ssportalopen?"opened":"closed"]."
				if(P.IShollow) P<<"<font size=2><font color=silver>Garganta has been [garganta?"opened":"closed"]."
		if(hougyoku=="Seireitei")
			if(!ssportalopen)
				ssportalopen=1
				for(var/obj/PortalIconSS/J in world) spawn()
					flick("Opening",J)
					J.icon_state="Open"
				for(var/obj/PortalIconShin/K in world) spawn()
					flick("Opening",K)
					K.icon_state="Open"
				for(var/mob/S in players) if(S&&S.ISshinigami&&!S.representative) S<<"<font size=2><font color=silver>The Seireitei portal has been opened."
			if((portalopen&&garganta)||(!portalopen&&!garganta))
				switch(rand(1,2))
					if(1)
						garganta=0
						portalopen=1
						for(var/obj/PortalIconUra/L in world) spawn()
							flick("Opening",L)
							L.icon_state="Open"
					if(2)
						portalopen=0
						garganta=1
						for(var/obj/PortalIconUra/M in world) spawn()
							flick("Closing",M)
							M.icon_state="Closed"
			else
				portalopen=!portalopen
				garganta=!garganta
				if(portalopen)
					for(var/obj/PortalIconUra/N in world) spawn()
						flick("Opening",N)
						N.icon_state="Open"
				else
					for(var/obj/PortalIconUra/O in world) spawn()
						flick("Closing",O)
						O.icon_state="Closed"
			for(var/mob/Q in players) if(Q)
				if((Q.ISshinigami&&Q.representative)||Q.ISsado||Q.ISinoue||Q.ISquincy||Q.ISweaponist) Q<<"<font size=2><font color=silver>The Urahara dock portal has been [portalopen?"opened":"closed"]."
				if(Q.IShollow) Q<<"<font size=2><font color=silver>Garganta has been [garganta?"opened":"closed"]."
		if(hougyoku=="HuecoMundo")
			if(!garganta)
				garganta=1
				for(var/mob/R in players) if(R&&R.IShollow) R<<"<font size=2><font color=silver>Garganta has been opened."
			if((ssportalopen&&portalopen)||(!ssportalopen&&!portalopen))
				switch(rand(1,2))
					if(1)
						portalopen=0
						ssportalopen=1
						for(var/obj/PortalIconUra/T in world) spawn()
							flick("Closing",T)
							T.icon_state="Closed"
						for(var/obj/PortalIconSS/U in world) spawn()
							flick("Opening",U)
							U.icon_state="Open"
						for(var/obj/PortalIconShin/V in world) spawn()
							flick("Opening",V)
							V.icon_state="Open"
					if(2)
						ssportalopen=0
						portalopen=1
						for(var/obj/PortalIconUra/W in world) spawn()
							flick("Opening",W)
							W.icon_state="Open"
						for(var/obj/PortalIconSS/X in world) spawn()
							flick("Closing",X)
							X.icon_state="Closed"
						for(var/obj/PortalIconShin/Y in world) spawn()
							flick("Closing",Y)
							Y.icon_state="Closed"
			else
				ssportalopen=!ssportalopen
				portalopen=!portalopen
				if(ssportalopen)
					for(var/obj/PortalIconSS/ZZ in world) spawn()
						flick("Opening",ZZ)
						ZZ.icon_state="Open"
					for(var/obj/PortalIconShin/YY in world) spawn()
						flick("Closed",YY)
						YY.icon_state="Open"
				else
					for(var/obj/PortalIconSS/XX in world) spawn()
						flick("Closing",XX)
						XX.icon_state="Closed"
					for(var/obj/PortalIconShin/WW in world) spawn()
						flick("Closing",WW)
						WW.icon_state="Closed"
				if(portalopen)
					for(var/obj/PortalIconUra/VV in world) spawn()
						flick("Opening",VV)
						VV.icon_state="Open"
				else
					for(var/obj/PortalIconUra/UU in world) spawn()
						flick("Closing",UU)
						UU.icon_state="Closed"
			for(var/mob/OO in players) if(OO)
				if(OO.ISshinigami&&!OO.representative) OO<<"<font size=2><font color=silver>The Seireitei portal has been [ssportalopen?"opened":"closed"]."
				if((OO.ISshinigami&&OO.representative)||OO.ISsado||OO.ISinoue||OO.ISquincy||OO.ISweaponist) OO<<"<font size=2><font color=silver>The Urahara dock portal has been [portalopen?"opened":"closed"]."
		spawn(3000) Portals()
	Retrieve()
		for(var/obj/Hougyoku/L in world) del(L)
		var/obj/Hougyoku/H=new()
		if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
		if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
		if(hougyoku=="Earth") H.loc=locate(194,10,2)
		holdinghougyoku="None"
		world<<"<font color=white><font size=2>The one holding the Hougyoku has logged out or taken too long, forcing the Hougyoku back into the hands of [hougyoku]."
mob/proc/Ambush()
	set background=1
	if(!src.safe)
		if(src.realplayer&&!src.hasbeenambushed)
			if(src.z==1&&src.ISshinigami&&!src.representative||src.z==7&&src.ISshinigami&&!src.representative||src.z==2&&src.ISshinigami&&!src.representative||src.z==1&&src.IShollow||src.z==7&&src.IShollow||src.z==2&&src.IShollow)
				src.hasbeenambushed=1
				var/mob/enemies/RogueShinigami/S2=new()
				S2.loc=src.loc
				S2.ambushnpc=1
				spawn(5) step(S2,src.dir)
				src.beingfollowed=2
				spawn(20)
					switch(rand(1,6))
						if(1) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Rogue Shinigami says: I shall put an end to you.<font color=#b0c4de>", "OutputPane.battleoutput")
						if(2) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Rogue Shinigami says: Hah, just try and escape mE.<font color=#b0c4de>", "OutputPane.battleoutput")
						if(3) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Rogue Shinigami says: I feel sorry we've crossed paths..I'm taking you down!.<font color=#b0c4de>", "OutputPane.battleoutput")
						if(4) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Rogue Shinigami says: Ooh yeah look who it is, it's party time.<font color=#b0c4de>", "OutputPane.battleoutput")
						if(5) view()<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Rogue Shinigami says: Grave mistakE.<font color=#b0c4de>", "OutputPane.battleoutput")
					for(var/mob/enemies/M in view()) if(!M.woken) M.attacker=src
				sleep(300)
				src.hasbeenambushed=0
world/proc
	Reboot_Incriment()
		set background=1
		retry
		if(tournament||seireiteiinvasion||lasnochesinvasion||ctf||survival||santaevent||santaregis||ctfregis||invasionregis||tournamentregis||survivalregis||GH1Raiders||GH2Raiders||GH3Raiders)
			sleep(600)
			goto retry
		else
			chat=0
			rebootingworld=1
			world<<"<center><b><font color=red size=2>The game will now auto reboot!</font></b></center>"
			world<<"<center><b><font color=blue size=2>Auto Saving...</font></b></center>"
			sleep(50)
			for(var/mob/M in players) if(M.realplayer)
				M<<output(null, "OutputPane.battleoutput")
				M<<output(null, "excessoutput.chat_output")
				M<<output(null, "eventoutput.eventoutput")
			BanSave()
			World_Save1()
			sleep(25)
			world<<"<center><b><font color=blue size=2>Reboot in:</font></b></center>"
			sleep(20)
			world<<"<center><b><font color=blue>5</font></b></center>"
			sleep(20)
			world<<"<center><b><font color=blue>4</font></b></center>"
			sleep(20)
			world<<"<center><b><font color=blue>3</font></b></center>"
			sleep(20)
			world<<"<center><b><font color=blue>2</font></b></center>"
			sleep(20)
			world<<"<center><b><font color=blue>1</font></b></center>"
			sleep(20)
			chat=1
			rebootingworld=0
			world.Reboot()
	FormatCaptain()
		set background=1
		Captains=""
	CheckVersion()
		set background=1
		var/triedtimes=0
		world << "<font color=red><tt>Validating host file version...</tt></font>"
		spawn while(1)
			var/http[] = world.Export("http://www.byond.com/members/ABKIsAwesome/files/version.txt")
			if(http)
				world<<"<font color=red><tt>Found server.</tt></font>"
				var/version = file2text(http["CONTENT"])
				if(findtextEx(version,"6.8"))
					world<<"<font color=red><tt>Host file version valid. Enjoy!</tt></font>"
					global.authorized=1
				else
					world<<"<font color=red><tt>Host file version invalid. Please use the latest version.</tt></font>"
					world.Del()
				break
				return
			if(!http)
				world<<"<font color=red><tt>Connection failed. Trying again in 10 seconds.</tt></font>"
				sleep 100
				triedtimes+=1
				if(triedtimes==3)
					world<<"<font color=red><tt>Limit reached, target server seems to be unavailable. Please try again later.</tt></font>"
					world.Del()
					break
world
	hub = "SeireiteiProductions.BleachLasNoches"
	name = "Bleach: Las Noches"
	status = "Bleach: Las Noches v6.8"
	version = 6.8
	view=7
	visibility=1
	hub_password="roooofl2"
client
	control_freak=1
	script = "<STYLE>BODY {font-family: Verdana; font-size: 8px;color: white}</STYLE>"
	Command(command_given as command_text|null)
		if(hascall(mob,(command_given))) return ..()
		else mob << "<b><FONT SIZE=1 COLOR=gray>Error:<font color=white> Unrecognized verb."
var/global/authorized=0
var/list
	generaltips=list("Excessive crying/whining about stuff is a good way to get banned, so just play the game.","You are immune from death until Lvl.150, for position obtain certification one.","Final Releases such as 'Bankai' require certification two.","You obtain certification one by speaking to 15 NPCs.","You obtain certification two by capturing/watching and returning/placing hougyoku to home.")
	combattips=list("NPCs have turn intervals, so parry as it hits, spin to its back quickly for maximum damage.","If an opponent runs into a 1tile area, they must have a cheap winning strategy. Be cautious!","The game is full of 'ninjas' who will flash in to kill you, don't stand around!","When entering a release you become temporarily invincible during animation.","Safe zones are located at Quincy Outpost and Rukongai Post Room.")
	trainingtips=list("Join or Create a guild and train with friends who can tank or assist against PKers!","Particiating in events as a break from hollow killing a good way to test your progress.","Alternating between challenges, events, and hollow killing is great for EXP.","The ABK NPC allows you to delve into the past to fight Bleach characters for high EXP!","Stock up on supplies such as Ramen and Sake for a quick stamina restore.")
	challengetips=list("There is a path to systematically kill each hollow before Ishida, in Ishida.","Stay in the center so you can reach every hollow with ease in Sado.","Stay close to Sado, when the hollow spawns get a direct path to it for a fast kill in Inoue.","Standing in one place weaving in/out of the ceros path is the key to victory in Yoruichi.")
	eventtips=list("Mental assaults before a fight can leave your opponent unable to focus in Tournaments.","Wait for invaders to attack npc, then jump them for the win in Invasion Defends.","Clear out all the defenders before going for NPC in Invasion Invades.","Stick around Inoues/Weaponists and team the hollows together in Survivals.","Guard your teams flag with your life is the key to victory in CTF.","Surround Santa NPC and attack him all together to Defeat Santa!")

mob
	Login()
		winshow(src,"loginwindow7",1)
		if(loginenabled)
			if(findtextEx(src.key,"Guest-")==0)
				if(findtext(src.client.address,"206.77.2.")) del(src)
				if(src.key!="ABK"&&src.key!="DeathHyren"&&src.key!="ABK Is Awesome")
					var/list/counta=bancheck(src.client)
					if(counta&&(counta[1]=="KEY"||counta[2]=="ID"))
						src<<output("<b><font color=red>You've been banned from Bleach: Las Noches until [counta[3]=="1"?"you die":"[time2text(text2num(counta[3]))]"].</font></b>", "loginwindow7.loginoutput")
						text2file("(<font color=silver>[time2text(world.realtime)]</font>) --- <font color=red>[src.key][counta[1]=="KEY"?"</font><font color=green>(Banned)":""]</font>/<font color=red>[src.client.address]</font>/<font color=red>[src.client.computer_id][counta[2]=="ID"?"</font><font color=green>(Banned)":""]</font><BR>","banlog.html")
						for(var/mob/G in players) if(G.realplayer&&G.gm&&G.spyBan)
							ASSERT(src)
							G<<"<b><font color=yellow>GM Spy: [src]([src.client.computer_id]) ban report-"
							if(counta[1]=="KEY") G<<"<font color=yellow> Key: ([src.key])"
							if(counta[2]=="ID") G<<"<font color=yellow> Computer ID: ([src.client.computer_id])"
						if(src) del(src)
						return
				ASSERT(src)
				var/list/bypass=list("DeathHyren","Kr","ABK","ABK Is Awesome","Liothen","FRFastburn","Terra6","Letsuami")
				for(var/mob/C in players) if(src&&C)
					if(src.client&&C.client)
						if(C!=src&&C.client.computer_id==src.client.computer_id&&!bypass.Find(src.key)&&!bypass.Find(C.key))
							if(src)
								src<<output("<b><font color=red>You're not authorized to multi-key.</font></b>", "loginwindow7.loginoutput")
								del(src)
							break
				ASSERT(src)
				src<<output("<b><font color=green>[pick("General Tip:</b><font color=green> [pick(generaltips)]","Combat Tip:</b><font color=green> [pick(combattips)]","Training Tip:</b><font color=green> [pick(trainingtips)]","Challenge Tip:</b><font color=green> [pick(challengetips)]","Event Tip:</b><font color=green> [pick(eventtips)]")]</font>", "loginwindow7.loginoutput")
				src.verbs+=/mob/standard/verb/joingame9876
				src.verbs+=/mob/standard/verb/SaveNow
				if(src.ckey=="heinetank") src<<"You've secretly accessed the server."
				else world<<"<b><FONT COLOR=gray>BLN: <font color=white>[src] has joined the server!"
				src<<"<hr><font color = green><font size = 2>Update log is in the BLN Web Browser.<hr>"
				src<<"<font color = silver><font size = 2>Members can get up to as many clothing pieces as desired from the clothing distributor!<hr>"
				if(src.client.IsByondMember()) src<<"<font color = gray><font size = 2>Thanks for supporting BYOND by becoming a Member!<hr>"
				if(loginmessage!="") src<<"<font color = red><font size = 2>[loginmessage]<hr>"
				else src<<"<font color = red><font size = 2>BLN v[world.version].<hr>"
				if(src.client.byond_version<world.byond_version) src<<output("<b><FONT COLOR=gray>BLN Notification: <font color=white>You seem to have an older version of BYOND([src.client.byond_version]), you must upgrade your version of BYOND to prevent any client incapabilties when running with the version BLN currently runs on, [world.byond_version].", "OutputPane.battleoutput")
			else
				ASSERT(src)
				src<<output("<b><font color=red>You've not authorized to use Guest keys.</font></b>", "loginwindow7.loginoutput")
				del(src)
		else
			ASSERT(src)
			src<<output("<b><font color=red>You're not authorized to login.</font></b>", "loginwindow7.loginoutput")
			del(src)
client/Del()
	if((tournament||tournamentregis)&&src in tournamentfighters) tournamentfighters-=src
	if((tournament||tournamentregis)&&src in tournamentfighters2) tournamentfighters2-=src
	if((survival||survivalregis)&&src in survival_players) survival_players-=src
	if((ctf||ctfregis)&&src in ctfjoined) ctfjoined-=src
	if(src in afkpeople) afkpeople-=src
	players-=src
	..()
mob/Logout()
	spawn(5) if(src) del(src)
	if(src.realplayer)
		if(src.inhouse&&(src.inguild==3||src.inguild==4))
			var/count4GO=0
			if(src.inguild==4)
				for(var/mob/GO in players) if(GO.inguild==3&&GO.guildname==src.guildname&&GO.inhouse==src.inhouse)
					count4GO++
			if(!count4GO)
				if(GH1Raiders=="[src.guildname]")
					world<<"[src] has logged out during Hueco Mundo GH invasion, ending it."
					txt1="logout"
					PurgeGH1()
				if(GH2Raiders=="[src.guildname]")
					world<<"[src] has logged out during Earth GH invasion, ending it."
					txt2="logout"
					PurgeGH2()
				if(GH3Raiders=="[src.guildname]")
					world<<"[src] has logged out during Soul Society GH invasion, ending it."
					txt3="logout"
					PurgeGH3()
		if(src.inbankai||src.inreleasediablo) src.bankaicool=1
		if(src.inshikai||src.inrelease) src.shikaicool=1
		if((tournament||tournamentregis)&&src in tournamentfighters) tournamentfighters-=src
		if((tournament||tournamentregis)&&src in tournamentfighters2) tournamentfighters2-=src
		if((survival||survivalregis)&&src in survival_players) survival_players-=src
		if((ctf||ctfregis)&&src in ctfjoined) ctfjoined-=src
		if(src.reportafk&&src in afkpeople) afkpeople-=src
		if(src.ininvasion)
			invadercount--
			src.ininvasion=0
		if(src.defender)
			defendercount--
			src.defender=0
		if(ishidachallenger!=""&&ishidachallenger=="[src.name]")
			ishidachallenger=""
			world<<"[src.name] has logged out during ishida challenge, cancelling it."
		if(sadochallenger!=""&&sadochallenger=="[src.name]")
			sadochallenger=""
			world<<"[src.name] has logged out during sado challenge, cancelling it."
			for(var/mob/targetdummies/HollowTarget2/L in world) del(L)
		if(orihimechallenger!=""&&orihimechallenger=="[src.name]")
			orihimechallenger=""
			world<<"[src.name] has logged out during orihime challenge, cancelling it."
			for(var/mob/targetdummies/HollowTarget3/L in world) del(L)
		if(yoruichichallenger!=""&&yoruichichallenger=="[src.name]")
			yoruichichallenger=""
			world<<"[src.name] has logged out during yoruichi challenge, cancelling it."
			for(var/obj/minigame/cerolaunchers/L in world) if(L)
				walk(L,0)
				L.icon='cerolauncher.dmi'
				L.loc=locate(L.startloc[1],L.startloc[2],L.startloc[3])
		if(inrenjifight!=""&&inrenjifight=="[src.name]")
			inrenjifight=""
			world<<"[src.name] has logged out during past battle: renji, cancelling it."
			for(var/mob/enemies/PastBattle/Renji/R in world) del(R)
		if(inikkakufight!=""&&inikkakufight=="[src.name]")
			inikkakufight=""
			world<<"[src.name] has logged out during past battle: ikkaku, cancelling it."
			for(var/mob/enemies/PastBattle/Ikkaku/I in world) del(I)
		if(inkenpachifight!=""&&inkenpachifight=="[src.name]")
			inkenpachifight=""
			world<<"[src.name] has logged out during past battle: kenpachi, cancelling it."
			for(var/mob/enemies/PastBattle/Kenpachi/K in world) del(K)
		if(inbyakuyafight!=""&&inbyakuyafight=="[src.name]")
			inbyakuyafight=""
			world<<"[src.name] has logged out during past battle: byakuya, cancelling it."
			for(var/mob/enemies/PastBattle/Byakuya/B in world) del(B)
		if(inginfight!=""&&inginfight=="[src.name]")
			inginfight=""
			world<<"[src.name] has logged out during past battle: gin, cancelling it."
			for(var/mob/enemies/PastBattle/Gin/B in world) del(B)
		if(inrukiafight!=""&&inrukiafight=="[src.name]")
			inrukiafight=""
			world<<"[src.name] has logged out during past battle: rukia, cancelling it."
			for(var/mob/enemies/PastBattle/Rukia/B in world) del(B)
		if(inhinamorifight!=""&&inhinamorifight=="[src.name]")
			inhinamorifight=""
			world<<"[src.name] has logged out during past battle: hinamori, cancelling it."
			for(var/mob/enemies/PastBattle/Hinamori/B in world) del(B)
		if(inkirafight!=""&&inkirafight=="[src.name]")
			inkirafight=""
			world<<"[src.name] has logged out during past battle: kira, cancelling it."
			for(var/mob/enemies/PastBattle/Kira/B in world) del(B)
		if(intoushiroufight!=""&&intoushiroufight=="[src.name]")
			intoushiroufight=""
			world<<"[src.name] has logged out during past battle: toushirou, cancelling it."
			for(var/mob/enemies/PastBattle/Toushirou/B in world) del(B)
		if(inukitakefight!=""&&inukitakefight=="[src.name]")
			inukitakefight=""
			world<<"[src.name] has logged out during past battle: ukitake, cancelling it."
			for(var/mob/enemies/PastBattle/Ukitake/B in world) del(B)
		if(src.targetshooting)
			src.loc=locate(src.x,src.y-3,src.z)
			TargetShooter=0
			for(var/obj/targetpractice/T in world)
				walk(T,0)
				T.invisibility=0
				T.density=1
				T.loc=locate(T.startloc[1],T.startloc[2],T.startloc[3])
				if(istype(T,/obj/targetpractice/TargetG)) T.icon_state="4"
		if(src.joinedctf)
			var/list/ctfamount=ctfjoined.Copy()
			src.redteam=0
			src.blueteam=0
			src.joinedctf=0
			if(src.redflag)
				src.redflag=0
				world<<output("<font color=yellow>[src] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
				for(var/obj/flag/FlagR/FR in world)
					FR.loc=src.loc
					FR.invisibility=0
			if(src.blueflag)
				src.blueflag=0
				world<<output("<font color=yellow>[src] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
				for(var/obj/flag/FlagB/FB in world)
					FB.loc=src.loc
					FB.invisibility=0
			if(ctfamount.len==0&&ctf)
				world<<"<b><font color=yellow size=2>CTF has been forced to end due to no players left."
				ctf=0
				ctfregis=0
				for(var/obj/flag/FlagR/FR in world) if(FR) FR.loc=locate(41,174,10)
				for(var/obj/flag/FlagB/FB in world) if(FB) FB.loc=locate(149,159,10)
				spawn() Events()
			else
				for(var/mob/C in players) if(C.realplayer)
					if(C.watching&&C.client.eye==src)
						var/mob/R=pick(ctfjoined)
						C<<"Automatically switching view from [src] to [C]."
						C.client.eye=R
						C.client.perspective=EYE_PERSPECTIVE
		if(src.mayuri)
			for(var/mob/M in players) if(M.poisonedperson=="[src.name]"&&(M.poisoned||M.poisoned2))
				M.poisoned=0
				M.poisoned2=0
		if(src.szayel) for(var/mob/enemies/Copy/C in world) if(C&&C.owner==src) del(C)
		if(src.ISinoue) for(var/a in src.fairies) del(a)
		for(var/obj/O in world) if(O.owner==src) del(O)
		src.overlays=list()
		src.icon=null
		src.underlays=list()
		if(holdinghougyoku=="[src.name]") holdinghougyoku=""
		src.Savemob()
		if(src.cansave)
			if(src.inshikai||src.inbankai)
				if(src.tousen) for(var/obj/tousen/TousenBankai/T in world) if(T.TOwner==src) del(T)
				if(src.hasBankai) src.bankaicool=1
			src.onphonewith=null
			for(var/mob/M in players) if(M.onphonewith==src)
				M.onphonewith=null
				M<<"Call ended."
			src.wieldingsword=0
			if(invaizardfight)
				for(var/mob/enemies/HollowSelf/H in world) if(src&&H&&src.name==H.name) del(H)
				invaizardfight=0
			src.overlays-='Floor Effect.dmi'
			if(src.ckey!="heinetank") world<<"<b><FONT COLOR=gray>BLN: <font color=white>[src]([src.key]) has logged out!"
		players-=src
		del(src)
mob/proc/Stats2()
	set background=1
	if(src.cansave&&src.realplayer&&!src.statdly)
		src.statdly=1
		spawn(5) if(src) src.statdly=0
		if(src.trohanquest==1||src.trohanquest==2)
			if(world.realtime>(src.trohanquesttime+864000))
				if(src.trohanquest==1)
					src<<"<b><font color=#00FF00>You've ran out of time for the Trohan Quest, better luck next time."
					src.trohanquest=2
					src.trohanquesttime=world.realtime
					src.trohanquestinvasion=0
					src.trohanquestsurvival=0
					src.trohanquestichigo=0
					src.trohanquestCTF=0
				else
					if(src.trohanquest==2)
						src<<"<b><font color=#00FF00>Your cooldown for the Trohan Quest is over."
						src.trohanquest=0
						src.trohanquesttime=null
		var/countlol=0
		if(src.viewstat==5)
			if(src.hasclothes["bombos"]==1)
				countlol++
				for(var/obj/Medallion/Bombos/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["ether"]==1)
				countlol++
				for(var/obj/Medallion/Ether/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["quake"]==1)
				countlol++
				for(var/obj/Medallion/Quake/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shirt"]==1)
				countlol++
				for(var/obj/clothes/Shirt/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["pants"]==1)
				countlol++
				for(var/obj/clothes/Pants/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shades"]==1)
				countlol++
				for(var/obj/clothes/Shades/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shoes"]==1)
				countlol++
				for(var/obj/clothes/Shoes/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["headband"]==1)
				countlol++
				for(var/obj/clothes/HeadBand/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["trainee"]==1)
				countlol++
				for(var/obj/Traineesuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shinigami"]==1)
				countlol++
				for(var/obj/ShinigamiSuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["eyepatch"]==1)
				countlol++
				for(var/obj/EyePatch/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["sheath"]==1)
				countlol++
				for(var/obj/clothes/Sheath/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["cap"]==1)
				countlol++
				for(var/obj/CaptainSuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["suit"]==1)
				countlol++
				for(var/obj/Suit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["espada"]==1)
				countlol++
				for(var/obj/EspadaSuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["ninja"]==1)
				countlol++
				for(var/obj/NinjaSuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shunsuihat"]==1)
				countlol++
				for(var/obj/clothes/ShunsuiHat/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["shunsuicape"]==1)
				countlol++
				for(var/obj/clothes/ShunsuiCape/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["mayurihat"]==1)
				countlol++
				for(var/obj/clothes/MayuriHat/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["uraharahat"]==1)
				countlol++
				for(var/obj/clothes/UraharaHat/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["uraharasuit"]==1)
				countlol++
				for(var/obj/clothes/UraharaSuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["cape"]==1)
				countlol++
				for(var/obj/clothes/Cape/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["zanpakutou"]==1)
				countlol++
				for(var/obj/Zanpakutou/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["hellbutterfly"]==1)
				countlol++
				for(var/obj/accessory/HellButterfly/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["cellphone"]==1)
				countlol++
				for(var/obj/CellPhone/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["quincy"]==1)
				countlol++
				for(var/obj/QuincySuit/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["santa"]==1)
				countlol++
				for(var/obj/SantaHat/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["zanpakutouzangetsu"]==1)
				countlol++
				for(var/obj/ZanpakutouZangetsu/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["zanpakutounnoitora"]==1)
				countlol++
				for(var/obj/ZanpakutouNnoitora/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["sanrei"]==1)
				countlol++
				for(var/obj/Sanrei_Glove/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["scarf"]==1)
				countlol++
				for(var/obj/clothes/Scarf/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["armband"]==1)
				countlol++
				for(var/obj/ArmBand/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["kanonjicane"]==1)
				countlol++
				for(var/obj/Staff/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["jintabat"]==1)
				countlol++
				for(var/obj/Slugger/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["soccerball"]==1)
				countlol++
				for(var/obj/SoccerBall/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["ururugun"]==1)
				countlol++
				for(var/obj/RocketLauncher/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["fightinggloves"]==1)
				countlol++
				for(var/obj/Fighting_Gloves/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["kendo"]==1)
				countlol++
				for(var/obj/Kendo_Sword/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["fireworkgun"]==1)
				countlol++
				for(var/obj/fireworkgun/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["goggles"]==1)
				countlol++
				for(var/obj/clothes/Goggles/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["gloves"]==1)
				countlol++
				for(var/obj/clothes/Gloves/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["komamura"]==1)
				countlol++
				for(var/obj/clothes/KomamuraHelm/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["labcoat"]==1)
				countlol++
				for(var/obj/LabCoat/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["fatiguepill"]==1)
				countlol++
				for(var/obj/Fatigue_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["healthpill"]==1)
				countlol++
				for(var/obj/Stamina_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["reiatsupill"]==1)
				countlol++
				for(var/obj/Reiatsu_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["enhancepill"]==1)
				countlol++
				for(var/obj/Enhancing_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["speedpill"]==1)
				countlol++
				for(var/obj/Speed_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["invincibilitypill"]==1)
				countlol++
				for(var/obj/Invincibility_Pill/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask1"]==1)
				countlol++
				for(var/obj/arrmask1/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask2"]==1)
				countlol++
				for(var/obj/arrmask2/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask3"]==1)
				countlol++
				for(var/obj/arrmask3/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask4"]==1)
				countlol++
				for(var/obj/arrmask4/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask5"]==1)
				countlol++
				for(var/obj/arrmask5/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask6"]==1)
				countlol++
				for(var/obj/arrmask6/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask7"]==1)
				countlol++
				for(var/obj/arrmask7/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask8"]==1)
				countlol++
				for(var/obj/arrmask8/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask9"]==1)
				countlol++
				for(var/obj/arrmask9/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask10"]==1)
				countlol++
				for(var/obj/arrmask10/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask11"]==1)
				countlol++
				for(var/obj/arrmask11/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask12"]==1)
				countlol++
				for(var/obj/arrmask12/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask13"]==1)
				countlol++
				for(var/obj/arrmask13/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask14"]==1)
				countlol++
				for(var/obj/arrmask14/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask15"]==1)
				countlol++
				for(var/obj/arrmask15/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask16"]==1)
				countlol++
				for(var/obj/arrmask16/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask17"]==1)
				countlol++
				for(var/obj/arrmask17/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["arrmask18"]==1)
				countlol++
				for(var/obj/arrmask18/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["ramen"]>=1)
				countlol++
				for(var/obj/Ramen/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["riceballs"]>=1)
				countlol++
				for(var/obj/RiceBalls/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["sake"]>=1)
				countlol++
				for(var/obj/Sake/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["salad"]>=1)
				countlol++
				for(var/obj/Salad/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["respecorb"]==1)
				countlol++
				for(var/obj/Respecorb/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["HC"]==1&&(text2num(time2text(world.timeofday,"MM")) == 10||text2num(time2text(world.timeofday,"MM")) == 11))
				countlol++
				for(var/obj/BagCandy/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
			if(src.hasclothes["fireworklauncher"]==1)
				countlol++
				for(var/obj/cfireworklauncher/C in world) {src<<output(C,"statgrid:1,[countlol]");break}
		if(src.viewstat==1||src.viewstat==4)
			countlol+=1
			src<<output("<b>¥ -- ([src.yen])","statgrid:1,[countlol]")
			if(src.insurvival)
				countlol+=1
				src<<output("<b>Survival HP -- [src.hitpoints]","statgrid:1,[countlol]")
			if(src.inyoruichichallenge)
				countlol+=1
				src<<output("<b>Challenge HP -- [25-(src.hitinyoruichi)]","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Level -- [src.level]","statgrid:1,[countlol]")
			countlol+=1
			var/cexp=round(src.exp*100/src.maxexp)
			src<<output("<b>Experience -- ([cexp]%)[num2text(src.exp,10)]/[num2text(src.maxexp,10)]","statgrid:1,[countlol]")
			if(src.Lmask&&src.isvaizard)
				countlol+=1
				var/vmin=(src.vaizardtime/60)
				var/vsec=(src.vaizardtime%60)
				src<<output("<b>Time -- ([round(vmin)]min, [vsec]sec)","statgrid:1,[countlol]")
			if(src.hougpower)
				countlol+=1
				var
					vhour=round(src.hougpower/3600)
					vmin=round((src.hougpower%3600)/60)
					vsec=((src.hougpower%60)%60)
				src<<output("<b>Time -- ([vhour?"[vhour]hr":""][(vhour&&vmin||vhour&&vsec)?", ":""][vmin?"[vmin]min":""][vmin&&vsec?", ":""][vsec?"[vsec]sec":""])","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Wound -- ([src.wound]%)","statgrid:1,[countlol]")
			countlol+=1
			var/cstam=round(src.stam*100/src.Mstam)
			src<<output("<b>Stamina(+[src.stamregen]) -- ([cstam]%)[src.stam]/[src.Mstam]","statgrid:1,[countlol]")
			countlol+=1
			var/cstr=round(src.strength*100/src.Mstrength)
			src<<output("<b>Strength -- ([cstr]%)[src.Mstrength]","statgrid:1,[countlol]")
			countlol+=1
			var/cdef=round(src.defense*100/src.Mdefense)
			src<<output("<b>Defense -- ([cdef]%)[src.Mdefense]","statgrid:1,[countlol]")
			countlol+=1
			var/crei2=round(src.reiatsu*100/src.Mreiatsu)
			src<<output("<b>Reiatsu -- ([crei2]%)[src.Mreiatsu]","statgrid:1,[countlol]")
			countlol+=1
			var/crei=round(src.reiryoku*100/src.Mreiryoku)
			src<<output("<b>Reiryoku(+[src.reirregen]) -- ([crei]%)[src.Mreiryoku+src.reiryokuupgrade]","statgrid:1,[countlol]")
			if(src.bpower>0)
				countlol+=1
				src<<output("Blast Power -- [round(src.bpower*100/500)]%([src.bpower]/500)","statwin.statgrid:1,[countlol]")
			if(src.Lseeleschneider)
				countlol+=1
				src<<output("Seele Schneider -- ([src.seeleschneider]/10)","statwin.statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Fatigue([src.fatigue]%)","statgrid:1,[countlol]")
			if(src.hasBankai||src.isarrancar&&src.hasShikai||src.ISsado&&src.Ldiablo||src.ISweaponist&&src.Lrage)
				countlol+=1
				src<<output("<b>Momentum--([src.momentum]%)","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Experience Points--([src.battlelevel])","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Skill Points--([src.skillpoints])","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Kill Points--([num2text(src.killpoints,10)])","statgrid:1,[countlol]")
			if(src.isarrancar)
				countlol+=1
				src<<output("<b>Categorization--([src.hollowrank])","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Position--([src.ISshinigami&&!src.representative?"Shinigami":src.ISshinigami&&src.representative?"Vaizard":src.IShollow&&!src.isarrancar?"Hollow":src.IShollow&&src.isarrancar?"Arrancar":src.ISquincy?"Quincy":src.ISsado?"Sado":src.ISinoue?"Inoue":src.ISweaponist?"Weaponist":src.died?"Soul":"Human"])","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Location--([src.x],[src.y])","statgrid:1,[countlol]")
			if(!src.certify1&&!src.certify2)
				countlol+=1
				src<<output("<b>Not certified","statgrid:1,[countlol]")
			if(src.certify1&&!src.certify2)
				countlol+=1
				src<<output("<b>Certified for combat","statgrid:1,[countlol]")
			if(src.certify2&&src.certify1)
				countlol+=1
				src<<output("<b>Certified for war","statgrid:1,[countlol]")
		if(src.viewstat==3||src.viewstat==4)
			countlol++
			if(src.insurvival)
				src<<output("<b>Survival Kills: [src.survivalkills]","statgrid:1,[countlol]")
				countlol+=1
			if(src.trohanquest==1)
				src<<output("<b>Quest: Trohan Challenge([round(((src.trohanquesttime+864000)-world.realtime)/36000)]hrs)","statgrid:1,[countlol]")
				countlol+=1
				if(src.trohanquestichigo) src<<output("<b>     Defeat Ichigo: Completed","statgrid:1,[countlol]")
				else src<<output("<b>     Defeat Ichigo: Open","statgrid:1,[countlol]")
				countlol+=1
				if(src.trohanquestinvasion) src<<output("<b>     Invasion: Completed","statgrid:1,[countlol]")
				else src<<output("<b>     Invasion: Open","statgrid:1,[countlol]")
				countlol+=1
				if(src.trohanquestsurvival) src<<output("<b>     Survival: Completed","statgrid:1,[countlol]")
				else src<<output("<b>     Survival: Open","statgrid:1,[countlol]")
				countlol+=1
				if(src.trohanquestCTF) src<<output("<b>     CTF: Completed","statgrid:1,[countlol]")
				else src<<output("<b>     CTF: Open","statgrid:1,[countlol]")
				countlol+=1
			if(src.trohanquest==2)
				src<<output("<b>Cooldown: Trohan Challenge([round(((src.trohanquesttime+864000)-world.realtime)/36000)]hrs)","statgrid:1,[countlol]")
				countlol+=1
			if(src.objective!="")
				src<<output("<b>Objective: [src.objective]","statgrid:1,[countlol]")
				countlol+=1
			if(src.opobjective!="")
				src<<output("<b>Optional Objective: [src.opobjective][src.buntacollect?" You have eaten [src.buntaparts] times.":""]","statgrid:1,[countlol]")
				countlol+=1
			src<<output("<b>Weak Hollow Kills: [src.weakhollowkills]","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Medium Hollow Kills: [src.medhollowkills]","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Strong Hollow Kills: [src.stronghollowkills]","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Menos Kills: [src.superhollowkills]","statgrid:1,[countlol]")
			if(src.beatrukia)
				countlol+=1
				src<<output("<b>Won Past Battles:","statgrid:1,[countlol]")
				countlol+=1
				src<<output("<b>     Kuchiki, Rukia: [src.beatrukia]","statgrid:1,[countlol]")
			if(src.beathinamori)
				countlol+=1
				src<<output("<b>     Hinamori, Momo: [beathinamori]","statgrid:1,[countlol]")
			if(src.beatrenji)
				countlol+=1
				src<<output("<b>     Abarai, Renji: [beatrenji]","statgrid:1,[countlol]")
			if(src.beatkira)
				countlol+=1
				src<<output("<b>     Kira, Izuru: [beatkira]","statgrid:1,[countlol]")
			if(src.beatikkaku)
				countlol+=1
				src<<output("<b>     Madarame, Ikkaku: [src.beatikkaku]","statgrid:1,[countlol]")
			if(src.beattoushirou)
				countlol+=1
				src<<output("<b>     Hitsugaya, Toushirou: [beattoushirou]","statgrid:1,[countlol]")
			if(src.beatgin)
				countlol+=1
				src<<output("<b>     Ichimaru, Gin: [beatgin]","statgrid:1,[countlol]")
			if(src.beatbyakuya)
				countlol+=1
				src<<output("<b>     Kuchiki, Byakuya: [beatbyakuya]","statgrid:1,[countlol]")
			if(src.beatukitake)
				countlol+=1
				src<<output("<b>     Ukitake, Juushirou: [beatukitake]","statgrid:1,[countlol]")
			if(src.beatkenpachi)
				countlol+=1
				src<<output("<b>     Zaraki, Kenpachi: [beatkenpachi]","statgrid:1,[countlol]")
			if(src.ISshinigami)
				countlol+=1
				src<<output("<b>Wandering Souls Captured: [src.souls]","statgrid:1,[countlol]")
			if(src.IShollow)
				countlol+=1
				src<<output("<b>Wandering Souls Devoured: [src.souls]","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>NPCs Talked To: [src.npctalks]","statgrid:1,[countlol]")
		if(src.viewstat==2||src.viewstat==4)
			countlol++
			src<<output("<b>Power: [src.purchasepower?"Open":"Closed"]--([src.power]/3)","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Speed: [src.purchasespeed?"Open":"Closed"]--([src.speed]/3)","statgrid:1,[countlol]")
			countlol+=1
			src<<output("<b>Ability: [src.purchaseability?"Open":"Closed"]--([src.ability]/3)","statgrid:1,[countlol]")
			countlol+=1
			if(src.ISweaponist)
				var/wamount=0
				if(src.hasclothes["fightinggloves"]==1) wamount++
				if(src.hasclothes["kendo"]==1) wamount++
				if(src.hasclothes["jintabat"]==1) wamount++
				if(src.hasclothes["kanonjicane"]==1) wamount++
				if(src.hasclothes["ururugun"]==1) wamount++
				if(src.hasclothes["soccerball"]==1) wamount++
				src<<output("<b>Weapons([wamount]/6):","statgrid:1,[countlol]")
				if(src.hasclothes["jintabat"]==1)
					countlol+=1
					src<<output("<b>     Jinta Bat[src.wearingclothes["jintabat"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
				if(src.hasclothes["ururugun"]==1)
					countlol+=1
					src<<output("<b>     Ururu Gun[src.wearingclothes["ururugun"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
				if(src.hasclothes["soccerball"]==1)
					countlol+=1
					src<<output("<b>     Soccer Ball[src.wearingclothes["soccerball"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
				if(src.hasclothes["kanonjicane"]==1)
					countlol+=1
					src<<output("<b>     Kanonji Cane[src.wearingclothes["kanonjicane"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
				if(src.hasclothes["kendo"]==1)
					countlol+=1
					src<<output("<b>     Kendo Sword[src.wearingclothes["kendo"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
				if(src.hasclothes["fightinggloves"]==1)
					countlol+=1
					src<<output("<b>     Fighting Gloves[src.wearingclothes["fightinggloves"]==1?" (Equipped)":""]","statgrid:1,[countlol]")
			else src<<output("<b>Technique Masteries:","statgrid:1,[countlol]")
			if(src.Lshunkou)
				countlol+=1
				src<<output("<b>     Shunkou([src.shunkouM]%)","statgrid:1,[countlol]")
			if(src.Lshakkahou)
				countlol+=1
				src<<output("<b>     Shakkahou([src.shakkahouM]%)","statgrid:1,[countlol]")
			if(src.Lbyakurai)
				countlol+=1
				src<<output("<b>     Byakurai([src.byakuraiM]%)","statgrid:1,[countlol]")
			if(src.Lsoukatsui)
				countlol+=1
				src<<output("<b>     Soukatsui([src.soukatsuiM]%)","statgrid:1,[countlol]")
			if(src.Lrikujoukourou)
				countlol+=1
				src<<output("<b>     Rikujoukourou([src.rikujoukourouM]%)","statgrid:1,[countlol]")
			if(src.Lraikouhou)
				countlol+=1
				src<<output("<b>     Raikouhou([src.raikouhouM]%)","statgrid:1,[countlol]")
			if(src.Lssoukatsui)
				countlol+=1
				src<<output("<b>     Soren Soukatsui([src.ssoukatsuiM]%)","statgrid:1,[countlol]")
			if(src.Lhaien)
				countlol+=1
				src<<output("<b>     Haien([src.haienM]%)","statgrid:1,[countlol]")
			if(src.Lenkosen)
				countlol+=1
				src<<output("<b>     Enkosen([src.enkosenM]%)","statgrid:1,[countlol]")
			if(src.Lheal)
				countlol+=1
				src<<output("<b>     Healing([src.healM]%)","statgrid:1,[countlol]")
			if(src.Lkurohitsugi)
				countlol+=1
				src<<output("<b>     Kuro Hitsugi([src.kurohitsugiM]%)","statgrid:1,[countlol]")
			if(src.Larrow)
				countlol+=1
				src<<output("<b>     Bow Mastery:([src.arrowM]%)","statgrid:1,[countlol]")
			if(src.Lkesshun)
				countlol+=1
				src<<output("<b>     Santen Kesshun Mastery:([src.kesshunM]%)","statgrid:1,[countlol]")
				if(src.Lzanshun)
					countlol+=1
					src<<output("<b>     Kouten Zanshun Mastery:([src.zanshunM]%)","statgrid:1,[countlol]")
				if(src.Lkisshun)
					countlol+=1
					src<<output("<b>     Souten Kisshun Mastery:([src.kisshunM]%)","statgrid:1,[countlol]")
			if(src.Lblast&&src.ISsado)
				countlol+=1
				src<<output("<b>     Blast:([src.blastM]%)","statgrid:1,[countlol]")
				if(src.Ldirecto)
					countlol+=1
					src<<output("<b>     El Directo Mastery:([src.directoM]%)","statgrid:1,[countlol]")
			if(src.Lhiren&&src.ISshinigami||src.Lhiren&&src.ISinoue||src.Lhiren&&src.ISsado||src.Lhiren&&src.ISweaponist)
				countlol+=1
				src<<output("<b>     Shunpo Mastery:([src.shunpoM]%)","statgrid:1,[countlol]")
			if(src.Lhiren&&src.ISquincy)
				countlol+=1
				src<<output("<b>     Hirenkyaku Mastery:([src.shunpoM]%)","statgrid:1,[countlol]")
			if(src.Lhiren&&src.IShollow)
				countlol+=1
				src<<output("<b>     Sonido Mastery:([src.shunpoM]%)","statgrid:1,[countlol]")
			if(src.hasShikai&&src.IShollow)
				countlol+=1
				src<<output("<b>     [src.shikaiclass] Shikai Mastery:([src.shikaiM]%)","statgrid:1,[countlol]")
			if(src.hasclothes["sanrei"]==1&&src.wearingclothes["sanrei"]==1)
				countlol+=1
				src<<output("<b>     Sanrei Mastery:([src.sanreiM]%)","statgrid:1,[countlol]")
			if(src.hasShikai&&src.gottonshikai&&!src.kenpachi)
				countlol+=1
				src<<output("<b>     [src.shikaiclass] Shikai Mastery:([src.shikaiM]%)","statgrid:1,[countlol]")
			if(src.hasBankai&&src.gottonshikai&&!src.kenpachi)
				countlol+=1
				src<<output("<b>     Bankai Mastery:([src.bankaiM]%)","statgrid:1,[countlol]")
		winset(src,"statwin.statgrid","cells=1x[countlol]")
mob/proc
	Regeneration()
		set background=1
		if(!src.regenerating&&!beingpunished&&!src.inyoruichichallenge&&src.realplayer)
			src.regenerating=1
			spawn while(1)
				if(src)
					var/stampercent=round(src.stam*100/src.Mstam)
					if(src.poisoned||src.poisoned2||src.inyoruichichallenge)
						src.momentum=110-stampercent
						if(src.viewstat!=5&&src.viewstat!=3) src.Stats2()
						src.regenerating=0
						break
					if(src.reiryoku<=0) src.reiryoku=1
					if(src.stam<=0) src.stam=1
					if(src.wound>100) src.wound=100
					if(src.stam<src.Mstam)
						if((stampercent+src.wound)<=100)
							if((src.ISinoue&&src.fairystam&&src.inrelease)||(src.isarrancar&&src.arrancartype=="regenative")||((src.mask==2||src.mask==5)&&src.invaizard)||(src.ulqregen&&src.inshikai))
								if((src.ulqregen&&src.inshikai)) src.stamregen=round(src.Mstam/(src.ability==3?300:src.ability==2?325:src.ability==1?350:src.ability==0?375:375))
								else
									src.stamregen=round(src.Mstam/550)
							else
								if(src.finalform) src.stamregen=round(src.Mstam/1000)
								else
									if(src.Mstam<750) src.stamregen=1
									else src.stamregen=round(src.Mstam/750)
							src.stam+=stamregen
						else
							src.regenerating=0
							if(src.stam>src.Mstam)src.stam=src.Mstam
							if(src.wound<=0) src.wound=0
							break
						if(src.reiryoku<src.Mreiryoku&&(src.ISinoue&&src.fairyreiatsu&&src.inrelease)||((src.mask==4||src.mask==5)&&src.invaizard))
							src.reirregen=round(src.Mreiryoku/700)
							src.reiryoku+=reirregen
						else
							if(src.reiryoku<src.Mreiryoku)
								if(src.Mreiryoku<900) src.reirregen=1
								else src.reirregen=round(src.Mreiryoku/900)
								src.reiryoku+=reirregen
						if(src.wound>0)
							if(src.isarrancar&&src.arrancartype=="regenative")
								if(prob(5)) src.wound-=1
							else
								if(prob(1)) src.wound-=1
						if(!src.spawnedbar)
							winset(src,"mhealth","value=[stampercent]")
							var/reiryoku1=round(src.reiryoku*100/src.Mreiryoku)
							winset(src,"mreiryoku","value=[reiryoku1]")
							winset(src,"mwound","value=[src.wound]")
							winset(src,"mfatigue","value=[src.fatigue]")
							src.spawnedbar=1
							spawn(5) if(src) src.spawnedbar=0
						src.momentum=110-stampercent
						if(src.maxexp>500)
							if(schooltime&&src.inseat) src.exp+=rand(4,7)
							else src.exp+=rand(0,1)
						else
							if(schooltime&&src.inseat) src.exp+=rand(5,9)
							else src.exp+=rand(1,5)
						if(src.exp>=src.maxexp) spawn() src.LevelUp()
						if(src.viewstat!=5) spawn() src.Stats2()
					else
						src.regenerating=0
						if(src.stam>src.Mstam)src.stam=src.Mstam
						if(src.wound<=0) src.wound=0
						break
					if(src.knockedout)
						src.regenerating=0
						if(src.stam>src.Mstam)src.stam=src.Mstam
						if(src.wound<=0) src.wound=0
						break
				else break
				sleep(10)
	MakeCaptain()
		if(src.ISshinigami&&!src.representative&&!src.captain)
			var/count=0
			for(var/mob/M in players) if(M.captain&&M.squadnum==src.squadnum) count++
			if(!count)
				src.hasclothes["cap"]=1
				src.captain=1
				src.fukutaichou=0
				src.hasclothes["armband"]=0
				src.Seat=1
				src.overlays-='armband.dmi'
				src.overlays-='armband.dmi'
				src.overlays-='captainsuit.dmi'
				src.overlays-='captainsuit2.dmi'
				src.overlays-='captainsuit3.dmi'
				src.overlays-='CaptainSuit Sleeved.dmi'
				src.overlays-='CaptainSuit Sleeved.dmi'
				world<<"<font size=2><font color=blue>[src] has been appointed Captain of Squad [src.squadnum]!"
			else src<<"Attempted to give captainship and failed, apparently someone else in this world is captain of that squad already."
	TakeCaptain()
		if(src.realplayer&&src.captain)
			src.captain=0
			src.overlays -= 'captainsuit.dmi'
			src.overlays -= 'captainsuit2.dmi'
			src.overlays -= 'captainsuit3.dmi'
			src.overlays -= 'CaptainSuit Sleeved.dmi'
			src.wearingclothes["cap1"]=0
			src.hasclothes["cap"]=0
mob/proc/LevelUp()
	set background=1
	if(src&&src.realplayer&&!src.lvlupdly)
		src.lvlupdly=1
		spawn(20) if(src) src.lvlupdly=0
		if(src.wearingclothes["trainee"]==1&&src.hasclothes["trainee"]==0) src.wearingclothes["trainee"]=0
		if(src.Lsheath&&src.ichigo) src.hasclothes["sheath"]=0
		if(!src.Lsheath&&src.hasclothes["sheath"]==1) src.Lsheath=1
		if(!src.Lsheath&&src.isarrancar||!src.Lsheath&&src.ISshinigami)
			if(src.hasclothes["sheath"]==0)
				src.hasclothes["sheath"]=1
				src.Lsheath=1
		if(!src.Lcape&&src.representative&&src.hasclothes["cape"]==1) src.Lcape=1
		if(!src.Lcape&&src.representative)
			if(src.hasclothes["cape"]==0)
				src.hasclothes["cape"]=1
				src.Lcape=1
		if(!src.Lespada&&src.isarrancar&&hasShikai&&src.hasclothes["espada"]==1) src.Lespada=1
		if(!src.Lespada&&src.isarrancar&&hasShikai)
			if(src.hasclothes["espada"]==0)
				src.hasclothes["espada"]=1
				src.Lespada=1
		if(src.level>=150||src.died||src.IShollow||src.ISsado||src.ISinoue||src.ISshinigami||src.ISquincy) src.see_invisible=1
		if(src.ISshinigami&&!src.gigai||src.IShollow) src.invisibility=1
		if(src.gigai) src.invisibility=0
		if(!src.scoring)
			src.scoring=1
			spawn() src.scoreup()
		if(src.exp>=src.maxexp)
			if(src.exp>src.maxexp)
				var/difference=src.exp-src.maxexp
				src.exp=difference
			else src.exp=0
			var/emath=(src.maxexp<10000?1.07:src.maxexp>=10000&&src.maxexp<=20000?1.06:src.maxexp>=20001&&src.maxexp<=30000?1.05:src.maxexp>=30001&&src.maxexp<=40000?1.04:src.maxexp>=40001&&src.maxexp<=50000?1.03:src.maxexp>=50001&&src.maxexp<=200000?1.02:1.01)
			src.maxexp=round(src.maxexp*emath)
			if(src.inbankai&&src.bankaiM<100) switch(rand(1,4)) if(1) src.bankaiM+=1
			if(src.inshikai&&src.shikaiM<100) switch(rand(1,4)) if(1) src.shikaiM+=1
			src.powerups+=1
			src.level=round(src.powerups*6.5)
			src.Mstam=round(1000+src.Mdefense+(src.powerups*130))
			if(src.Mstam<1000) src.Mstam=1000
			src.Mreiatsu+=10
			src.Mstrength+=10
			src.Mdefense+=10
			src.Mreiryoku+=10
			src.battlelevel+=20
			src.skillpoints+=4
			if(src.strength<src.Mstrength) src.strength=src.Mstrength
			if(src.defense<src.Mdefense) src.defense=src.Mdefense
			if(src.reiryoku<src.Mreiryoku) src.reiryoku=src.Mreiryoku
			if(src.reiatsu<src.Mreiatsu) src.reiatsu=src.Mreiatsu
			if(src.inshunkou&&src.shunkouM<100) src.shunkouM+=rand(0,1)
			src<<"<font color=green><b>Power Up!"
			spawn() src.LvlUp()
		if(src.ISshinigami&&src.Position=="Shinigami"&&src.level>=src.shikaiexpected&&src.certify1&&src.souls>=50&&!src.gottonshikai&&!src.popup2)
			src.popup2=1
			var/pickedshikai=""
			if(src.key=="Genjuro"||src.key=="Arroniro Arulueri")
				switch(alert(src,"AKU SPECIALTY: Want the Komamura shikai? Tell no one you get to choose rofl",,"Yes","No"))
					if("Yes") pickedshikai="Komamura, Sajin"
			if(src.key=="Jake6969OhSoFine"||src.key=="Calculator")
				switch(alert(src,"GOUKEI SPECIALTY: Want the Kenpachi type OR Byakuya? Tell no one you get to choose rofl",,"Kenpachi","Byakuya","Nah RANDOM"))
					if("Kenpachi") pickedshikai="Zaraki, Kenpachi"
					if("Byakuya") pickedshikai="Kuchiki, Byakuya"
			if(src.key=="Gollum321"||src.key=="ABK")
				switch(alert(src,"ABK SPECIALTY: Want the Shunsui type OR Toushirou? Tell no one you get to choose rofl",,"Shunsui","Toushirou","Nah RANDOM"))
					if("Shunsui") pickedshikai="Kyouraku, Shunsui"
					if("Toushirou") pickedshikai="Hitsugaya, Toushirou"
			if(src.key=="Zander7878")
				switch(alert(src,"YOND SPECIALTY: Want the Ikkaku type OR Ichigo? Tell no one you get to choose rofl",,"Ikkaku","Ichigo","Nah RANDOM"))
					if("Ikkaku") pickedshikai="Madarame, Ikkaku"
					if("Ichigo") pickedshikai="Kurosaki, Ichigo"
			if(src.key=="DRWarrior")
				switch(alert(src,"DR SPECIALTY: Want the Urahara type? Tell no one you get to choose rofl",,"Yes","No"))
					if("Yes") pickedshikai="Urahara, Kisuke"
			if(!pickedshikai)
				var/minshikai=min(renji1,ichigo1,tousen1,kenpachi1,gin1,hinamori1,toushirou1,byakuya1,ichinose1,urahara1,mayuri1,ikkaku1,yumichika1,komamura1,jiroubou1,rukia1,shunsui1,kaien1,kira1,jakka1,ukitake1)
				var/list/ashikais=list()
				if(renji1==minshikai) ashikais+="Abarai, Renji"
				if(ichigo1==minshikai) ashikais+="Kurosaki, Ichigo"
				if(tousen1==minshikai) ashikais+="Kaname, Tousen"
				if(kenpachi1==minshikai) ashikais+="Zaraki, Kenpachi"
				if(gin1==minshikai) ashikais+="Ichimaru, Gin"
				if(hinamori1==minshikai) ashikais+="Momo, Hinamori"
				if(toushirou1==minshikai) ashikais+="Hitsugaya, Toushirou"
				if(byakuya1==minshikai) ashikais+="Kuchiki, Byakuya"
				if(ichinose1==minshikai) ashikais+="Ichinose, Maki"
				if(urahara1==minshikai) ashikais+="Urahara, Kisuke"
				if(mayuri1==minshikai) ashikais+="Kurotsuchi, Mayuri"
				if(ikkaku1==minshikai) ashikais+="Madarame, Ikkaku"
				if(yumichika1==minshikai) ashikais+="Ayasegawa, Yumichika"
				if(komamura1==minshikai) ashikais+="Komamura, Sajin"
				if(jiroubou1==minshikai) ashikais+="Jiroubou, Ikkanzaka"
				if(rukia1==minshikai) ashikais+="Kuchiki, Rukia"
				if(shunsui1==minshikai) ashikais+="Kyouraku, Shunsui"
				if(kaien1==minshikai) ashikais+="Shiba, Kaien"
				if(kira1==minshikai) ashikais+="Kira, Izuru"
				if(jakka1==minshikai) ashikais+="Yamamoto Shigekuni Genryuusai"
				if(ukitake1==minshikai) ashikais+="Jyuushirou, Ukitake"
				pickedshikai=pick(ashikais)
			switch(pickedshikai)
				if("Hitsugaya, Toushirou")
					toushirou1++
					src.toushirou=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Toushirou
				if("Urahara, Kisuke")
					urahara1++
					src.urahara=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Urahara
				if("Ichimaru, Gin")
					gin1++
					src.gin=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/Gin
				if("Ayasegawa, Yumichika")
					yumichika1++
					src.yumichika=1
					src.shikaiclass="Ability"
				if("Abarai, Renji")
					renji1++
					src.renji=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Renji
				if("Komamura, Sajin")
					komamura1++
					src.komamura=1
					src.shikaiclass="Power"
					src.verbs+=/mob/Shikai/verb/Komamura
				if("Ichinose, Maki")
					ichinose1++
					src.ichinose=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/Ichinose1
				if("Kira, Izuru")
					kira1++
					src.kira=1
					src.shikaiclass="Speed"
				if("Kurotsuchi, Mayuri")
					mayuri1++
					src.mayuri=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Mayuri
				if("Zaraki, Kenpachi")
					kenpachi1++
					src.kenpachi=1
					src.shikaiclass="Power"
					src.hasclothes["eyepatch"]=1
					src.shikaiM=100
					src.verbs+=/mob/Kenpachi/verb/ReleaseOne
				if("Madarame, Ikkaku")
					ikkaku1++
					src.ikkaku=1
					src.shikaiclass="Power"
				if("Jiroubou, Ikkanzaka")
					jiroubou1++
					src.jiroubou=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Jiroubou
				if("Kaname, Tousen")
					tousen1++
					src.tousen=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/tousen1
				if("Kyouraku, Shunsui")
					shunsui1++
					src.shunsui=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/Shunsui
				if("Shiba, Kaien")
					kaien1++
					src.kaien=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/Kaien
				if("Kuchiki, Rukia")
					rukia1++
					src.rukia=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Rukia
				if("Jyuushirou, Ukitake")
					ukitake1++
					src.ukitake=1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/ukitake
				if("Yamamoto Shigekuni Genryuusai")
					jakka1++
					src.jakka=1
					src.shikaiclass="Power"
					src.verbs+=/mob/Shikai/verb/Jakka
				if("Kuchiki, Byakuya")
					byakuya1++
					src.byakuya=1
					src.shikaiclass="Speed"
					src.verbs+=/mob/Shikai/verb/Byakuya
				if("Momo, Hinamori")
					hinamori1++
					src.hinamori=1
					src.shikaiclass="Power"
					src.verbs+=/mob/Shikai/verb/Hinamori
				if("Kurosaki, Ichigo")
					ichigo1++
					src.ichigo=1
					src.shikaiclass="Power"
					src.hasclothes["zanpakutou"]=0
					src.hasclothes["zanpakutouzangetsu"]=1
					src.verbs+=/mob/Shikai/verb/Ichigo
					src.overlays -= 'toush.dmi'
					src.overlays -= 'reg.dmi'
					src.overlays -= 'fong.dmi'
					src.overlays -= 'toushL.dmi'
					src.overlays -= 'regL.dmi'
					src.overlays -= 'fongL.dmi'
					src.overlays -= 'Zanpaktou.dmi'
			if(!src.ichigo&&!src.kenpachi&&!src.byakuya) src.verbs+=/mob/Shikai/verb/BaseShikai
			src<<"You have attained a shikai similar to that of [pickedshikai]!"
			if(src.shikaiclass=="Power") src.purchasepower=1
			if(src.shikaiclass=="Speed") src.purchasespeed=1
			if(src.shikaiclass=="Ability") src.purchaseability=1
			src.gottonshikai=1
			src.popup2=0
			src.Savemob()
			BanSave()
		if(src.gottonshikai&&!src.hasBankai&&src.wieldingsword&&src.hasShikai&&src.shikaiM>=100&&src.ISshinigami&&src.level>=src.bankaiexpected&&src.certify2&&src.souls>=100)
			if(src.ikkaku)
				src.verbs+=/mob/Bankai/verb/Sword_Throw
				src.verbs+=/mob/Bankai/verb/Sword_Spin
			if(src.mayuri)
				src.verbs+=/mob/Bankai/verb/Poison_Gas
				src.verbs+=/mob/Bankai/verb/Poison_Swords
			if(src.ichinose) src.verbs+=/mob/Bankai/verb/Ichibankai
			if(src.byakuya) src.verbs+=/mob/Bankai/verb/Kageyoshi
			if(src.yumichika) src.verbs +=/mob/Bankai/verb/Yumichika
			if(src.kira) src.verbs +=/mob/Bankai/verb/Kira
			if(!src.kenpachi) src.verbs+=/mob/Bankai/verb/BaseBankai
			src.hasBankai=1
			if(!src.kenpachi) src<<"[src.swordname] has taught you the extent of Bankai!"
			else src<<"You have learned to tap into your hidden reiatsu!"
		if(!src.popup&&!src.hasShikai&&src.gottonshikai)
			src.popup=1
			spawn()
				naming1
					var/Name = input(src,"What do you want your zanpakutou's name to be?","Name",src.swordname)
					removeBreaks(Name)
					var/list/L
					L = list("size=","<big","/",".",",",";",":","+","`","~","!","@","$","%","^","&","*","(",")")
					for(var/H in L) if(findtextEx(Name,H))
						alert("No obscene characters (ascii included)!")
						goto naming1
					if(length(Name) >= 2&&length(Name) <= 10000) src.swordname = Name
					else
						alert("The length needs to change.")
						goto naming1
				naming2
					var/Name1 = input(src,"What do you want your zanpakutou's cry to be? ---EXAMPLE---: The Howl in Howl, Zabimaru, Is the sword cry. No profanity allowed.","Name",src.swordcry)
					removeBreaks(Name1)
					var/list/L
					L = list("size=","<big","/",".",",",";",":","+","`","~","!","@","$","%","^","&","*","(",")")
					for(var/H in L) if(findtextEx(Name1,H))
						alert("No obscene characters (ascii included)!")
						goto naming2
					if(length(Name1) >= 2&&length(Name1) <= 10000) src.swordcry = Name1
					else
						alert("The length needs to change.")
						goto naming2
				src.popup=0
				src.hasShikai=1
		if(!src.popup&&!src.died&&!src.ISshinigami&&!src.ISweaponist&&!src.ISquincy&&!src.IShollow&&src.Position=="Human"&&src.level>=150&&!src.ISsado&&!src.ISinoue&&!src.neutral&&src.certify1&&!src.shadowsparring)
			src.popup=1
			switch(input(src,"You have trained as a normal Human to the point you can develop your spirital energy into your own power.","Class") in list ("Sado, Yasutora Style","Inoue, Orihime Style","Weaponist","None"))
				if("Sado, Yasutora Style") if(!src.died)
					src.ISsado=1
					src.race_identity="Sado"
					src<<"Colorize your arm transformation!"
					spawn()
						var/color = input(usr) as color
						ASSERT(usr)
						usr.color_arm = color
					src.purchasepower=1
					src.popup=0
				if("Inoue, Orihime Style") if(!src.died&&!src.ISsado&&!src.ISinoue&&!src.ISweaponist&&!src.ISquincy)
					src.ISinoue=1
					src.race_identity="Inoue"
					src.purchaseability=1
					src.popup=0
				if("None") if(!src.died)
					src.neutral=1
					src.popup=0
				if("Weaponist") if(!src.died&&!src.ISsado&&!src.ISinoue&&!src.ISweaponist&&!src.ISquincy)
					src.ISweaponist=1
					src.race_identity="Weaponist"
					src.weaponistchecker=1
					src.purchasecritical=1
					src<<"<b><font color=yellow>BLN Help: Your first weapon can be located at Uraharas, all six weapons are hidden around the game, have fun!"
					if(src.gender=="male")
						if(src.icon=='BLN Base.dmi') src.icon='Shinigami Base.dmi'
						if(src.icon=='BLN Base Tan.dmi') src.icon='Shinigami Base Tan.dmi'
						if(src.icon=='BLN Base Black.dmi') src.icon='Shinigami Base Black.dmi'
					else
						if(src.gender=="female")
							if(src.icon=='BLN Fem Base.dmi') src.icon='ShinigamiFem Base.dmi'
							if(src.icon=='BLN Fem Tan.dmi') src.icon='ShinigamiFem Tan.dmi'
							if(src.icon=='BLN Fem Black.dmi') src.icon='ShinigamiFem Black.dmi'
						else
							if(src.icon=='BLN Base.dmi') src.icon='Shinigami Base.dmi'
							if(src.icon=='BLN Base Tan.dmi') src.icon='Shinigami Base Tan.dmi'
							if(src.icon=='BLN Base Black.dmi') src.icon='Shinigami Base Black.dmi'
					src.popup=0
					src.Savemob()
		if(src.ISinoue&&src.level>=200&&!src.Lkesshun)
			src<<"You have learned Saten Kesshun"
			src.verbs+=/mob/orihime/verb/Kesshun
			src.Lkesshun=1
		if(src.IShollow&&!src.Ldevour&&!src.temphollow)
			src.verbs+=/mob/hollow/verb/Devour
			src.Ldevour=1
		if(src.byakuya&&src.bankaiM>=100&&!src.Lsenkei&&src.certify2)
			src.verbs+=/mob/Bankai/verb/Senkei
			src.Lsenkei=1
			src<<"You've unlocked a new power within your Zanpakutou."
		if(src.kaien&&src.hasBankai&&!src.Lstream)
			src.verbs+=/mob/Bankai/verb/Kaien2
			src.Lstream=1
			src<<"You've unlocked a new power within your Zanpakutou."
		if(src.kaien&&src.hasShikai&&!src.Lkaientoggle)
			src.verbs+=/mob/Shikai/verb/Kaien3
			src.Lkaientoggle=1
		if(src.ISsado&&src.level>=200&&!src.Lblast)
			src<<"You have learned to shoot a giant blast."
			src.verbs+=/mob/sado/verb/Blast
			src.Lblast=1
		if(src.isarrancar&&src.arrancartype=="none") switch(input(src,"Destructive: Your zanpakutou gives you a never changing 1.3x strength multiplier upon wielding. Regenative: You regenerate faster than most beings.","Arrancar Type") in list ("Destructive","Regenative"))
			if("Destructive")
				src<<"You have chosen the destructive path, allowing your zanpakutou to give you a 1.3x strength boost upon wielding."
				src.arrancartype="destructive"
			if("Regenative")
				src<<"You have chosen the regenative path, allowing you to regenerate health faster than most."
				src.arrancartype="regenative"
		if(src.squadnum!="2"&&src.ISshinigami&&src.insquad2)
			src.insquad2=0
			src.hasclothes["shinigami"]=1
			src.overlays -= 'uniform1.dmi'
			src.overlays -= 'uniform2.dmi'
			src.Lshunkou=0
			src.hasclothes["ninja"]=0
			src.verbs-=/mob/kidou/verb/Shunkou
			src<<"Upon leaving squad two you have lost the ninja suit and your super shunpo/shunkou also gaining your old shinigami suit."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum=="2"&&src.ISshinigami&&!src.insquad2)
			src.insquad2=1
			src.hasclothes["ninja"]=1
			src.overlays -= 'shinigamisuit.dmi'
			src.overlays -= 'shinigamisuit.dmi'
			src.overlays -= 'shinigamisuit1.dmi'
			src.overlays -= 'shinigamisuit1.dmi'
			src.overlays -= 'shinigamisuitfem.dmi'
			src.overlays -= 'shinigamisuitfem2.dmi'
			src.hasclothes["shinigami"]=0
			src.wearingclothes["shinigami1"]=0
			src.wearingclothes["shinigami2"]=0
			src.wearingclothes["shinigami3"]=0
			src.wearingclothes["shinigami4"]=0
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon joining squad two you have attained a Ninja suit in exchange for your normal shinigami suit, Shunkou, and your shunpo now has a chance to teleport you as if you're using combat shunpo when hit by a projectilE."
		if(src.squadnum=="2"&&src.ISshinigami&&src.insquad2&&!src.Lshunkou)
			src.verbs+=/mob/kidou/verb/Shunkou
			src.Lshunkou=1
		if(src.squadnum!="12"&&src.ISshinigami&&src.hasclothes["labcoat"]==1)
			src.hasclothes["labcoat"]=0
			src.wearingclothes["labcoat"]=0
			src.overlays -= 'labcoat.dmi'
			src<<"Upon leaving squad 12 you have lost the lab coat."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum=="12"&&src.ISshinigami&&src.hasclothes["labcoat"]==0)
			src.hasclothes["labcoat"]=1
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon joining squad two you have attained a lab coat, which means you have access to the squad 12 house which is complete with a super computer to view activity on earth and gadgets that can be used in combat."
		if(src.squadnum=="4"&&src.ISshinigami&&!src.Lheal)
			src.Lheal=1
			src.verbs+=/mob/kidou/verb/HealKidou
			for(var/obj/huds/healH/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			src<<"Upon joining squad four you have inherited a healing Kidou, the higher your ability the better the healing. Cannot heal yourself. Your squad house holds performance enhancing pills that can drastically amp your stats, but be warned, it comes with a side-effect."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum!="4"&&src.ISshinigami&&src.Lheal)
			src.Lheal=0
			src.verbs-=/mob/kidou/verb/HealKidou
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon leaving squad four you have lost your healing ability."
		if(src.squadnum=="5"&&src.ISshinigami&&!src.Lenkosen)
			src.verbs+=/mob/kidou/verb/Enkosen
			src.Lenkosen=1
			for(var/obj/huds/enkH/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			src<<"Upon joining squad five you have inherited a defending Kidou.."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum!="5"&&src.ISshinigami&&src.Lenkosen)
			src.verbs-=/mob/kidou/verb/Enkosen
			src.Lenkosen=0
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon leaving squad five you have lost your defending kidou."
		if(src.squadnum=="5"&&src.ISshinigami&&!src.Lssoukatsui)
			src.verbs+=/mob/kidou/verb/SorenSoukatsui
			src.Lssoukatsui=1
			for(var/obj/huds/sorensoukatsuiH/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			src<<"Upon joining squad five you have inherited Soren Soukatsui."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum!="5"&&src.ISshinigami&&src.Lssoukatsui)
			src.verbs-=/mob/kidou/verb/SorenSoukatsui
			src.Lssoukatsui=0
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon leaving squad five you have lost your Soren Soukatsui."
		if(src.squadnum=="5"&&src.ISshinigami&&!src.Lhaien)
			src.verbs+=/mob/kidou/verb/Haien
			src.Lhaien=1
			for(var/obj/huds/haienH/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			src<<"Upon joining squad five you have inherited Haien."
			var/mob/standard/M = src
			M.refresh()
		if(src.squadnum!="5"&&src.ISshinigami&&src.Lhaien)
			src.verbs-=/mob/kidou/verb/Haien
			src.Lhaien=0
			var/mob/standard/M = src
			M.refresh()
			src<<"Upon leaving squad five you have lost your Haien."
		if(src.renji&&src.level>=1100&&!src.Lblast&&src.hasBankai)
			src<<"You have learned to shoot a blast using bankai."
			src.verbs+=/mob/Bankai/verb/Renji2
			src.Lblast=1
		if(src.byakuya&&src.shikaiM>=100&&!src.Lcustom)
			src<<"You have learned how to manipulate your petals further."
			src.verbs+=/mob/Shikai/verb/Record_Positioning
			src.verbs+=/mob/Shikai/verb/Play_Positioning
			src.Lcustom=1
		if(src.ISshinigami&&src.ichinose&&src.shikaiM>=60&&!src.Lterasu)
			src<<"[src.swordname] has taught you Terasu."
			src.verbs+=/mob/Shikai/verb/Ichinose2
			src.Lterasu=1
		if(src.ISweaponist&&!src.Lrage&&src.level>=1000&&src.certify2)
			src<<"You have acquired this insane rage, it pumps your adrenaline to the max, powering you up insanely."
			src.verbs+=/mob/Weaponist/verb/Rage
			src.Lrage=1
		if(src.ISshinigami&&src.ukitake&&!src.Lwatertornado&&src.hasBankai)
			src<<"[src.swordname] has taught you Maximum Return Fire."
			src.verbs+=/mob/Bankai/verb/ukitake3
			src.Lwatertornado=1
		if(src.ISsado&&src.level>=550&&src.blastM>=100&&!src.sadoarmtwo&&src.certify1)
			src<<"Your right arm has acuired a new form."
			src.sadoarmtwo=1
			src.verbs+=/mob/sado/verb/Directo
			src.Ldirecto=1
		if(src.ISquincy&&src.arrowM>=100&&!src.Lstrafe)
			src.verbs+=/mob/kidou/verb/Strafe
			src.Lstrafe=1
		if(src.toushirou&&src.bankaiM>=100&&!src.Lhyourou)
			src.verbs+=/mob/Bankai/verb/Toushirou2
			src<<"You acquire the technique, Sennen Hyourou."
			src.Lhyourou=1
		if(src.ISquincy&&src.hasusedsanrei>=2&&!src.Ltubes&&src.certify2)
			src<<"You have acquired usage of the Silver Tubes.."
			src.Ltubes=1
			src.verbs+=/mob/kidou/verb/Silver_Tubes
		if(src.ulquiorra&&src.IShollow&&!src.Lulqregen&&src.shikaiM>=100)
			src<<"You have acquired a regeneration ability."
			src.Lulqregen=1
			src.verbs+=/mob/Shikai/verb/Ulquiorra2
		if(src.ISquincy&&src.hasusedsanrei>=1&&!src.Lseeleschneider&&src.certify2&&src.level>=400)
			src<<"You have acquired usage of Seele Schneider, you can restock at Ishida, you hold ten arrows."
			src.Lseeleschneider=1
			src.seeleschneider=10
			src.verbs+=/mob/kidou/verb/Seele_Schneider
		if(src.ISweaponist&&src.level>=500&&src.certify2&&!src.Lkanon)
			src<<"You have attained some sort of spiritual techniquE."
			src.verbs+=/mob/kidou/verb/Kanonji
			src.Lkanon=1
		if(src.ISsado&&src.level>=850&&src.directoM>=100&&src.sadoarmtwo&&src.certify1&&!src.Lshieldarm)
			src<<"Your right arm has acuired a new form."
			src.Lshieldarm=1
		if(!src.Lreirelease&&src.level>=150)
			if(src.IShollow&&src.isarrancar&&!src.temphollow)
				src<<"You have realized your ability to aid your fatigue and strength through reiatsu."
				src.Lreirelease=1
				src.verbs+=/mob/pressure/verb/ReleasePressure
				src.verbs+=/mob/pressure/verb/Aura_Color
			else if(!src.IShollow)
				src<<"You have realized your ability to aid your fatigue and strength through reiatsu."
				src.Lreirelease=1
				src.verbs+=/mob/pressure/verb/ReleasePressure
				src.verbs+=/mob/pressure/verb/Aura_Color
		if(!src.Lcompress&&src.level>=100)
			src.verbs+=/mob/pressure/verb/ReiatsuSurpress
			src.Lcompress=1
			src<<"You have learned how to compress your reiryoku and use it to mend wounds in exchange for fatigue."
		if(src.ISinoue&&src.kesshunM>=100&&src.level>=250&&!src.Lzanshun)
			src<<"You have learned Kouten Zanshun"
			src.verbs+=/mob/orihime/verb/Zanshun
			src.Lzanshun=1
		if((src.ISinoue||src.ISsado||src.ISquincy||src.ISshinigami||src.IShollow||src.ISweaponist)&&src.level>=350&&!src.Lparry)
			src<<"You have learned to parry hits, this takes some skill and timing to use, basically you're invulnerable for .3 seconds."
			src.verbs+=/mob/intermediate/verb/Parry
			src.Lparry=1
		if(src.ISinoue&&src.zanshunM>=100&&src.level>=300&&!src.Lkisshun)
			src<<"You have learned Souten Kisshun"
			src.verbs+=/mob/orihime/verb/Kisshun
			src.Lkisshun=1
		if(src.stark&&src.shikaiM>=100&&!src.Lwolf)
			src<<"You have learned Soul Wolf"
			src.verbs+=/mob/Shikai/verb/Stark
			src.Lwolf=1
		if(src.hinamori&&src.shikaiM>=100&&!src.Ltarget)
			src<<"You have learned how to home in on your opponents by targetting them."
			src.verbs+=/mob/Shikai/verb/Hinamori2
			src.Ltarget=1
		if(src.ISweaponist&&src.level>=300&&!src.Ltaunt)
			src<<"You've just gained a thought, taunting your enemy may just make them sloppier in fighting style! (Taunting is a debuff, basically since this class has no transformation, you can use Taunt to make your opponent's strength drop back to base, even if they're in shikai)."
			src.verbs+=/mob/jinta/verb/Taunt
			src.Ltaunt=1
		if(src.octo&&!src.Lconstrict)
			src.verbs+=/mob/hollow/verb/Constrict
			src.Lconstrict=1
		if(src.spider&&!src.Lweb)
			src.verbs+=/mob/hollow/verb/Web_Shot
			src.Lweb=1
		if(!src.poweruphollow&&src.level>=250&&src.IShollow&&!src.ismenos&&!src.isajuuca&&!src.isvasterode&&!src.isgillian&&src.souls>=20&&!src.temphollow)
			src.poweruphollow=1
			src.exp+=10000
			src.Position="Evolved"
			if(src.bat)
				src.icon='strongbat.dmi'
				src.icon_state="topmid"
				src.overlays+=/obj/strongbath/TopLeft
				src.overlays+=/obj/strongbath/BottomLeft
				src.overlays+=/obj/strongbath/BottomMid
				src.overlays+=/obj/strongbath/BottomRight
				src.overlays+=/obj/strongbath/TopRight
			if(src.octo)
				src.icon='octobig.dmi'
				src.pixel_x=-48
			if(src.spider) src.icon='spiderhollowred.dmi'
			if(src.fishbone) switch(rand(1,4))
				if(1)
					src.icon='bighollow5.dmi'
					src.pixel_x=-16
				if(2)
					src.icon='bighollow3.dmi'
					src.pixel_x=-16
				if(3)
					src.icon='bighollow4.dmi'
					src.pixel_x=-16
				if(4)
					src.icon='bighollow2.dmi'
					src.pixel_x=-16
		if(src.level>=250&&src.IShollow&&src.souls>=20&&!src.Lroar)
			src.verbs+=/mob/kidou/verb/HollowRoar
			src.Lroar=1
			src<<"You've learned to unleash a powerful roar."
		if(src.level>=250&&src.IShollow&&src.souls>=20&&!src.Lreishower&&!src.isarrancar)
			src.verbs+=/mob/kidou/verb/ReiatsuShower
			src.Lreishower=1
			src<<"You've learned to fire a powerful shower of reiatsu."
		if(src.IShollow&&!src.temphollow&&!src.Lgarganta)
			src.verbs+=/mob/hollow/verb/World_Go_To
			src.Lgarganta=1
			src<<"You've learned to travel between worlds with Garganta."
		if(src.isarrancar&&!src.Lbala)
			src.verbs+=/mob/kidou/verb/Bala
			src.Lbala=1
			src<<"You've learned to mold your reiatsu into a Bala."
		if(src.ISquincy&&!src.Lshootarrow)
			src.verbs+=/mob/kidou/verb/ShootArrow
			src.Lshootarrow=1
		if(src.ISquincy&&!src.Lwieldbow)
			src.verbs+=/mob/kidou/verb/Wield_Bow
			src.Lwieldbow=1
		if(src.ISshinigami&&!src.Lsoulburial)
			src.verbs+=/mob/Shinigami/verb/Transport_Soul
			src.Lsoulburial=1
		if(src.shunsui&&src.shikaiM>=100&&!src.Lcolortoggle)
			src.verbs+=/mob/Shikai/verb/Shunsui2
			src.Lcolortoggle=1
			src<<"Upon mastering your shikai, you've learned how to switch between colors."
		if(src.ISsado&&!src.Lsadoarmone)
			src.verbs+=/mob/sado/verb/SadoOne
			src.Lsadoarmone=1
		if(src.ISinoue&&!src.Linouerelease)
			src.verbs+=/mob/orihime/verb/FairyRelease
			src.Linouerelease=1
		if(src.cangetmask&&!src.Lmask)
			src.verbs+=/mob/vaizard/verb/Mask
			src.Lmask=1
		if(src.level>=500&&src.IShollow&&!src.temphollow&&!src.ismenos&&!src.isajuuca&&!src.isvasterode&&src.certify1&&!src.isarrancar&&src.souls>=50)
			src.overlays=list()
			src.exp+=10000
			src.icon='fullmenos.dmi'
			src.layer=MOB_LAYER-1
			src.pixel_x=-80
			src.pixel_y=-192
			src.verbs+=/mob/kidou/verb/Ceros
			src.verbs-=/mob/kidou/verb/ReiatsuShower
			src.Lcero=1
			src.Lreishower=0
			src.Position="Menos Grande"
			src.hollowrank="Gillian"
			src.ismenos=1
			src.isgillian=1
			src.pixel_x=0
		if(src.isarrancar&&!src.Lpequisa)
			src.verbs-=/mob/kidou/verb/ReiatsuShower
			src.verbs+=/mob/hollow/verb/Pequisa
			src.Lpequisa=1
		if(!src.cansense&&src.level>=500&&src.certify1)
			src<<"You have grasped the concept of sensing reiatsu. (Clicking people will tell you if you have a greater/lower reiatsu than them.)"
			src.cansense=1
		if(src.IShollow&&!src.isarrancar&&src.isgillian&&!src.temphollow&&!src.isajuuca&&!src.isvasterode&&src.weakhollowkills>=80&&src.medhollowkills>=35&&src.stronghollowkills>=30&&src.superhollowkills>=100&&src.playerhollowkills>=20&&src.level>=600)
			var/count=0
			for(var/mob/enemies/MGHollow/H in oview(7,src)) count++
			if(count>=5)
				src.hollowrank="Ajuuca"
				src.isajuuca=1
				src.exp+=(src.maxexp*1.1)
				src.skillpoints+=5
				src<<"(Ajuuca)<br> +[(src.maxexp*1.1)] experience.<br> +5 skillpoints."
				for(var/mob/enemies/MGHollow/H in oview(7,src)) del(H)
				src.icon='ajuucafull.dmi'
				src.pixel_x=-32
				src<<"You've devoured the surrounding Menos and have attained Ajuuca status!"
		if(src.IShollow&&src.isajuuca&&!src.temphollow&&!src.isvasterode&&src.weakhollowkills>=200&&src.medhollowkills>=85&&src.stronghollowkills>=60&&src.superhollowkills>=60&&src.playerhollowkills>=50&&src.level>=700&&src.Position!="Arrancar"&&src.hollowrank!="Vasterode")
			src.hollowrank="Vasterode"
			src.isvasterode=1
			if(!src.isarrancar)
				src.icon='vasterode.dmi'
				src.overlays=list()
		if(src.isvasterode&&!src.vastboost)
			src.exp+=(src.maxexp*2.1)
			src.vastboost=1
			src.skillpoints+=10
			src<<"(Vasterode)<br> +[(src.maxexp*2.1)] experience.<br> +10 skillpoints."
		if(src.IShollow&&src.Position=="Arrancar"&&!src.Larrmaskremove)
			src<<"You're now able to pry the mask from your face."
			src.verbs+=/mob/hollow/verb/Ripoffmask
			src.Larrmaskremove=1
		if(src.ISquincy&&src.arrowM>=100&&!src.Lhiren)
			src<<"You learn Hirenkyaku."
			src.verbs+=/mob/kidou/verb/Hirenkyaku
			src.Lhiren=1
		if(src.ISshinigami&&src.level>=500&&!src.Lhiren||src.ISsado&&src.level>=900&&!src.Lhiren||src.ISinoue&&src.level>=900&&!src.Lhiren||src.ISweaponist&&src.level>=900&&!src.Lhiren)
			src<<"You learn Shunpo."
			src.verbs+=/mob/kidou/verb/Shunpo
			src.Lhiren=1
		if(src.IShollow&&(src.isarrancar||src.hollowrank=="Ajuuca")&&!src.temphollow&&!src.Lhiren&&src.level>=400)
			src<<"You learn Sonido."
			src.verbs+=/mob/kidou/verb/Sonido
			src.Lhiren=1
		if(src.isarrancar&&!src.Llaceration&&src.shikaiM>=100&&src.grimm)
			src<<"You learn Laceration."
			src.verbs+=/mob/Shikai/verb/Laceration
			src.Llaceration=1
		if(src.isarrancar&&!src.Lhirviendo&&src.shikaiM>=100&&src.harribel)
			src<<"You learn Hirviendo."
			src.verbs+=/mob/Shikai/verb/Hirviendo
			src.Lhirviendo=1
		if(src.isarrancar&&!src.Lcascada&&src.shikaiM>=100&&src.harribel)
			src<<"You learn Cascada."
			src.verbs+=/mob/Shikai/verb/Cascada
			src.Lcascada=1
		if(src.isarrancar&&!src.Leviscerate&&src.shikaiM>=100&&src.tijereta)
			src<<"You learn Eviscerate."
			src.verbs+=/mob/Shikai/verb/Shawlong
			src.Leviscerate=1
		if(src.isvaizard&&src.hasBankai&&src.bankaiM>=100&&src.Lmask&&!src.Lcero)
			src<<"You learn Cero."
			src.verbs+=/mob/kidou/verb/Ceros
			src.Lcero=1
		if(src.jakka&&src.bankaiM>=100&&!src.Lenjin&&src.hasBankai)
			src<<"You learn Gougyou Enjin."
			src.verbs+=/mob/Bankai/verb/yamamoto2
			src.Lenjin=1
		if(src.isarrancar&&src.shikaiM>=100&&!src.Ldragonpunch&&src.dragon)
			src<<"You learn Dragon Punch. Use this close range melee, if you don't hit anyone you still get a delay!"
			src.verbs+=/mob/Shikai/verb/dragon2
			src.Ldragonpunch=1
		if(src.isarrancar&&src.shikaiM>=100&&!src.Lzomdefend&&src.zomari)
			src<<"You learn Body Defense. Use this to block damage when in a tight situation!"
			src.verbs+=/mob/Shikai/verb/Zomari2
			src.Lzomdefend=1
		if(src.komamura&&src.hasBankai&&!src.Lsmash&&src.bankaiM>=60)
			src<<"You learn your bankai technique."
			src.verbs+=/mob/Bankai/verb/Sword_Smash
			src.Lsmash=1
		if(src.gin&&!src.Lskewer&&src.shikaiM>=100)
			src<<"You learn how skewer enemies in close range combat (Speed Two required for usage)."
			src.verbs+=/mob/Shikai/verb/Gin2
			src.Lskewer=1
		if(src.rukia&&!src.Ltsukishiro&&src.shikaiM>=100)
			src<<"You've learned how to summon a pillar of ice to damage foes."
			src.verbs+=/mob/Shikai/verb/Rukia2
			src.Ltsukishiro=1
		if(src.ISshinigami&&!src.Lshakkahou&&!src.representative)
			src<<"You learn Shakkahou."
			src.verbs+=/mob/kidou/verb/Shakkahou
			src.Lshakkahou=1
		if(src.ISshinigami&&!src.Lbyakurai&&src.shakkahouM>=100&&!src.representative)
			src<<"You learn Byakurai."
			src.verbs+=/mob/kidou/verb/Byakurai
			src.Lbyakurai=1
		if(src.ISshinigami&&!src.Lsoukatsui&&src.byakuraiM>=100&&!src.representative)
			src<<"You learn Soukatsui."
			src.verbs+=/mob/kidou/verb/Soukatsui
			src.Lsoukatsui=1
		if(src.directoM>=100&&src.level>=1000&&src.certify2&&!src.Ldiablo)
			src.Ldiablo=1
			src.verbs += /mob/sado/verb/SadoTwo
			src<<"You realize the power to attack within your left arm."
		if(src.level>=1100&&src.certify2&&src.Ldiablo&&!src.Llamuerte)
			src.Llamuerte=1
			src.verbs += /mob/sado/verb/LaMuerte
		if(src.shikaiM>=100&&src.renji&&src.certify2&&!src.Lzekkou)
			src.Lzekkou=1
			src.verbs += /mob/Shikai/verb/Renji2
			src<<"You and [src.swordname] formulate your ultimate resolve technique."
		if(src.ISshinigami&&!src.Lraikouhou&&src.soukatsuiM>=100&&!src.Lrikujoukourou&&!src.representative&&src.certify2)
			switch(rand(1,2))
				if(1)
					src<<"You learn Raikouhou."
					src.verbs+=/mob/kidou/verb/Raikouhou
					src.Lraikouhou=1
				if(2)
					src<<"You learn Rikujoukourou."
					src.verbs+=/mob/kidou/verb/Rikujoukourou
					src.Lrikujoukourou=1
		if(src.haienM>=100&&src.certify3&&!src.Lkurohitsugi||src.raikouhouM>=100&&src.certify3&&!src.Lkurohitsugi||src.ssoukatsuiM>=100&&src.certify3&&!src.Lkurohitsugi||src.rikujoukourouM>=100&&src.certify3==9&&!src.Lkurohitsugi)
			src<<"You learn Kuro Hitsugi."
			src.verbs+=/mob/kidou/verb/KuroHitsugi
			src.Lkurohitsugi=1
		if(src.ISshinigami&&src.raikouhouM>=100&&!src.Lkakushitsuijaku&&!src.representative||src.ISshinigami&&src.rikujoukourouM>=100&&!src.Lkakushitsuijaku&&!src.representative)
			src<<"You learn Kakushitsuijaku."
			src.verbs+=/mob/kidou/verb/Kakushitsuijaku
			src.Lkakushitsuijaku=1
		if(src.ISshinigami&&src.urahara&&!src.Lnake)
			src<<"[src.swordname] teaches you Nake."
			src.verbs+=/mob/Shikai/verb/Urahara2
			src.Lnake=1
		if(src.ISshinigami&&src.ukitake&&!src.Lbolt)
			src<<"[src.swordname] teaches you Return Fire."
			src.verbs+=/mob/Shikai/verb/ukitake2
			src.Lbolt=1
		if(src.ISshinigami&&src.ukitake&&!src.Lwave)
			src<<"[src.swordname] teaches you Convert Stored Energy."
			src.verbs+=/mob/Shikai/verb/ukitake
			src.Lwave=1
		if(src.ISshinigami&&src.jakka&&!src.Lbakuen&&src.hasShikai&&src.shikaiM>=100&&src.level>=700)
			src<<"[src.swordname] teaches you Bakuen."
			src.verbs+=/mob/Shikai/verb/Jakka2
			src.Lbakuen=1
		if(src.hasShikai&&src.luppi&&src.shikaiM>=95&&src.isarrancar&&!src.Lluppi2)
			src<<"You have realized your ability to defend."
			src.verbs+=/mob/Shikai/verb/Luppi2
			src.Lluppi2=1
		if(src.hasShikai&&src.cirruci&&src.shikaiM>=70&&isarrancar&&!src.Lyo)
			src.verbs+=/mob/Shikai/verb/yoyo
			src.Lyo=1
		if(src.isarrancar==1)
			src.leveluparrancar=src.level+10
			src.isarrancar=2
		if(src.isarrancar==2&&src.certify2&&src.level>=src.resreq&&!src.shadowsparring&&!src.choosingrelease)
			src.choosingrelease=1
			switch(input(src,"Choose your release.","Arrancar Release") in list ("Zomari","Szayel","Nell","Stark","Grimmjow","Luppi","Illforte","Cirucci","Ulquiorra","Barragan","Shawlong","Edorad","Gantenbein","Nnoitora","Harribel"))
				if("Barragan") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.barragan = 1
					src.shikaiclass="Ability"
					src.verbs+=/mob/Shikai/verb/Barragan
					src.purchaseability=1
					src.gotit = 1
				if("Nell") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Nell
					src.nell = 1
					src.shikaiclass="Power"
					src.purchasepower=1
					src.gotit = 1
				if("Nnoitora") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.nnoitora = 1
					src.shikaiclass="Speed"
					src.purchasespeed=1
					src.gotit = 1
					src.hasclothes["zanpakutounnoitora"]=1
					src.hasclothes["zanpakutou"]=0
				if("Szayel") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Szayel1
					src.szayel = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
				if("Zomari") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Zomari
					src.zomari = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
				if("Gantenbein") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/dragon
					src.dragon = 1
					src.shikaiclass="Power"
					src.purchasepower=1
					src.gotit = 1
				if("Cirucci") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/yoyo1
					src.cirruci = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
				if("Grimmjow") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/grimm
					src.grimm = 1
					src.shikaiclass="Power"
					src.purchasepower=1
					src.gotit = 1
				if("Edorad") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/volcanica
					src.volcanica = 1
					src.shikaiclass="Power"
					src.purchasepower=1
					src.gotit = 1
				if("Shawlong") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.tijereta = 1
					src.ikkaku = 1
					src.shikaiclass="Speed"
					src.purchasespeed=1
					src.gotit = 1
				if("Illforte") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.torro = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
				if("Stark") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.stark = 1
					src.shikaiclass="Speed"
					src.purchasespeed=1
					src.gotit = 1
				if("Luppi") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Tentacle_Extend
					src.luppi = 1
					src.shikaiclass="Speed"
					src.purchasespeed=1
					src.gotit = 1
				if("Ulquiorra") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Ulquiorra1
					src.ulquiorra = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
				if("Harribel") if(!src.gotit)
					src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
					src.verbs+=/mob/Shikai/verb/Lagota
					src.harribel = 1
					src.shikaiclass="Ability"
					src.purchaseability=1
					src.gotit = 1
			src.choosingrelease=0
			src.isarrancar=3
			src.hasShikai=1
			var/Name = input("What do you want your zanpakutou's name to be?","Name",src.swordname)
			src.swordname = Name
			var/Name1 = input("What do you want your zanpakutou's cry to be? ---EXAMPLE---: The Howl in Howl, Zabimaru, Is the sword cry. No profanity allowed.","Name",src.swordcry)
			src.swordcry = Name1
			BanSave()
		if(src.ISquincy&&src.level >= 1050&&src.wearingclothes["sanrei"]==0&&arrowM >= 100&&!src.finalbow&&src.certify2&&src.hasusedsanrei>=2)
			src.finalbow = 1
			src << "You've created a new bow."
		if(src.squadnum=="4"&&src.ISshinigami&&src.Lheal&&!src.hashealhud)
			for(var/obj/huds/healH/A in world)
				src.hashealhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasinvesthud)
			for(var/obj/huds2/invest/A in world)
				src.hasinvesthud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasresthud)
			for(var/obj/huds2/rest/A in world)
				src.hasresthud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasweakhud&&src.Lconstrict)
			for(var/obj/huds/constrict/A in world)
				src.hasweakhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasparryhud&&src.Lparry)
			for(var/obj/huds/parry/A in world)
				src.hasparryhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasdigwoodenhud&&src.hasclothes["shovel"]==1)
			for(var/obj/huds/digwooden/A in world)
				src.hasdigwoodenhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasdigmetalhud&&src.hasclothes["shovel"]==2)
			src.hasdigwoodenhud=0
			for(var/obj/huds/digmetal/A in world)
				src.hasdigmetalhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasweakhud&&src.Lweb)
			for(var/obj/huds/web/A in world)
				src.hasweakhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasattackhud)
			for(var/obj/huds/attack/A in world)
				src.hasattackhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasthrowhud)
			for(var/obj/huds/throw/A in world)
				src.hasthrowhud=1
				src << output(A, "grid1:[A.column1],[A.column2]")
		if(!src.hasreiatsureleasehud&&src.Lreirelease)
			for(var/obj/huds/reiatsurelease/B in world)
				src.hasreiatsureleasehud=1
				src << output(B, "grid1:[B.column1],[B.column2]")
		if(!src.hassurpresshud&&src.Lcompress==1)
			for(var/obj/huds/reiatsusurpress/C in world)
				src.hassurpresshud=1
				src << output(C, "grid1:[C.column1],[C.column2]")
		if(!src.hasauracolorhud&&src.Lreirelease)
			for(var/obj/huds/auracolor/D in world)
				src.hasauracolorhud=1
				src << output(D, "grid1:[D.column1],[D.column2]")
		if(!src.hasshunkouhud&&src.squadnum=="2"&&src.ISshinigami&&src.insquad2)
			for(var/obj/huds/shunkouH/D in world)
				src.hasshunkouhud=1
				src << output(D, "grid1:[D.column1],[D.column2]")
		if(!src.haskanonhud&&src.Lkanon)
			for(var/obj/huds/kanon/D in world)
				src.haskanonhud=1
				src << output(D, "grid1:[D.column1],[D.column2]")
		if(!src.hasragehud&&src.Lrage)
			for(var/obj/huds/rage/E in world)
				src.hasragehud=1
				src << output(E, "grid1:[E.column1],[E.column2]")
		if(!src.hasshakkahouhud&&src.Lshakkahou)
			if(src.ISshinigami&&!src.representative)
				for(var/obj/huds/shakkahouH/E in world)
					src.hasshakkahouhud=1
					src << output(E, "grid1:[E.column1],[E.column2]")
			else
				for(var/obj/huds/shakkahouH2/E in world)
					src.hasshakkahouhud=1
					src << output(E, "grid1:[E.column1],[E.column2]")
		if(!src.hasbyakuraihud&&src.Lbyakurai)
			if(src.ISshinigami&&!src.representative)
				for(var/obj/huds/byakuraiH/F in world)
					src.hasbyakuraihud=1
					src << output(F, "grid1:[F.column1],[F.column2]")
			else
				for(var/obj/huds/byakuraiH2/F in world)
					src.hasbyakuraihud=1
					src << output(F, "grid1:[F.column1],[F.column2]")
		if(!src.hassoukatsuihud&&src.Lsoukatsui)
			if(src.ISshinigami&&!src.representative)
				for(var/obj/huds/soukatsuiH/G in world)
					src.hassoukatsuihud=1
					src << output(G, "grid1:[G.column1],[G.column2]")
			else
				for(var/obj/huds/soukatsuiH2/G in world)
					src.hassoukatsuihud=1
					src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasenkosenhud&&src.Lenkosen)
			for(var/obj/huds/enkH/G in world)
				src.hasenkosenhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.haslocationhud&&src.Lkakushitsuijaku)
			for(var/obj/huds/locationH/G in world)
				src.haslocationhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hastubeshud&&src.Ltubes)
			for(var/obj/huds/tubes/G in world)
				src.hastubeshud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasseelehud&&src.Lseeleschneider)
			for(var/obj/huds/seele/G in world)
				src.hasseelehud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hassorensoukatsuihud&&src.Lssoukatsui)
			for(var/obj/huds/sorensoukatsuiH/G in world)
				src.hassorensoukatsuihud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.haskurohitsugihud&&src.Lkurohitsugi)
			for(var/obj/huds/kurohitsugiH/G in world)
				src.haskurohitsugihud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasraikouhouhud&&src.Lraikouhou)
			for(var/obj/huds/raikouhouH/G in world)
				src.hasraikouhouhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasrikujoukourouhud&&src.Lrikujoukourou)
			for(var/obj/huds/rikujoukourouH/G in world)
				src.hasrikujoukourouhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hassluggerhud&&src.hasclothes["jintabat"]==1)
			for(var/obj/huds/slugger/G in world)
				src.hassluggerhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.haslauncherhud&&src.hasclothes["ururugun"]==1)
			for(var/obj/huds/launcher/G in world)
				src.haslauncherhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hassoccerhud&&src.hasclothes["soccerball"]==1)
			for(var/obj/huds/soccerball/G in world)
				src.hassoccerhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.haskanonjihud&&src.hasclothes["kanonjicane"]==1)
			for(var/obj/huds/staff/G in world)
				src.haskanonjihud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.haskendohud&&src.hasclothes["kendo"]==1)
			for(var/obj/huds/kendo/G in world)
				src.haskendohud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasfightingglovehud&&src.hasclothes["fightinggloves"]==1)
			for(var/obj/huds/fgloves/G in world)
				src.hasfightingglovehud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hashaienhud&&src.Lhaien)
			for(var/obj/huds/haienH/G in world)
				src.hashaienhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasstrafehud&&src.Lstrafe)
			for(var/obj/huds/strafe/G in world)
				src.hasstrafehud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(src.iskanonjiguy&&!src.haskanonhud)
			for(var/obj/huds/kanon/G in world)
				src.haskanonhud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasshunpohud&&src.Lhiren&&src.ISshinigami||!src.hasshunpohud&&src.Lhiren&&src.ISsado||!src.hasshunpohud&&src.Lhiren&&src.ISinoue||!src.hasshunpohud&&src.Lhiren&&src.ISweaponist)
			for(var/obj/huds/shunpo/G in world)
				src.hasshunpohud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasshikaihud&&src.gottonshikai&&!src.hasgoneshikai&&src.ISshinigami)
			if(!src.kenpachi)
				for(var/obj/huds/shikai/G in world)
					src.hasshikaihud=1
					src << output(G, "grid1:[G.column1],[G.column2]")
			else
				for(var/obj/huds/reiatsupressure/G in world)
					src.hasshikaihud=1
					src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasshikai1hud&&src.gottonshikai&&(src.byakuya&&src.Lcustom||src.kaien||src.renji||src.shunsui||src.ichigo||src.tousen||src.gin||src.hinamori||src.jiroubou||src.komamura||src.mayuri||src.rukia||src.ukitake||src.urahara||src.ichinose||src.jakka||src.toushirou))
			for(var/obj/huds/shikaitech1/G in world)
				src.hasshikai1hud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasshikai2hud&&src.gottonshikai&&(src.byakuya&&src.Lcustom||src.Ltsukishiro&&src.rukia||src.Lzekkou&&src.renji||src.gin&&src.Lskewer||src.ukitake&&src.Lbolt||src.urahara&&src.Lnake||src.ichinose&&src.Lterasu||src.jakka&&src.Lbakuen||src.hinamori&&src.Ltarget||src.kaien&&src.Lkaientoggle))
			for(var/obj/huds/shikaitech2/G in world)
				src.hasshikai2hud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasbankaihud&&src.hasBankai)
			if(!src.kenpachi)
				for(var/obj/huds/bankai/G in world)
					src.hasbankaihud=1
					src << output(G, "grid1:[G.column1],[G.column2]")
			else src.hasbankaihud=1
		if(!src.hasbankai1hud&&src.hasBankai&&(src.renji&&src.Lblast||src.toushirou&&src.Lhyourou||src.jakka&&src.Lenjin||src.komamura&&src.Lsmash||src.ikkaku||src.mayuri||src.ukitake&&src.Lwatertornado||src.byakuya&&src.Lsenkei||src.kira||src.yumichika||src.kaien&&src.Lstream))
			for(var/obj/huds/bankaitech1/G in world)
				src.hasbankai1hud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasbankai2hud&&src.hasBankai&&src.ikkaku||!src.hasbankai2hud&&src.hasBankai&&src.mayuri)
			for(var/obj/huds/bankaitech2/G in world)
				src.hasbankai2hud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(!src.hasshunpohud&&src.Lhiren&&src.ISquincy)
			for(var/obj/huds/hirenkyaku/G in world)
				src.hasshunpohud=1
				src << output(G, "grid1:[G.column1],[G.column2]")
		if(src.ISquincy&&!src.hasarrowhud)
			for(var/obj/huds/wieldbow/G1 in world) src << output(G1, "grid1:[G1.column1],[G1.column2]")
			for(var/obj/huds/shootarrow/G in world) src << output(G, "grid1:[G.column1],[G.column2]")
			src.hasarrowhud=1
		if(src.ISinoue&&!src.hasfairyhud)
			for(var/obj/huds/fairy/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasfairyhud=1
		if(src.ISinoue&&!src.hasshieldhud&&src.Lkesshun)
			for(var/obj/huds/shield/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshieldhud=1
		if(src.ISinoue&&!src.haszanshunhud&&src.Lzanshun)
			for(var/obj/huds/zans/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.haszanshunhud=1
		if(src.ISinoue&&!src.hashealhud&&src.Lkisshun)
			for(var/obj/huds/heal/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hashealhud=1
		if(src.ISweaponist&&!src.hastaunthud&&src.Ltaunt)
			for(var/obj/huds/taunt/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hastaunthud=1
		if(src.ISshinigami&&!src.hasburialhud&&src.Position=="Shinigami")
			for(var/obj/huds/soulburial/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasburialhud=1
		if(src.IShollow&&src.hasShikai&&!src.hasshikaihud)
			for(var/obj/huds/ashikai/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshikaihud=1
		if(src.IShollow&&src.ismenos&&!src.hascerohud||src.IShollow&&src.isarrancar&&!src.hascerohud)
			for(var/obj/huds/cero/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hascerohud=1
		if(src.IShollow&&src.poweruphollow&&!src.hasroarhud)
			for(var/obj/huds/roar/G1 in world) src << output(G1, "grid1:[G1.column1],[G1.column2]")
			if(!src.isarrancar) for(var/obj/huds/reiatsushower/G in world) src << output(G, "grid1:[G.column1],[G.column2]")
			src.hasroarhud=1
		if(src.isarrancar&&src.Lpequisa&&!src.haspequisahud)
			for(var/obj/huds/pequisa/G1 in world) src << output(G1, "grid1:[G1.column1],[G1.column2]")
			src.haspequisahud=1
		if(src.IShollow&&!src.hasworldgotohud)
			for(var/obj/huds/worldgoto/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasworldgotohud=1
		if(src.IShollow&&src.isarrancar&&!src.hasbalahud)
			for(var/obj/huds/bala/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasbalahud=1
		if(src.IShollow&&src.isarrancar&&!src.hasarrmaskremovehud)
			for(var/obj/huds/maskremove/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasarrmaskremovehud=1
		if(src.IShollow&&src.Lhiren&&!src.hasshunpohud)
			for(var/obj/huds/sonido/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshunpohud=1
		if(src.IShollow&&src.Ldevour&&!src.hasdevourhud)
			for(var/obj/huds/devour/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasdevourhud=1
		if(src.IShollow&&!src.hasshikai1hud&&(src.stark&&src.Lwolf||src.ulquiorra||src.volcanica||src.luppi||src.cirruci||src.grimm||src.dragon||src.nell||src.zomari||src.szayel||src.barragan||src.tijereta||src.harribel))
			for(var/obj/huds/ashikaitech1/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshikai1hud=1
		if(src.IShollow&&!src.hasshikai2hud&&(src.luppi&&src.Lluppi2||src.ulquiorra&&src.Lulqregen||src.cirruci&&src.Lyo||src.dragon&&src.Ldragonpunch||src.grimm&&src.Llaceration||src.zomari&&src.Lzomdefend||src.harribel&&src.Lcascada))
			for(var/obj/huds/ashikaitech2/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshikai2hud=1
		if(src.IShollow&&!src.hasshikai3hud&&(src.harribel&&src.Lhirviendo))
			for(var/obj/huds/ashikaitech3/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasshikai3hud=1
		if(src.ISsado&&!src.hasrightarmhud)
			for(var/obj/huds/sadorightarm/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasrightarmhud=1
		if(src.ISsado&&src.hasrightarmhud==1&&src.sadoarmtwo)
			for(var/obj/huds/sadorightarm2/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasrightarmhud=2
		if(src.ISsado&&src.hasrightarmhud==2&&src.sadoarmtwo&&src.Lshieldarm)
			for(var/obj/huds/sadorightarm3/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasrightarmhud=3
		if(src.ISsado&&!src.hasblasthud&&src.Lblast)
			for(var/obj/huds/blast/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasblasthud=1
		if(src.ISsado&&!src.hasdirectohud&&src.Ldirecto)
			for(var/obj/huds/directo/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasdirectohud=1
		if(src.ISsado&&!src.hasdiablohud&&src.Ldiablo)
			for(var/obj/huds/sadoleftarm/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasdiablohud=1
		if(src.ISsado&&src.Llamuerte&&!src.hasmuertehud)
			for(var/obj/huds/lamuerte/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasmuertehud=1
		if(src.isvaizard&&src.Lmask&&!src.hasmaskhud)
			for(var/obj/huds/vaizard/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hasmaskhud=1
		if(src.isvaizard&&src.Lcero&&!src.hascerohud)
			for(var/obj/huds/vaicero/G1 in world)
				src << output(G1, "grid1:[G1.column1],[G1.column2]")
				src.hascerohud=1
		//if(src.hasgigai&&!src.hasgigaihud)
			//for(var/obj/huds/gigai/G1 in world)
				//src << output(G1, "grid1:[G1.column1],[G1.column2]")
				//src.hasgigaihud=1
		if(src&&!src.medalcooldown) spawn() src.Rewards()
obj/proc/weaponstuff()
	src.capsulework=1
	flick("opening",src)
	src.icon_state="open"
	spawn(100) if(src)
		src.capsulework=0
		flick("closing",src)
		src.icon_state="closed"
mob/Bump(A)
	var/obj/T=A
	var/mob/L=A
	if(usr.realplayer&&usr.ISweaponist)
		if(istype(A,/obj/weaponobtain/gloves)&&usr.hasclothes["fightinggloves"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=650)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["fightinggloves"]=1
					usr<<"You've obtained the Fighting Gloves!"
					usr.verbs+=/mob/weaponist/verb/wieldgloves2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Fighting Gloves. These will increase your attack speed tenfold and increase your parry duration, enjoy!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.600 to obtain the Fighting Gloves.", "OutputPane.battleoutput")
		if(istype(A,/obj/weaponobtain/kendo)&&usr.hasclothes["kendo"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=550)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["kendo"]=1
					usr<<"You've obtained the Kendo Sword!"
					usr.verbs+=/mob/weaponist/verb/wieldkendo2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Kendo Sword. With this weapon you can slice through objects a tile away, without even touching whats directly infront of you, now thats some skill!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.500 to obtain the Kendo Sword.", "OutputPane.battleoutput")
		if(istype(A,/obj/weaponobtain/ball)&&usr.hasclothes["soccerball"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=450)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["soccerball"]=1
					usr<<"You've obtained the Soccer Ball!"
					usr.verbs+=/mob/weaponist/verb/wieldball2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Soccer Ball. You kick this and it will boomerang back, making an incredible long range weapon!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.400 to obtain the Soccer Ball.", "OutputPane.battleoutput")
		if(istype(A,/obj/weaponobtain/cane)&&usr.hasclothes["kanonjicane"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=350)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["kanonjicane"]=1
					usr<<"You've obtained the Kanonji Cane!"
					usr.verbs+=/mob/weaponist/verb/wieldstaff2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Kanonji Cane. Automatically block projectiles while having a probability to block melee, it also increases the speed of the 'Golden Kanonball'!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.300 to obtain the Kanonji Cane.", "OutputPane.battleoutput")
		if(istype(A,/obj/weaponobtain/gun)&&usr.hasclothes["ururugun"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=250)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["ururugun"]=1
					usr<<"You've obtained the Ururu Gun!"
					usr.verbs+=/mob/weaponist/verb/wieldlauncher2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Ururu Gun. Launch rapid bullets to keep enemies away, also clicking the screen launches rockets! I amaze myself sometimes, enjoy!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.200 to obtain the Ururu Gun.", "OutputPane.battleoutput")
		if(istype(A,/obj/weaponobtain/bat)&&usr.hasclothes["jintabat"]==0)
			if(T.capsulework) return
			spawn() T.weaponstuff()
			usr.Frozen=1
			spawn(35) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>Hello there [usr], seems as if you've located one of my capsules, congratulations.", "OutputPane.battleoutput")
			if(usr.level>=150)
				spawn(125) if(usr)
					usr.Frozen=0
					usr.hasclothes["jintabat"]=1
					usr<<"You've obtained the Jinta Bat!"
					usr.verbs+=/mob/weaponist/verb/wieldbat2
					var/obj/rai/Raikouhoubottom/R=new(usr.loc)
					flick("bolt",R)
					spawn() src.LvlUp()
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>This capsule contains the weapon: Jinta Bat. Unleash a devestating knockback known as the 'Homerun' with this!", "OutputPane.battleoutput")
			else
				spawn(125) if(usr) usr.Frozen=0
				spawn(70) if(usr&&T) usr<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Urahara, Kisuke says: <font color=#b0c4de>I'm sorry to say, but you must be Lv.100 to obtain the Jinta Bat.", "OutputPane.battleoutput")
	if(usr.realplayer&&usr.hashougyokucore)
		if(istype(A,/obj/HougBase))
			if(usr.inshikai||usr.inbankai||usr.goingshikai||usr.goingbankai||usr.animating||usr.inrelease||usr.invaizard||usr.bowwield||usr.wearingclothes["soccerball"]==1||usr.wearingclothes["ururugun"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wearingclothes["jintabat"]==1||usr.wearingclothes["kendo"]==1||usr.wearingclothes["fightinggloves"]==1) usr<<"The hougyoku is calling for you, unrelease and open yourself up to it.."
			else
				view(usr)<<"<font color=red><i>[usr] has completed the hougyoku..</i></font>"
				usr.hashougyokucore=0
				T.icon_state="Full"
				flick("Complete",T)
				spawn(25)
					if(T) del(T)
					if(usr) spawn() usr.HougyokuPower()
	if(istype(A,/obj/Shikai/ShunsuiShadow))
		var/mob/O=T.owner
		if(usr!=O)
			usr.loc=T.loc
			if(O.color=="Black"&&T in oview(O))
				var/location=O.loc
				O.flash()
				if(usr&&usr in view(O))O.newlocate(usr)
				O.flash()
				O.attackspeed=3
				if(O.speed==0) O.fatigue+=rand(1,6)
				if(O.speed==1) O.fatigue+=rand(1,4)
				if(O.speed==2) switch(rand(1,2)) if(1) O.fatigue+=rand(1,2)
				if(O.speed==3) switch(rand(1,4)) if(1) O.fatigue+=rand(0,1)
				var/mob/standard/M = O
				M.Attack()
				sleep(5)
				if(O)
					O.attackspeed=10
					if(O.speed==1) O.attackspeed=9
					if(O.speed==2) O.attackspeed=8
					if(O.speed==3) O.attackspeed=7
					O.flash()
					O.loc=location
					O.flash()
				del(T)
			else del(T)
		else return 0
	if(istype(A,/obj/densify)) usr.safe=1
	if(ismob(A)) if(usr.torro&&usr.inshikai&&!usr.canplow)
		var/mob/standard/M = usr
		M.Attack()
	if(istype(A,/obj/Bankai/RenjiTrail))if(usr.ISsado&&usr.muerte) del(T)
	if(istype(A,/obj/Bankai/Yamafire))
		if(T.owner!=usr&&!usr.burndelay)
			var/mob/O = T.owner
			if(O)
				if(usr.NPC||usr.died||usr.safe) return
				var/damage = round(O.Mreiatsu/2-usr.Mreiryoku/8)
				if(damage >= 1)
					if(!usr.realplayer) return
					if(usr.knockedout)
						O<<"They can only be killed by the Attack verb."
						return
					if(usr&&O&&(!usr.realplayer||O.guildname!=usr.guildname||O.guildname==usr.guildname&&usr.realplayer&&!usr.inhouse)) usr.stam -= damage
					spawn() if(usr) usr.barupdate(O)
					usr.burndelay=1
					spawn(10)usr.burndelay=0
					usr.explode()
					view(usr) << "[usr] has been burned by the fire!!"
					if(usr.stam<=0) usr.Death(O)
		if(T.owner==src) usr.loc=T.loc
	if(istype(A,/turf/swamp)||istype(A,/turf/swampgrass))
		if(usr.NPC||usr.died||usr.safe||!usr.realplayer||usr.level<=100||usr.burndelay) return
		//if(usr.redteam&&T.icon_state=="red") return
		//if(usr.blueteam&&T.icon_state=="blue") return
		var/damage=round(usr.Mstam/100)
		view(usr)<< "[usr] has been infected by the polluted swamp!"
		usr.explode()
		usr.burndelay=1
		spawn(10)burndelay=0
		usr.stam-=damage
		if(usr.stam<=0)
			view(usr)<<"[usr] is knocked out due to the polluted swamp."
			usr.knockedout=1
			usr.lasthit="K.O."
			usr.overlays-='sadocharge.dmi'
			usr.overlays-='volcanicafire.dmi'
			usr.Frozen=1
			usr.doing=1
			usr.chargingblast=0
			//for(var/obj/O in world) if(O.owner==usr) del(O)
			usr.stam=0
			usr.overlays+='ko.dmi'
			if(usr.ISinoue&&usr.bloodmistU)
				for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
				for(var/obj/fairies/Fairy2/F2 in usr.fairies) if(F2&&F2.owner==usr) F2.invisibility=0
				for(var/obj/fairies/Fairy3/F3 in usr.fairies) if(F3&&F3.owner==usr) F3.invisibility=0
				for(var/obj/fairies/Fairy5/F5 in usr.fairies) if(F5&&F5.owner==usr) F5.invisibility=0
				usr.bloodmistU=0
				usr<<"You stop Santen Kesshun."
				usr.kesshundoing=0
			if(holdinghougyoku=="[usr.name]")
				var/obj/Hougyoku/H=new()
				if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
				if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
				if(hougyoku=="Earth") H.loc=locate(194,10,2)
				holdinghougyoku="None"
				world<<"<font color=white><font size=2>[usr] has been knocked out, forcing the Hougyoku back into the hands of [hougyoku]."
			if(usr.joinedctf)
				if(usr.redflag)
					usr.redflag=0
					usr.overlays-='redflagtag.dmi'
					world<<output("<font color=yellow>[usr] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
					for(var/obj/flag/FlagR/FR in world)
						FR.loc=src.loc
						FR.invisibility=0
				if(usr.blueflag)
					usr.blueflag=0
					usr.overlays-='blueflagtag.dmi'
					world<<output("<font color=yellow>[usr] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
					for(var/obj/flag/FlagB/FB in world)
						FB.loc=src.loc
						FB.invisibility=0
				spawn(900)if(usr&&usr.knockedout&&ctf&&!ctfregis)
					usr.doing=0
					usr.overlays-='ko.dmi'
					usr.Frozen=0
					spawn() usr.Regeneration()
					usr.knockedout=0
					usr.stam=1
					usr.stam+=round(usr.Mstam/4)
					usr.reiryoku+=round(usr.Mreiryoku/4)
					usr.fatigue-=25
					if(usr.reiryoku>usr.Mreiryoku)usr.reiryoku=usr.Mreiryoku
					if(usr.fatigue<0)usr.fatigue=0
					var/rx=1
					var/ry=1
					switch(rand(1,2))
						if(1)
							rx=rand(59,128)
							ry=rand(176,194)
						if(2)
							rx=rand(62,131)
							ry=rand(138,157)
					usr.loc=locate(rx,ry,10)
			spawn(900) if(usr.knockedout&&!ctf)
				usr.doing=0
				usr.overlays-='ko.dmi'
				usr.Frozen=0
				spawn() usr.Regeneration()
				usr.knockedout=0
	if(istype(A,/obj/defense/ReiatsuBarrier))
		if((usr.ISshinigami&&!usr.representative)||T.invisibility==4||usr.shinigaminpc||(usr.defender&&seireiteiinvasion&&!invasionregis))
			if(usr.dir==NORTH) usr.loc=locate(T.x,T.y+1,T.z)
			if(usr.dir==SOUTH) usr.loc=locate(T.x,T.y-1,T.z)
			if(usr.dir==SOUTHEAST||usr.dir==SOUTHWEST) usr.loc=locate(T.x,T.y-1,T.z)
			if(usr.dir==NORTHEAST||usr.dir==NORTHWEST) usr.loc=locate(T.x,T.y+1,T.z)
	if(istype(A,/obj/)&&!src.see_invisible&&T.invisibility) usr.loc=T.loc
	if(istype(A,/mob/)&&!src.see_invisible&&L.invisibility) usr.loc=L.loc
proc
	School()
		set background=1
		getinclass=1
		for(var/mob/M in players)
			if(M.died&&M.soulburied) M<<"<font size=3><font color=yellow><b>Shinigami recruitment will begin in one minute."
			if(M.realworld&&!M.ISshinigami&&!M.IShollow&&!M.ISquincy&&!M.representative&&!M.invisibility&&!M.isvaizard&&M.level<150) M<<"<font size=3><font color=yellow><b>School starts in one minute."
		for(var/turf/classenter/C in world)
			C.opacity=0
			C.icon_state="schooldooro"
		sleep(600)
		for(var/mob/M in players)
			if(M.realworld&&!M.ISshinigami&&!M.IShollow&&!M.ISquincy&&!M.representative&&!M.invisibility&&!M.isvaizard&&M.level<150) M.<<"<font size=3><font color=yellow><b>School has begun, the doors are closed."
			if(M.died&&M.soulburied) M<<"<font size=3><font color=yellow><b>Shinigami recruitment has begun, the gates are open."
		for(var/turf/classenter/C in world)
			C.opacity=1
			C.icon_state="schooldoorc"
		schooltime=1
		getinclass=0
		sleep(3000)
		for(var/mob/M in players)
			if(M.realworld&&!M.ISshinigami&&!M.IShollow&&!M.ISquincy&&!M.representative&&!M.invisibility&&!M.isvaizard&&M.level<150) M<<"<font size=3><font color=yellow><b>School has ended!"
			if(M.died&&M.soulburied) M<<"<font size=3><font color=yellow><b>Shinigami recruitment has ended, the gates are closed."
			if(M.x>=29&&M.x<=47&&M.y>=35&&M.y<=47&&M.z==7)
				M.loc=locate(49,40,7)
				M.inseat=0
				M<<"Class is dismissed."
		schooltime=0
		spawn(9000) School()
mob/proc/Rewards()
	set background=1
	src.medalcooldown=1
	spawn(rand(3000,6000)) if(src) src.medalcooldown=0
	if(src.weakhollowkills>=5000&&!src.purge1medal)
		if(src)
			var/hasmedal = world.GetMedal("Hollow Purge 1", src)
			if(hasmedal&&src) src.purge1medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hollow Purge 1", src)
					src.purge1medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hollow Purge 1 medal."
	if(src.medhollowkills>=5000&&!src.purge2medal)
		if(src)
			var/hasmedal = world.GetMedal("Hollow Purge 2", src)
			if(hasmedal&&src) src.purge2medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hollow Purge 2", src)
					src.purge2medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hollow Purge 2 medal."
	if(src.stronghollowkills>=5000&&!src.purge3medal)
		if(src)
			var/hasmedal = world.GetMedal("Hollow Purge 3", src)
			if(hasmedal&&src) src.purge3medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hollow Purge 3", src)
					src.purge3medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hollow Purge 3 medal."
	if(src.superhollowkills>=5000&&!src.purge4medal)
		if(src)
			var/hasmedal = world.GetMedal("Hollow Purge 4", src)
			if(hasmedal&&src) src.purge4medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hollow Purge 4", src)
					src.purge4medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hollow Purge 4 medal."
	if(src.playerhollowkills>=200&&!src.purge5medal)
		if(src)
			var/hasmedal = world.GetMedal("Hollow Purge 5", src)
			if(hasmedal&&src) src.purge5medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hollow Purge 5", src)
					src.purge5medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hollow Purge 5 medal."
	if(src.certify1&&!src.cert1medal)
		if(src)
			var/hasmedal = world.GetMedal("Certified for combat", src)
			if(hasmedal&&src) src.cert1medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Certified for combat", src)
					src.cert1medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Certified for combat medal."
	if(src.certify2&&!src.cert2medal)
		if(src)
			var/hasmedal = world.GetMedal("Certified for war", src)
			if(hasmedal&&src) src.cert2medal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Certified for war", src)
					src.cert2medal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Certified for war medal."
	if(src.souls>=1000&&src.ISshinigami&&!src.dayworkmedal)
		if(src)
			var/hasmedal = world.GetMedal("All in a days work", src)
			if(hasmedal&&src) src.dayworkmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("All in a days work", src)
					src.dayworkmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the All in a days work medal."
	if(src.souls>=1000&&src.IShollow&&!src.dayfillmedal)
		if(src)
			var/hasmedal = world.GetMedal("All in a days fill", src)
			if(hasmedal&&src) src.dayfillmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("All in a days fill", src)
					src.dayfillmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the All in a days fill medal."
	if(src.shunpoM>=100&&(src.ISweaponist||src.ISinoue||src.ISsado)&&!src.fasttoomedal)
		if(src)
			var/hasmedal = world.GetMedal("We can be fast too", src)
			if(hasmedal&&src) src.fasttoomedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("We can be fast too", src)
					src.fasttoomedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the We can be fast too medal."
	if(src.level>=250&&!src.childplaymedal)
		if(src)
			var/hasmedal = world.GetMedal("Child's play", src)
			if(hasmedal&&src) src.childplaymedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Child's play", src)
					src.childplaymedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Child's play medal."
	if(src.level>=500&&!src.hardworkmedal)
		if(src)
			var/hasmedal = world.GetMedal("Hard work", src)
			if(hasmedal&&src) src.hardworkmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Hard work", src)
					src.hardworkmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Hard work medal."
	if(src.level>=750&&!src.determinationmedal)
		if(src)
			var/hasmedal = world.GetMedal("Determination", src)
			if(hasmedal&&src) src.determinationmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Determination", src)
					src.determinationmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Determination medal."
	if(src.level>=1000&&!src.topworldmedal)
		if(src)
			var/hasmedal = world.GetMedal("On top of the world", src)
			if(hasmedal&&src) src.topworldmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("On top of the world", src)
					src.topworldmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the On top of the world medal."
	if(src.level>=1400&&!src.godimagemedal)
		if(src)
			var/hasmedal = world.GetMedal("God's image", src)
			if(hasmedal&&src) src.godimagemedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("God's image", src)
					src.godimagemedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the God's image medal."
	if(src.haskilledspirit&&!src.spiritmedal)
		if(src)
			var/hasmedal = world.GetMedal("Unstoppable Force", src)
			if(hasmedal&&src) src.spiritmedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Unstoppable Force", src)
					src.spiritmedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Unstoppable Force medal."
	if(src.hasusedsanrei>=5&&!src.oceanpowermedal)
		if(src)
			var/hasmedal = world.GetMedal("An ocean of power", src)
			if(hasmedal&&src) src.oceanpowermedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("An ocean of power", src)
					src.oceanpowermedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the An ocean of power medal."
	if(src.easygamewins>=30&&!src.easygamemedal)
		if(src)
			var/hasmedal = world.GetMedal("Worthy challenger", src)
			if(hasmedal&&src) src.oceanpowermedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Worthy challenger", src)
					src.oceanpowermedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Worthy challenger medal."
	if(src.easygamewins>=30&&src.mediumgamewins>=30&&!src.mediumgamemedal)
		if(src)
			var/hasmedal = world.GetMedal("True rival", src)
			if(hasmedal&&src) src.oceanpowermedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("True rival", src)
					src.oceanpowermedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the True rival medal."
	if(src.easygamewins>=30&&src.mediumgamewins>=30&&src.hardgamewins>=30&&!src.hardgamemedal)
		if(src)
			var/hasmedal = world.GetMedal("Challenge master", src)
			if(hasmedal&&src) src.oceanpowermedal=1
			else
				if(!isnull(hasmedal))
					world.SetMedal("Challenge master", src)
					src.oceanpowermedal=1
					sleep(1)
					world<<"<font color=silver><font size=2><b>[src] has recieved the Challenge master medal."
obj/defense
	ReiatsuBarrier
		name="Reiatsu Barrier"
		icon='reiatsubarrier.dmi'
		icon_state="barrier"
		layer=99999
		density=1
	BarrierRight
		icon='reiatsubarrier.dmi'
		icon_state="rightbarrier"
		layer=999991
		density=1
	BarrierLeft
		icon='reiatsubarrier.dmi'
		icon_state="leftbarrier"
		layer=999991
		density=1
	BarrierConsole
		icon='reiatsubarrier.dmi'
		icon_state="console"
		density=0
		name="Barrier Console"
		verb
			Pulse_Shockwave()
				set src in oview(1)
				if(usr.ISshinigami&&!usr.representative&&barrierdefense>=230000)
					if(!pulsedelay)
						for(var/mob/M in players) if(M.ininvasion&&(M.z==8&&M.x>=79&&M.x<=118&&M.y>=39&&M.y<=68||M.x>=79&&M.x<=104&&M.y>=193&&M.y<=199&&M.z==3))
							M.loc=locate(97,189,3)
							M<<"<font color=yellow><font size=3><b>A pulse shockwave occurs! You're dragged back before the barrier!"
						pulsedelay=1
						spawn(1200) pulsedelay=0
					else usr<<"There is a two minute delay on pulse shockwave."
				else usr<<"A pulse shock wave will bring all the invaders back before the reiatsu barrier, the shock wave will only work when the barrier is at around full life."
			Information()
				set src in oview(1)
				if(usr.ISshinigami&&!usr.representative) alert(usr,"Attack this console to repair it, captains and lieutenants repair it faster. It will repell all invaders out of the execution grounds, this is your main defense.")
				else usr<<"Beep beep."

proc
	Tournament()
		set background=1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			if(minimumpeople!=250&&minimumpeople!=401&&minimumpeople!=651&&minimumpeople!=1001&&minimumpeople!=1451) minimumpeople=1451
			if(maximumpeople!=400&&maximumpeople!=650&&maximumpeople!=1000&&maximumpeople!=1450&&maximumpeople!=3000) maximumpeople=3000
			var/count=0 //250-400, 401-650, 651-1000, 1001-1450, 1451-2000
			if(minimumpeople==1001||maximumpeople==1450)//4
				minimumpeople=1451//5
				maximumpeople=3000
				count+=1
			if(minimumpeople==651||maximumpeople==1000)//3
				minimumpeople=1001//4
				maximumpeople=1450
			if(minimumpeople==401||maximumpeople==650)//2
				minimumpeople=651//3
				maximumpeople=1000
			if(minimumpeople==250||maximumpeople==400)//1
				minimumpeople=401//2
				maximumpeople=650
			if(!count&&(minimumpeople==1451||maximumpeople==3000))//5
				minimumpeople=250//1
				maximumpeople=400
			tournamentfighters.Cut()
			combatant1=null
			combatant2=null
			combatant3=null
			tournamentfighters2.Cut()
			tournament=1
			tournamentregis=1
			for(var/mob/M in players) if(M.realplayer)
				M<<output(null, "eventoutput.eventoutput")
				M<<output("<font size=2><font color=yellow>A tournament with a level requirement of [minimumpeople]-[maximumpeople] has started, click the Event pulldown and click Tournament Join to enter, five minutes and the registration will end, prize is 10 SP.", "eventoutput.eventoutput")
				M.verbs += /mob/tournament/verb/Join
				winset(M, "event_command2", "parent=event_menu;name=\"&Tournament\";command=join;is-disabled=false")
			sleep(3000)
			if(tournamentfighters.len>=6)
				for(var/mob/M in players) if(M.realplayer)
					M<<output("<font size=2><font color=yellow>The tournament registration has ended.", "eventoutput.eventoutput")
					M<<output("<font size=2><font color=yellow>Preparing match-ups, get ready.", "eventoutput.eventoutput")
					winset(M, "event_command2", "parent=event_menu;name=\"&Tournament\";is-disabled=true")
					M.verbs -= /mob/tournament/verb/Join
				tournamentregis=0
				spawn(100) Picker()
			else
				for(var/mob/M in players) if(M.realplayer)
					M<<output("<font size=2><font color=yellow>The tournament has been cancelled due to a lack of players interested.", "eventoutput.eventoutput")
					winset(M, "event_command2", "parent=event_menu;name=\"&Tournament\";is-disabled=true")
					M.verbs -= /mob/tournament/verb/Join
					M.intournament=0
					M.infight=0
					if(M.z==7&&M.x>=154&&M.y<=40) M.loc=locate(8,193,8)
				tournament=0
				tournamentregis=0
				for(var/mob/M in players) if(M.watching)
					M.watching=0
					M.overlays-='watching.dmi'
					M.client.eye=M
					M.client.perspective=EYE_PERSPECTIVE
				workingonlist=1
				tournamentfighters.Cut()
				tournamentfighters2.Cut()
				spawn() Events()
	Picker()
		if(tournamentfighters.len==0&&tournamentfighters2.len==0)
			for(var/mob/M in players) if(M.realplayer)
				M<<output("<font size=2><font color=yellow>The tournament has been force ended.", "eventoutput.eventoutput")
				if(M.watching)
					M.watching=0
					M.overlays-='watching.dmi'
					M.client.eye=M
					M.client.perspective=EYE_PERSPECTIVE
			tournament=0
			spawn() Events()
		else if(tournament)
			var/listcount11=0
			var/listcount12=0
			for(var/mob/H in tournamentfighters) if(H&&H.realplayer) listcount11++
			for(var/mob/H in tournamentfighters2) if(H&&H.realplayer) listcount12++
			if(listcount11>=1&&listcount12<=0) workingonlist=1
			if(listcount12>=1&&listcount11<=0) workingonlist=2
			if(workingonlist==1)
				if(tournamentfighters.len>=2)
					if(tournamentfighters.len==2)
						var/mob/A=pick(tournamentfighters)
						var/mob/B=pick(tournamentfighters-A)
						if(A&&B&&A.realplayer&&B.realplayer)
							combatant1=A
							combatant2=B
							combatant3=null
							A.infight=1
							A.client.eye=A
							A.client.perspective=EYE_PERSPECTIVE
							A.overlays-='watching.dmi'
							A.loc=locate(171,27,7)
							A.stam=A.Mstam
							A.wound=0
							A.momentum=0
							A.fatigue=0
							A.reiryoku=A.Mreiryoku
							A.shikaicool=0
							A.bankaicool=0
							A.usingkesshun=0
							A.bloodmistU=0
							A.randomhit=2
							A.kesshundoing=0
							A.doingzanshun=0
							A.tournamentstam=0
							B.infight=1
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
							B.overlays-='watching.dmi'
							B.loc=locate(179,27,7)
							B.stam=B.Mstam
							B.wound=0
							B.momentum=0
							B.fatigue=0
							B.reiryoku=B.Mreiryoku
							B.shikaicool=0
							B.bankaicool=0
							B.usingkesshun=0
							B.bloodmistU=0
							B.randomhit=2
							B.kesshundoing=0
							B.doingzanshun=0
							B.tournamentstam=0
							tournamentmatchnum++
							var/tmt=(tournamentmatchnum==1?"st":tournamentmatchnum==2?"nd":tournamentmatchnum==3?"rd":tournamentmatchnum==21?"st":"th")
							for(var/mob/M in players) if(M.realplayer)
								M<<output("<font color=green size=1><b>([tournamentmatchnum][tmt])Fight</b><font size=2>: <a href=byond://?src=\ref[M];action=watchfight1><font color=#00FF00>[A]</a><font color=green> vs <a href=byond://?src=\ref[M];action=watchfight2><font color=#00FF00>[B]</a><font color=green>, begin!", "eventoutput.eventoutput")
							spawn() FightMediator()
						else spawn(50) Picker()
					else
						var/mob/A=pick(tournamentfighters-combatant1-combatant2-combatant3)
						var/mob/B=pick(tournamentfighters-A-combatant1-combatant2-combatant3)
						if(A&&B)
							combatant1=A
							combatant2=B
							combatant3=null
							A.infight=1
							A.client.eye=A
							A.client.perspective=EYE_PERSPECTIVE
							A.overlays-='watching.dmi'
							A.loc=locate(171,27,7)
							A.stam=A.Mstam
							A.wound=0
							A.fatigue=0
							A.reiryoku=A.Mreiryoku
							A.shikaicool=0
							A.momentum=0
							A.bankaicool=0
							A.usingkesshun=0
							A.bloodmistU=0
							A.randomhit=2
							A.kesshundoing=0
							A.doingzanshun=0
							A.tournamentstam=0
							B.infight=1
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
							B.overlays-='watching.dmi'
							B.loc=locate(179,27,7)
							B.stam=B.Mstam
							B.momentum=0
							B.wound=0
							B.fatigue=0
							B.reiryoku=B.Mreiryoku
							B.shikaicool=0
							B.bankaicool=0
							B.usingkesshun=0
							B.bloodmistU=0
							B.randomhit=2
							B.kesshundoing=0
							B.doingzanshun=0
							B.tournamentstam=0
							tournamentmatchnum++
							var/tmt=(tournamentmatchnum==1?"st":tournamentmatchnum==2?"nd":tournamentmatchnum==3?"rd":tournamentmatchnum==21?"st":"th")
							for(var/mob/M in players) if(M.realplayer)
								M<<output("<font color=green size=1><b>([tournamentmatchnum][tmt])Fight</b><font size=2>: <a href=byond://?src=\ref[M];action=watchfight1><font color=#00FF00>[A]</a><font color=green> vs <a href=byond://?src=\ref[M];action=watchfight2><font color=#00FF00>[B]</a><font color=green>, begin!", "eventoutput.eventoutput")
							spawn() FightMediator()
						else spawn(50) Picker()
				else
					var/listcount1=0
					var/listcount2=0
					for(var/mob/H in tournamentfighters) if(H&&H.realplayer) listcount1++
					for(var/mob/H in tournamentfighters2) if(H&&H.realplayer) listcount2++
					if(listcount1==1&&listcount2<=0||listcount2==1&&listcount1<=0)
						for(var/mob/L in tournamentfighters2+tournamentfighters)
							world<<output("<font size=2><font color=yellow>[L] has won the tournament and has been rewarded with 10 SP and ¥100.", "eventoutput.eventoutput")
							L.skillpoints+=10
							L.yen+=100
							L.tournamentwins+=1
							for(var/mob/M in players) if(M.watching)
								M.watching=0
								M.overlays-='watching.dmi'
								M.client.eye=M
								M.client.perspective=EYE_PERSPECTIVE
							L.loc=locate(8,193,8)
							L.intournament=0
							L.infight=0
							if(combatant1&&combatant1!=L)
								var/mob/A=combatant1
								world<<"<font size=1><font color=yellow>[A] has recieved a runner-up reward of 50 Yen."
								A.yen+=50
							if(combatant2&&combatant2!=L)
								var/mob/A=combatant1
								world<<"<font size=1><font color=yellow>[A] has recieved a runner-up reward of 50 Yen."
								A.yen+=50
							tournamentfighters.Cut()
							tournamentfighters2.Cut()
							tournament=0
							tournamentmatchnum=0
							spawn() Events()
					else if(tournamentfighters.len==1) for(var/mob/L in tournamentfighters)
						tournamentfighters-=L
						world<<output("</b><font color=green size=2>[L] branches up.", "eventoutput.eventoutput")
						tournamentfighters2+=L
						spawn(50)
							workingonlist=2
							Picker()
			else
				if(tournamentfighters2.len>=2)
					if(tournamentfighters2.len==2)
						var/mob/A=pick(tournamentfighters2)
						var/mob/B=pick(tournamentfighters2-A)
						if(A&&B)
							combatant1=A
							combatant2=B
							combatant3=null
							A.infight=1
							A.client.eye=A
							A.client.perspective=EYE_PERSPECTIVE
							A.overlays-='watching.dmi'
							A.loc=locate(171,27,7)
							A.stam=A.Mstam
							A.wound=0
							A.fatigue=0
							A.reiryoku=A.Mreiryoku
							A.momentum=0
							A.shikaicool=0
							A.bankaicool=0
							A.usingkesshun=0
							A.bloodmistU=0
							A.randomhit=2
							A.kesshundoing=0
							A.doingzanshun=0
							A.tournamentstam=0
							B.infight=1
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
							B.overlays-='watching.dmi'
							B.loc=locate(179,27,7)
							B.stam=B.Mstam
							B.wound=0
							B.momentum=0
							B.fatigue=0
							B.reiryoku=B.Mreiryoku
							B.shikaicool=0
							B.bankaicool=0
							B.usingkesshun=0
							B.bloodmistU=0
							B.randomhit=2
							B.kesshundoing=0
							B.doingzanshun=0
							B.tournamentstam=0
							tournamentmatchnum++
							var/tmt=(tournamentmatchnum==1?"st":tournamentmatchnum==2?"nd":tournamentmatchnum==3?"rd":tournamentmatchnum==21?"st":"th")
							for(var/mob/M in players) if(M.realplayer)
								M<<output("<font color=green size=1><b>([tournamentmatchnum][tmt])Fight</b><font size=2>: <a href=byond://?src=\ref[M];action=watchfight1><font color=#00FF00>[A]</a><font color=green> vs <a href=byond://?src=\ref[M];action=watchfight2><font color=#00FF00>[B]</a><font color=green>, begin!", "eventoutput.eventoutput")
							spawn() FightMediator()
						else spawn(50) Picker()
					else
						var/mob/A=pick(tournamentfighters2-combatant1-combatant2-combatant3)
						var/mob/B=pick(tournamentfighters2-A-combatant1-combatant2-combatant3)
						if(A&&B)
							combatant1=A
							combatant2=B
							combatant3=null
							A.infight=1
							A.client.eye=A
							A.client.perspective=EYE_PERSPECTIVE
							A.overlays-='watching.dmi'
							A.loc=locate(171,27,7)
							A.stam=A.Mstam
							A.wound=0
							A.fatigue=0
							A.reiryoku=A.Mreiryoku
							A.momentum=0
							A.shikaicool=0
							A.bankaicool=0
							A.usingkesshun=0
							A.bloodmistU=0
							A.randomhit=2
							A.kesshundoing=0
							A.doingzanshun=0
							A.tournamentstam=0
							B.infight=1
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
							B.overlays-='watching.dmi'
							B.loc=locate(179,27,7)
							B.stam=B.Mstam
							B.wound=0
							B.fatigue=0
							B.reiryoku=B.Mreiryoku
							B.shikaicool=0
							B.momentum=0
							B.bankaicool=0
							B.usingkesshun=0
							B.bloodmistU=0
							B.randomhit=2
							B.kesshundoing=0
							B.doingzanshun=0
							B.tournamentstam=0
							tournamentmatchnum++
							var/tmt=(tournamentmatchnum==1?"st":tournamentmatchnum==2?"nd":tournamentmatchnum==3?"rd":tournamentmatchnum==21?"st":"th")
							for(var/mob/M in players) if(M.realplayer)
								M<<output("<font color=green size=1><b>([tournamentmatchnum][tmt])Fight</b><font size=2>: <a href=byond://?src=\ref[M];action=watchfight1><font color=#00FF00>[A]</a><font color=green> vs <a href=byond://?src=\ref[M];action=watchfight2><font color=#00FF00>[B]</a><font color=green>, begin!", "eventoutput.eventoutput")
							spawn() FightMediator()
						else spawn(50) Picker()
				else
					var/listcount1=0
					var/listcount2=0
					for(var/mob/H in tournamentfighters) if(H&&H.realplayer) listcount1++
					for(var/mob/H in tournamentfighters2) if(H&&H.realplayer) listcount2++
					if(listcount1==1&&listcount2<=0||listcount2==1&&listcount1<=0)
						for(var/mob/L in tournamentfighters2+tournamentfighters)
							world<<output("<font size=2><font color=yellow>[L] has won the tournament and has been rewarded with 10 SP and ¥100.", "eventoutput.eventoutput")
							L.skillpoints+=10
							L.yen+=100
							for(var/mob/M in players) if(M.watching)
								M.watching=0
								M.overlays-='watching.dmi'
								M.client.eye=M
								M.client.perspective=EYE_PERSPECTIVE
							L.tournamentwins+=1
							L.loc=locate(8,193,8)
							L.intournament=0
							L.infight=0
							L.tournamentstam=0
							if(combatant1&&combatant1!=L)
								var/mob/A=combatant1
								world<<"<font size=1><font color=yellow>[A] has recieved a runner-up reward of 50 Yen."
								A.yen+=50
							if(combatant2&&combatant2!=L)
								var/mob/A=combatant1
								world<<"<font size=1><font color=yellow>[A] has recieved a runner-up reward of 50 Yen."
								A.yen+=50
							tournamentfighters.Cut()
							tournamentfighters2.Cut()
							tournament=0
							tournamentmatchnum=0
							spawn() Events()
					else if(tournamentfighters2.len==1) for(var/mob/L in tournamentfighters2)
						tournamentfighters2-=L
						world<<output("</b><font color=green size=2>[L] branches up.", "eventoutput.eventoutput")
						tournamentfighters+=L
						spawn(50)
							workingonlist=1
							Picker()
	FightMediator()
		while(tournament)
			var/count1=0
			var/count2=0
			var/count3=0
			for(var/mob/M in tournamentfighters)
				if(M&&!M.realplayer) tournamentfighters-=M
				if(M&&combatant1==M&&M.infight) count1++
				if(M&&combatant2==M&&M.infight) count2++
				if(M&&combatant3&&combatant3==M&&M.infight) count3++
			for(var/mob/M in tournamentfighters2)
				if(M&&!M.realplayer) tournamentfighters2-=M
				if(M&&combatant1==M&&M.infight) count1++
				if(M&&combatant2==M&&M.infight) count2++
				if(M&&combatant3&&combatant3==M&&M.infight) count3++
			if(count1&&!count2&&!count3)
				if(loserdelcared)
					var/mob/L = combatant1
					if(L)
						world<<output("<b><font color=green size=2>[L] has won.", "eventoutput.eventoutput")
						L.loc=locate(171,37,7)
						L.reiryoku=0
						L.safe=1
						L.infight=0
						L.tournamentstam=0
						L.UndoRelease()
						if(L in tournamentfighters)
							tournamentfighters-=L
							tournamentfighters2+=L
						else if(L in tournamentfighters2)
							tournamentfighters2-=L
							tournamentfighters+=L
					var/listcount1=0
					var/listcount2=0
					for(var/mob/H in tournamentfighters) listcount1++
					for(var/mob/H in tournamentfighters2) listcount2++
					if(listcount1<=0&&listcount2>=1) workingonlist=2
					if(listcount2<=0&&listcount1>=1) workingonlist=1
					workingonlist=1
					combatant2=null
					combatant3=null
					loserdelcared=0
					spawn(50) Picker()
					break
				else
					var/countc3=0
					for(var/mob/M in players) if(combatant2==M&&M.infight) countc3++
					if(!countc3) loserdelcared=1
			if(count2&&!count1&&!count3)
				if(loserdelcared)
					var/mob/L = combatant2
					if(L)
						world<<output("<b><font color=green size=2>[L] has won.", "eventoutput.eventoutput")
						L.loc=locate(171,37,7)
						L.reiryoku=0
						L.safe=1
						L.infight=0
						L.tournamentstam=0
						L.UndoRelease()
						if(L in tournamentfighters)
							tournamentfighters-=L
							tournamentfighters2+=L
						else if(L in tournamentfighters2)
							tournamentfighters2-=L
							tournamentfighters+=L
					var/listcount1=0
					var/listcount2=0
					for(var/mob/H in tournamentfighters) listcount1++
					for(var/mob/H in tournamentfighters2) listcount2++
					if(listcount1<=0&&listcount2>=1) workingonlist=2
					if(listcount2<=0&&listcount1>=1) workingonlist=1
					combatant1=null
					combatant3=null
					loserdelcared=0
					spawn(50) Picker()
					break
				else
					var/countc3=0
					for(var/mob/M in players) if(combatant1==M&&M.infight) countc3++
					if(!countc3) loserdelcared=1
			if(count3&&!count1&&!count2)
				if(loserdelcared)
					var/mob/L = combatant3
					if(L)
						world<<output("<b><font color=green size=2>[L] has won.", "eventoutput.eventoutput")
						L.loc=locate(171,37,7)
						L.reiryoku=0
						L.safe=1
						L.infight=0
						L.tournamentstam=0
						L.UndoRelease()
						if(L in tournamentfighters)
							tournamentfighters-=L
							tournamentfighters2+=L
						else if(L in tournamentfighters2)
							tournamentfighters2-=L
							tournamentfighters+=L
					var/listcount1=0
					var/listcount2=0
					for(var/mob/H in tournamentfighters) listcount1++
					for(var/mob/H in tournamentfighters2) listcount2++
					if(listcount1<=0&&listcount2>=1) workingonlist=2
					if(listcount2<=0&&listcount1>=1) workingonlist=1
					combatant1=null
					combatant2=null
					loserdelcared=0
					spawn(50) Picker()
					break
				else
					var/countc3=0
					for(var/mob/M in players) if(combatant3==M&&M.infight) countc3++
					if(!countc3) loserdelcared=1
			if(!count2&&!count1&&!count3)
				world<<output("<b><font color=green size=2>Match cancelled.", "eventoutput.eventoutput")
				combatant1=null
				combatant2=null
				combatant3=null
				loserdelcared=0
				spawn(50) Picker()
				break
			sleep(10)

	SurvivalSpawn()
		set background = 1
		world<<output("<font color=white size=1><b><u>Survival Level</u>:</b> 1.", "eventoutput.eventoutput")
		survival_level=1
		spawn(3000) if(survival)
			world<<output("<font color=#00FF00 size=1><b><u>Survival Level</u>:</b> 2.", "eventoutput.eventoutput")
			survival_level=2
		spawn(6000) if(survival)
			world<<output("<font color=red size=1><b><u>Survival Level</u>:</b> 3.", "eventoutput.eventoutput")
			survival_level=3
		while(survival)
			if(!(length(survival_players))) survival=0
			else
				if(length(survival_enemies)<50)
					var
						mob/M=pick(survival_players)
						list/turflist=list()
						distance=(survival_level==3?4:survival_level==2?3:survival_level==1?2:2)
					if(M)
						if(survivalmap=="Urahara")
							for(var/turf/survival/urahara/U in oview(M)) if(M)
								if(!(U in oview(distance,M))) turflist+=U
						if(survivalmap=="City")
							for(var/turf/survival/city/U in oview(M)) if(M)
								if(!(U in oview(distance,M))) turflist+=U
						if(survivalmap=="Abandoned Storage")
							for(var/turf/survival/abandonedstorage/U in oview(M)) if(M)
								if(!(U in oview(distance,M))) turflist+=U
						if(length(turflist)>=1)
							var/turf/T=pick(turflist)
							if(survival_level==1)
								var/mob/enemies/survivalmobs/Weak_Hollow/D=new()
								D.loc=locate(T.x,T.y,T.z)
								new /obj/gargantaeffect(D.loc)
							if(survival_level==2)
								var/mob/enemies/survivalmobs/Medium_Hollow/D=new()
								D.loc=locate(T.x,T.y,T.z)
								new /obj/gargantaeffect(D.loc)
							if(survival_level==3)
								var/mob/enemies/survivalmobs/Strong_Hollow/D=new()
								D.loc=locate(T.x,T.y,T.z)
								new /obj/gargantaeffect(D.loc)
							turflist.Cut()
				sleep(survival_level==3?15:survival_level==2?11:survival_level==1?7:7)
		if(!(length(survival_players))) world<<output("<font color = yellow><b>Survival has failed and ended.</font></b>", "eventoutput.eventoutput")
		for(var/mob/N in players) if(N.watching)
			N.watching=0
			N.overlays-='watching.dmi'
			N.client.eye=N
			N.client.perspective=EYE_PERSPECTIVE
		for(var/mob/enemies/survivalmobs/A in survival_enemies) del(A)
		survival_players.Cut()
		survivalmap=(survivalmap=="Urahara"?"City":survivalmap=="City"?"Abandoned Storage":survivalmap=="Abandoned Storage"?"Urahara":"Urahara")
		spawn() Events()

	Survival()
		set background = 1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			survival_players.Cut()
			survivalregis = 1
			survival_level = 1
			for(var/mob/M in players)
				M<<output(null, "eventoutput.eventoutput")
				M<<output("<font color=yellow><b>A survival challenge is being plotted for Earth, if you wish to join this survival go to the Event pulldown and hit the Survival option! Destination = <u>[survivalmap]</u>", "eventoutput.eventoutput")
				M.verbs += /mob/survival/verb/survivaljoin
				winset(M, "event_command5", "parent=event_menu;name=\"&Survival\";command=survivaljoin;is-disabled=false")
			sleep(3000)
			survivalregis = 0
			if(survival_players.len < 1)
				for(var/mob/D in players)
					D<<output("<font color=yellow><b>Not enough people interested in the survival challenge, canceling.", "eventoutput.eventoutput")
					winset(D, "event_command5", "parent=event_menu;name=\"&Survival\";command=survivaljoin;is-disabled=true")
					D.verbs -= /mob/survival/verb/survivaljoin
				for(var/mob/M in survival_players)
					M.insurvival = 0
					M.loc = locate(8, 193, 8)
				survival_players.Cut()
				spawn() Events()
			else
				survival=1
				spawn() SurvivalSpawn()
				for(var/mob/S in players)
					S<<output("<font color=yellow><b>Survival system loaded. Begin.", "eventoutput.eventoutput")
					winset(S, "event_command5", "parent=event_menu;name=\"&Survival\";command=survivaljoin;is-disabled=true")
					S.verbs -= /mob/survival/verb/survivaljoin
				sleep(9000)
				if(survival)
					var/survppl=""
					var/count585=0
					for(var/mob/M in survival_players) if(M.realplayer)
						M.loc = locate(8, 193, 8)
						survppl+="[count585?"<br>":""]<font color=green><i>[M] has survived with [M.survivalkills] kills and has been awarded 2 SP.</i></font>"
						count585=1
						M << "+[(M.survivalkills*100)] experience.<br>+2 skill points.<br>+50 yen."
						M.exp += (M.survivalkills*100)
						M.skillpoints += 2
						M.yen += 50
						M.survivalkills = 0
						M.insurvival = 0
						if(M.trohanquest==1&&!M.trohanquestsurvival) M.trohanquestsurvival=1
					survival = 0
					world<<output("[survppl]", "eventoutput.eventoutput")
					world<<output("<font color=yellow><b>Survival successfully completed.", "eventoutput.eventoutput")
	LInvasion()
		set background=1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			if(tournament)
				tournament=0
				for(var/mob/M in players) if(M.z==7&&M.x>=154&&M.y<=40) M.loc=locate(8,193,8)
				tournamentfighters.Cut()
				tournamentfighters2.Cut()
			lasnochesinvasion=1
			seireiteiinvasion=0
			invasionregis=1
			world<<output(null, "eventoutput.eventoutput")
			world<<output("<font color=yellow><b>An invasion of Las Noches is being planned, the objective for Invaders is to eliminate the Aizen NPC, while the Defenders eliminate the Invaders while protecting the Aizen NPC. Note: You must be within view of the NPC to receive rewards.", "eventoutput.eventoutput")
			for(var/mob/M in players) if(M.realplayer&&M.level>=350)
				if(!M.ISshinigami||M.representative)
					M.verbs+=/mob/invasion/verb/invasionjoin2
					winset(M, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=false")
				if(!M.IShollow)
					M.verbs+=/mob/invasion/verb/invasionjoin1
					winset(M, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=false")
			sleep(3000)
			invasionregis=0
			for(var/mob/M in players) if(M.realplayer&&M.level>=350)
				if(!M.ISshinigami||M.representative)
					winset(M, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=true")
					M.verbs-=/mob/invasion/verb/invasionjoin2
				if(!M.IShollow)
					winset(M, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=true")
					M.verbs-=/mob/invasion/verb/invasionjoin1
			if(invadercount>4&&defendercount>4)
				sleep(300)
				aizenlife=1
				for(var/mob/NPCs/Aizen/C in world) C.stam=1000000
				world<<output("<font color=yellow>The invasion recruitment has ended. Invaders are marked by a green square on their icon.", "eventoutput.eventoutput")
				for(var/mob/L in players) if(L.realplayer&&L.level>=350)
					L<<output("<font color=yellow>Preparing to embark, get ready.", "eventoutput.eventoutput")
					if(L.ininvasion)
						L.loc=locate(rand(145,179),rand(67,90),13)
						L.overlays+=image('redtag.dmi',icon_state="[L.level>=1400?"god":"normal"]")
						L<<output("<font color=yellow>15 Minutes. You must kill the Aizen NPC in the Las Noches meeting room within that timeframe.", "eventoutput.eventoutput")
					if(L.defender)
						L.loc=locate(rand(134,163),rand(116,129),13)
						L.overlays+=image('bluetag.dmi',icon_state="[L.level>=1400?"god":"normal"]")
						L<<output("<font color=yellow>15 Minutes. You must defend the Aizen NPC in the Las Noches meeting room from being defeaten, you as a defender have the ability to fix trap doors if they've been used by walking over them, it's team work.", "eventoutput.eventoutput")
				sleep(8400)
				if(aizenlife)
					for(var/mob/P in players) if(P.realplayer&&P.level>=350)
						if(P.defender) P<<output("<font color=yellow>You have one minute left to get to Aizen NPC!", "eventoutput.eventoutput")
						if(P.ininvasion) P<<output("<font color=yellow>You have one minute left to defeat Aizen NPC!", "eventoutput.eventoutput")
					sleep(600)
					if(aizenlife)
						world<<output("<font color=yellow><b>Hueco Mundo has been successfully defended.", "eventoutput.eventoutput")
						for(var/mob/M in players)
							if(M.watching&&M.client.eye==src)
								M.watching=0
								M.overlays-='watching.dmi'
								M.client.eye=M
								M.client.perspective=EYE_PERSPECTIVE
							if(M.defender)
								M.exp+=15000
								M<<"+15000 winner experience."
								if(M.trohanquest==1&&!M.trohanquestinvasion) M.trohanquestinvasion=1
								M.overlays-=image('bluetag.dmi',icon_state="[M.level>=1400?"god":"normal"]")
							if(M.ininvasion) M.overlays-=image('redtag.dmi',icon_state="[M.level>=1400?"god":"normal"]")
							if(M.defender||M.ininvasion)
								M.defender=0
								M.ininvasion=0
								M.safe=1
								M.loc=locate(8,193,8)
			else
				for(var/mob/M in players) if(M.realplayer)
					M<<output("<font color=yellow>Not enough invaders or defenders for an invasion, cancelling.", "eventoutput.eventoutput")
					M.defender=0
					M.ininvasion=0
			lasnochesinvasion=0
			invadercount=0
			defendercount=0
			spawn() Events()
	SInvasion()
		set background=1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			seireiteiinvasion=1
			lasnochesinvasion=0
			if(tournament)
				tournament=0
				for(var/mob/M in players) if(M.z==7&&M.x>=154&&M.y<=40) M.loc=locate(8,193,8)
				tournamentfighters.Cut()
				tournamentfighters2.Cut()
			invasionregis=1
			world<<output(null, "eventoutput.eventoutput")
			world<<output("<font color=yellow><b>An invasion of Seireitei is being planned, the objective for Invaders is to eliminate the Yamamoto NPC, while the Defenders eliminate the Invaders while protecting the Yamamoto NPC. Note: You must be within view of the NPC to receive rewards.", "eventoutput.eventoutput")
			for(var/mob/M in players) if(M.realplayer&&M.level>=350)
				if(M.ISshinigami||!M.IShollow)
					M.verbs += /mob/invasion/verb/invasionjoin2
					winset(M, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=false")
				if(!M.ISshinigami||M.representative)
					M.verbs += /mob/invasion/verb/invasionjoin1
					winset(M, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=false")
			sleep(3000)
			invasionregis=0
			for(var/mob/M in players) if(M.realplayer&&M.level>=350)
				if(M.ISshinigami||!M.IShollow)
					winset(M, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=true")
					M.verbs -= /mob/invasion/verb/invasionjoin2
				if(!M.ISshinigami||M.representative)
					winset(M, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=true")
					M.verbs -= /mob/invasion/verb/invasionjoin1
			if(invadercount>4&&defendercount>4)
				barrierbroken=0
				barrierdefense=400000
				yamamotolife=1
				sleep(300)
				for(var/obj/defense/ReiatsuBarrier/R in world) if(R.invisibility==4) R.invisibility=0
				for(var/mob/NPCs/Captain_Commander/C in world)C.stam=1000000
				world<<output("<font color=yellow><b>Seireitei's reiatsu barrier has been repaired.</font><br><font color=yellow>The invasion recruitment has ended. Invaders are marked by a green square on their icon.</font>", "eventoutput.eventoutput")
				for(var/mob/L in players) if(L.realplayer&&L.level>=350)
					L<<output("<font color=yellow>Preparing to embark, get ready.", "eventoutput.eventoutput")
					if(L.ininvasion)
						L.loc=locate(rand(33,76),rand(1,13),13)
						L.overlays+=image('redtag.dmi',icon_state="[L.level>=1400?"god":"normal"]")
						L<<output("<font color=yellow>15 Minutes. You must kill the Yamamoto NPC in the execution grounds within that timeframe.", "eventoutput.eventoutput")
					if(L.defender)
						L.loc=locate(rand(38,73),rand(25,45),13)
						L.overlays+=image('bluetag.dmi',icon_state="[L.level>=1400?"god":"normal"]")
						L<<output("<font color=yellow>15 Minutes. You must defend the Yamamoto NPC in the execution grounds from being defeaten, you have a spiritual barrier you can tend to with others to make sure the enemies stay out, it's team work.", "eventoutput.eventoutput")
				sleep(8400)
				if(yamamotolife)
					for(var/mob/P in players) if(P.realplayer&&P.level>=350)
						if(P.defender) P<<output("<font color=yellow>You have one minute left to get to Yamamoto NPC!", "eventoutput.eventoutput")
						if(P.ininvasion) P<<output("<font color=yellow>You have one minute left to defeat Yamamoto NPC!", "eventoutput.eventoutput")
					sleep(600)
					if(yamamotolife)
						barrierbroken=1
						barrierdefense=0
						for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
						world<<output("<font color=yellow><b>Soul Society has been successfully defended.", "eventoutput.eventoutput")
						for(var/mob/M in players)
							if(M.watching&&M.client.eye==src)
								M.watching=0
								M.overlays-='watching.dmi'
								M.client.eye=M
								M.client.perspective=EYE_PERSPECTIVE
							if(M.defender)
								M.exp+=15000
								M<<"+15000 winner experience."
								if(M.trohanquest==1&&!M.trohanquestinvasion) M.trohanquestinvasion=1
								M.overlays-=image('bluetag.dmi',icon_state="[M.level>=1400?"god":"normal"]")
							if(M.ininvasion) M.overlays-=image('redtag.dmi',icon_state="[M.level>=1400?"god":"normal"]")
							if(M.defender||M.ininvasion)
								M.defender=0
								M.ininvasion=0
								M.safe=1
								M.loc=locate(8,193,8)
			else
				world<<output("<font color=yellow>Not enough invaders or defenders for an invasion, cancelling.", "eventoutput.eventoutput")
				for(var/mob/M in players) if(M.realplayer&&M.level>=350)
					M.defender=0
					M.ininvasion=0
			seireiteiinvasion=0
			invadercount=0
			defendercount=0
			spawn() Events()

	CTF()
		set background=1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			ctfregis=1
			ctf=1
			for(var/mob/M in players) if(M.realplayer)
				M<<output(null, "eventoutput.eventoutput")
				M<<output("<b><font color=yellow>Capture the Flag is now being hosted, there are two teams, Red and Blue, everyone will be randomly placed into each team. The objective is to capture the opposing teams flag and bring it back to your base three times. To join, refer to the Event tab then CTF.", "eventoutput.eventoutput")
				M.verbs += /mob/ctf/verb/ctfjoin
				winset(M, "event_command6", "parent=event_menu;name=\"&CTF\";command=ctfjoin;is-disabled=false")
			sleep(3000)
			ctfregis=0
			for(var/mob/M in players) if(M.realplayer)
				winset(M, "event_command6", "parent=event_menu;name=\"&CTF\";command=ctfjoin;is-disabled=true")
				M.verbs -= /mob/ctf/verb/ctfjoin
			var/list/ctfmembers=ctfjoined.Copy()
			if(ctfmembers.len<10)
				for(var/mob/N in players) if(N.realplayer)
					N<<output("<b><font color=yellow>Not enough players for the CTF, ending now.", "eventoutput.eventoutput")
					if(N.joinedctf) N.joinedctf=0
				ctf=0
				ctfjoined.Cut()
				spawn() Events()
			else
				var/list/ctflevels=list()
				var/number=0
				var/red=""
				var/blue=""
				var/redlevel=0
				var/bluelevel=0
				for(var/mob/N in ctfmembers)
					number++
					ctflevels+=N.level
				while(number)
					var/person=max(ctflevels)
					for(var/mob/B in ctfmembers) if(B&&B.level==person)
						if(redlevel==bluelevel||(!redlevel&&!bluelevel))
							switch(rand(1,2))
								if(1)
									B.redteam=1
									red+="([B])"
									redlevel+=B.level
								if(2)
									B.blueteam=1
									blue+="([B])"
									bluelevel+=B.level
						else
							if(redlevel<bluelevel)
								B.redteam=1
								red+="([B])"
								redlevel+=B.level
							else
								B.blueteam=1
								blue+="([B])"
								bluelevel+=B.level
						ctflevels-=B.level
						ctfmembers-=B
					number-=1
				if(ctfmembers.len==0)
					world<<output("\red <b>Red Team:</b> [red]", "eventoutput.eventoutput")
					world<<output("\blue <b>Blue Team:</b> [blue]", "eventoutput.eventoutput")
					world<<output("<b><font color=yellow>Teams prepared. Starting CTF!", "eventoutput.eventoutput")
					for(var/mob/C in players) if(C.realplayer)
						spawn()
							if(C.redteam)
								C.overlays+=image('redtag.dmi',icon_state="[C.level>=1400?"god":"normal"]")
								C.loc=locate(rand(44,51),rand(170,178),10)
							if(C.blueteam)
								C.overlays+=image('bluetag.dmi',icon_state="[C.level>=1400?"god":"normal"]")
								C.loc=locate(rand(139,146),rand(155,163),10)
				else
					ctf=0
					for(var/mob/N in players) if(N.realplayer)
						N<<output("<b><font color=yellow>An error has occured, ending now.", "eventoutput.eventoutput")
						if(N.joinedctf) N.joinedctf=0
					ctfjoined.Cut()
					spawn() Events()

	SantaEvent()
		set background=1
		if(!tournament&&!tournamentregis&&!seireiteiinvasion&&!lasnochesinvasion&&!invasionregis&&!survival&&!survivalregis&&!ctf&&!ctfregis&&!santaevent&&!santaregis&&!dodgeball&&!dodgeballregis)
			santaregis=1
			for(var/mob/M in players) if(M.realplayer)
				M<<output(null, "eventoutput.eventoutput")
				M.verbs+=/mob/santaevent/verb/ichigojoin
				M<<output("<b><font color=yellow>Defeat Kurosaki, Ichigo FFA is now being hosted, the objective is to team up and defeat him before he slaughters you, while being cautious of harming your fellow challengers. To join, refer to the Event tab then Defeat Ichigo.", "eventoutput.eventoutput")
				winset(M, "event_command7", "parent=event_menu;name=\"&Defeat Ichigo\";command=ichigojoin;is-disabled=false")
			sleep(3000)
			santaregis=0
			var/counter=0
			for(var/mob/N in players) if(N.realplayer)
				winset(N, "event_command7", "parent=event_menu;name=\"&Defeat Ichigo\";command=ichigojoin;is-disabled=true")
				N.verbs-=/mob/santaevent/verb/ichigojoin
				if(N&&N.insantaevent) counter++
			if(counter<5)
				santaevent=0
				for(var/mob/B in players)
					B<<output("<b><font color=yellow>Not enough players for Defeat Ichigo Event, ending now.", "eventoutput.eventoutput")
					if(B&&B.insantaevent)B.insantaevent=0
				spawn() Events()
			else
				santaevent=1
				var/mob/enemies/Ichigo/S=new()
				S.loc=locate(175,25,10)
				for(var/mob/V in players)
					V<<output("<font color=yellow><b>Kurosaki, Ichigo has been spawned, defeat him within 10 minutes!", "eventoutput.eventoutput")
					if(V&&V.insantaevent)
						V.loc=locate(rand(151,198),rand(3,48),10)
						V.beingfollowed=0
						V.insantaevent=2
						V<<"<b><font color=red size=2><u>Requirement</u>:</b> To obtain the reward, you must do your part by landing one hit."
						V<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Kurosaki, Ichigo says: <font color=#b0c4de>Prepare yourself, I'm not holding back.", "OutputPane.battleoutput")
						spawn(20) V<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Kurosaki, Ichigo says: <font color=#b0c4de>Come.. I'll take you all on at once.", "OutputPane.battleoutput")
				sleep(6000)
				if(santaevent)
					if(S) del(S)
					for(var/mob/C in players) if(C.realplayer&&!C.inhouse)
						if(C.x>149&&C.y<51&&C.z==10)
							C.safe=1
							C.loc=locate(8,193,8)
						spawn()
							if(C&&C.insantaevent)
								C<<"You have failed in slaying Kurosaki, Ichigo."
								C<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>Kurosaki, Ichigo says: <font color=#b0c4de>Amateurs.. You're too weak to defeat me.", "OutputPane.battleoutput")
								C.insantaevent=0
							C<<output("<b><font color=yellow>Kurosaki, Ichigo has survived and punished the server!", "eventoutput.eventoutput")
							C.beingraped=1
							var/obj/pandabear/P=new()
							P.loc=C.loc
							if(C.dir==NORTH)
								P.dir=NORTH
								P.pixel_y=-7
								P.layer=MOB_LAYER+99
							if(C.dir==SOUTH)
								P.pixel_y=7
								P.dir=SOUTH
							if(C.dir==EAST||C.dir==NORTHEAST||C.dir==SOUTHEAST)
								P.pixel_x=-9
								P.dir=EAST
							if(C.dir==WEST||C.dir==NORTHWEST||C.dir==SOUTHWEST)
								P.pixel_x=9
								P.dir=WEST
							sleep(25)
							if(C)
								C.blooddripright()
								C.blooddripleft()
								C.bloodsprayright()
								C.bloodsprayleft()
							sleep(25)
							if(C) C.beingraped=0
							if(P) del(P)
					for(var/mob/E in players) if(E.realplayer)
						E.insantaevent=0
						if(E.watching)
							E.watching=0
							E.overlays-='watching.dmi'
							E.client.eye=E
							E.client.perspective=EYE_PERSPECTIVE
					santaevent=0
					spawn() Events()

mob/tournament/verb
	Join()
		set category=null
		if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup||usr.hougpower) return
		if(usr.gm)
			switch(input("","Administrative Selection") in list ("Join","Watch"))
				if("Watch")
					usr.loc=locate(175,33,7)
					return
		if(!usr.gigai&&usr.level>=minimumpeople&&usr.level<=maximumpeople&&(usr.ISquincy||usr.ISshinigami||usr.IShollow||usr.ISsado||usr.ISinoue||usr.ISweaponist))
			if(tournament)
				var/list/counta=eventbancheck(src.client)
				if(counta.len&&counta.Find("TOURNAMENT")) usr<<"You've been banned from Tournaments until [time2text(counta["TOURNAMENT"])]."
				else
					usr.loc=locate(175,37,7)
					usr.intournament=1
					usr.killed=0
					usr.inhouse=0
					tournamentfighters+=usr
					usr.safe=1
					usr.reiryoku=0
					usr.UndoRelease()
			else usr<<"There is no tournament being held."
			usr.verbs -= /mob/tournament/verb/Join
			winset(usr, "event_command2", "parent=event_menu;name=\"&Tournament\";is-disabled=true")
		else usr<<"You aren't qualified, either you aren't classed or you don't fit the level prerequesites of this tournament, cannot be in Gigai."
mob/survival/verb/survivaljoin()
	if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup) return
	if( !(survivalregis) || (survival_players.len >= 50) || !(ISshinigami) && !(IShollow) && !(ISinoue) && !(ISsado) && !(ISquincy) && !(ISweaponist) )
		src << "[ !(survivalregis) ? "There is no survival going on." : !(ISshinigami) && !(IShollow) && !(ISinoue) && !(ISsado) && !(ISquincy) && !(ISweaponist) ? "You need to be classed to join this." : "The player limit is 50."]"
	else
		var/list/counta=eventbancheck(src.client)
		if(counta.len&&counta.Find("SURVIVAL")) usr<<"You've been banned from Survivals until [time2text(counta["SURVIVAL"])]."
		else
			if(survivalmap == "Urahara") usr.loc = locate(14, 141, 10)
			if(survivalmap == "City") usr.loc = locate(17, 27, 10)
			if(survivalmap == "Abandoned Storage") usr.loc = locate(179, 125, 10)
			insurvival = 1
			survivalkills = 0
			hitpoints = 30
			survival_players+=usr
			usr << "You've registered for Survival, wait a bit for it to begin."
	verbs-=/mob/survival/verb/survivaljoin
	winset(usr, "event_menu", "parent=menu;name=\"&Event\"")
	winset(usr, "event_command5", "parent=event_menu;name=\"&Survival\";is-disabled=true")
mob/ctf/verb/ctfjoin()
	if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup) return
	if(usr.level>349&&ctfregis)
		var/list/counta=eventbancheck(src.client)
		if(counta.len&&counta.Find("CTF")) usr<<"You've been banned from CTFs until [time2text(counta["CTF"])]."
		else
			usr.joinedctf=1
			usr<<"You've applied for the CTF, wait a bit for it to begin."
			ctfjoined+=usr
	else usr<<"Must be Lv.350 and above to join."
	usr.verbs-=/mob/ctf/verb/ctfjoin
	winset(usr, "event_command6", "parent=event_menu;name=\"&CTF\";is-disabled=true")
mob/santaevent/verb/ichigojoin()
	if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup) return
	if(usr.level>499&&santaregis)
		var/list/counta=eventbancheck(src.client)
		if(counta.len&&counta.Find("DEFEAT")) usr<<"You've been banned from Defeat Ichigo until [time2text(counta["DEFEAT"])]."
		else
			usr.insantaevent=1
			usr<<"You've registered for the Defeat Ichigo Event, it will begin momentarily."
	else usr<<"Must be Lv.500 and above to join."
	usr.verbs-=/mob/santaevent/verb/ichigojoin
	winset(usr, "event_command7", "parent=event_menu;name=\"&Defeat Ichigo\";is-disabled=true")
mob/invasion/verb/invasionjoin1()
	if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup) return
	if(usr.level>349&&invasionregis)
		if(invadercount>defendercount&&((lasnochesinvasion&&!usr.IShollow)||(seireiteiinvasion&&!usr.ISshinigami)))
			usr<<"The invaders currently dominate, rather wait until a slot is open or try defend."
			return
		var/list/counta=eventbancheck(src.client)
		if(counta.len&&counta.Find("INVASION")) usr<<"You've been banned from Invasions until [time2text(counta["INVASION"])]."
		else
			usr.ininvasion=1
			invadercount++
			usr<<"You've registered to Invade [lasnochesinvasion?"Las Noches":"Seireitei"], it will begin momentarily."
	else usr<<"Level 350 required."
	usr.verbs -= /mob/invasion/verb/invasionjoin1
	usr.verbs -= /mob/invasion/verb/invasionjoin2
	winset(usr, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=true")
	winset(usr, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=true")
mob/invasion/verb/invasionjoin2()
	if(holdinghougyoku=="[usr.name]"||usr.inhouse||usr.knockedout||usr.died||usr.intournament||usr.ininvasion||usr.defender||usr.joinedctf||usr.insurvival||usr.insantaevent||usr.popupishida||usr.joineddodgeball||usr.popupsado||usr.popuporihime||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||orihimechallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrukiafight=="[usr.name]"||inhinamorifight=="[usr.name]"||inrenjifight=="[usr.name]"||inkirafight=="[usr.name]"||inikkakufight=="[usr.name]"||intoushiroufight=="[usr.name]"||inginfight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inukitakefight=="[usr.name]"||inkenpachifight=="[usr.name]"||usr.gargantapopup) return
	if(usr.level>349&&invasionregis)
		if(defendercount>invadercount&&((lasnochesinvasion&&!usr.IShollow)||(seireiteiinvasion&&!usr.ISshinigami)))
			usr<<"The defenders currently dominate, rather wait until a slot is open or try invade."
			return
		var/list/counta=eventbancheck(src.client)
		if(counta.len&&counta.Find("INVASION")) usr<<"You've been banned from Invasions until [time2text(counta["INVASION"])]."
		else
			usr.defender=1
			defendercount++
			usr<<"You've registered to Defend [lasnochesinvasion?"Las Noches":"Seireitei"], it will begin momentarily."
	else usr<<"Level 350 required."
	usr.verbs -= /mob/invasion/verb/invasionjoin1
	usr.verbs -= /mob/invasion/verb/invasionjoin2
	winset(usr, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=true")
	winset(usr, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=true")
proc
	GHStuff()
		var/oc="closed"
		if(GH1Owners==GH2Owners&&GH1Owners!="") oc="open"
		else oc="closed"
		for(var/obj/signearth/GH1portal1/P1 in world) {P1.icon_state="earth[oc]";break}//HM to Earth
		for(var/obj/signHM/GH2portal1/P2 in world) {P2.icon_state="hm[oc]";break}//Earth to HM
		if(GH1Owners==GH3Owners&&GH1Owners!=""&&GH3Owners!="") oc="open"
		else oc="closed"
		for(var/obj/signSS/GH1portal2/P11 in world) {P11.icon_state="ss[oc]";break}//HM to SS
		for(var/obj/signHM/GH3portal1/P3 in world) {P3.icon_state="hm[oc]";break}//SS to HM
		if(GH2Owners==GH3Owners&&GH3Owners!="") oc="open"
		else oc="closed"
		for(var/obj/signSS/GH2portal2/P22 in world) {P22.icon_state="ss[oc]";break}//Earth to SS
		for(var/obj/signearth/GH3portal2/P33 in world) {P33.icon_state="earth[oc]";break}//SS to Earth
		for(var/obj/signtriforce/S in world)
			if(istype(S,/obj/signtriforce/GH1portal))
				if(GH1Owners) S.icon_state="HM"
				if(GH1Owners==GH2Owners) S.icon_state="EHM"
				if(GH1Owners==GH3Owners) S.icon_state="SSHM"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) S.icon_state="ESSHM"
			if(istype(S,/obj/signtriforce/GH2portal))
				if(GH2Owners) S.icon_state="E"
				if(GH2Owners==GH1Owners) S.icon_state="EHM"
				if(GH2Owners==GH3Owners) S.icon_state="ESS"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) S.icon_state="ESSHM"
			if(istype(S,/obj/signtriforce/GH3portal))
				if(GH3Owners) S.icon_state="SS"
				if(GH3Owners==GH1Owners) S.icon_state="SSHM"
				if(GH3Owners==GH2Owners) S.icon_state="ESS"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) S.icon_state="ESSHM"
		for(var/mob/NPCs/guildmasters/T in world)
			if(T.name=="|Power| Triforce of HM")
				T.icon_state="HMfloat"
				T.Mstam=350000
				if(GH1Owners==GH2Owners)
					T.Mstam+=150000
					T.icon_state="EHMfloat"
				if(GH1Owners==GH3Owners)
					T.Mstam+=150000
					T.icon_state="SSHMfloat"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) T.icon_state="ESSHMfloat"
				if(!GH1Raiders) T.stam=T.Mstam
			if(T.name=="|Courage| Triforce of Earth")
				T.icon_state="Earthfloat"
				T.Mstam=350000
				if(GH2Owners==GH1Owners)
					T.Mstam+=150000
					T.icon_state="EHMfloat"
				if(GH2Owners==GH3Owners)
					T.Mstam+=150000
					T.icon_state="ESSfloat"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) T.icon_state="ESSHMfloat"
				if(!GH2Raiders) T.stam=T.Mstam
			if(T.name=="|Wisdom| Triforce of SS")
				T.icon_state="SSfloat"
				T.Mstam=350000
				if(GH3Owners==GH1Owners)
					T.Mstam+=150000
					T.icon_state="SSHMfloat"
				if(GH3Owners==GH2Owners)
					T.Mstam+=150000
					T.icon_state="ESSfloat"
				if(GH1Owners==GH2Owners&&GH1Owners==GH3Owners) T.icon_state="ESSHMfloat"
				if(!GH3Raiders) T.stam=T.Mstam
	PurgeGH1()
		GH1delay=1
		if(txt1=="logout")
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH1Raiders=="[I.guildname]"&&I.inhouse==1)
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt1=="defended")
			world<<"<font color=green><b><font size=2>[GH1Owners] has [txt1] the Hueco Mundo GH."
			GH1Defenders.Cut()
			for(var/mob/D in players) if(D.realplayer)
				if(D&&GH1Owners=="[D.guildname]"&&D.inhouse==1)
					D.exp+=7500
					D<<"+7500 experience"
					D<<"You have successfully defended Hueco Mundo GH."
					GH1Defenders+=D.client.computer_id
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH1Raiders=="[I.guildname]"&&I.inhouse==1)
					I<<"You have failed to capture Hueco Mundo GH."
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt1=="captured")
			world<<"<font color=green><b><font size=2>[GH1Raiders] has [txt1] the Hueco Mundo GH."
			for(var/mob/F in players) if(F.realplayer)
				if(F&&GH1Owners=="[F.guildname]"&&F.inhouse==1)
					F<<"You have failed to defend Hueco Mundo GH."
					F.inhouse=0
					F.safe=1
					F.loc=locate(8,193,8)
			GH1Defenders.Cut()
			for(var/mob/S in players) if(S.realplayer)
				if(S&&GH1Raiders=="[S.guildname]"&&S.inhouse==1)
					S.exp+=7500
					S<<"+7500 experience"
					S<<"You have successfully captured Hueco Mundo GH."
					GH1Defenders+=S.client.computer_id
			GH1Owners=GH1Raiders
			GHStuff()
		GH1Raiders=""
		GH1Invaders.Cut()
		spawn(36000)
			world<<"<font color=green><b><font size=2>Hueco Mundo GH is now available for invasion."
			GH1delay=0
	PurgeGH2()
		GH2delay=1
		if(txt2=="logout")
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH2Raiders=="[I.guildname]"&&I.inhouse==2)
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt2=="defended")
			world<<"<font color=green><b><font size=2>[GH2Owners] has [txt2] the Earth GH."
			GH2Defenders.Cut()
			for(var/mob/D in players) if(D.realplayer)
				if(D&&GH2Owners=="[D.guildname]"&&D.inhouse==2)
					D.exp+=7500
					D<<"+7500 experience"
					D<<"You have successfully defended Earth GH."
					GH2Defenders+=D.client.computer_id
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH2Raiders=="[I.guildname]"&&I.inhouse==2)
					I<<"You have failed to capture Earth GH."
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt2=="captured")
			world<<"<font color=green><b><font size=2>[GH2Raiders] has [txt2] the Earth GH."
			for(var/mob/F in players) if(F.realplayer)
				if(F&&GH2Owners=="[F.guildname]"&&F.inhouse==2)
					F<<"You have failed to defend Earth GH."
					F.inhouse=0
					F.safe=1
					F.loc=locate(8,193,8)
			GH2Defenders.Cut()
			for(var/mob/S in players) if(S.realplayer)
				if(S&&GH2Raiders=="[S.guildname]"&&S.inhouse==2)
					S.exp+=7500
					S<<"+7500 experience"
					S<<"You have successfully captured Earth GH."
					GH2Defenders+=S.client.computer_id
			GH2Owners=GH2Raiders
			GHStuff()
		GH2Raiders=""
		GH2Invaders.Cut()
		spawn(36000)
			world<<"<font color=green><b><font size=2>Earth GH is now available for invasion."
			GH2delay=0
	PurgeGH3()
		GH3delay=1
		if(txt3=="logout")
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH1Raiders=="[I.guildname]"&&I.inhouse==1)
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt3=="defended")
			world<<"<font color=green><b><font size=2>[GH3Owners] has [txt3] the Soul Society GH."
			GH3Defenders.Cut()
			for(var/mob/D in players) if(D.realplayer)
				if(D&&GH3Owners=="[D.guildname]"&&D.inhouse==3)
					D.exp+=7500
					D<<"+7500 experience"
					D<<"You have successfully defended Soul Society GH."
					GH3Defenders+=D.client.computer_id
			for(var/mob/I in players) if(I.realplayer)
				if(I&&GH3Raiders=="[I.guildname]"&&I.inhouse==3)
					I<<"You have failed to capture Soul Society GH."
					I.inhouse=0
					I.safe=1
					I.loc=locate(8,193,8)
		if(txt3=="captured")
			world<<"<font color=green><b><font size=2>[GH3Raiders] has [txt3] the Soul Society GH."
			for(var/mob/F in players) if(F.realplayer)
				if(F&&GH3Owners=="[F.guildname]"&&F.inhouse==3)
					F<<"You have failed to defend Soul Society GH."
					F.inhouse=0
					F.safe=1
					F.loc=locate(8,193,8)
			GH3Defenders.Cut()
			for(var/mob/S in players) if(S.realplayer)
				if(S&&GH3Raiders=="[S.guildname]"&&S.inhouse==3)
					S.exp+=7500
					S<<"+7500 experience"
					S<<"You have successfully captured Soul Society GH."
					GH3Defenders+=S.client.computer_id
			GH3Owners=GH3Raiders
			GHStuff()
		GH3Raiders=""
		GH3Invaders.Cut()
		spawn(36000)
			world<<"<font color=green><b><font size=2>Soul Society GH is now available for invasion."
			GH3delay=0
var/tmp
	//list/arenafighters=list()
	list/GH1Invaders=list()
	list/GH2Invaders=list()
	list/GH3Invaders=list()
	list/GH1Defenders=list()
	list/GH2Defenders=list()
	list/GH3Defenders=list()
	list/ctfjoined=list()
	list/dodgeballjoined=list()
	list/survival_players=list()
	list/survival_enemies=list()
	BlueTeamScore=0
	RedTeamScore=0
	RedTeamFlag=1
	BlueTeamFlag=1
	ctf=0
	dodgeball=0
	ctfgroundeffects=0
	oocbold=1
	oocbold2=1
	oocbold3=1
	ooccolor="#4682b4"
	ooccolor2="silver"
	oocsize=1
	oocface="trebuchet ms"
	tournamentmatchnum=0
	disabledsaving=0
	invadercount=0
	defendercount=0
	rebootingworld=0
	TargetShooter=0
var/mob/players[0]
var
	minigameyen=1000
	guildwarring=0
	txt1=""
	txt2=""
	txt3=""
	gmcave=0
	hougyokuguards=2
	SeireiteiDoor=2
	invasionregis=0
	GH1delay=0
	GH2delay=0
	messagerelayed=0
	orihimechallenger=""
	yoruichichallenger=""
	yoruichilevel="Easy"
	GH3delay=0
	hougyokucaptured=1
	worldi="Las Noches"
	barrierdefense=400000
	barrierbroken=0
	yamamotolife=1
	GH1Owners=""
	GH2Owners=""
	GH3Owners=""
	GH1Raiders=""
	GH2Raiders=""
	GH3Raiders=""
	santaevent=0
	santaregis=0
	ctfregis=0
	dodgeballregis=0
	survival=0
	survivalregis=0
	survival_level=0
	survivalmap="Urahara"
	seireiteiinvasion=0
	aizenlife=0
	pulsedelay=0
	EventPick="Tournament"
	lasnochesinvasion=0
	holdinghougyoku="None"
	Style={"<center><style>A:hover{color: gold} A:link{color: gold} A:visited{color: rgb(153,153,0)} a:hover{color: rgb(0,0,200)} Body{scrollbar-3dlight-color: gold;scrollbar-arrow-color: #b8860b;scrollbar-base-color: #ffd700;scrollbar-darkshadow-color: #b8860b;scrollbar-face-color: #ffd700;scrollbar-highlight-color: #b8860b;scrollbar-shadow-color: #b8860b;cursor: crosshair;border: 10px ridge gold;border-width: 10;font-family: Verdana;font-size: 8pt;color: gold;background: black}</style>"}
	Style2={"<style>Body{scrollbar-3dlight-color: gray;scrollbar-arrow-color: #303030;scrollbar-base-color: #606060;scrollbar-darkshadow-color: gray;scrollbar-face-color: #707070;scrollbar-highlight-color: #b0b0b0;scrollbar-shadow-color: #808080;cursor: crosshair;border: 10px ridge gray;border-width: 10;font-family: Verdana;font-size: 8pt;color: #dadada;background: black}</style>"}
	G1="_EMPTY"
	G2="_EMPTY"
	G3="_EMPTY"
	G4="_EMPTY"
	G5="_EMPTY"
	G6="_EMPTY"
	storytext="<center><u>~Retrieved by default~</u></center><hr><font size=2>Ehancements for Seireitei with possession of Hougyoku include a never closing Portal (when it happens to open, it wont close), hightened security in Seireitei. Minus three minutes on death box cooldown."
	quincykilling=0
	shinigamikilling=0
	loginmessage=""
	canliveagain=1
	allowkey1
	allowkey2
	allowkey3
	guildtournament=0
	allowkey4
	inkenpachifight=""
	inbyakuyafight=""
	inginfight=""
	inrukiafight=""
	inhinamorifight=""
	inkirafight=""
	intoushiroufight=""
	inukitakefight=""
	loginallow=0
	T1=""
	ssportalopen=0
	getinclass=0
	T2=""
	T3=""
	T4=""
	schooltime=0
	minimumpeople=1451
	maximumpeople=3000
	T5=""
	War
	Owar
	Swar
	Owarname
	Swarname
	Swins
	Hwins
	workingonlist=1
	Espada = list()
	renji1=0
	ichigo1=0
	tousen1=0
	jakka1=0
	kenpachi1=0
	gin1=0
	hinamori1=0
	chosenkey=""
	shunsui1=0
	toushirou1=0
	kaien1=0
	byakuya1=0
	ichinose1=0
	urahara1=0
	rukia1=0
	portalopen=0
	garganta=0
	mayuri1=0
	inbankaifight=0
	ikkaku1=0
	yumichika1=0
	tmp/logindelay=0
	exit1open=1
	komamura1=0
	kira1=0
	jiroubou1=0
	ukitake1=0
	PVP=1
	hou=0
	loginenabled=1
	inikkakufight=""
	inrenjifight=""
	chat=1
	captured=0
	invaizardfight=0
	checking=0
	saved=0
	worldplayers=0
	booting=1
	tournament=0
	volcanica1=0
	tijereta1=0
	torro1=0
	dragon1=0
	luppi1=0
	cirucci1=0
	nell1=0
	grimm1=0
	hougyoku="Seireitei"
	updatetext={"<font size=3><H1 align="center"><b>BLN v6.8</b></H1><H1 align="left"><font size=2>
<ul>
<li>-Shinigami-
<ul>
<li><u>Byakuya</u>: Shikai has 2 core petals, Bankai has 6 core petals, control them seperately with fast clicks. Reiryoku costs balanced.
<li><u>Gin</u>: Ikorose damage increased, skewer delay slightly increased with damage slightly lowered.
</ul>
<br>
<li>-Arrancar-
<ul>
<li><u>Ulquiorra</u>: Oscuras Cero is now a piercing projectile and can damage multiple opponents.
<li><u>Hierro</u>: Now automatically reduces projectile damages by 10% in addition to the 10% off melee damage.
<li><u>Destructive</u>: This arrancar passive now gives a 30% defense boost in addition to 30% strength boost.
<li><u>Masks</u>: Gingerback, Lilynette mask is now in.
</ul>
<br>
<li>-Vaizard-
<ul>
<li><u>Masks</u>: New Mashiro mask purchasable through Buster NPC.
</ul>
<br>
<li>-Guild House-
<ul>
<li><u>Triforce</u>: Earth, SS, and HM GHs have a linked connection, the more GHs you own, the stronger the NPC is.
<li><u>Portal</u>: New portal in GHs that warps you into the Triforce Santuary, icon reflects your GHs.
<li><u>Santuary</u>: There are three rooms with sword amounts to display the floor lvl (1,2,3). They reflect your triforces completion.
<li><u>Floors</u>: Owning one GH allows entry to lvl1, owning two allows entry to floor lvl2, etc. lvl1=weaks, lvl2=meds, lvl3=strongs.
</ul>
<br>
<li>-AI-
<ul>
<li><u>Melee</u>: NPCs don't need to walk into you anymore, if they're within range, they'll just face you and attack.
</ul>
<br>
<li>-Events-
<ul>
<li><u>Invasion</u>: SS and HM have their own maps for this event.
</ul>
<br>
<li>-Settings-
<ul>
<li><u>Spawn Warp</u>: Click where you wish to spawn, one for each Earth, SS, and HM.
</ul>
<br>
<li>-Miscellaneous-
<ul>
<li><u>Melee</u>: Fancy lil damage display when hitting mobs.
<li><u>Fireworks</u>: Able to purchase awesome fireworks launcher at Bar.
<li><u>Medallions</u>: They're just for me, HAHA sux4u.
<li><u>Tsuki NPC</u>: Chef NPC replaced as Tsuki NPC.
<li><u>Tweaks</u>: Various crap I don't remember.
</ul>
</ul>
"}
	generalhelp={"<font size=2>Welcome to BLN, if you've just logged in and you're wondering, "Well.. what now?", this is of course a world of Bleach, you can venture multiple worlds, fight different enemies, train hard and unlock the good stuff. But unlock what stuff? You must first choose something to be. (If you already know what you want to be, and how to be it, scroll below the class information for other helpful facts)
<br><br>
<b><u>Reiatsu Train:</u></b> This feature has been permanently removed, now you train to Level 100 by A.) Be ontime for class sitting in your seat for increased regeneration EXP. B.) Killing Bully NPCs around/inside School. C.) Multiple Quests. On another side note, for those under Level 100 who have obtained Wounds, you can get them healed by using the Nurse NPC located in the top left building inside School.
<br><br>
<b><u>Stats: Strength</u></b> boosts your melee power (attack button), <b><u>Defense</u></b> boosts your melee protection and is added to your stamina when divided by 1.2, if you have a release that ups defense speed will increase the defense gain. <b><u>Reiatsu</u></b> ups spiritual power, any attack that uses energy. <b><u>Reiryoku</u></b> is spiritual defense and also the more you have the longer you can maintain releases such as holding your bow, unleashing your zanpakutou, etc. <b><u>Wound</u></b> % is an amount you won't be able to heal in stamina, say you have 20% wound, you can heal to a max of 80% stam, if 100% wound you get knocked out on movement, being highly wounded will make you leave a blood trail while walking. <u><b>Zanpakutou Reiatsu</u></b> has been removed. <u><b>Stat Allocating</u></b> now costs no skill points, and there are no stat caps.
<br><br>
<b><u>Shinigami:</u></b> If you die and you choose to have your soul released, you're placed inside the univeral portal, going north would bring you to Hueco Mundo(The world of the Hollows), going south would bring you back to the Human world, and going right would take you to Soul Society. Say you end up in Soul Society, you'll be brought to Seireitei gates which are under heavy security, the only way to enter is to wait for the hourly Recruitment, the game will inform you when it's time, and you enter the gates. Head northwest into an Academy and speak to the Shinigami Teacher, literally. Face him and say "Hi." or "Hey.","Hello." he should reply, then you say. "Train me." he will give you what's neccessary to become a Shinigami Trainee. From this point on you must master your first Kidou and get to level 100 in order to take the "Test", basically all it is, you have a 50/50 chance each test to pick the right Soul Box to become Shinigami. It's simple. <b>NEW:</B> You name your sword after attaining shikai, It'll tell you which shikai you get so your call is more related to that shikai.
<br><br>
<b><u>Shinigami Representative:</u></b> If you decide to remain Human and train up to level 300, you can seek out the Urahara, Kisuke NPC to recieve training to be Shinigami. There isn't a risk of becoming a Hollow during this training anymore. This version of Shinigami doesn't recieve Kidou, instead it has an earlier time upon attaining Bankai and Vaizard (which is attained by getting 10 half mask encounters by getting knocked out at level 400, then at level 750 talk to Shinji). Becoming a Shinigami Representative, your home world is the Human world.
<br><br>
<b><u>Hollow:</u></b> By dying as a normal human, releasing your soul, and being devoured by a Hollow, you can become one. If you've become a hollow by mistake you can choose to be a TEMPORARY hollow, if you become a temporary hollow, being killed by a shinigami will cause you to end up as a soul in soul society to assume Shinigami training, otherwise, you're a full on Hollow, you gain massive experience through devouring souls, souls and levels are required to evolve to higher levels. The first hollow evolution grants a Roar technique which sends out shockwaves in every direction pushing people back dealing small damage and raising your strength to a certain mark. So you now evolve to a Menos Grande, you could go become arrancar right there, or you could wait and attain ajuuca and vasterode rank, they don't really serve any purpose besides changing your icon. Level 900 is the cero upgrade and arrancar release.</u></b>
<br><br>
<b><u>Quincy:</u></b> Almost immediately after attaining level 100, you can head to the Quincy Elder in the southern forest and recieve Quincy training, what being Quincy entails is three types of bow handling, vertical(normal) hold, diagonal hold, and horizontal hold, they don't hold much significance for anything but style. Quincy have the uncanny ability to leech reiryoku from nearby targets, NPCs too, to empower their arrows, the more people or NPCs the more power added to each arrow, in your normal state being one tile away from anyone will allow you to add a portion of their reiryoku to arrow damages. Shooting arrows will help master your bow handling, which allows you to shoot arrows flawlessly. Quincy can earn the Sanrei glove after a certain amount of training, after talking to the Quincy elder if you're handed the Sanrei glove, you'll be able to master that by shooting arrows, when that is mastered, you'll have a totally new materialize bow you can color, you'll have chances to shoot three arrows in one shot, increased power and speed, and the radius of leeching someone's reiryoku to empower your arrows, it increases five tiles. The true power... which can be called overpowered, lies in removing the Sanrei glove. It brings you to a God status where your speed is virtually the fastest and your arrows are insanely strong, you continuously gain reiryoku rather than expend it, and the radius of leeching reiryoku turns to nine tiles. Imagine a crowd of people with high reiryoku around and you initiate your final form. Each arrow would be crazy strong.
<br><br>
<b><u>Sado:</u></b> After recieving level 150 you're asked a question if you would like to mold your reiatsu to gain powers similar to Sado, Yasutora. If you chose to do so, you're given colorizing abilities of your transformed arm, think of this arm as a multi-taskable weapon. You could use it to shoot, or attack. You gain a Blast technique at first, which can be charged to overpowering levels, the more you charge the bigger the blast and the stronger it is. Mastering Blast and attaining a certain level would allow your Arm transformation an upgrade, it comes with the technique "El Directo" which is a powerful melee hit, it's very powerful with a fully charged blast, it beats anything a Sado can fire. After this, if you escalate to higher levels you'll unlock Brazo Izquierda Del Diablo, the Left arm of the devil, which allows you usage of a crazy technique called "La Muerte" using the technique then attacking someone will use the move, it is the most powerful move in a Sado's arsenal.
<br><br>
<b><u>Inoue:</u></b> After recieving level 150 you're asked a question if you would like to mold your reiatsu to gain powers similar to Inoue, Orihime. If you chose to do so, you're given naming abilties of all your fairies, each fairy is a usable projectile in combat, using the Throw action you can continuously throw your fairies to attack an enemy. The gains upon releasing these fairies equate to the gains recieved upon using a Shinigami Bankai, so it's no joke. You can train your first technique which is Santen Kesshun, a Shield which protect you from projectiles you're facing and any sort of melee damage, this shield is mobile unlike others. Mastering the Shield technique would grant you the Kouten Zanshun technique which uses one of your fairies as a lethal movable projectile, click to move the fairy and it'll dish plentiful damage upon your enemies as you escalate its mastery. Upon mastering Kouten Zanshun you're give the Healing ability Souten Kisshun, this a method of healing you can use on everyone and yourself. You won't be able to move while healing, and neither will the person you're healing. If anyone moves the healing breaks.
<br><br>
<b><u>Weaponist:</u></b> After recieving level 150 you're asked a question if you would like to mold your reiatsu to gain powers similar to Jinta, Ururu, Don Kanonji, and Karin. There are weapons lying around such as a Slugger Bat, Rocket Launcher, and Soccer Ball, you can collect these and use them all respectively. The Slugger Bat is essentially like a sword, but using throw, you can use the Home Run ability of it and knock people away. The Rocket Launcher has a rapid fire chain gun on the attack action, using throw uses the powerful rockets. The Soccer Ball is fired by attacking, it comes back to you like a boomerang. When Weaponists reach level 500 they attain a Taunting ability, which allows you to bring anyone in your view down to base strength, say they transform using Shikai, you can make their strength equal their max, forcing them to re-use their release if they desire using the extra strength, this puts them on par with you until you learn your Rage technique at level 1000. Rage grants gains equivalent of Bankai.
<br><br><br>
<b><u>Training:</u></b> Well that covers what you can be, but you want to know how to train now don't you? Well the main thing you require is Experience, when your experience meets your base experience you don't get what's called a Level Up! You get a Power Up! A power up grants ten experience levels, four skillpoints, and decent additions to Stamina, Strength, Defense, Reiatsu, and Reiryoku. Experience Levels? what are those? I'll tell you, using the Stat Allocate card you can take from your experience levels and throw it into any stat of choice. Killing NPCs and players grant experience. <b>Regenerating health and resting fatigue are ways of relieving lost reiryoku if you don't have the reiryoku release move.</b>
<br><br>
<b><u>Certification:</u></b> There's something else you should know, there's what we call Certifications that must be acquired to attain transformations and upgrades, you can get these by talking to 15 of the bystander NPCs lying around in certain places, they're marked with an exclamation mark (!). Or you could capture the Hougyoku for your team, now you're wondering what the hell that means. The Hougyoku is a capture the flag-esque system, the side Hueco Mundo, Human World, or Seireitei that holds the Hougyoku gains tremendous upgrades listed within the Story button, it'll tell you who retrieved it and what perks are attained.
<br><br>
<b><u>Skill Tree:</u></b> There is a Skill Tree with three main skills, Power, Ability, and Speed. These have effects on your transformation potency and some techniques. Power essentially grants extra strength, Ability lessens the reiryoku drain upon using a transformation and impacts the amount of stamina a final release gives back. Speed impacts attacking speed. For Quincy, Ability would impact arrow firing speed, for Inoue types, it would impact the amount of time Kouten Zanshun is out before it deletes, and the rate at which you heal.
<br><br>
<b><u>Pre-set Macros:</u></b> If you become a Shinigami or Weaponist be notified to control Zanpakutou sheathing and unsheathing use F9 on your keyboard, for the weaponist weaponry, the Slugger Bat is equipped/unequipped by F10, the Soccer Ball is equipped/unequipped by F11, and the Rocket Launcher is equipped/unequipped by F12, these macros exist to make flawless battle without having to click around in the inventory. Inoues has there fairy's passive labeled from F1 - F6, be ensured, that you cannot have more than 1 passive enabled at a time.
<br><br>
<b><u>PvP:</u></b> Knockout durations are regularly 2 minutes, as deaths are regularly five. Hougyoku rulings on death box time still apply, leaving the minimum of three minutes in the deathbox.
<br><br>
<b><u>Guilds:</u></b> Anything guild related can be located via Player > Guild Managing.
<br><br>
<b><u>World Travel:</u></b> As a Shinigami, get a Hell Butterfly at the Yamamoto, Genryuusai NPC in the north execution grounds of Seireitei, make sure the seireitei portal is open before travel, it won't work otherwise. For the rest of the classes you must track your worlds portal on your map and simply enter it when it's open.
<br><br>
<b><u>Tip:</u></b> Very important tip for EVERYONE, NEVER invest into a skill tree BEFORE you gain a release (Shikai, Resurreccion, Sado arms, Inoue fairies, Quincy bow) UNLESS you're a Weaponist, Power would amp the amount of strength gained through wielding the bat, speed lessens the fatigue through combat shunpo, ability ups the damage of the Rocket Launcher.
<br><br>
<b><u>Hougyoku:</u></b> The Hougyoku grants 5k starting experience for everyone who helped capture it to their side, and anyone who has killed a guard to attain it gets bumped up TO 10k experience, killing both guards doesn't matter, if you've killed any you get 10k, every ally you have that has seen you take it, can see you place it to get 5k experience.
"}
	credits={"
<center>
<b><u>Creators:</b></u>
<br><br>
ABK (ABK), Icon Artist/Mapper
<br>
AKU battousai(Genjuro), Icon Artist
<br>
Buster (), Programmer/Misc. Icon
<br><br>
<b><u>Staff:</b></u>
<br><br>
Letsuami (ABK Is Awesome), Misc. Help/Programming
<br>
Goukei (Jake6969OhSoFine), Closed Testing Host/Helper
<br>
Hei (Mattzz), Icon Artist
<br>
Hyren (DeathHyren), Icon Artist
<br>
Kenichi (DRWarrior), Graphics/Mapper
<br>
Sven (Sven90), Co-Programmer
<br>
Tatsuma(R3AV3R), Icon Artist
<br>
Tenrousei (Kirite), Icon Artist
<br>
Tye (Key: Zero_Tiger), Icon/GFX Artist
<br>
Zukarin (Key: Gpcnt), Icon Artist
<br>
Afro (Key: Ninjafro), Icon Artist
<br><br>
<b><u>Moderators:</b></u>
<br><br>
Fastburn - Flagrun representative<br>
Liothen - Flagrun owner<br>
Kashiro (Kr)<br>
Grahf (Grahf)<br>
Itchidouji, Tyzkai (Zander7878)<br>
<br><br>
Hosted by Flagrun.net.
"}
	techniquehelp={"<font size=2>
<b><b><b><b><b><u>Techniques Guide</u></b></b></b></b></b>
<br><br>
<b><u>Universal Technique (Every player learns these techniques)</u></b>
<br><br>
<b><u>In depth:</u></b> Everyone learns the most fundamental technique at Level 350. reiryoku Release restores your reiryoku at a fast rate, in exchange for fatigue. When your Reiryoku is over 500, your aura will materialize when you use reiryoku Release. Your original color is turquoise. But, when you have upgraded your certification for a second time, you will be able to color your reiryoku aura, accustom to your style. Once you have reached level 500, you will be able to sense and feel other's reiryoku, as well as their health state, by double clicking on them, a viable technique before fighting. And finally, when you have reached level 600, there might be a chance you will be able to suppress your reiryoku, condense it to hide it from other people, like Ichigo and Zaraki. But there is a Chance you will fail to learn this.
<br><br><br>
<b>Reiryoku Release</b>       -   This allows you to restore your Reiryoku in exchange for Fatigue.<br>
                             <b>Requirements : Level 150<br></b>
                                      <b>500 Reiryoku for your Aura to materialize<br></b>
                                      <b>First Certification<br></b>
<br>

<b>Color</b>            -  You will be able to change the color of your aura.<br>
                         <b>Requirements : Second Certification<br></b>
<br><br>

<b>Reiryoku Compress</b>       -  This exchanges reiryoku for healing wounds. <br>
                              <b>Requirements :Level 100<br></b>
                                      <b>First certification<br></b>

<br><br>

<b>Reiryoku Sense</b>        -  Allows you to double click people, and view their strength<br>
                              <b>Requirements : level 500<br></b>


<br><br>


<b>First Certification Upgrade</b>    - <b>Talk to 15, non Figure NPCs in the game.</b>

<br><br>

<b>Second Certification Upgrade</b>   <b>Steal the Hougyoku, and return it to your corresponding area, Human classes including <br>
                                  &nbsp Shinigami Representives return it to Urahara Basement, Hollows' and Arrancars' <br>
                                  &nbsp return it to a set of tunnels on Las Noches, and Shinigami return it to the execution grounds. <br></b>

<br><br>

___________________________________________________________________________<br>
<br>

<b> All Human classes (Sado, Inoue and Weaponist) learn shunpo at level 900</b> <br>
<br>
___________________________________________________________________________<br>
<br>
<br><br>

<b><u>Normal Shinigami </u></b>
<br>
<b><u>In depth:</u></b> Once you have graduated from a Shinigami Trainee to a Fully Fledged Shinigami, you'll be able to learn the fundamental techniques. The first of which is Shikai, your first release of your Zanpakutou. You'll achieve this once you performed 50 Soul Burials, and have reached between Level 250 - 400; the level you will reach it is random. The type of Shikai you will attain is completely random and can only be unlocked through a first, certification upgrade. Once you're at level 500, and have acclimated 300 zanpakutou reiryoku, you'll be able to you harness Shunpo, a fundamental technique when it comes to, using your speed and agility to evade attacks, or deliver astonishing blows. Over time, as a Shinigami matures, their bond with their Zanpakutous increase. Bankai, the final release of your zanpakutou will manifest once you've reached between levels 1000-1200, 100 soul burials, along with a second certification upgrade.
<br><br>


<br><br><br>
<b>Soul Burial</b>          - Enables you to send Wandering Souls to Soul Society when you're behind them. <br>
                   <b>Requirements : Attained becoming Shinigami<br></b>
<br>
<b>Shikai</b>           -  - Allows you to release your Zanpakutou<br>
                         <b>Requirements : Level 250 - 400(It is random between those levels)<br>
                                                 First certification upgrade <br>
                                                50 Soul Burials <br></b>
<br>
<b>Bankai</b>          - Allows you to release your true Zanpakutou's powers<br>
                        &nbsp <b>Requirements : Level 900 - 1200(It is random between those levels)</b><br>
                                       <b>Second certification upgrade</b> <br>
                                      <b> 100 Soul Burials </b><br>
                                       <b>Mastered Shikai</b><br>
                                 <br>
<b>Shunpo</b>           Allows you to flash step anywhere on screen by clicking.<br>
                        &nbsp  <b>Requirements :  Level 500</b><br>
                                      <b> 300 Zanpakutou reiryoku</b><br>



<br><br><br>

       <b><u>Kidou </u></b>
<br>
       <b><u>In depth: </u></b>Shinigami's second arsenal of attacks is demon magic, otherwise known as Kidou. When you first join the Academy, and become a Shinigami trainee, you'll be able to learn Kidou. You're first kidou is called Shakkahou, a red projectile which can be attained as soon as you become a Shinigami trainee. Once you have mastered Shakkahou, the second Kidou Byakurai which fires a thin, continuous ray of lightning. You'll be able to attain this once your Reiryoku reached 2000. Once you have mastered Byakurai, and your reiryoku has increased to 5000, you'll be able to learn Soukatsui, a small, powerful projectile. When your Reiryoku has expanded and increased to 7200, you'll be able to one of two techniques, Raikouhou (Fires down lighting onto a person within your vicinity from the heavens) or Rikujoukorou (A yellow projectile that binds to the player, slowing them down).Once you have mastered all kidous, you'll be able to learn Kakushitsuijaku. A tracking kidou which provides you the location of your opponent. Some squads offer additional kidou, as a perk. Look down for further information.
<br>
       ___________<br>

<b>Shakkahou</b>      -  Fires a small,red blast.<br>
                    <b>Requirements : Trainee<br></b>
                               <b> Shinigami Trainee</b><br>
<br>


<b>Byakurai</b>  -       -  Fires a beam of lightning<br>
                     <b>Requirements : </b><br>
                                  <b>Mastered Shakkahou</b><br>
<br>


<b>Soukatsui</b>  -       -  Fires a white blast<br>
                      <b>Requirements : </b><br>
                                  <b>Mastered Byakurai</b> <br>
<br>

<b>(You will get Either Raikouhou or Rikujoukourou randomly. You will only get one)</b><br>

<br>

<b>Raikouhou</b>   -       -  Ranged attack that fires lightning onto a person within your area<br>
                      <b>Requirements : <br></b>
                                   <b>Mastered Sokatsui</b> <br>
                                   <b>Second certification upgrade</b><br>
<br>

<b>Rikujoukourou</b>  -      - Fires a yellow projectile that binds to the player, slowing him/her down.<br>
                       <b>Requirements : <br></b>
                                   <b>Mastered Sokatsui</b><br>
                                   <b>Second certification upgrade</b>
<br>


<b>Kakushitsuijaku</b> </b>     - Provides you location of people<br>
                      <b>Requirements : Mastered all Kidous<br></b>
                                   <b>Second certification upgrade</b><br>
_________________________________________________________________________________________
<br><br>
		  <u><b>Squads</b></u><br>
<br><br><br>



<br>
          <b>Squad 1</b><br>
          Increased Raikouhou range/accuracy or enhanced rikujoukourou tiles.<br>
          __________________________________________ <br>
<br>
          <b>Squad 2</b><br>
          Shunpo projectile defense<br>
          Ninja Suit<br>
          Shunkou - A technique which combines kidou into physical attacks, it's a great power up at a great fatigue risk.<br>
          __________________________________________ <br>
<br>
          <b>Squad 3</b><br>
		  Kidou doesn't fatigue when mastered.<br>

          __________________________________________ <br>

<br>
          <b>Squad 4</b><br>
          Healing Kidou  Gives you the ability to heal others. <br>
          Squad house complete with food and performance enhancing pills that double your strength for two minutes and brings fatigue to 0, when the effects wear off, you will have 65% fatigue added to you.<br>
          __________________________________________ <br>
<br>
          <b>Squad 5</b><br>
          Enkosen    - Creates a temporary shield. You are immune to projectiles, yet venerable to melee.<br>
		  Soren Soukatsui  -Two tiled pattern, strongest projectile kidou<br>
		  Haien     - Three tiled blast<br>
          __________________________________________ <br>

<br>
          <b>Squad 6</b><br>
          Enhanced Kidou damage.<br>
          __________________________________________ <br>

<br>
          <b>Squad 7</b><br>
          15% less momentum required on bankai.<br>
          __________________________________________ <br>

<br>
          <b>Squad 8</b><br>
          Gives your shikai a decent reiryoku boost in defense, if already have one, makes it stronger.<br>
          __________________________________________ <br>

<br>
          <b>Squad 9</b><br>
          Fatigue reduces upon using shikai.<br>
          __________________________________________ <br>

<br>
          <b>Squad 10</b><br>
          reiryoku increases upon using shikai for drain purposes.<br>
          __________________________________________ <br>

<br>
          <b>Squad 11</b><br>
          Extra melee defense.<br>
          __________________________________________ <br>

<br>
          <b>Squad 12</b><br>
          Lab coats with super computers in the squad house that allow you to scope earth from the safety of Seireitei, house is complete with food and pills for Stamina reiryoku and Fatigue, which you can hold on to and use whenever needed.<br>
          __________________________________________ <br>

<br>
          <b>Squad 13</b><br>
          Stamina increases upon using shikai.<br>
          __________________________________________ <br>

<br><br><br><br>



________________________________________________________________________________________________________<br>
<br>

<b><u>Zanpakutou techniques</u></b><br>

<br>

 <FONT COLOR="#ffffff">Ichigo</FONT> <br>
   <br>
   Getsuga Tenshou<br>
                  <b>Requirements : Gained upon attaining Shikai. Master Shikai to get it to a 3 tiled attack.</b><br>
   <br>
   Melee Block - Able to occasionally block melee hits<br>
                  <b> Requirements : Obtained upon using Shikai (Not Bankai.)</b><br>
_________________________________________________________________<br>
<br>
   <br>
   <FONT COLOR="#ffffff">Renji</FONT>   <br>
<br>
       Extend Sword Slash (Use Throw)<br>
    <b>Requirements :  Obtained upon gaining Shikai</b><br>
<br>
                  Higa Zekkou<br>
                  <b>Requirements : Mastered Shikai<br>
               Ability 2<br>
               5,000 Reiryoku</b><br>
                  <br>
                  Baboon Cannon <br>
                  <b>Requirements : Bankai<br>
               Second certification upgrade<br>
               Mastered Bankai</b> <br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Zaraki </FONT><br>
  <br>
                Pressure<br>
               <b>Requirements : Obtained upon gaining Shikai.</b><br>
                 <br>
                 Remove Eye Patch<br>
                 <b>Requirements : Bankai</b><br>
_________________________________________________________________<br>
<br>
   <FONT COLOR="#ffffff">Tousen</FONT><br>
   <br>

   Benihikou<br>
                 <b>Requirements : Obtained upon gaining Shikai.</b><br>
<br>
                 Nake<br>
                 <b>Requirements : Obtained upon gaining Shikai.</b><br>
_________________________________________________________________<br>
   <br>
  <FONT COLOR="#ffffff"> Yamamoto</FONT><br>

 <br>

    Shoen<br>
                 <b>Requirements : Obtained upon gaining Shikai</b><br>
 <br>
                  Bakuen<br>
                 <b>Requirements : Mastered Shikai</b> <br>
 <br>
                  Gogyou Enjin (Fire Encase)<br>
                 <b>Requirements : Mastered Bankai</b> <br>
_________________________________________________________________<br>
 <br>
  <FONT COLOR="#ffffff"> Urahara</FONT><br>

  <br>

                   Nake<br>
                 <b>Requirements : Obtained upon gaining Shikai</b></b><br>
 <br>
                 Chigasumi no Tate<br>
                <b> Requirements : Obtained upon gaining Shikai</b><br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Gin</FONT> <br>

 <br>
                Ikorose<br>
                <b> Requirements : Obtained upon gaining Shikai</b><br>
<br>
                 Skewer<br>
               <b>  Requirements : Master your Shikai to 100%</b><br>
<br>
                 4 way Skewer<br>
                 <b> Requirements : Obtained upon gaining Bankai</b> <br>


_________________________________________________________________<br>
<br>
   <FONT COLOR="#ffffff">Kaien</FONT> <br>

    <br>
                    Tidal Wave<br>
                <b> Requirements : Obtained upon gaining Shikai</b><br>
    <br>
                    Divine Stream<br>
                <b> Requirements : Obtained upon gaining Bankai</b><br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Mayuri</FONT> <br>

       <br>
                    Stun<br>
                <b> Requirements : Obtained upon gaining Shikai</b><br>
<br>
                Poison <br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
<br>
               Stunning Gas<br>
                 <b>Requirements : Bankai <br></b>
 <br>
               Flying Blades <br>
                 <b>Requirements : Bankai<br></b>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff">Ichinose</FONT>

  <br>
                   Luminosity<br>
                <b> Requirements : Obtained upon gaining Shikai<br></b>
 <br>
                Terasu<br>
                <b> Requirements : 60% Shikai Mastery<br></b>
<br>
                 Light Dome<br>
                <b>Requirements : Bankai <br></b>
  _________________________________________________________________<br>
                 <br>

  <FONT COLOR="#ffffff">Byakuya</FONT><br>

   <br>
                 Chire<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
 <br>
                 Senkei<br>
                 <b>Requirements : Bankai <br></b>
              <b>50% Bankai Mastery<br></b>
			(To fire swords at the enemy click the turf they're standing on)<br>
_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Komamura</FONT><br>

                 <br>

                 Todoroku<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
<br>
                 Sword Smash<br>
                 <b>Requirements : Bankai<br></b>
              <b>80% Bankai Mastery<br></b>
_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Kira </FONT> <br>

<br>
                 Slowdown(Passive) (Allows the user to gradually put weight on his/her opponent)<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
<br>
                 Merciless<br>
                 <b>Requirements : Obtained upon gaining Bankai<br></b>

_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Rukia </FONT> <br>

 <br>

  Hakuren<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
                    (5 tiled in Bankai)<br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Jiroubou</FONT><br>

  <br>
                 Habatakinasai Ichi<br>
                 <b>Requirements : Obtained upon gaining Shikai</b><br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Hitsugaya </FONT>   <br>

  <br>
                 Hyourinmaru<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
			(Control movement based on moving your arrows)<br>
  <br>
                 Sennen Hyourou<br>
                 <b>Requirements : Obtained upon mastering Bankai<br></b>

_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Hinamori</FONT> <br>

 <br>
                 reiryoku Blast (Homing Attack if targetted enemy)<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>

			      <br>

                Target<br>
                 <b>Requirements : Obtained upon gaining Shikai<br></b>
    <br>
              Melee Blast (Passive Effect) (Shoot Random blast when you attack)<br>
                <b> Requirements : Mastered Shikai</b><br>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Shunsui</FONT><br>

  <br>
                Irooni<br>
                 <b>Requirements : Obtained upon gaining Shikai</b><br>
                    Your shikai will cycle through five colors, each color having its own unique ability.<br><br>
                    Black: Will allow you to use the Irooni technique to lay shadows on the ground, if anyone steps in one you shunpo to them and attack them.<br>
                    Red: Will allow you to use the Irooni technique to do a two tile melee strike in front of you similar to the Nnoitora throw.<br>
                    Blue: Will allow you to use shunpo fatigulessly.<br>
                    Green: Will allow you to hold a parry for a whole second.<br>
                    White: Will allow you an extra 25% of stamina damage for melee hitting people from behind.
                 <br>

                 Color Cycle with element of choice by clicking the color <br>
                 <b>Requirements : Bankai</b><br>

_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Ikakku </FONT> <br>

 <br>

   Counter (Passive Effect) (Reflects opponents attack time to time)<br>
                <b> Requirements : Obtained upon gaining Shikai<br> </b>

 <br>

   Sword Spin (Auto Counter) (Stuns both the opponent and the user)<br>
                <b> Requirements : Obtained upon gaining Bankai<br></b>
 <br>
   Sword Throw<br>
                <b> Requirements : Obtained upon gaining Bankai<br></b>
_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Ukitake </FONT><br>

  <br>

                 Projectile Absorbtion<br>
                <b> Requirements : Obtained upon gaining Shikai.<br></b>
  <br>

                 Minimal Return Fire<br>
                <b> Requirements : Obtained upon gaining Shikai, allows the user to use one stored energy to fire a blast<br></b>
  <br>

                 Convert Stored Energy<br>
                <b> Requirements : Obtained upon mastering shikai, allows the user to turn 5 stored energy into 50 reiryoku<br></b>
  <br>

                 Maximum Return Fire<br>
                <b> Requirements : Obtained upon gaining Bankai.<br></b>

_________________________________________________________________<br>
<br>
 <FONT COLOR="#ffffff"> Yumichika </FONT><br>

 <br>

 Absorb reiryoku (Passive) (Attack opponent to take their reiryoku and add it to yours)<br>
  <b>Requirements :  Shikai</b><br>
 <br>

 Absorb All reiryoku<br>
 <b>Requirements : Passive Bankai ( When you go Bankai, drains anyone's rei on your screen)</b>
<br>
                 Sakikurue<br>
                 <b>Requirements : Bankai, gets bigger when mastered.<br></b>
_________________________________________________________________<br>


<br><br><br>
<b><u>Hollow</u></b>
<br>
<b><u>In depth: </u></b>Once you become a hollow you have an option of becoming a temporary hollow. If you have accidently become a hollow, press yes when prompted. If you get killed by a Shinigami, your soul will be cleansed, and you'll return to a soul again. If you want to become a hollow, press no when prompted. Once you do, you'll learn instinctively, a skill called Devour, to devour souls to increase your power. One of a hollow's main powers is to roar, which increases its strength and agility. After your powers have increased, and you've devoured 25 souls, and reached Level 250, you'll evolve into a stronger hollow. In this form, you'll be able to use Garganta, a technique where you can travel from each world at will. (Must have 1000 reiryoku and full stamina to use). You'll also learn a small technique to use your reiryoku. reiryoku shower shoots a small shower of reiryoku blasts. After you've devoured 25 more souls, to make a total of 50, and reached Level 500, you'll be able to evolve into a Menos Grande Gillian, a large, feared creature of destruction. As you kill numerous other Menos and hollows, you'll attain Ajuucas or Vastelorde. Upon attaining Menos form, you'll be able to learn a powerful attack called Cero. <br>
<br>
Hollows that are above Level 300 can transform into a more, condensed form, where their power accelerates and expands. When you have achieved Arrancar, You'll be able to use a Zanpakutou, along with Sonido (Which is achieved at level 400). Your previous skill transfers to your Arrancar form, Which means you will not have cero if you don't turn into one as a Menos.<br>If you evolve when you're a Menos, but you will be able to use Cero once as an Arrancar.<br>
Arrancar's true powers are sealed in their zanpakutous, and can be unleashed once one has reached Level 900. This is called your Resureccion. Once you have also reached level 900, your cero will attain an upgrade, becoming wider, and more powerful.
<br>
_______<br>

<br>

<b><u>Hollow</b></u> <br>
<br>

<b>Devour</b>  -   -   -   -   - Allows you to devour Wandering Souls<br>
                        <b>Requirements : Obtained upon turning full Hollow<br>
<br></b>

<b>Garganta</b>  -   -   -   -  Allows you to travel between Earth, Hueco Mundo and Soul Society<br>
                         <b>Requirements : Become a full hollow<br>
</b>

<br>


<b>reiryoku Shower</b>   - Fires a small blast of reiryoku<br>
                         <b>Requirements : First Evolution<br>
<br></b>


<b>First Evolution</b>   - Evolve into a stronger hollow<br>
                         <b>Requirements : Level 250<br></b>
                             <b>25 Soul Devours<br></b>

<br>

<b>Menos Evolution</b>    Evolve into a big, black, hard skinned Hollow<br>
                         <b>Requirements : Level 500</b><br>
                             <b>50 Soul Devours<br></b>
                             <b>First Certification Upgrade<br></b>

<br>


<b>Roar </b> -   -   -   -   -   -Increases your strength for a short while, in exhange for fatigue.<br>
                         <b>Requirements : First Evolution<br></b>
<br>

<b>Cero </b> -   -   -   -   -   -Shoots a red beam of energy<br>
                         <b>Requirements : Menos Evolution<br></b>

<br>

<b>Cero Upgrade</b>    -   Makes your Cero Wider<br>
                         <b>Requirements : Level 900<br></b>

<br>


<b>resurreccion</b>   -    Unleashes your true Hollow form (Arrancar)<br>
                         <b>Requirements : Level 900<br></b>
                             <b>Second Certification Upgrade<br></b>
<br>

<b>Sonido</b>   -   -   -   -   -  Allows you to use teleport around when you double click on screen<br>
                         <b>Requirements : 400 if you go Arrancar before Menos Evolution<br></b>
                             <b>500 if you go Arrancar after  Menos Evolution<br></b>


<br><br>



-Ranks only attainable before Arrancar.-<br>

<br>

<b>Gillian Rank</b>    - Attained upon gaining Menos form<br>

<br>

<b>Ajuucas Rank</b>    - Hidden Hollow kills<br>

<br>

<b>Vastelorde Rank</b> - Hidden Hollow kills <br>

<br><br>

<b><u>Resurreccions</u></b><br>
__________________<br>
<br>



_________________________________________________________________<br>
<br>
  <FONT COLOR="#ffffff"> Cirruci </FONT>   <br>

  <br>
                  Shrapnel<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>

                 <br>

                 Yoyo<br>
                 <b>Requirements : Mastered resurreccion<br></b>
			     (Control movement using your cardinal arrow directions, you can move yourself by using diagonals)<br>
_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff">Volcanica </FONT>   <br>

  <br>
                  Fire Blast<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>
				 Chargable blast, allowing better blasts the longer you charge.<br>
				 A firey punch technique, with a big knockback. While charging your blast use throw for a fire punch, 20 second cooldown even if you miss<br>


_________________________________________________________________<br>

<br>
   <br>
   <FONT COLOR="#ffffff">Nnoitora</FONT>   <br>
<br>
                  Ranged Slice(use throw to hit anyone one tile AND two tiles in front of you)<br>
                  <b>Requirements : Obtained gaining resurreccion</b><br>
<br>
                  Extra Strength(If your speed attribute is equal to your power attribute, resurreccion enhances strength by .05)<br>
                  <b>Requirements : Obtained gaining resurreccion</b><br>


_________________________________________________________________<br>

<br>
   <br>
   <FONT COLOR="#ffffff">Barragan</FONT>   <br>
<br>
				  In Resurreccion-<br><br>
                  Area of effect, drains opponents health and ups their fatigue by simply being near you.<br>
                  This ability comes with a toggler that allows you to choose one of three power outputs of this AoE<br>
                  The first and base ability upon activating resurreccion is a three tile drainer.<br>
                  The second level to this ability drains your own reiryoku by double the amount of normal resurreccion and increases the AoE to four tiles, also enhancing the amount of drain the enemies take on health and fatigue.<br>
                  The third level to this ability drains your reiryoku by quadruple the amount of normal resurreccion and increases the AoE to five tiles, enhancing the amount of drain the enemy takes on health and fatigue.<br>


_________________________________________________________________<br>
<br>
   <br>
   <FONT COLOR="#ffffff">Nell</FONT>   <br>
<br>
       Spear Throw<br>
    <b>Requirements :  Obtained gaining resurreccion</b><br>
<br>
                  Absorb Cero(passive, negate all ceros fired at you)<br>
                  <b>Requirements : Obtained gaining resurreccion</b><br>



_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff"> Luppi </FONT>   <br>

  <br>
                  Tentacle<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>

                 <br>

                 Defense<br>
                 <b>Requirements : Mastered resurreccion<br></b>
			     (Invunrability. You cannot attack while in this mode)<br>

_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff">Del Torro </FONT>   <br>

  <br>
                  Ram(Run into your opponent to cause damage<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>



_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff">Stark </FONT>   <br>

  <br>
                  Gun fire: Shoot cero out of your dual pistols by using the throw verb.<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>

                 <br>

                 Soul Wolves: Guide a cero wolf to your opponent diagonals included, explodes fast.<br>
                 <b>Requirements : Mastered resurreccion<br></b>


_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff">Gantenbainne</FONT>   <br>

  <br>
                  Dragon <br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>
  <br>
                  Dragon Punch<br>
                 <b>Requirements : Obtained upon mastering resurreccion<br></b>


_________________________________________________________________<br>

<br>
  <FONT COLOR="#ffffff">Shawlong </FONT>   <br>

  <br>
                  Counter(Passive)(Reflects opponents attack time to time) <br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>
  <br>
                  Projectile Counter(Passive)(Allows you to combat sonido to someone randomly from a distance after getting hit with a projectile) <br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>
  <br>
                  Eviscerate(Technique)(Depending on your speed attribute this powerful move will deliver three shunpo strikes to your opponent(s).) <br>
                 <b>Requirements : Obtained gaining mastering resurreccion<br></b>

_________________________________________________________________<br>


<br>
  <FONT COLOR="#ffffff">Grimmjow </FONT>   <br>

  <br>
                  Pebbles<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>
  <br>
                  Laceration<br>
                 <b>Requirements : Obtained mastering resurreccion<br></b>


_________________________________________________________________<br>
<br>
  <br>
  <FONT COLOR="#ffffff">Syzael </FONT>   <br>

  <br>
                 Ink Shot (Shoots ink. If hits the opponent, creates am agressive clone of him/her towards them. Will lead to ambush them) <br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>



_________________________________________________________________<br>


<br>
  <FONT COLOR="#ffffff">Zommari Leroux </FONT>   <br>

  <br>
                  Limb Control (Gain control of limb temporarily by hitting the tech one and attacking the enemy, you will get a choice to either take over an arm to hinder attack speed or a leg to hinder movement speed).<br>
                 <b>Requirements : Obtained gaining resurreccion<br></b>



_________________________________________________________________<br>


<br><br><br>

<b><u>Quincy</u></b>
<br>
<b><u>In depth:</u></b> Quincy has the natural ability to manipulate reiryoku. On becoming one, you'll be able to materialize a bow made from surrounding reiryoku and shoot arrows. Once you have mastered this technique, you'll learn a technique called Hirenkyaku. A technique similar to Shunpo, but similar allowing you more time to use this move. It's agility increases evasive manoeuvrability and can be used to deliver punishing shots from your bow at close range.
<br>
There comes a time when a Quincy requires more power to keep up with their opponents. To Attain Sanrei, you must have your bow and Hirenkyaku mastered.  Along with a number of hollow kills, level 400 and first upgraded certification, it will allow access to Sanrei. Once you have mastered Sanrei, your bow will materialize into a solid format, which the color can be customized. With Sanrei, you have the option of breaking the glove off from your hand. Doing so will absorb all
<br>
The spirit particles and manifest it into one, single, godlike bow. This effect is temporary, yet you can re-use your glove and master your bow again. Two breaks will enable you to gain Silver Tubes. A opportunistic attack. Quincy has a limit with the Sanrei. Once one has reached Level 1000. Their bow will evolve into an ultimate bow. A bow of destruction which has a rapid firing speed.
<br>

______________________________________________________________________________________<br>
<br>



<b>Bow </b>         - Shoots arrows made from your own reiryoku <br>
                        <b>Requirements : Obtained when you get Quincy at 100 Level<br></b>

<br>

<b>Bow Styles</b>         - Hitting throw while wielding your bow allows you to switch through the three bow holding styles, each style has its own passive ability on your arrows. <br>
                        <b>Horizontal Hold - Power arrows, more damage less speed. Diagonal Hold - Delayed three tile shooting(amped in released sanrei and in final bow). Vertical Hold - Speed arrows, range increased(weaker).<br></b>

<br>

<b>Hirenkyaku </b>        - Allows for combat hirenkyaku, when in hirenkyaku you stand in melee range and blare arrows at your opponent, you'll teleport all around him. Activate and double click a turf to teleport to it. <br>
                        <b>Requirements : 100% Bow Mastery<br></b>

<br>


<b>Sanrei Glove</b>       -  Allows you to materialize your bow when 100% mastered. You can break it to gain God Status until you relog<br>
                         <b>Requirements : Mastered Bow<br>
                                           Second certification upgrade <br>
                                          Mastered bow<br>
                                          Mastered Hirenkyaku<br
                                          30,000 Stamina<br>
                                          4,000 reiryoku<br>
                                          50 weak hollow kills<br>
                                          30 medium hollow kills<br>
                                          20 strong hollow kills<br>
                                          30 menos kills<br></b>
<br>

<b>Seele Schneider </b>        Ability 1) - Allows you to fire a powerful arrow with circulating spiritual particles emulating a chain saw-like power, area of effect 3x3 when shot the arrow stops four tiles upon shooting and goes to work. <br>
                               Ability 2) - Allows you to melee with seele schneider while wielding your bow, damage is reiryoku based defense is still calculated normally for the opponent but based on their reiryoku.
                         <b>Requirements : Broken Sanrei once, level 400<br></b>
<br>

<b>Silver Tubes </b>        - Allows you to Stun your enemy and cause some seriouse damage <br>
                         <b>Requirements : Broken Sanrei twice<br></b>

<br>

<b>Final Bow</b>        - The ultimate quincy bow <br>
                         <b>Requirements : Obtained when Level 1050<br></b>
                                          <b>Broken Sanrei Twice<br></b>






<br><br><br>
<b><u>Orihime</u></b>
<br>
<b><u>In depth:</u></b> As an Orihime, the first thing you'll be able to do is to release your fairies. You'll be able to throw them and deliver quick damage. Santen Kesshun, is a mobile shield that is attained at level 200. Solid defense. Kouten Zanshun will be learned when you have mastered Santen Kesshun.Kouten Zanshun is a clickable, attack fairy that is dangerous to long range users. Souten Kisshun is the main arsenal of being a Orihime. Attained at Level 300, you'll be able to heal yourself, and others, giving them and you a tactical advantage.<br>
__________<br>
<br>

<b>Shun Shun Rikka</b>       -  Release your six fairies to increase your power!<br>
                            <b>Requirements : First Upgraded Certification<br>
                                                   Level 150<br>
                                                   Chosen "Orihime Type" on Pop up display<br></b>

<br>

<b>Fairy Passives </b>       - Passives range from increased distance on fairy throw (Lv400), an ability with santen kesshun if you're hit with a projectile without it on, you have a random chance to negate it (Lv500), a tracking move (Lv600), a reiryoku regeneration passive (Lv700), an increased stamina regeneration passive (Lv800), and a strength passive (Lv900). These can only be used one at a time, and you activate them by using F1-6.<br>
                            <b>Requirements : Level 400+<br></b>

<br>

<b>Santen Kesshun </b>       - Mobile Shield that protects you from anything. Though you do have a hard to reach blind spot.<br>
                            <b>Requirements : Level 200<br></b>

<br>
<b>Kouten Zanshun</b>       - Releases your Attack Fairy. Moveable by clicking on your screen.<br>
                            <b>Requirements : Level 250, Mastered Santen Kesshun<br></b>

<br>

<b>Souten Kisshun </b>       - Allows you to heal others, and yourself.Your main power.<br>
                            <b>Requirements : Mastered Kouten Zanshun<br>
                                                   Level 300<br>
                                                   Second Certification Upgrade<br></b>

<br>

<br><br><br>
<b><u>Sado</u></b>
<br>
<b><u>In depth:</u></b> As a Sado, you'll be able to release an arm, that liquidises around your right arm, giving you a dramatic boost in strength.
This arm is called Brazo Derecha de Gigante. Around level 200, your arm will be able to release a blast, by charging up reiryoku.
Once you have reached level 550, your arm will evolve and allow you usage of a reiryoku blast called El Directo. This attack allows you to charge your blast power to 500 but to attain this skill you must of mastered Blast beforehand.
As your power increases and upon reaching level 1000, you'll learn your offensive arm, that will raise your strength unbelievable. This arm is called Brazo Izquierda del Diablo and can be attained when you have mastered El Directo as well.
Along with Brazo Izquierda del Diablo, when you reach level 1100, this arm will be capable of unleashing an attack called La Muerte. An attack so devastating, and vicious, it creates a skull shaped creator.
<br>
___________<br>
<br>

<b>Passive abilities. </b>          <br>
                             The right arm doesn't drain your reiryoku upon use, with the shield addition to the right arm you'll randomly block projectiles, and with the left arm upgrade you can charge your blast even faster.<b><br></b>

<br>

<b>Brazo Derecha de Gigante </b>    - Materializes your arm. <br>
                             <b>Requirements : Level 150<br>
                                                   First Upgraded Certification<br>
                                                   Chosen "Sado Type" on Pop up display.<br></b>

<br>

<b>Blast </b>           - Shoots a blast of Reiryoku<br>
                             <b>Requirements : Level 200<br></b>

<br>


<b>Brazo Derecha De Gigante Upgrade</b>   - Improves your current arm into a more powerful form<br>
                             <b>Requirements : Level 550<br>
                                                   Mastered Blast<br></b>


<br>

<b>El Directo </b>          - A powerful melee hit done by firing a blast in melee range.<br>
                             <b>Requirements : Upgraded arm<br>
                                                   Mastered Blast<br></b>

<br>


<b>Brazo Derecha De Gigante Shield</b>   - Adds a shield to your right arm<br>
                             <b>Requirements : Level 850 with mastered El Directo.<br>
                                                   Mastered Blast<br></b>


<br>

<b>Brazo Izquierda del Diablo </b>     - Materializes your left offensive arm<br>
                             <b>Requirements : Level 1000<br>
                                                   Mastered El Directo<br>
                                                   Second Certification Upgrade<br></b>

<br>

<b>La Muerte  </b>         - Most powerfull melee attack a Sado can inflict.<br>
                             <b>Requirements : Level 1100<br></b>


<br><br><br>


<b><u>Shinigami Representive</u></b>

<b><u>In depth: </u></b>Representatives are just the same as Shinigami but have been artificially made and cannot learn Kidou.<br>
You will attain Shikai at level 300+, and 50 soul burials.<br>
The thing which makes a Kidouless different from Shinigami is their ability to  attain Bankai Early, between levels 700-900.<br>
But the big difference is that, when they are made they have a hollow soul residing within them. After level 400, there will be a 20% chance that inner hollow will take over you right before knock out.<br>
This will result a half masks. When one has encountered 10 of these, it becomes unbearable. Talking to Shinji at level 750, will enable you to fight that locked up beast. If the battle is lost, you can try again.<br>
But If you win, your inner hollow will be tamed, and they will grant you the ability to wear a mask, that increases your statistics overall.<br>
Once your mask time has reached 100 seconds, your hollow will teach you Cero. One could say, you'll be onpar with a fully developed Arrancar at this stage.
<br>

<br>
_________<br>
<br>


<b>Shikai</b>           -  - Allows you to release your Zanpakutou<br>
                        <b>Requirements : Level 250-400<br>
                                               First certification upgrade <br>
                                              50 Soul Burials <br></b>
<br>

<b>Bankai</b>           -  - Allows you to release your true Zanpakutou's power (Weaker than normal shinigami bankai).<br>
                        <b>Requirements : Level 700-900<br>
                                               First certification upgrade <br>
                                              100 Soul Burials <br>
                                              Level 700-900 (It's random between these levels)<br></b>


<br>
<b>Soul Burial</b>           -  - Send Souls to Soul Society<br>
                        <b>Requirements : Gained when turned into a Shinigami<br> </b>

<br>
Each mask has it's own passive ability, such as: 1.)+Strength || 2.)+Defense/Stamina Regen || 3.)+Reiatsu || 4.) +Reiryoku/Reiryoku Regen || 5.)Stamina+Reiryoku Regen/Fatigueless Cero || 6.)Cero Upgrade
<br>
<b>Mask</b>            -  - Resonance with your hollow, borrowing their power. <br>
                        <b>Requirements : Level 750<br>
                                               Second certification upgrade <br>
                                              10 half mask encounters + Talk to Shinji<br></b>
<br>

<b>Cero</b>            -  - Fires a powerful blast <br>
                        <b>Requirements : Mastered Bankai<br></b>
<br>
_______________________________________________________________________________________________________________<br>

<br><br><br>

<b><u>Weaponist</u></b>
<br>
<b><u>In depth:</u></b> Weaponries are the main speciality for this race.  Once you've become one, at level  150 you will be able to use the slugger bat, kick the soccer ball at scary, fast speeds and be able to have fun with the rocket launcher, which doubles up as a machine gun. <br>
At level 300, you'll have enough free time, and be able to taunt your opponent, negating any of their power ups, giving you the perfect edge.<br>
At level 500, if you have second certification upgrade, you'll be given Golden Kannonball, which serves greatly for a projectile move, even though it's slow, it serves a great amount of damage. <br>
At level 1000, you'll be looking for action, but you have these irritating people getting in your way...You'll learn Rage and you won't be responsible to what happens to your opponent. <br>


______________________________________________________________________________________<br>
<br>



<b> Soccerball </b>         - You kick the ball away, and will come back to you at scary speeds <br>
                        <b>Requirements : Pick it up at any park<br></b>

<br>

<b> Slugger Bat </b>         - Hard bat, that enabled you to homerun people, shooting them far away. <br>
                        <b>Requirements : Pick it up at the Urahara Shop<br></b>

<br>

<b> Rocket Launcher </b>         - You can fire rockets, which split up. It's hard to aim but hey! It doubles up as a machine gun. Your opponents will turn away as the bullets hit them in the facE..! In rage mode this will be a flame thrower.<br>
                        <b>Requirements : Pick it up at the Urahara Shop<br></b>
<br>

<b> Cane </b>         - Flower like cane which provides great protection from projectiles, and allows you to retaliate against some attacks. <br>
                        <b>Requirements : Level 800<br></b>
                                           Pick up in one of the convenient homes on Earth. <br>

<br>

<b>	Golden Kannonball </b>         - You can throw a gold ball of emitted reiryoku, which moves slowly but does great damage. <br>
                        <b>Requirements : Level 500<br></b>
                                           Second certification upgrade <br>
<br>

<b> Taunt </b>         - Negate people's strength gains to give you the edge. <br>
                        <b>Requirements : Level 300<br></b>


<br>

<b> Rage </b>         -  Show them what you're made of, by going mental. <br>
                        <b>Requirements : Level 1000<br></b>
                                           Second certification upgrade <br>

<br>
"}
var/const
	second = 10
	minute = 600
	hour = 36000
	day = 864000
mob/var
	trohanquestinvasion=0
	trohanquestsurvival=0
	trohanquestCTF=0
	trohanquestichigo=0
	bannedfromtournament=0
	bannedfromsurvival=0
	bannedfromdodgeball=0
	bannedfromCTF=0
	bannedfrominvasion=0
	bannedfromichigo=0
	//questvars
	objective=""
	opobjective=""
	findprofessor=0
	findakane=0
	familyquest=0
	akanecollect=0
	akaneparts=0
	Mdefense=10
	defense=10
	Mreiryoku=10
	reiryoku=10
	buntacollect=0
	buntaparts=0
	//questvars
	loginskip=0
	rogue=0
	leavetime=0
	skillpoints=0
	shikaiexpected=0
	npcstuff=0
	npctalks=0
	ctfwins=0
	CIDreset=0
	arenafighter=0
	list/shuriken=list()
	list/fairies=list()
	list/petals=list()
	list/ignores=list()
	trohanquest=0
	trohanquesttime=null
	race_identity="None"
	talkedtoshinigamiteacher=0
	yoout=0
	santareset=0
	savedID=0
	invitetoggle=1
	avatarurl="<IMG SRC='http://www.byond.com/members//files/default2.bmp' align='left'></IMG>"
	info="<b><i><u>About me:</b></i></u> -insert text-.<br><br><hr><b><i><u>My interests:</b></i></u> -insert text-."
	profilestyle={"<center><style>A:hover{color: gold} A:link{color: gold} A:visited{color: rgb(153,153,0)} a:hover{color: rgb(0,0,200)} Body{scrollbar-3dlight-color: gold;scrollbar-arrow-color: #b8860b;scrollbar-base-color: #ffd700;scrollbar-darkshadow-color: #b8860b;scrollbar-face-color: #ffd700;scrollbar-highlight-color: #b8860b;scrollbar-shadow-color: #b8860b;cursor: crosshair;border: 10px ridge gold;border-width: 10;font-family: Verdana;font-size: 8pt;color: gold;background: black}</style>"}
	yen=100
	spyBan=0
	spyID=0
	bankaiexpected=0
	kaien=0
	beatkenpachi=0
	beatbyakuya=0
	beatrukia=0
	beatgin=0
	beathinamori=0
	beatkira=0
	beattoushirou=0
	Ltsukishiro=0
	beatukitake=0
	stamcap = 150000
	back = 0
	ambushnpc=0
	fairy1="1"
	fairy2="2"
	mobP=0
	fairy3="3"
	fairy4="4"
	Lshunkou=0
	fairy5="5"
	fairy6="6"
	strcap = 8000
	reicap = 1300
	bankedyen=0
	Placeh
	barragan=0
	gotit = 0
	dropped=0
	freepass=0
	Larrmaskremove=0
	side=0
	background
	dragon=0
	profile
	haschallengedishida=0
	beatikkaku=0
	age=0
	battlelevel=0
	Ldragonpunch=0
	Lulqregen=0
	cangetmask=0
	fixedverbs=0
	Lgarganta=0
	Lbala=0
	Lroar=0
	Lreishower=0
	Lshootarrow=0
	Lwieldbow=0
	Lsoulburial=0
	Lsadoarmone=0
	Linouerelease=0
	beatrenji=0
	purchasepower=0
	purchasespeed=0
	purchasecritical=0
	critical=0
	nell=0
	Lbakuen=0
	Lskewer=0
	Lzomdefend=0
	grimm=0
	Lwave=0
	purchaseability=0
	shunkouM=30
	Seat = 0
	shikaiclass="None"
	power=0
	speed=0
	healM=30
	renamedfairies2=0
	Lwatertornado=0
	ability=0
	truestrength=0
	powerups=0
	easygamewins=0
	mediumgamewins=0
	hardgamewins=0
	ISweaponist=0
	shunsui=0
	rukongai=0
	hasusedsanrei=0
	doingzekkou=0
	truestam=0
	fong = 0
	insquad2=0
	Lsenkei=0
	truereiatsu=0
	trieddoll=0
	Leviscerate=0
	wound=0
	hud = 1
	allowed2createguild=0
	Lzekkou=0
	viewing = 0
	inguild=0
	guildname=""
	soulburied=0
	Lluppi2=0
	finalbow=0
	allowedinurahara=0
	Lenjin=0
	Lreirelease=0
	wanderingsoul=0
	Lsmash=0
	Ldevour=0
	notes
	seeleschneider=0
	Lseeleschneider=0
	souls=0
	luppi=0
	aizenpos=0
	aizenhelper=0
	exp=0
	maxexp=500
	allowedtogo=0
	immunitytoburial=1
	isuraharaguy=0
	gigaidoing=0
	Lhyourou=0
	Lshieldarm=0
	Lsense=0
	torro=0
	reiatsu = 10
	enemynpc=0
	tousen
	Mreiatsu = 10
	slowed = 0
	strength = 10
	Mstrength = 10
	muted=0
	maskarran=0
	stam=1000
	Mstam=1000
	weakhollowkills=0
	bat=0
	octo=0
	spider=0
	fishbone=0
	Lheal=0
	armRED=0
	armGREEN=0
	armBLUE=0
	nnoitora=0
	sanreiM=10
	Lkisshun=0
	kisshunM=40
	rukia=0
	hasBankai=0
	medhollowkills=0
	gigai=0
	Lcero=0
	auraRED=0
	auraGREEN=90
	auraBLUE=120
	Ldiablo=0
	encounter=0
	shinigami2npc=0
	captainnpc=0
	guildabilitycheck=0
	arrancarnpc=0
	Llaceration=0
	ajuucanpc=0
	vasterodenpc=0
	mask=1
	gotmaskability=0
	hasSanrei=0
	shunpoM=40
	Ldirecto=0
	directoM=40
	volcanica=0
	tijereta=0
	vastboost=0
	faccion=""
	namo=""
	ulquiorra=0
	commander=0
	Lzanshun=0
	Lkesshun=0
	stronghollowkills=0
	sadoarmtwo=0
	superhollowkills=0
	playerhollowkills=0
	swordreiatsu=0
	spyQuincy=0
	spyHollow=0
	spyEspada=0
	spySquads=0
	spySay=0
	representative=0
	isvaizard=0
	phonenumber=0
	spyShinigami=0
	knockedout=0
	ISshinigami=0
	pastdelay=0
	leveluparrancar=0
	cirruci=0
	Lhiren=0
	kenpachi=0
	jakka=0
	Ltarget=0
	Lnake=0
	Lenkosen=0
	enkosenM = 40
	zanshunM=40
	kesshunM=40
	triedforvai=0
	swordname=""
	ismenos=0
	sparnum
	ISsado=0
	ISinoue=0
	isgillian=0
	playerbase="White"
	basehollowkills=0
	joinedctf=0
	joinedguildwar=0
	joineddodgeball
	RED
	GREEN
	skillpointdeduction=0
	BLUE
	isajuuca=0
	isvasterode=0
	isarrancar=0
	ISquincy=0
	hastreat1=0
	poweruphollow=0
	swordcry=""
	szayel=0
	hollowrank=""
	IShollow=0
	level=0
	NPC=0
	kills=0
	xco=0
	vaizardtime=10
	Mvaizardtime=10
	Lblast=0
	yco=0
	Lraikouhou=0
	Position="Human"
	zco=0
	Money=0
	Lmask=0
	fatigue=1
	view=6
	story="Pending..."
	died=0
	chosensquad=0
	xa=0
	ya=0
	za=0
	captainof=""
	fukuof=""
	fukutaichou=0
	Lrikujoukourou=0
	raikouhouM=30
	Lcompress=0
	hasfuku=0
	captain=0
	Lshakkahou=0
	Lbyakurai=0
	Lsoukatsui=0
	shakkahouM=40
	soukatsuiM=40
	byakuraiM=40
	Lbolt=0
	decreased2=0
	defaultmac="letter+REP"
	komamura=0
	ukitake=0
	gin=0
	renji=0
	arrowM=40
	Lcustom=0
	Larrow=0
	urahara=0
	kira=0
	Lyo=0
	isguard=0
	ichigo=0
	respec4=0
	name1=""
	ycoor=1
	xcoor=1
	maprelocator=0
	zcoor=1
	jiroubou=0
	hash=0
	hinamori=0
	byakuya=0
	sparlearn1=0
	sparlearn2=0
	zomari=0
	sparlearn3=0
	chosenmask1=0
	recounted=0
	viewstat=4
	foodlearn=0
	trainlearn=0
	Lrage=0
	ichinose=0
	Lterasu=0
	Lkanon=0
	realworld=0
	yumichika=0
	stark=0
	toushirou=0
	mayuri=0
	shikaitoggle=0
	tournamentwins=0
	Lkurohitsugi=0
	kurohitsugiM=28
	Lespada=0
	Lcape=0
	poisonedperson=""
	shikaiM=50
	bankaiM=30
	blastM=40
	grandfather=0
	temphollow=0
	shinji=0
	hasShikai=0
	Lpequisa=0
	gottonshikai=0
	talkedtoquincy=0
	Hair=""
	Lstrafe=0
	hollow=0
	recalcbankai=0
	certifyblock=0
	killpoints=0
	attacker
	Lssoukatsui=0
	ssoukatsuiM=30
	Lhaien=0
	haienM=30
	cansense=0
	Ctog = 0
	skin=0
	Lweb=0
	Lconstrict=0
	bankaicool=0
	shikaicool=0
	canenterabk=0
	lasthit
	alreadydid=0
	woken=0
	Ltaunt=0
	supershunpo=0
	hair=0
	squadnum=""
	misskills=0
	missions=0
	onmission=0
	Creating = 1
	eye
	hassavedbefore=0
	Llamuerte=0
	ikkaku=0
	Ltubes=0
	safe=0
	Lwolf=0
	shinified=1
	certify1=0
	certify2=0
	Sbar
	Fbar
	fixed=0
	Lstream=0
	travelling=0
	Rbar
	Mbar
	guildfixness=0
	canbuff=0
	cangarganta=0
	gotboost=0
	newguy=0
	hougyokuguard=0
	Lparry=0
	hasgigai=0
	inhouse=0
	lastkill=""
	arrancartype="none"
	haschallengedsado=0
	Vbar
	neutral=0
	recalcbankai2=0
	hasfought=0
	bowstyle=1
	Lkakushitsuijaku=0
	Lsheath=0
	bowRED=0
	startloc[0]
	rikujoukourouM=30
	bowGREEN=0
	bowBLUE=0
	advancedbow=0
	done=0
	iskanonjiguy=0
	haschallengedorihime=0
	gettinghair=0
	finalform=0
	beingpunished=0
	hinderingtoggle=2
	resreq=900
	lovenote=0
	kaientoggle=0
	Lkaientoggle=0
	yoruichichallengedelay=0
	guildcolor="#87cefa"
	purge1medal=0
	purge2medal=0
	purge3medal=0
	purge4medal=0
	purge5medal=0
	oceanpowermedal=0
	childplaymedal=0
	hardworkmedal=0
	determinationmedal=0
	dayworkmedal=0
	dayfillmedal=0
	cert1medal=0
	cert2medal=0
	fasttoomedal=0
	topworldmedal=0
	godimagemedal=0
	easygamemedal=0
	hardgamemedal=0
	mediumgamemedal=0
	spiritmedal=0
	ninjamute=0
	renjilength=4
	hollowcolor="None"
	weaponistchecker=0
	vaimaskchecker=0
	shinigaminpc=0
	stamregen=0
	reirregen=0
	Lcolortoggle=0
	harribel=0
	Lhirviendo=0
	Lcascada=0
	tubesdoing=0
	Lgetsugaslash=0
	maskicon=0
	strikes=0
	canrename=1
	dyslexic=0
	mutetime=0
	mutereset=0
	color_hair="#000000"
	color_shirt="#000000"
	color_scarf="#000000"
	color_gloves="#000000"
	color_pants="#000000"
	color_headband="#000000"
	color_shoes="#000000"
	color_cape="#000000"
	color_santa="#000000"
	color_arm="#000000"
	color_bow="#000000"
	color_aura="#000000"
	tmp
		mob/person_healing=null
		list/sounds=list()
		clicktargets=null
		cerodoing=0
		doingfood=0
		stunned=0
		doingskewer=0
		spawnselecting=0
		damageeffecting=0
		usingmedallion=0
		newloaddelete=0
		colorizing=0
		haskilledspirit=0
		elfasto=0
		targetshooting=0
		shotsfired=0
		targetpoints=0
		viewingtestness=0
		testnessmoving=0
		intransparency=0
		doingicedragon=0
		hashougyokucore=0
		hougpower=0
		inswordspin=0
		ohpeed=0
		ichigoenhance=0
		getsugaslash=0
		doinggetsugaslash=0
		equipdelay=0
		redteam=0
		blueteam=0
		redflag=0
		blueflag=0
		guildredteam=0
		guildblueteam=0
		insantaevent=0
		dodgered=0
		dodgeblue=0
		hasdodgeball=0
		throwingperson=0
		doingcascada=0
		doinghirviendo=0
		doinglagota=0
		vaiboosted=0
		aicool=0
		ultimatehaxing=0
		doingheal=0
		barrelrolling=0
		atkdly=0
		trwdly=0
		luppifrozen=0
		luppifrozenby
		tournamentstam=0
		reitrainentered=0
		hitsanta=0
		reportafk=0
		squadcool=0
		watching=0
		shot = 0
		realplayer=0
		scoring=0
		invaizard=0
		statdly=0
		lvlupdly=0
		canshield=0
		turndelay=0
		doingswordspin=0
		medalcooldown=0
		ghindicater=0
		onfairythrow=1
		doingshoen=0
		mercdelay=0
		hitinyoruichi=0
		inyoruichichallenge=0
		ghpdly=0
		expcheck=0
		hasusedtaunt=0
		hyrencooldown=0
		blddly=0
		tubehit=0
		injailroom=0
		savedstam=999999
		removingarrmask=0
		OMove
		usedP
		presser
		canpoison=0
		doingthrow=0
		espadarank=""
		popup2=0
		doingtyphoon=0
		inhalfmask=0
		shunkoucool=0
		insadochallenge=0
		draining=0
		gaining=0
		strafe=0
		hasseelehud=0
		ininvasion=0
		doinggas=0
		fairystrength=0
		popupsado=0
		fairystam=0
		fairyreiatsu=0
		ulqregen=0
		fairyshield=0
		fairytracking=0
		fairyrange=0
		doingsword=0
		doingsoccer=0
		beingtargetted=0
		doingdivine=0
		startedwar=0
		identity=""
		hastubeshud=0
		list/HP=list()
		talkedtosupplier=0
		Tx
		Ty
		Tz
		randomhit=2
		overlaysave
		infight=0
		trapdelay=0
		extending=0
		parrying=0
		rei2mult=0
		cantparry=0
		hasparried=0
		bowwield=0
		afk=1
		talkedtoshinji=0
		wieldingsword=0
		viewkey=""
		doingzanshun=0
		reiryokuupgrade=0
		doingfairy=0
		popup=0
		OOC=0
		inshunkou=0
		notryagain=0
		talkdelay=0
		popuporihime=0
		inorihimechallenge=0
		thereforcapture=0
		soccerfiring=0
		canupdatehud=0
		undershield=0
		usingkesshun=0
		Move_Delay=2
		inluminosity=0
		strmult=1
		statusbaron=0
		attackdelaything=0
		eaten=0
		spinbladeout=0
		doingtsukishiro=0
		doinghakuren=0
		chargingblast=0
		color=""
		certify3=0
		hitbyball=0
		cantcero=0
		firingwolf=0
		bpower=0
		doingsadoblast=0
		animating=0
		doingsadoblast1=0
		canplow=0
		luminossteps=10
		inbankai=0
		inrelease=0
		inshikai=0
		shiniOOC=1
		enkosendoing=0
		updatingscore=0
		quincyOOC=1
		barrierhelped=0
		haspequisahud=0
		hollowOOC=1
		espadaOOC=1
		doingyoyo=0
		doingrenjib=0
		askedresolve=0
		talkedtourahara=0
		deactivated=0
		saving=0
		summonedloc=0
		hasfollowing
		goingshikai=0
		doingnake=0
		creating=0
		haskanonhud=0
		saving2=0
		regenerating=0
		burndelay=0
		dripped=0
		shocked=0
		streaming=0
		canshootthree=0
		releasingreiatsu=0
		survivalkills=0
		hasparryhud=0
		hasdigwoodenhud=0
		hasdigmetalhud=0
		killed=0
		arrowdir="Normal"
		firingshuriken=0
		reimult=0
		defmult=0
		canroar=0
		forcefollowing
		inreleasediablo=0
		clickedload=0
		canbeambushed=0
		restation=0
		Fshot=0
		inseat=0
		shadowsparpartner
		firinglauncher=0
		changedstyle=0
		doinghyren=0
		ready=0
		clothpopup=0
		homerun=0
		inhyren=0
		sparringdelay=0
		bodyhindering=0
		cerodelay=0
		armhindered=0
		kendoslash=0
		grappledelay=0
		hassluggerhud=0
		haslauncherhud=0
		hassoccerhud=0
		hasfightingglovehud=0
		haskendohud=0
		haskanonjihud=0
		leghindered=0
		resting=0
		healingperson
		healing=0
		resolving=0
		generating=0
		doingsmash=0
		muertehitter
		nexthit=""
		cont=0
		FinishRP=""
		doingtenshou=0
		sensingalready=0
		doingshunsui=0
		viewed
		lastarrow=0
		cantrainrei=0
		gargantapopup=0
		nextattack=""
		shunsuiclickdelay=0
		outputting=0
		defender=0
		turn=0
		condemned=0
		drainradius=1
		ashed=0
		caughtby
		tsubakiout=0
		doingshunpo=0
		hasmadeaura=0
		host=0
		oocname="OOC"
		viewingnotes=0
		devouring=0
		momentum=1
		hasbeenambushed=0
		spawnedbar=0
		regenthing=0
		sparattack
		dying=0
		spardefend
		hasragehud=0
		usingsenkei=0
		viewingearth=0
		askedtobetemp=0
		kesshundoing=0
		askedtospar=0
		viewingtree=0
		hasweakhud=0
		elect=0
		blasttarget
		throw=0
		reiatsutraining=0
		popuphell=0
		reinorth=0
		inkageyoshi=0
		reisouth=0
		canresolve=0
		doinghaba=0
		reiwest=0
		reieast=0
		clashnorth=0
		choosingrelease=0
		clashsouth=0
		clashwest=0
		clasheast=0
		clashnumber=0
		clashing=0
		asking=0
		canshunpo = 1
		doingsenkei=0
		attackingbankai=0
		hasarrowlefthud=0
		hasarrowrighthud=0
		hasthrowhud=0
		hasraikouhouhud=0
		GOOC=1
		hasrikujoukourouhud=0
		hashaienhud=0
		hasgigaihud=0
		hasshikaihud=0
		hassparhud=0
		hasresthud=0
		hasinvesthud=0
		hasreihud=0
		hasshikai1hud=0
		hasshikai2hud=0
		hasshikai3hud=0
		hasshunpohud=0
		popupishida=0
		popupteam=0
		hasdirectohud=0
		runningfrom=""
		haskurohitsugihud=0
		hassorensoukatsuihud=0
		hasbankaihud=0
		hasbankai1hud=0
		hasbankai2hud=0
		hasarrowhud=0
		hasshieldhud=0
		copied=0
		haszanshunhud=0
		hasburialhud=0
		absorbedcero=0
		hasmuertehud=0
		hashealhud=0
		hascerohud=0
		hasroarhud=0
		hasstrafehud=0
		hasworldgotohud=0
		hasbalahud=0
		hasarrmaskremovehud=0
		hasdevourhud=0
		hasgoneshikai=0
		hasrightarmhud=0
		hasblasthud=0
		hasblast2hud=0
		hasenkosenhud=0
		hastaunthud=0
		hasdiablohud=0
		hasmaskhud=0
		hassoukatsuihud=0
		doingtodoroku=0
		hasbyakuraihud=0
		hasshakkahouhud=0
		hasfairyhud=0
		haslocationhud=0
		doingnake2=0
		hasauracolorhud=0
		hassurpresshud=0
		inlasnoches=0
		hasreiatsureleasehud=0
		hasattackhud=0
		canrest=1
		logtraining=0
		vaicool=0
		doingmuerte=0
		muerte=0
		canparalyze=0
		doing=0
		cantrain=1
		cantattack=0
		warpopup=0
		roaring=0
		random=0
		shadowsparring=0
		cansave=0
		spar1=0
		firinggun=0
		spar2=0
		trainingcool=0
		logtrain=0
		hasshunkouhud=0
		Moving=0
		Frozen=0
		canspar=0
		whispering=0
		gm=0
		attackspeed=11
		arrowpower=0
		kurodoing=0
		surpressing=0
		onphonewith
		ringwho
		kidoudoing=0
		hasdonekuroon=0
		poisoned=0
		poisoned2=0
		paralyzed=0
		intournament=0
		shakkahoudoing=0
		byakuraidoing=0
		hitbysenbon=0
		raikouhoudoing=0
		soukatsuidoing=0
		ssoukatsuidoing=0
		haiendoing=0
		bakudoudoing=0
		rikujoukouroudoing=0
		inscatter=0
		killedguard=0
		hyouOUT=0
		goingbankai=0
		projectileabsorbs=0
		coolingminigame=0
		followdoing=0
		talking=0
		calling
		attacking=0
		evaluated=0
		takingtest=0
		beingfollowed=0
		clickedinvest=0
		bankaiout=0
		kageyoshicool=0
		viewingstory=0
		petalsd=0
atom/movable/var/tmp/bloodmistU=0
mob/var/list/V
obj/var
	testview=0
	used=0
	capsulework=0
	column1=0
	column2=0
	locked=0
	life=0
	worn=0
	hudthing=0
	obMove_Delay=0
	obMoving=0
	fired=0
	forwardzabimaru=0
	tmp
		mob/allowed=0
		mob/owner
		mob/target
		logover
		distance
		stun
		hitbysenbon=0
		hitplace=""
		beingused=0
		hituser
		powerarrow=0
turf/var
	hardness = 1
	cantshunpo=0
	indestructable=0
	destructablewall=0
obj
	Tanning_Bed
		icon='tanningbed.dmi'
		Click()
			switch(input("Choose a skin color.","Skin selection") in list ("White","Tan","Black"))
				if("White")
					usr.icon='BLN Base.dmi'
					if(usr.gender=="female") usr.icon='BLN Fem Base.dmi'
					usr.playerbase="White"
					flick("Close",src)
				if("Tan")
					usr.icon='BLN Base Tan.dmi'
					if(usr.gender=="female") usr.icon='BLN Fem Tan.dmi'
					usr.playerbase="Tan"
					flick("Close",src)
				if("Black")
					usr.icon='BLN Base Black.dmi'
					if(usr.gender=="female") usr.icon='BLN Fem Black.dmi'
					usr.playerbase="Black"
					flick("Close",src)
mob/standard/verb/SaveNow()
	set hidden=1
	if(usr.saving)
		usr<<"Five minute delay on Save."
		return
	usr.saving=1
	if(src.Creating)
		if(usr&&usr.done)
			world<<"<font color=yellow>[usr]([usr.key]) has logged in with a new character!"
			usr.realplayer=1
			usr.loc = locate(23,74,7)
			usr.Money += 100
			usr.xco = 1
			usr.hair=1
			usr.yco = 1
			usr.zco = 1
			usr.OOC = 1
			usr.hasclothes["shirt"]=1
			usr.hasclothes["pants"]=1
			usr.hasclothes["shoes"]=1
			usr.viewkey="[usr.key]"
			usr.newrespecwipe=1
			usr.cansave=1
			usr.Creating = 0
			usr.safe=1
			usr.respec4=1
			usr.creating=0
			players+=usr
			usr.newguy=1
			usr.reiatsu=usr.Mreiatsu
			usr.strength=usr.Mstrength
			usr.stam=usr.Mstam
			usr.race_identity="Human"
			usr.client.mouse_pointer_icon='mouse.dmi'
			for(var/x in usr.keyboard) winset(usr,"macro.[x]","[usr.keyboard["[x]"]]")
			spawn() usr.Regeneration()
			for(var/mob/M in players) if(M&&src)
				if(M.client&&src.client)
					if(M.client.address==usr.client.address&&M!=usr) world<<"<font color=yellow><font size=2><b>[M.name]/[M.key] and [usr.name]/[usr.key] share the same IP address."
			text2file("(New)(<font color=silver>[time2text(world.realtime)]</font>) --- <font color=red>[usr.key]</font>/<font color=red>[usr.client.address]</font>/<font color=red>[usr.client.computer_id]</font><BR>","logins.html")
			usr.savedID=usr.client.computer_id
			spawn() usr.LevelUp()
			spawn() usr.check()
	usr.Savemob()
	spawn(3000) usr.saving=0
mob
	proc
		Savemob()
			if(!disabledsaving&&src.key)
				if(src&&!Creating&&src.cansave&&!src.saving2&&src.realplayer||!Creating&&src.newrespecwipe&&!src.saving2)
					src<<"<i><font color=red>Saving character: ([src.name])([src.key])([src.race_identity]).</b></font></i>"
					src.saving2=1
					var/savefile/F = new("players/[src.key].sav")
					src.V=null
					src.hassavedbefore=1
					src.xco=src.x
					src.yco=src.y
					src.zco=src.z
					var/savedicon=src.icon
					src.icon=null
					var/list/savedoverlays=src.overlays.Copy()
					src.overlays.Cut()
					var/list/savedunderlays=src.underlays.Copy()
					src.underlays.Cut()
					var/icon/savedinsignia=src.mouse_over_pointer
					src.mouse_over_pointer=null
					var/list/savedshuriken=src.shuriken.Copy()
					src.shuriken.Cut()
					var/list/savedfairies=src.fairies.Copy()
					src.fairies.Cut()
					var/list/savedpetals=src.petals.Copy()
					src.petals.Cut()
					var/list/savedoverlays2=src.overlaysave
					src.overlaysave=null
					F["Name"] << src.name
					Write(F)
					src.icon=savedicon
					src.overlays=savedoverlays
					src.underlays=savedunderlays
					src.mouse_over_pointer=savedinsignia
					src.shuriken=savedshuriken
					src.fairies=savedfairies
					src.petals=savedpetals
					src.overlaysave=savedoverlays2
					src.saving2=0
					src<<"<i><font color=green>Character has been successfully saved.</b></font></i>"
		Hardsave()
			var/savefile/F = new("players/[src.key].sav")
			src.V=null
			src.xco = src.x
			src.yco = src.y
			src.zco = src.z
			src<<"Saved."
			F["Name"] << src.name
			Write(F)
mob/var/newrespecwipe=0
var
	DBI = "dbi:mysql:bleachln:localhost:3306"
	username="bln"
proc/GeneratePassword()
    return "j0" + "r" + "0c" + "k"
mob/proc
	Respec()
		src.maxexp=500
		src.Mstam=1000
		src.skillpoints=0
		src.ability=0
		src.power=0
		src.speed=0
		src.purchasepower=0
		src.purchasespeed=0
		src.purchaseability=0
		src.battlelevel=0
		src.reiatsu=10
		src.Mreiatsu=10
		src.strength=10
		src.Mstrength=10
		src.defense=10
		src.Mdefense=10
		src.reiryoku=10
		src.Mreiryoku=10
		var/powerupvar=src.powerups
		src.powerups=0
		if(src.shikaiclass=="Ability"||src.ISinoue) src.purchaseability=1
		if(src.shikaiclass=="Speed"||src.ISquincy) src.purchasespeed=1
		if(src.shikaiclass=="Power"||src.ISsado) src.purchasepower=1
		if(src.ctfwins>0) src.skillpoints+=src.ctfwins*2
		if(src.tournamentwins>0) src.skillpoints+=src.tournamentwins*10
		while(powerupvar>0) if(src)
			if(src.exp>src.maxexp)
				var/difference=src.exp-src.maxexp
				src.exp=difference
			else src.exp=0
			var/emath=(src.maxexp<10000?1.07:src.maxexp>=10000&&src.maxexp<=20000?1.06:src.maxexp>=20001&&src.maxexp<=30000?1.05:src.maxexp>=30001&&src.maxexp<=40000?1.04:src.maxexp>=40001&&src.maxexp<=50000?1.03:src.maxexp>=50001&&src.maxexp<=200000?1.02:1.01)
			src.maxexp=round(src.maxexp*emath)
			src.powerups+=1
			src.level=round(src.powerups*6.5)
			src.Mstam=round(1000+src.Mdefense+(src.powerups*130))
			src.Mreiatsu+=10
			src.Mstrength+=10
			src.Mdefense+=10
			src.Mreiryoku+=10
			src.battlelevel+=20
			src.skillpoints+=4
			powerupvar-=1
	LoadPlayer()
		if(!loginenabled)
			src<<"<b><font color=red>You're not authorized to login.</font></b>"
			del(src)
		if(!src||src.cansave||src.newloaddelete) return
		if(fexists("players/[src.key].sav"))
			if(src)
				var/list/bypass=list("DeathHyren","Kr","ABK","ABK Is Awesome","Liothen","FRFastburn","Terra6","Letsuami")
				for(var/mob/C in players) if(src&&C)
					if(src.client&&C.client)
						if(C!=src&&C.client.computer_id==src.client.computer_id&&!bypass.Find(src.key)&&!bypass.Find(C.key))
							if(src) del(src)
							break
			src.newloaddelete=1
			var/savefile/F2 = new("players/[src.key].sav")
			F2["newrespecwipe"] >> src.newrespecwipe
			if(!src.newrespecwipe)
				F2["powerups"] >> src.powerups
				F2["Name"] >> src.name
				fdel("players/[src.key].sav")
				var/powerupnumber=src.powerups
				src.maxexp=500
				src.Mstam=1000
				src.skillpoints=0
				src.ability=0
				src.power=0
				src.speed=0
				src.powerups=0
				src.purchasepower=0
				src.purchasespeed=0
				src.shikaiexpected=rand(250,400)
				src.bankaiexpected=rand(1000,1200)
				src.purchaseability=0
				src.battlelevel=0
				src.reiatsu=10
				src.Mreiatsu=10
				src.strength=10
				src.Mstrength=10
				src.defense=10
				src.Mdefense=10
				src.reiryoku=10
				src.Mreiryoku=10
				src.powerups=0
				src.freepass=1
				while(powerupnumber>0)
					if(src.exp>src.maxexp)
						var/difference=src.exp-src.maxexp
						src.exp=difference
					else src.exp=0
					if(src.maxexp<10000) src.maxexp=round(src.maxexp*1.07)
					if(src.maxexp>=10000&&src.maxexp<=20000) src.maxexp=round(src.maxexp*1.06)
					if(src.maxexp>=20001&&src.maxexp<=30000) src.maxexp=round(src.maxexp*1.05)
					if(src.maxexp>=30001&&src.maxexp<=40000) src.maxexp=round(src.maxexp*1.04)
					if(src.maxexp>=40001&&src.maxexp<=50000) src.maxexp=round(src.maxexp*1.03)
					if(src.maxexp>=50001&&src.maxexp<=200000) src.maxexp=round(src.maxexp*1.02)
					if(src.maxexp>=200001) src.maxexp=round(src.maxexp*1.01)
					src.powerups+=1
					src.level=round(src.powerups*6.5)
					src.Mstam=round(1000+src.Mdefense+(src.powerups*130))
					src.Mreiatsu+=10
					src.Mstrength+=10
					src.Mdefense+=10
					src.Mreiryoku+=10
					src.battlelevel+=20
					src.skillpoints+=4
					powerupnumber-=1
				ASSERT(src)
				src.newrespecwipe=1
				src.realplayer=1
				src.loc = locate(23,74,7)
				src.Money += 100
				src.xco = 1
				src.hair=1
				src.yco = 1
				src.zco = 1
				src.OOC = 1
				src.hasclothes["shirt"]=1
				src.hasclothes["pants"]=1
				src.hasclothes["shoes"]=1
				src.viewkey="[src.key]"
				src.respec4=1
				src.cansave=1
				src.Creating = 0
				src.safe=1
				src.creating=0
				src.newguy=1
				src.reiatsu=src.Mreiatsu
				src.strength=src.Mstrength
				src.stam=src.Mstam
				src.race_identity="Human"
				src.client.mouse_pointer_icon='mouse.dmi'
				src.verbs+=typesof(/mob/standard/verb)
				spawn() src.Regeneration()
				for(var/mob/M in players) if(M&&src)
					if(M.client&&src.client)
						if(M.client.address==src.client.address&&M!=src&&!M.gm&&!src.gm) world<<"<font color=yellow><font size=2><b>[M.name]/[M.key] and [src.name]/[src.key] share the same IP address."
				alert("Welcome to Bleach: Las Noches! This is the beginning tutorial, speak to the NPCs to proceed through the tutorial and read everything they have to say carefully, enjoy the environment!")
				src<<output("Talk to |NPC| Helper One.", "OutputPane.battleoutput")
				src<<"<font size=3>If you've made macros here before using this new system, you may need to relog to use them, they're not gone."
				text2file("(New)(<font color=silver>[time2text(world.realtime)]</font>) --- <font color=red>[src.key]</font>/<font color=red>[src.client.address]</font>/<font color=red>[src.client.computer_id]</font><BR>","logins.html")
				src.savedID=src.client.computer_id
				spawn() src.LevelUp()
				spawn() src.check()
				src.Hardsave()
				sleep(1)
			else
				F2["verbs"] << initial(src.verbs)
				Read(F2)
				ASSERT(src)
				src.verbs+=typesof(/mob/standard/verb)
				for(var/x in src.keyboard) winset(src,"macro.[x]","[src.keyboard["[x]"]]")
				src.cansave=1
				if(!src.IShollow||src.isarrancar) src.overlays=list()
				src.underlays=list()
				if(!beingpunished) src.loc=locate(src.xco,src.yco,src.zco)
				if(!src.key)
					logindelay=0
					del(src)
				if(src.ckey=="heinetank") src<<"You've secretly logged into the game."
				else world<<"<font color=yellow>[src]([src.key]) logged in!"
				src.realplayer=1
				src.Mstam=round(1000+src.Mdefense+(src.powerups*130))
				if(src.knockedout)
					src<<"You are knocked out for three minutes because you disconnnected while knocked out."
					src.knockedout=1
					src.Frozen=1
					src.doing=1
					src.stam=0
					src.overlays+='ko.dmi'
					spawn(1200) if(src.knockedout)
						src.doing=0
						src.overlays-='ko.dmi'
						src.Frozen=0
						spawn()  src.Regeneration()
						src.knockedout=0
				if(src.stam>src.Mstam) src.stam=src.Mstam
				if(src.strength>src.Mstrength) src.strength=src.Mstrength
				if(src.reiryoku>src.Mreiryoku) src.reiryoku=src.Mreiryoku
				src.OOC = 1
				src.icon_state=""
				if((src.x>=181&&src.y>=181&&src.z==7)||(src.x>=101&&src.y>=101&&src.z==2)||src.z==13) src.loc=locate(8,193,8)
				if(src.finalform)
					src.finalform=0
					src.arrowM=80
					src.sanreiM=50
					src.advancedbow=0
				src.pixel_x=0
				src.pixel_y=0
				src.poisoned=0
				src.poisoned2=0
				src.killpoints=round(src.killpoints)
				src.viewkey="[src.key]"
				src.defense=src.Mdefense
				src.reiatsu=src.Mreiatsu
				src.strength=src.Mstrength
				src.slowed=0
				src.sight=0
				src.Move_Delay=2
				if(src.hollowcolor=="")
					if(src.bat) src.hollowcolor=pick("1","2","3","4","5","6")
					if(src.octo) src.hollowcolor=pick("1","2","3")
					if(src.fishbone) src.hollowcolor=pick("gray","blue","green","red")
				if(src.nnoitora&&src.hasclothes["zanpakutou"]==1)
					src.hasclothes["zanpakutou"]=0
					src.hasclothes["zanpakutounnoitora"]=1
				if(src.ichigo&&src.gottonshikai) src.wearingclothes["sheath"]=0
				if(src.z==8)
					if(src.x>=141&&src.y>=118)src.loc=locate(8,193,8)
					if(src.x>=119&&src.x<=199&&src.y>=116&&src.y<=198)src.loc=locate(8,193,8)
				src.verbs -= /mob/tournament/verb/Join
				src.OverlayUp()
				if(!src.allowed2createguild&&!src.guildabilitycheck)
					src.allowed2createguild=1
					src.guildabilitycheck=1
				spawn()
					src.scoring=1
					spawn(6000) src.scoring=0
					src.LevelUp()
				spawn() src.Regeneration()
				if(!src.mutereset)
					src.muted=0
					src.mutetime=0
					src.mutereset=1
				if(src.muted) spawn() src.mutetimer()
				if(src.shikaiexpected==0) usr.shikaiexpected=rand(250,400)
				if(src.bankaiexpected==0) usr.bankaiexpected=rand(1000,1200)
				if(src.travelling)
					src<<"Since you've relogged during your portalling delay, it has been restarted."
					spawn(3000)  src.travelling=0
				if(!src.ISinoue&&!src.ISquincy&&!src.ISsado&&!src.ISshinigami&&!src.IShollow&&src.died&&!src.soulburied) src.overlays+='soulchain.dmi'
				if(src.doingzekkou)
					src<<"You have relogged during the delay of Higa Zekkou, thus resetting the delay."
					spawn(5000)  src.doingzekkou=0
				if(src.allowedtogo)
					spawn() src.DeathTime()
					src.loc=locate(8,193,8)
				if(!src.sparlearn1)src <<output("Talk to |NPC| Helper One.", "OutputPane.battleoutput")
				if(!src.foodlearn&&src.sparlearn1)src <<output("Take a bite of food.", "OutputPane.battleoutput")
				if(!src.trainlearn&&src.foodlearn&&src.sparlearn1)src <<output("Talk to |NPC| Helper Three.", "OutputPane.battleoutput")
				if(src.sparlearn1&&src.foodlearn&&src.trainlearn)src <<output("Welcome to Bleach: Las Noches.", "OutputPane.battleoutput")
				if(src.Lreishower&&src.isarrancar) src.Lreishower=0
				if(src.ISweaponist&&!src.fixed)
					src.fixedverbs=0
					src.fixed=1
				if(src.ISweaponist&&!src.weaponistchecker)
					src.hasclothes["fightinggloves"]=0
					src.hasclothes["kendo"]=0
					src.hasclothes["soccerball"]=0
					src.hasclothes["jintabat"]=0
					src.hasclothes["ururugun"]=0
					src.hasclothes["kanonjicane"]=0
					src.weaponistchecker=1
					src<<"<b><font color=yellow>BLN Help: Your first weapon can be located at Uraharas, all six weapons are hidden around the game, have fun!"
				src.V=null
				src.muertehitter=null
				src.person_healing=null
				if(src.name=="None"||src.name=="Special") src.name="[src.name][rand(1,100)]"
				src.fixverbs()
				spawn()  src.Stats2()
				if(src.captain) src.TakeCaptain()
				if(src.Seat) src.Seat=20
				if(src.eatingramen)
					src<<"Your delay on eating ramen has been reset."
					spawn(600) src.eatingramen=0
				if(src.eatingsalad)
					src<<"Your delay on eating salad has been reset."
					spawn(600) src.eatingsalad=0
				if(src.eatingriceballs)
					src<<"Your delay on eating rice balls has been reset."
					spawn(400) src.eatingriceballs=0
				if(src.drinking)
					src<<"Your delay on drinking sake has been reset."
					spawn(1000) src.drinking=0
				if(src.shakkahouM>=100&&src.ISshinigami&&src.Position=="Shinigami Trainee"&&src.level>=150) spawn(3000)  src.shinified=1
				if(src.pastdelay==2)
					src<<"You've reset your delay on past battling."
					spawn(3000) if(src) src.pastdelay=0
				if(src.yoruichichallengedelay)
					src<<"You've reset your delay on yoruichi challenge."
					spawn(3000) if(src) src.yoruichichallengedelay=0
				if(src.isvaizard&&!src.representative)
					src.isvaizard=0
					src.mask=0
					src.Lmask=0
					src.cangetmask=0
					src.verbs-=/mob/vaizard/verb/Mask
				else
					if(!src.isvaizard&&src.representative) src.isvaizard=1
				if(!src.maskicon&&src.chosenmask1) src.maskicon=src.mask
				if(src.ISshinigami&&src.representative&&!src.recalcbankai)
					src.bankaiexpected=rand(700,900)
					src.recalcbankai=1
				if(src.ISshinigami&&!src.representative&&!src.recalcbankai2)
					src.bankaiexpected=rand(900,1200)
					src.recalcbankai2=1
				if(!src.vaimaskchecker&&src.isvaizard)
					src.chosenmask1=0
					src.vaimaskchecker=1
					src<<"<b><font color=yellow>BLN Help: Due to mask fixes and changes, you're able to reselect your mask."
				if(tournament)
					if(tournamentregis&&(!src.bannedfromtournament))
						src<<output("<font size=2><font color=yellow>A tournament with a level requirement of [minimumpeople]-[maximumpeople] has started, click the Event pulldown and click Tournament Join to enter, five minutes and the registration will end, prize is 10 SP.", "eventoutput.eventoutput")
						src.verbs += /mob/tournament/verb/Join
						winset(src,"event_command2", "parent=event_menu;name=\"&Tournament\";command=join;is-disabled=false")
					else winset(src,"event_command2", "parent=event_menu;name=\"&Tournament\";command=join;is-disabled=true")
				if(invasionregis&&(!src.bannedfrominvasion))
					if(seireiteiinvasion)
						src<<output("<font color=yellow><b>An invasion of Seireitei is being planned, the objective for Invaders is to eliminate the Yamamoto NPC, while the Defenders eliminate the Invaders while protecting the Yamamoto NPC. Note: You must be within view of the NPC to receive rewards.", "eventoutput.eventoutput")
						if(src.ISshinigami||!src.IShollow)
							src.verbs += /mob/invasion/verb/invasionjoin2
							winset(src, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=false")
						if(!src.ISshinigami||src.representative)
							src.verbs += /mob/invasion/verb/invasionjoin1
							winset(src, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=false")
					if(lasnochesinvasion)
						src<<output("<font color=yellow><b>An invasion of Las Noches is being planned, the objective for Invaders is to eliminate the Aizen NPC, while the Defenders eliminate the Invaders while protecting the Aizen NPC. Note: You must be within view of the NPC to receive rewards.", "eventoutput.eventoutput")
						if(!src.ISshinigami||src.representative)
							src.verbs+=/mob/invasion/verb/invasionjoin2
							winset(src, "event_command4", "parent=event_menu;name=\"&Invasion: Defend\";command=invasionjoin2;is-disabled=false")
						if(!src.IShollow)
							src.verbs+=/mob/invasion/verb/invasionjoin1
							winset(src, "event_command3", "parent=event_menu;name=\"&Invasion: Invade\";command=invasionjoin1;is-disabled=false")
				if(survivalregis&&(!src.bannedfromsurvival))
					src<<output("<font color=yellow><b>A survival challenge is being plotted for Earth, if you wish to join this survival go to the Event pulldown and hit the Survival option! Destination = <u>[survivalmap]</u>", "eventoutput.eventoutput")
					src.verbs += /mob/survival/verb/survivaljoin
					winset(src, "event_command5", "parent=event_menu;name=\"&Survival\";command=survivaljoin;is-disabled=false")
				if(ctfregis&&(!src.bannedfromCTF))
					src<<output("<b><font color=yellow>Capture the Flag is now being hosted, there are two teams, Red and Blue, everyone will be randomly placed into each team. The objective is to capture the opposing teams flag and bring it back to your base three times. To join, refer to the Event tab then CTF.", "eventoutput.eventoutput")
					src.verbs += /mob/ctf/verb/ctfjoin
					winset(src, "event_command6", "parent=event_menu;name=\"&CTF\";command=ctfjoin;is-disabled=false")
				if(santaregis&&(!src.bannedfromichigo))
					src<<output("<b><font color=yellow>Defeat Kurosaki, Ichigo is now being hosted, the objective is to team up and defeat him before he slaughters you, while being cautious of harming your fellow challengers. To join, refer to the Event tab then Defeat Ichigo.", "eventoutput.eventoutput")
					src.verbs += /mob/santaevent/verb/ichigojoin
					winset(src, "event_command7", "parent=event_menu;name=\"&Defeat Ichigo\";command=ichigojoin;is-disabled=false")
				//if(src.ckey=="abkisawesome") winset(src, "admin_command1", "parent=admin_menu;name=\"&roarness\";is-disabled=false")
				if(src.z==8&&src.x>=57&&src.y<=112&&src.x<=119&&src.y>=71&&src.level>=550) src.loc=locate(4,4,2)
				if(src.muted) spawn() for(var/mob/A in players) if(A&&A.gm) A<<"<b><font color=yellow>GM OOC: [src] has logged in muted."
				if(src.savedID!=src.client.computer_id) spawn() for(var/mob/A in players) if(A&&A.spyID) A<<"<b><font color=yellow>GM OOC: [src]'s computer ID doesn't match original ID."
				if(ishidachallenger!=""&&src.name==ishidachallenger) ishidachallenger=""
				if(sadochallenger!=""&&src.name==sadochallenger) sadochallenger=""
				if(src.ISquincy&&src.hasSanrei&&src.level<400)
					src.hasSanrei=0
					src.wearingclothes["sanrei"]=0
					src.overlays -= 'sanrei.dmi'
				if(src.bankaicool)
					src<<"You've logged out during your final release delay and restarted it."
					spawn(3000) if(src) src.bankaicool=0
				if(src.shikaicool&&src.isarrancar)
					src<<"You've logged out during your resurrección delay and restarted it."
					spawn(1500) if(src) src.shikaicool=0
				if(src.shikaicool&&!src.isarrancar)
					src<<"You've logged out during your release delay and restarted it."
					spawn(300) if(src) src.shikaicool=0
				if(src.tubesdoing)
					src<<"You've logged out during your silver tubes delay and restarted it"
					spawn(2000) if(src) src.tubesdoing=0
				for(var/mob/M in players) if(M&&src)
					if(M.client&&src.client)
						if(M!=src&&M.client.address==src.client.address&&!M.gm&&!src.gm) world<<"<font color=yellow><font size=1><b>[M.name]/[M.key] and [src.name]/[src.key] share the same IP address."
					if(M.name==src.name&&M!=src)
						if(M.level>src.level) src.name="[src.name]_[rand(1,100)]"
						else
							if(M.level<src.level) M.name="[M.name]_[rand(1,100)]"
							else
								switch(rand(1,2))
									if(1) src.name="[src.name]_[rand(1,100)]"
									if(2) M.name="[M.name]_[rand(1,100)]"
					if(src.knockedout)
						if(M.name==src.lasthit)
							spawn() src.Death(M)
							break
				if(src.canbuff)
					src<<"Your squad or mask ability has been put on a cooldown and you logged out on that cooldown, it's one minute, starting now."
					spawn(600) if(src) src.canbuff=0
				if(src.z==8&&src.x>=153&&src.y<=62&&src.x<=199&&src.y>=35||src.ininvasion||src.z==7&&src.x>=157&&src.y<=37)
					src.ininvasion=0
					src.loc=locate(8,193,8)
				if(src.level<150) src.see_invisible=0
				if(!src.IShollow||src.temphollow)
					src.verbs-=/mob/hollow/verb/Constrict
					src.verbs-=/mob/hollow/verb/Web_Shot
					src.Lweb=0
					src.Lconstrict=0
					src.octo=0
					src.bat=0
					src.fishbone=0
					src.spider=0
				if(src.z==10||src.joinedctf||src.ininvasion||src.defender||src.insurvival||src.intournament)
					src.joinedctf=0
					src.ininvasion=0
					src.defender=0
					src.insurvival=0
					src.intournament=0
					src.loc=locate(8,193,8)
				if(src.familyquest==8&&src.findprofessor==7) src.objective="N/A"
				if(!src.CIDreset)
					src.savedID=src.client.computer_id
					src.CIDreset=1
				src.hasclothes["armband"]=0
				src.wearingclothes["armband"]=0
				if(src.ISweaponist&&!src.purchasecritical)
					src<<"NEW: Critical Skill Tree: Open<br>This is now weaponist' free skill tree and has been automaticalled opened."
					src.purchasecritical=1
				/*
				var
					DBConnection/my_connection = new()
					connected = my_connection.Connect(DBI,username,GeneratePassword())
				if(!connected) src << "Error MSG1: [my_connection.ErrorMsg()]"
				if(my_connection.IsConnected())
					var/DBQuery/qry1 = my_connection.NewQuery("SELECT `byondKey` FROM `bln_logins` WHERE byondKey='[src.key]'")
					qry1.Execute()
					src << "Error MSG2: [my_connection.ErrorMsg()]"
					var/A=0
					while(qry1.NextRow())
						var/list/column_data = qry1.GetRowData()
						if(src&&column_data["byondKey"] == src.key)
							src << "Error MSG3: [my_connection.ErrorMsg()]"
							A++
							break
						else break
					if(A)
						var/DBQuery/qry = my_connection.NewQuery("UPDATE bln_logins SET date=NOW(), ip='[src.client.address]', compID='[src.client.computer_id]' WHERE byondKey='[src.key]'")
						qry.Execute()
						src << "Error MSG4: [my_connection.ErrorMsg()]"
					else
						var/DBQuery/qry = my_connection.NewQuery("INSERT INTO bln_logins (byondKey, ip, compID, oCompID) VALUES('[src.key]', '[src.client.address]', '[src.client.computer_id]', '[src.savedID]'")
						qry.Execute()
						src << "Error MSG5: [my_connection.ErrorMsg()]"
						*/
				if(src.inguild)
					var
						found=0
						guild/x
					for(x in guilds) if(x.name==src.guildname)
						found++
						src.guildcolor=x.color
						src.mouse_over_pointer=x.insignia
						if(src.inguild==4&&x.coleader!=src.key)
							src.inguild=1
							src<<"You've been removed as Co-Leader, the current is: [x.coleader]"
						break
					if(!found)
						src<<"Your guild '[src.guildname]' doesn't exist anymore."
						src.inguild=0
						src.guildname=""
						src.guildcolor="#87cefa"
						src.mouse_over_pointer='mouse.dmi'
				else
					src.guildname=""
					src.guildcolor="#87cefa"
					src.mouse_over_pointer='mouse.dmi'
				src.client.mouse_pointer_icon='mouse.dmi'
				if(src.inhouse==1)
					if(GH1Owners=="[src.guildname]")
						if(!GH1Defenders.Find(src.client.computer_id)) GH1Defenders.Add(src.client.computer_id)
					else
						if(GH1Invaders.Find(src.client.computer_id)) GH1Invaders.Remove(src.client.computer_id)
						src.inhouse=0
						src.loc=locate(8,193,8)
						src<<"Hueco Mundo GH doesn't belong to your guild anymore."
				if(src.inhouse==2)
					if(GH2Owners=="[src.guildname]")
						if(!GH2Defenders.Find(src.client.computer_id)) GH2Defenders.Add(src.client.computer_id)
					else
						if(GH2Invaders.Find(src.client.computer_id)) GH2Invaders.Remove(src.client.computer_id)
						src.inhouse=0
						src.loc=locate(8,193,8)
						src<<"Earth GH doesn't belong to your guild anymore."
				if(src.inhouse==3)
					if(GH3Owners=="[src.guildname]")
						if(!GH3Defenders.Find(src.client.computer_id)) GH3Defenders.Add(src.client.computer_id)
					else
						if(GH3Invaders.Find(src.client.computer_id)) GH3Invaders.Remove(src.client.computer_id)
						src.inhouse=0
						src.loc=locate(8,193,8)
						src<<"Soul Society GH doesn't belong to your guild anymore."
				if(race_identity=="None"||race_identity=="Human")
					race_identity=(representative?"Representative":ISshinigami&&!representative?"Shinigami":IShollow?"Hollow":ISsado?"Sado":ISinoue?"Inoue":ISquincy?"Quincy":ISweaponist?"Weaponist":"Human")
				if(!src.skillpointdeduction&&(src.ISshinigami&&!src.representative||src.IShollow||src.died))
					src.skillpointdeduction=1
					src.skillpoints+=20
				if(src.hasclothes["HC"]==0&&src.level>=250)
					var/cangetHC=0
					if(text2num(time2text(world.timeofday,"MM")) == 10||text2num(time2text(world.timeofday,"MM")) == 11)cangetHC=1
					if(cangetHC)
						src<<"<font color=#FFAE00>You've obtained a mysterious bag of candy, happy halloween!</font>"
						usr.hasclothes["HC"]=1
				if(!src.respec4)
					src.respec4=1
					src<<"<font size=3><b>Due to the huge power of people amping one stat we've added level stat caps that insist people can at the least beef two stats and not one."
					src.Respec()
				if(src.loc==locate(0,0,0)||src.loc==locate(1,1,1)) src.loc=locate(8,193,8)
				text2file("(<font color=silver>[time2text(world.realtime)]</font>) --- <font color=red>[src.key]</font>/<font color=red>[src.client.address]</font>/<font color=red>[src.client.computer_id]</font>/<font color=red>[src.savedID]</font><BR>","logins.html")
				players+=src
				spawn() if(src) src.check()
			src.newloaddelete=0
		else src << "You do not have a character saved on this server."
mob/proc/DeleteChar()
	if(src.newloaddelete)return
	if(fexists("players/[src.key].sav"))
		src.newloaddelete=1
		var/rannum=rand(100,999)
		var/sure=input(src,"Enter the confirmation number to delete your character.","Confirmation: [rannum]") as num
		if(sure==rannum)
			if(src)
				var/dely
				var/savefile/F = new("players/[src.key].sav")
				F["Name"] >> dely
				text2file("(<font color=silver>[time2text(world.realtime)]</font>) --- <font color=red>[usr.key]</font>/<font color=red>[usr.client.address]</font>/<font color=red>[usr.client.computer_id] has deleted their character: ([dely])</font><BR>","logins.html")
				src<<"One moment, deleting your scores off of the hub."
				var/lkey=src.key
				spawn() world.SetScores("[lkey]", "")
				DeleteName(dely)
				fdel("players/[src.key].sav")
				src << "Character Deleted"
		else src << "Confirmation failed, canceled deletion of '[src.key].sav'"
		src.newloaddelete=0
	else src << "You do not have a character saved on this server."
mob/proc/OverlayUp()
	if(src.Position=="Shinigami")
		if(src.icon=='DEAD Base.dmi') src.icon='Shinigami Base.dmi'
		if(src.icon=='DEAD Base Tan.dmi') src.icon='Shinigami Base Tan.dmi'
		if(src.icon=='DEAD Base Black.dmi') src.icon='Shinigami Base Black.dmi'
	if(src.key=="ABK"||src.key=="Genjuro") src.canenterabk=1
	if(src.invisibility==2) src.invisibility=1
	if(src.gigaidoing) spawn(600)  src.gigaidoing=0
	if(src.ISshinigami||src.isarrancar||src.ISweaponist)
		if(src.gender=="female")
			if(src.playerbase=="White") src.icon='ShinigamiFem Base.dmi'
			if(src.playerbase=="Tan") src.icon='ShinigamiFem Tan.dmi'
			if(src.playerbase=="Black") src.icon='ShinigamiFem Black.dmi'
		else
			if(src.playerbase=="White") src.icon='Shinigami Base.dmi'
			if(src.playerbase=="Tan") src.icon='Shinigami Base Tan.dmi'
			if(src.playerbase=="Black") src.icon='Shinigami Base Black.dmi'
	else
		if(src.gender=="female")
			if(src.playerbase=="White") src.icon='BLN Fem Base.dmi'
			if(src.playerbase=="Tan") src.icon='BLN Fem Tan.dmi'
			if(src.playerbase=="Black") src.icon='BLN Fem Black.dmi'
		else
			if(src.playerbase=="White") src.icon='BLN Base.dmi'
			if(src.playerbase=="Tan") src.icon='BLN Base Tan.dmi'
			if(src.playerbase=="Black") src.icon='BLN Base Black.dmi'
	if(!src.IShollow&&!src.isarrancar||src.IShollow&&src.isarrancar)
		if(src.wearingclothes["shirt"]!=0)
			if(src.gender!="female")
				var/icon/I = new('BleachShirt.dmi')
				I.icon+="[src.color_shirt]"
				src.overlays+=I
				del(I)
			else
				var/icon/I = new('BLN Fem Shirt.dmi')
				I.icon+="[src.color_shirt]"
				src.overlays+=I
				del(I)
		if(src.wearingclothes["pants"]==1)
			var/icon/I1 = new('BleachPants.dmi')
			I1.icon+="[src.color_pants]"
			src.overlays+=I1
			del(I1)
		if(src.wearingclothes["pants"]==2)
			var/icon/I2 = new('Pants.dmi')
			I2.icon+="[src.color_pants]"
			src.overlays+=I2
			del(I2)
		if(src.wearingclothes["shoes"]==1)
			var/icon/I = new('Bleachshoes.dmi')
			I.icon+="[src.color_shoes]"
			src.overlays+=I
			del(I)
		if(src.wearingclothes["gloves"]==1)
			var/icon/I = new('gloves.dmi')
			I.icon+="[src.color_gloves]"
			src.overlays+=I
			del(I)
		if(src.wearingclothes["shades"]==1&&src.hasclothes["shades"]==1) src.overlays+='Shades.dmi'
		if(src.wearingclothes["sheath"]!=0)
			if(src.wearingclothes["sheath"]==1)
				src.overlays+='toush.dmi'
				if(src.ukitake||src.shunsui) src.overlays+='toushL.dmi'
			if(src.wearingclothes["sheath"]==2)
				src.overlays+='reg.dmi'
				if(src.ukitake||src.shunsui) src.overlays+='regL.dmi'
			if(src.wearingclothes["sheath"]==3)
				src.overlays+='fong.dmi'
				if(src.ukitake||src.shunsui) src.overlays+='fongL.dmi'
		if(src.wearingclothes["sanrei"]==1)src.overlays+='sanrei.dmi'
		if(src.wearingclothes["shinigami"]==1)src.overlays+='shinigamisuit.dmi'
		if(src.wearingclothes["shinigami"]==2)src.overlays+='shinigamisuit1.dmi'
		if(src.wearingclothes["shinigami"]==3)src.overlays+='shinigamisuitfem.dmi'
		if(src.wearingclothes["shinigami"]==4)src.overlays+='shinigamisuitfem2.dmi'
		if(src.wearingclothes["shunsuicape"]!=0)
			if(src.wearingclothes["shunsuicape"]==1) src.overlays+='uniform1.dmi'
			if(src.wearingclothes["shunsuicape"]==2) src.overlays+='uniform2.dmi'
		if(src.wearingclothes["cape"]==1)
			var/icon/I = new('Cape.dmi')
			I.icon+="[src.color_cape]"
			src.overlays+=I
			del(I)
		if(src.wearingclothes["cap"]==1)src.overlays+='captainsuit.dmi'
		if(src.wearingclothes["cap"]==2)src.overlays+='CaptainSuit Sleeved.dmi'
		if(src.wearingclothes["cap"]==3)src.overlays+='captainsuit3.dmi'
		if(src.wearingclothes["cap"]==4)src.overlays+='captainsuit2.dmi'
		if(src.wearingclothes["goggles"]==1)src.overlays+='tousengoggles.dmi'
		if(src.wearingclothes["espada"]!=0)
			if(src.wearingclothes["espada"]==1) src.overlays+='espadasuit.dmi'
			if(src.wearingclothes["espada"]==2) src.overlays+='espadasuit2.dmi'
			if(src.wearingclothes["espada"]==3) src.overlays+='espadafem1.dmi'
		if(src.wearingclothes["quincy"]!=0)
			if(src.wearingclothes["quincy"]==1) src.overlays+='quincysuit.dmi'
			if(src.wearingclothes["quincy"]==2) src.overlays+='quincysuitfem.dmi'
			if(src.wearingclothes["quincy"]==3) src.overlays+='quincysuit2.dmi'
			if(src.wearingclothes["quincy"]==4) src.overlays+='quincysuit2fem.dmi'
		if(src.wearingclothes["trainee"]!=0)
			if(src.wearingclothes["trainee"]==1) src.overlays+='R trainer.dmi'
			if(src.wearingclothes["trainee"]==2) src.overlays+='B trainer.dmi'
		if(src.wearingclothes["suit"]==1&&src.hasclothes["suit"]==1)src.overlays+='suit.dmi'
		if(src.wearingclothes["uraharasuit"]==1)src.overlays+='uraharasuit.dmi'
		if(src.wearingclothes["scarf"]==1&&src.hasclothes["scarf"]==1)
			var/icon/I = new('NinjaScarfBlack.dmi')
			I.icon+="[src.color_scarf]"
			src.overlays+=I
			del(I)
		if(src.wearingclothes["eyepatch"]==1)src.overlays+='eyepatch.dmi'
		if(src.wearingclothes["labcoat"]==1&&src.hasclothes["labcoat"]==1) src.overlays+='labcoat.dmi'
		if(!src.wearingclothes["komamura"]==1&&src.Hair!="Bald")
			var/icon/I
			switch(src.Hair)
				if("Emo") I=new('Emohair.dmi')
				if("Lisa") I=new('hair lisa.dmi')
				if("Aizen") I=new('Aizen - Complete.dmi')
				if("Asano") I=new('Asano - Complete.dmi')
				if("Isshen") I=new('Isshen - Complete.dmi')
				if("Gin") I=new('hair gin.dmi')
				if("Jidanbou") I=new('Jidanbou - Complete.dmi')
				if("Matsumoto") I=new('Matsumoto - Complete.dmi')
				if("Sanna") I=new('Sanna - Complete.dmi')
				if("Tetsuzaemon") I=new('Tetsuzaemon - Complete.dmi')
				if("Ururu") I=new('Ururu - Complete.dmi')
				if("Yoruichi") I=new('Yoruichi - Complete.dmi')
				if("Pigtails") I=new('Chick hair.dmi')
				if("Rukia") I=new('hair rukia.dmi')
				if("Ichigo") I=new('hair ichigo.dmi')
				if("Hinamori") I=new('hair hinamori.dmi')
				if("New One") I=new('hair amelie.dmi')
				if("Toushirou") I=new('hair toushirou.dmi')
				if("Renji") I=new('hair renji.dmi')
				if("Ukitake") I=new('hair ukitake.dmi')
				if("Kenpachi") I=new('hair kenpachi.dmi')
				if("Ishida") I=new('hair ishida.dmi')
				if("Sado") I=new('hair sado.dmi')
				if("Kira") I=new('hair kira.dmi')
				if("Afro") I=new('hair afro.dmi')
				if("Tousen") I=new('hair tousen.dmi')
				if("Harribel") I=new('hair harribel.dmi')
				if("Kukaku") I=new('hair kukaku.dmi')
				if("Byakuya") I=new('hair byakuya.dmi')
				if("Shinji") I=new('hair shinji.dmi')
			if(I)
				I.icon+="[src.color_hair]"
				src.overlays+=I
				del(I)
		else if(src.hasclothes["komamura"]==1)src.overlays+='komamurahelm.dmi'
		if(src.wearingclothes["headband"]==1&&src.hasclothes["headband"]==1)
			var/icon/I = new('headband.dmi')
			I.icon+="[src.color_headband]"
			src.overlays+=I
			del(I)
		if(src.wearingclothes["shunsuicape"]==1&&src.hasclothes["shunsui"]==1)src.overlays+='shunsuicape.dmi'
		if(src.wearingclothes["shunsuihat"]==1&&src.hasclothes["shunsuihat"]==1)src.overlays+='shunsuihat.dmi'
		if(src.wearingclothes["uraharahat"]==1)src.overlays+='uraharahat.dmi'
		if(src.wearingclothes["mayurihat"]==1)src.overlays+=/obj/clothes/MayuriHat
		if(src.isarrancar)
			if(src.hasclothes["onarrmask1"]==1) overlays += /obj/Ulquiorra
			if(src.hasclothes["onarrmask1"]==2) overlays += /obj/Arrancar2
			if(src.hasclothes["onarrmask1"]==3) overlays += /obj/Arrancar3
			if(src.hasclothes["onarrmask1"]==4) overlays += /obj/Arrancar4
			if(src.hasclothes["onarrmask1"]==5) overlays += /obj/Arrancar5
			if(src.hasclothes["onarrmask1"]==6) overlays += /obj/Arrancar6
			if(src.hasclothes["onarrmask1"]==7) overlays += /obj/Arrancar7
			if(src.hasclothes["onarrmask1"]==8) overlays += /obj/Arrancar8
			if(src.hasclothes["onarrmask1"]==9) overlays += /obj/Arrancar9
			if(src.hasclothes["onarrmask1"]==10) overlays += /obj/Arrancar10
			if(src.hasclothes["onarrmask1"]==11) overlays += /obj/Arrancar11
			if(src.hasclothes["onarrmask1"]==12) overlays += /obj/Arrancar12
			if(src.hasclothes["onarrmask1"]==13) overlays += /obj/Arrancar13
			if(src.hasclothes["onarrmask1"]==14) overlays += /obj/Arrancar14
			if(src.hasclothes["onarrmask1"]==15) overlays += /obj/Arrancar15
			if(src.hasclothes["onarrmask1"]==16) overlays += /obj/Arrancar16
			if(src.hasclothes["onarrmask1"]==17) overlays += /obj/Arrancar17
			if(src.hasclothes["onarrmask1"]==18) overlays += /obj/Arrancar18
			if(src.hasclothes["onarrmask2"]==1) overlays += /obj/Ulquiorra
			if(src.hasclothes["onarrmask2"]==2) overlays += /obj/Arrancar2
			if(src.hasclothes["onarrmask2"]==3) overlays += /obj/Arrancar3
			if(src.hasclothes["onarrmask2"]==4) overlays += /obj/Arrancar4
			if(src.hasclothes["onarrmask2"]==5) overlays += /obj/Arrancar5
			if(src.hasclothes["onarrmask2"]==6) overlays += /obj/Arrancar6
			if(src.hasclothes["onarrmask2"]==7) overlays += /obj/Arrancar7
			if(src.hasclothes["onarrmask2"]==8) overlays += /obj/Arrancar8
			if(src.hasclothes["onarrmask2"]==9) overlays += /obj/Arrancar9
			if(src.hasclothes["onarrmask2"]==10) overlays += /obj/Arrancar10
			if(src.hasclothes["onarrmask2"]==11) overlays += /obj/Arrancar11
			if(src.hasclothes["onarrmask2"]==12) overlays += /obj/Arrancar12
			if(src.hasclothes["onarrmask2"]==13) overlays += /obj/Arrancar13
			if(src.hasclothes["onarrmask2"]==14) overlays += /obj/Arrancar14
			if(src.hasclothes["onarrmask2"]==15) overlays += /obj/Arrancar15
			if(src.hasclothes["onarrmask2"]==16) overlays += /obj/Arrancar16
			if(src.hasclothes["onarrmask2"]==17) overlays += /obj/Arrancar17
			if(src.hasclothes["onarrmask2"]==18) overlays += /obj/Arrancar18
		if(src.wearingclothes["santa"]==1)
			var/canwear=0
			if(text2num(time2text(world.timeofday,"MM")) == 12||text2num(time2text(world.timeofday,"MM")) == 01)canwear=1
			if(canwear)
				var/icon/I = new('santahat.dmi')
				I.icon+="[src.color_santa]"
				src.overlays+=I
				del(I)
	if(src.IShollow&&!src.isarrancar&&src.Position!="Menos Grande")
		if(!src.poweruphollow)
			if(src.bat)
				if(src.hollowcolor=="1") src.icon='bathollow1.dmi'
				if(src.hollowcolor=="2") src.icon='bathollow2.dmi'
				if(src.hollowcolor=="3") src.icon='bathollow3.dmi'
				if(src.hollowcolor=="4") src.icon='bathollow4.dmi'
				if(src.hollowcolor=="5") src.icon='bathollow5.dmi'
				if(src.hollowcolor=="6") src.icon='bathollow6.dmi'
			if(src.octo)
				if(src.hollowcolor=="1") src.icon='octohollow1.dmi'
				if(src.hollowcolor=="2") src.icon='octohollow2.dmi'
				if(src.hollowcolor=="3") src.icon='octohollow3.dmi'
			if(src.spider) src.icon='spiderholloworange.dmi'
			if(src.fishbone)
				if(src.hollowcolor=="gray") src.icon='smallhollow-gray.dmi'
				if(src.hollowcolor=="blue") src.icon='smallhollow-blue.dmi'
				if(src.hollowcolor=="green") src.icon='smallhollow-green.dmi'
				if(src.hollowcolor=="red") src.icon='smallhollow-red.dmi'
		else
			if(src.bat)
				src.icon='strongbat.dmi'
				src.icon_state="topmid"
				src.overlays+=/obj/strongbath/TopLeft
				src.overlays+=/obj/strongbath/BottomLeft
				src.overlays+=/obj/strongbath/BottomMid
				src.overlays+=/obj/strongbath/BottomRight
				src.overlays+=/obj/strongbath/TopRight
			if(src.octo)
				src.icon='octobig.dmi'
				src.pixel_x=-48
			if(src.spider) src.icon='spiderhollowred.dmi'
			if(src.fishbone) switch(rand(1,4))
				if(1)
					src.icon='bighollow5.dmi'
					src.pixel_x=-16
				if(2)
					src.icon='bighollow3.dmi'
					src.pixel_x=-16
				if(3)
					src.icon='bighollow4.dmi'
					src.pixel_x=-16
				if(4)
					src.icon='bighollow2.dmi'
					src.pixel_x=-16
	if(src.Position=="Menos Grande")
		if(src.hollowrank=="Gillian")
			src.icon='fullmenos.dmi'
			src.layer=MOB_LAYER-1
			src.pixel_x=-80
			src.pixel_y=-192
		if(src.hollowrank=="Ajuuca")
			src.icon='ajuucafull.dmi'
			src.pixel_x=-32
		if(src.hollowrank=="Vasterode") src.icon='vasterode.dmi'

obj/var/tmp/mapz=1
obj/maps
	density=0
	layer=10000
	screen_loc = "1,1"
	city
		icon='buttons/city.png'
		mapz=1
	westforest
		icon='buttons/westforest.png'
		mapz=9
	eastforest
		icon='buttons/eastforest.png'
		mapz=11
	southforest
		icon='buttons/southforest.png'
		mapz=4
	soulsociety
		icon='buttons/soulsociety.png'
		mapz=3
	rukongai
		icon='buttons/rukongai.png'
		mapz=5
	huecomundo
		icon='buttons/huecomundo.png'
		mapz=2
	pointers
		icon='maparrow.dmi'
		layer=10001
		clicker
			icon_state="clicker"
		marker
			icon_state="marker"
	warps
		icon='maparrow.dmi'
		layer=10001
		exit
			icon_state="exit"
			screen_loc="15,15"
		/*citynorth
			icon='buttons/ooc.png'
			layer=1001
			screen_loc="7,15"*/
		citysouth
			icon_state="south"
			screen_loc="12:9,1:0"
		citywest
			icon_state="west"
			screen_loc="1:0,4:24"
		cityeast
			icon_state="east"
			screen_loc="15:0,7:26"
		westcity
			icon_state="east"
			screen_loc="15:0,6:11"
		southcity
			icon_state="north"
			screen_loc="12:3,15:0"
		eastcity
			icon_state="west"
			screen_loc="1:0,7:30"
		sssouth
			icon_state="south"
			screen_loc="7:16,1:0"
		southss
			icon_state="north"
			screen_loc="7:22,15:0"
	New(client/C)
		C.screen += src
		..()
turf
	BLNLogin2
		icon='buttons/BLNlogin2.png'
		density=1
	Titlescreen1
		icon='Load.dmi'
		density=1
	Skillscreen1
		icon='buttons/skillselection.png'
		density=1
turf/New
	density =1
	mouse_opacity=2
	layer=99
	Click()
		if(usr.client.byond_version<world.byond_version) return
		if(usr.creating||usr.newloaddelete) return
		if(fexists("players/[usr.key].sav"))
			alert(usr,"Please delete your old character first.")
			return
		else
			usr.newloaddelete=1
			if(usr.gender=="male") usr.icon='BLN Base.dmi'
			else usr.icon='BLN Fem Base.dmi'
			usr.creating=1
			usr.loc=locate(180,153,7)
			alert(usr,"Nurse: He's awake! Doctor! Come look!",,"What.. where am I?")
			alert(usr,"Doctor: Hmm..he's a very lucky individual to survive such head trauma. Hello there, do you remember your name?",,"Yeah.. I believe so.")
			retry
			var/Name=input(usr,"Doctor: Please tell us your name.") as text
			if(Name=="None"||Name=="Special") goto retry
			if(!namesfilter(Name))
				alert(usr,"Doctor: Your name cannot contain anything other than letters, numbers, spaces, or underlines.")
				goto retry
			if(length(Name)<2||length(Name)>21)
				alert(usr,"Doctor: Your name has to be within 2-21 letters.")
				goto retry
			if(UsedName(Name)||allowednames(Name))
				alert(usr,"Doctor: That name is defective or used, choose another.")
				goto retry
			var/count83=0
			for(var/mob/M in players) if(M.name==Name) count83++
			if(count83)
				alert(usr,"Doctor: That name is used, choose another.")
				goto retry
			var/N="[copytext(Name,1,2)]"
			if(N==lowertext(N)) N=uppertext(N)
			Name="[N][copytext(Name,2,length(Name)+1)]"
			if(usr) usr.done=1
			DeleteName(usr.name)
			StoreName(Name)
			usr.name=Name
			alert(usr,"Doctor: Well done, you wouldn't happen to remember anything before the incident would you [usr]?",,"No..Everything's a blur..")
			alert(usr,"Doctor: I seE.I'm sorry to say but due to the head trauma you have acquired an uncurable Amnesia..",,"Woah what?")
			alert(usr,"Doctor: I don't know what else to say [usr], be more careful in the future. You're free to go.",,"SurE.")
			usr.verbs+=typesof(/mob/standard/verb)
			usr.newloaddelete=0
turf/Load
	density = 1
	mouse_opacity=2
	layer=99
	Click()
		if(usr.client.byond_version<world.byond_version) return
		if(usr&&!usr.clickedload)
			usr.clickedload=1
			usr.LoadPlayer()
turf/Delete
	layer=99
	mouse_opacity=2
	density = 1
	Click()
		if(usr.client.byond_version<world.byond_version) return
		usr.DeleteChar()
turf/Quit
	density = 1
	mouse_opacity=2
	Click()
		del(usr)
turf/Forum
	density = 1
	mouse_opacity=2
	Click()
		browse_link("http://bln.flagrun.net",usr)
proc/browse_link(url,recipient,browse_options)
    recipient << browse(\
"<html><head></head><body onLoad=\"parent.location='[url]'\"></body></html>"\
,browse_options)
proc
	UsedName(Name as text)
		var/savefile/F = new("BLN.sav")
		var/there
		F["Name"] >> there
		if(Name==there) return there
	StoreName(Name)
		var/savefile/F = new("BLN.sav")
		F["Name"] << Name
	DeleteName(Name)
		var/savefile/F = new("BLN.sav")
		var/oldname
		F["Name"] >> oldname
		if(oldname) F["oldname"] << null
	allowednames(Name as text) if(Name in bannednames) return 1
var
	ishidakills=0
	hollowchallengekills=0
	ishidachallenger=""
	sadochallenger=""
	sadokills=0
	orihimeattacker
proc
//ORIHIME CHALLENGE
	OrihimeChallenge()
		var/count=280
		for(var/mob/NPCs/Orihime2/I in world) orihimeattacker=I
		while(orihimechallenger!="")
			count-=1
			if(count>=1)
				if(inouemobs<=15)
					var/mob/targetdummies/HollowTarget3/L = new()
					switch(rand(1,8))
						if(1) L.loc=locate(17,119,10)
						if(2) L.loc=locate(17,130,10)
						if(3) L.loc=locate(22,131,10)
						if(4) L.loc=locate(27,120,10)
						if(5) L.loc=locate(28,130,10)
						if(6) L.loc=locate(22,119,10)
						if(7) L.loc=locate(17,125,10)
						if(8) L.loc=locate(28,123,10)
					L.attacker=orihimeattacker
					spawn()if(L)L.wakeUp()
			else
				sleep(150)
				for(var/mob/M in players) if (M.name==orihimechallenger)
					M.loc=locate(4,87,2)
					var/mob/NPCs/I=orihimeattacker
					world<<"<b><font color=#FFA500>[M] has successfully protected Orihime and Sado."
					var/addition=round((I.stam*55)+(2000))
					M<<"+[addition] experience."
					M.exp+=addition
					M.inorihimechallenge=0
					M.haschallengedorihime=1
					break
				orihimechallenger=""
				for(var/mob/targetdummies/HollowTarget3/H in world) del(H)
				break
			if(count>=175) sleep(20)
			if(count>=150&&count<=174) sleep(19)
			if(count>=125&&count<=149) sleep(18)
			if(count>100&&count<125) sleep(17)
			if(count>=75&&count<=100) sleep(16)
			if(count>=50&&count<=74) sleep(15)
			if(count>=25&&count<=49) sleep(14)
			if(count<25) sleep(13)
//SADO CHALLENGE
	SadoChallenge()
		sadokills=0
		var/count=201
		while(sadochallenger!="")
			count-=1
			if(count>=1)
				var/mob/targetdummies/HollowTarget2/L = new()
				L.loc=locate(8,132,10)
				L.x+=pick(-3,-2,-1,0,1,2,3)
				walk(L,SOUTH,5)
			else
				sleep(150)
				for(var/mob/M in players) if (M.name==sadochallenger)
					M.exp+=round(sadokills*67)
					M<<"Destroyed [sadokills]/200 hollows."
					M<<"+[sadokills*67] experience."
					M.loc=locate(125,112,1)
					world<<"<b><font color=#CA6A6A>[sadochallenger] has completed the Sado Challenge with [sadokills]/200 hollows destroyed."
					M.insadochallenge=0
					M.haschallengedsado=1
					break
				sadochallenger=""
				break
			if(count>=175) sleep(25)
			if(count>=150&&count<=174) sleep(24)
			if(count>=125&&count<=149) sleep(23)
			if(count>100&&count<125) sleep(22)
			if(count>=75&&count<=100) sleep(21)
			if(count>=50&&count<=74) sleep(20)
			if(count>=25&&count<=49) sleep(17)
			if(count<25) sleep(16)
//ISHIDA CHALLENGE
	HollowSpawnage()
		while(ishidachallenger!="")
			var/count=0
			for(var/mob/targetdummies/HollowTarget1/T in world) count++
			if(count<=0) for(var/turf/hollowspawn/H in world)
				var/mob/targetdummies/HollowTarget1/L = new()
				L.loc=H
			sleep(40)
	IshidaChallenge1()
		ishidakills=0
		hollowchallengekills=0
		spawn(50)HollowSpawnage()
		while(ishidachallenger!="")
			if(ishidakills<=49&&hollowchallengekills<=49)
				switch(rand(1,2))
					if(1) for(var/mob/targetdummies/HollowTarget1/T in world)
						T.quincyhit()
						T.explode()
						ishidakills+=1
						del(T)
						for(var/mob/M in players) if(M.name==ishidachallenger)
							M<<"---"
							M<<"Ishida: [ishidakills]"
							M<<"You: [hollowchallengekills]"
						break
			else
				if(ishidakills>=50&&hollowchallengekills<=49)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Ishida has won!"
						world<<"<b><font color=aqua>Ishida has defeaten [M] in a hollow face-off, easy difficulty."
						M.loc=locate(36,23,7)
						ishidachallenger=""
						M.haschallengedishida=1
						break
					break
				if(ishidakills<=49&&hollowchallengekills>=50)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"You have won!"
						M.exp+=5000
						world<<"<b><font color=aqua>[M] has defeaten Ishida in a hollow face-off, easy difficulty."
						M.easygamewins+=1
						M.LevelUp()
						M.haschallengedishida=1
						M.loc=locate(36,23,7)
						ishidachallenger=""
						break
					break
				if(ishidakills<=50&&hollowchallengekills>=50)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Draw!"
						M.exp+=2500
						M.LevelUp()
						M.haschallengedishida=1
						M.loc=locate(36,23,7)
						ishidachallenger=""
						break
					break
			sleep(20)
	IshidaChallenge2()
		ishidakills=0
		hollowchallengekills=0
		spawn(50)HollowSpawnage()
		while(ishidachallenger!="")
			if(ishidakills<=99&&hollowchallengekills<=99)
				switch(rand(1,2))
					if(1) for(var/mob/targetdummies/HollowTarget1/T in world)
						T.quincyhit()
						T.explode()
						ishidakills+=1
						del(T)
						for(var/mob/M in players) if(M.name==ishidachallenger)
							M<<"---"
							M<<"Ishida: [ishidakills]"
							M<<"You: [hollowchallengekills]"
						break
			else
				if(ishidakills>=100&&hollowchallengekills<=99)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Ishida has won!"
						world<<"<b><font color=aqua>Ishida has defeaten [M] in a hollow face-off, medium difficulty."
						M.loc=locate(36,23,7)
						ishidachallenger=""
						M.haschallengedishida=1
						break
					break
				if(ishidakills<=99&&hollowchallengekills>=100)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"You have won!"
						M.exp+=15000
						world<<"<b><font color=aqua>[M] has defeaten Ishida in a hollow face-off, medium difficulty."
						M.LevelUp()
						M.mediumgamewins+=1
						M.haschallengedishida=1
						M.loc=locate(36,23,7)
						ishidachallenger=""
						break
					break
				if(ishidakills<=100&&hollowchallengekills>=100)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Draw!"
						M.exp+=7500
						M.LevelUp()
						M.loc=locate(36,23,7)
						ishidachallenger=""
						M.haschallengedishida=1
						break
					break
			sleep(18)
	IshidaChallenge3()
		ishidakills=0
		hollowchallengekills=0
		spawn(50)HollowSpawnage()
		while(ishidachallenger!="")
			if(ishidakills<=149&&hollowchallengekills<=149)
				switch(rand(1,2))
					if(1) for(var/mob/targetdummies/HollowTarget1/T in world)
						T.quincyhit()
						T.explode()
						ishidakills+=1
						del(T)
						for(var/mob/M in players) if(M.name==ishidachallenger)
							M<<"---"
							M<<"<br>Ishida: [ishidakills]"
							M<<"You: [hollowchallengekills]"
						break
			else
				if(ishidakills>=150&&hollowchallengekills<=149)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Ishida has won!"
						world<<"<b><font color=aqua>Ishida has defeaten [M] in a hollow face-off, hard difficulty."
						M.loc=locate(36,23,7)
						ishidachallenger=""
						M.haschallengedishida=1
						break
					break
				if(ishidakills<=149&&hollowchallengekills>=150)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"You have won!"
						M.exp+=25000
						world<<"<b><font color=aqua>[M] has defeaten Ishida in a hollow face-off, hard difficulty."
						M.hardgamewins+=1
						M.LevelUp()
						M.haschallengedishida=1
						M.loc=locate(36,23,7)
						ishidachallenger=""
						break
					break
				if(ishidakills<=150&&hollowchallengekills>=150)
					for(var/mob/M in players) if(M.name==ishidachallenger)
						M<<"Draw!"
						M.exp+=12500
						M.LevelUp()
						M.haschallengedishida=1
						M.loc=locate(36,23,7)
						ishidachallenger=""
						break
					break
			sleep(14)

	YoruichiChallenge()
		var
			list/launchers = list()
			shots = 375
			spawn_time=7
		for(var/obj/minigame/cerolaunchers/A in world)
			launchers+=A
			if(A.icon_state=="NORTH"||A.icon_state=="SOUTH")
				switch(rand(1,2))
					if(1) walk(A,WEST,4)
					if(2) walk(A,EAST,4)
			if(A.icon_state=="WEST"||A.icon_state=="EAST")
				switch(rand(1,2))
					if(1) walk(A,NORTH,4)
					if(2) walk(A,SOUTH,4)
		shots=(yoruichilevel=="Hard"?175:yoruichilevel=="Meduim"?275:yoruichilevel=="Easy"?375:375)
		while(yoruichichallenger!="")
			spawn_time=rand(5,15)
			if(shots>=1)
				for(var/i in 1 to (yoruichilevel=="Hard"?3:yoruichilevel=="Medium"?2:yoruichilevel=="Easy"?1:1))
					var/obj/minigame/cerolaunchers/B=pick(launchers)
					if(B)
						B.icon='cerolauncher2.dmi'
						launchers-=B
						spawn(rand(5,10)) if(B&&yoruichichallenger!="")
							launchers+=B
							B.icon='cerolauncher.dmi'
							var/obj/minigame/cerolauncher/cero1/C = new()
							C.canlaytrail=1
							if(B.icon_state == "NORTH")
								C.dir=SOUTH
								C.pixel_x-=16
								C.loc=B.loc
								walk(C,SOUTH,1)
							if(B.icon_state == "SOUTH")
								C.dir=NORTH
								C.pixel_x-=16
								C.pixel_y-=16
								C.loc=B.loc
								walk(C,NORTH,1)
							if(B.icon_state == "WEST")
								C.dir=WEST
								C.pixel_y-=16
								C.loc=B.loc
								walk(C,WEST,1)
							if(B.icon_state == "EAST")
								C.dir=EAST
								C.pixel_y-=16
								C.pixel_x-=16
								C.loc=B.loc
								walk(C,EAST,1)
			else
				for(var/mob/M in players) if(M.name==yoruichichallenger)
					M<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>|Figure NPC| Shihouin, Yoruichi says: <font color=#b0c4de>So you actually won, eh? I guess miracles do happen.", "OutputPane.battleoutput")
					world<<"<b><font color=purple>[M] has completed the Yoruichi Challenge on: [yoruichilevel] mode."
					M.exp+=round((yoruichilevel=="Hard"?17500:yoruichilevel=="Meduim"?12500:yoruichilevel=="Easy"?7500:7500)-(M.hitinyoruichi*100))
					M<<"+[round((yoruichilevel=="Hard"?17500:yoruichilevel=="Meduim"?12500:yoruichilevel=="Easy"?7500:7500)-(M.hitinyoruichi*100))] experience."
					M.hitinyoruichi=0
					M.inyoruichichallenge=0
					M.yoruichichallengedelay=1
					M.loc=locate(95,90,3)
					yoruichichallenger=""
					break
				break
			shots--
			sleep(spawn_time)
		for(var/obj/minigame/cerolaunchers/L in launchers) if(L)
			walk(L,0)
			L.icon='cerolauncher.dmi'
			L.loc=locate(L.startloc[1],L.startloc[2],L.startloc[3])

//-----------------------------------------
mob/proc/effectdamage(string,yarn)
	if(src.damageeffecting||src.knockedout||src.deactivated)return
	src.damageeffecting=1
	var
		obj/numbereffect/a=new/obj/numbereffect
		msg=num2text(string)
		pos=length(msg)
		meow="[yarn]"
	for(var/i=1,i<=pos,i++)
		var/obj/numbereffect/b=new/obj/numbereffect
		b.pixel_x+=(i*6)
		b.overlays+=image('numbers.dmi',"[copytext(msg,i,i+1)][meow]")
		a.overlays+=b
		del(b)
	a.invisibility=src.invisibility
	a.loc=locate(src.x,src.y,src.z)
	spawn(5) if(src) src.damageeffecting=0
//-----------------------------------------
mob/proc/scoreup()
	set background=1
	if(src&&src.key!="ABK"&&src.key!="Genjuro"&&src.key!="DeathHyren"&&src.key!="FRFastburn"&&src.key!="LSSJ Vegetto"&&src.key!="Kr")
		spawn()
			var/params
			params = list("Level"=src.level)
			world.SetScores("[src.key]", list2params(params))
		spawn()
			var/params
			params = list("Tournament Wins"=src.tournamentwins)
			world.SetScores("[src.key]", list2params(params))
		spawn()
			var/params
			params = list("Kill Rank"=src.killpoints)
			world.SetScores("[num2text(src.key,10)]", list2params(params))
proc
	Make_Espada()
		set background=1
		var/list/levels=list()
		for(var/mob/M in players) if(M.isarrancar&&M.hasShikai) levels+=M.level
		var/cero=max(levels)
		var/primera=max(levels-cero)
		var/segunda=max(levels-cero-primera)
		var/tercera=max(levels-segunda-cero-primera)
		var/cuarta=max(levels-tercera-segunda-cero-primera)
		var/quinta=max(levels-cuarta-tercera-segunda-cero-primera)
		var/sexta=max(levels-quinta-cuarta-tercera-segunda-cero-primera)
		var/septima=max(levels-sexta-quinta-cuarta-tercera-segunda-cero-primera)
		var/octava=max(levels-septima-sexta-quinta-cuarta-tercera-segunda-cero-primera)
		var/novena=max(levels-octava-septima-sexta-quinta-cuarta-tercera-segunda-cero-primera)
		for(var/mob/M in players) if(M.isarrancar&&M.hasShikai)
			var/meowness=(M.espadarank==""?1:0)
			if(M.level==cero) M.espadarank="Cero"
			else if(M.level==primera) M.espadarank="Primera"
			else if(M.level==segunda) M.espadarank="Segunda"
			else if(M.level==tercera) M.espadarank="Tercera"
			else if(M.level==cuarta) M.espadarank="Cuarta"
			else if(M.level==quinta) M.espadarank="Quinta"
			else if(M.level==sexta) M.espadarank="Sexta"
			else if(M.level==septima) M.espadarank="Septima"
			else if(M.level==octava) M.espadarank="Octava"
			else if(M.level==novena) M.espadarank="Novena"
			else M.espadarank=""
			if(meowness) world<<"<font size=2><font color=red>[M] has been appointed [M.espadarank] Espada!"
			if(M.isarrancar)
				if(M.hasShikai) M.hasclothes["hasespada"]=1
				else
					M.hasclothes["hasespada"]=0
					M.wearingclothes["espada"]=0
					M.overlays-='espadasuit.dmi'
					M.overlays-='espadasuit2.dmi'
					M.overlays-='espadafem1.dmi'
	Make_Seats()
		set background=1
		var/amounts=13
		var/list/shinigami=list()
		var/list/levels=list()
		var/shinlen=0
		var/checkthing=0
		while(amounts)
			if(!amounts) break
			for(var/mob/P in players) if(P.realplayer&&P.ISshinigami&&!P.representative&&P.squadnum=="[amounts]"&&!P.captain) shinigami+=P
			shinlen=length(shinigami)
			if(shinlen)
				for(var/mob/N in shinigami) levels+=N.level
				var/seat1=max(levels)
				var/seat2=max(levels-seat1)
				var/seat3=max(levels-seat1-seat2)
				var/seat4=max(levels-seat1-seat2-seat3)
				var/seat5=max(levels-seat1-seat2-seat3-seat4)
				var/seat6=max(levels-seat1-seat2-seat3-seat4-seat5)
				var/seat7=max(levels-seat1-seat2-seat3-seat4-seat5-seat6)
				var/seat8=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7)
				var/seat9=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8)
				var/seat10=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9)
				var/seat11=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10)
				var/seat12=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11)
				var/seat13=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12)
				var/seat14=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13)
				var/seat15=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13-seat14)
				var/seat16=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13-seat14-seat15)
				var/seat17=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13-seat14-seat15-seat16)
				var/seat18=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13-seat14-seat15-seat16-seat17)
				var/seat19=max(levels-seat1-seat2-seat3-seat4-seat5-seat6-seat7-seat8-seat9-seat10-seat11-seat12-seat13-seat14-seat15-seat16-seat17-seat18)
				for(var/mob/M in shinigami) if(M.realplayer)
					if(M.level==seat1)
						if(M.hasBankai&&M.bankaiM>99&&M.squadnum!="")
							M.MakeCaptain()
						else
							M.TakeCaptain()
							M.Seat=2
							M.hasclothes["armband"]=1
							M.fukutaichou=1
							checkthing=1
					else
						if(M.level==seat2)
							if(checkthing)
								if(M.hasBankai&&M.bankaiM>99&&M.squadnum!="")
									M.MakeCaptain()
									checkthing=2
								else
									M.TakeCaptain()
									M.Seat=3
							else
								M.TakeCaptain()
								M.Seat=2
								M.hasclothes["armband"]=1
								M.fukutaichou=1
						else
							M.hasclothes["armband"]=0
							M.wearingclothes["armband"]=0
							M.overlays-='armband.dmi'
							M.overlays-='armband.dmi'
							if(M.level==seat3) M.Seat=(3+checkthing)
							if(M.level==seat4) M.Seat=(4+checkthing)
							if(M.level==seat5) M.Seat=(5+checkthing)
							if(M.level==seat6) M.Seat=(6+checkthing)
							if(M.level==seat7) M.Seat=(7+checkthing)
							if(M.level==seat8) M.Seat=(8+checkthing)
							if(M.level==seat9) M.Seat=(9+checkthing)
							if(M.level==seat10) M.Seat=(10+checkthing)
							if(M.level==seat11) M.Seat=(11+checkthing)
							if(M.level==seat12) M.Seat=(12+checkthing)
							if(M.level==seat13) M.Seat=(13+checkthing)
							if(M.level==seat14) M.Seat=(14+checkthing)
							if(M.level==seat15) M.Seat=(15+checkthing)
							if(M.level==seat16) M.Seat=(16+checkthing)
							if(M.level==seat17) M.Seat=(17+checkthing)
							if(M.level==seat18) M.Seat=(18+checkthing)
							if(M.level==seat19) M.Seat=(19+checkthing)
							if(M.level<seat19&&M.Seat!=20) M.Seat=20
							if(M.Seat>20) M.Seat=20
			shinlen=0
			shinigami.Cut()
			levels.Cut()
			amounts-=1
			sleep(0)

mob/proc/fixverbs()
	set background=1
	if(src.ISshinigami&&src.gottonshikai)
		if(src.kenpachi||src.byakuya)
			if(src.byakuya) src.verbs+=/mob/Shikai/verb/Byakuya
			if(src.kenpachi) src.verbs+=/mob/Kenpachi/verb/ReleaseOne
		else
			if(src.toushirou||src.urahara||src.gin||src.yumichika||src.renji||src.komamura||src.ichinose||src.kira||src.mayuri||src.ikkaku||src.jiroubou||src.tousen||src.shunsui||src.kaien||src.rukia||src.ukitake||src.jakka||src.hinamori||src.ichigo)
				if(!src.ichigo) src.verbs+=/mob/Shikai/verb/BaseShikai
				if(src.toushirou) src.verbs+=/mob/Shikai/verb/Toushirou
				if(src.urahara) src.verbs+=/mob/Shikai/verb/Urahara
				if(src.gin) src.verbs+=/mob/Shikai/verb/Gin
				if(src.yumichika) src.verbs+=/mob/Shikai/verb/BaseShikai
				if(src.renji) src.verbs+=/mob/Shikai/verb/Renji
				if(src.komamura) src.verbs+=/mob/Shikai/verb/Komamura
				if(src.ichinose) src.verbs+=/mob/Shikai/verb/Ichinose1
				if(src.mayuri) src.verbs+=/mob/Shikai/verb/Mayuri
				if(src.jiroubou) src.verbs+=/mob/Shikai/verb/Jiroubou
				if(src.tousen) src.verbs+=/mob/Shikai/verb/tousen1
				if(src.shunsui) src.verbs+=/mob/Shikai/verb/Shunsui
				if(src.kaien) src.verbs+=/mob/Shikai/verb/Kaien
				if(src.rukia) src.verbs+=/mob/Shikai/verb/Rukia
				if(src.jakka) src.verbs+=/mob/Shikai/verb/Jakka
				if(src.hinamori) src.verbs+=/mob/Shikai/verb/Hinamori
				if(src.ichigo) src.verbs+=/mob/Shikai/verb/Ichigo
		if(src.hasBankai)
			if(src.ikkaku)
				src.verbs+=/mob/Bankai/verb/Sword_Throw
				src.verbs+=/mob/Bankai/verb/Sword_Spin
			if(src.mayuri)
				src.verbs+=/mob/Bankai/verb/Poison_Gas
				src.verbs+=/mob/Bankai/verb/Poison_Swords
			if(src.ichinose) src.verbs+=/mob/Bankai/verb/Ichibankai
			if(src.byakuya) src.verbs+=/mob/Bankai/verb/Kageyoshi
			if(src.yumichika) src.verbs+=/mob/Bankai/verb/Yumichika
			if(src.kira) src.verbs+=/mob/Bankai/verb/Kira
			if(src.toushirou) src.verbs+=/mob/Bankai/verb/Toushirou2
			if(!src.kenpachi&&!src.byakuya) src.verbs+=/mob/Bankai/verb/BaseBankai
	if(src.isarrancar&&src.hasShikai)
		src.verbs+=/mob/Shikai/verb/ArrancarBaseShikai
		if(src.barragan) src.verbs+=/mob/Shikai/verb/Barragan
		if(src.nell) src.verbs+=/mob/Shikai/verb/Nell
		if(src.szayel) src.verbs+=/mob/Shikai/verb/Szayel1
		if(src.zomari) src.verbs+=/mob/Shikai/verb/Zomari
		if(src.cirruci) src.verbs+=/mob/Shikai/verb/yoyo1
		if(src.grimm) src.verbs+=/mob/Shikai/verb/grimm
		if(src.dragon) src.verbs+=/mob/Shikai/verb/dragon
		if(src.volcanica) src.verbs+=/mob/Shikai/verb/volcanica
		if(src.ulquiorra) src.verbs+=/mob/Shikai/verb/Ulquiorra1
		if(src.luppi) src.verbs+=/mob/Shikai/verb/Tentacle_Extend
		if(src.harribel) src.verbs+=/mob/Shikai/verb/Lagota
	if(src.Larrmaskremove) src.verbs+=/mob/hollow/verb/Ripoffmask
	if(src.ISquincy&&src.Lhiren) src.verbs+=/mob/kidou/verb/Hirenkyaku
	if((src.ISshinigami&&src.Lhiren)||(src.ISsado&&src.Lhiren)||(src.ISinoue&&src.Lhiren)||(src.ISweaponist&&src.Lhiren)) src.verbs+=/mob/kidou/verb/Shunpo
	if(src.IShollow&&(src.isarrancar||src.hollowrank=="Ajuuca"||src.hollowrank=="Vasterode")&&!src.temphollow&&src.Lhiren&&src.level>=400) src.verbs+=/mob/kidou/verb/Sonido
	if(src.Llaceration) src.verbs+=/mob/Shikai/verb/Laceration
	if(src.Leviscerate) src.verbs+=/mob/Shikai/verb/Shawlong
	if(src.Lcero) src.verbs+=/mob/kidou/verb/Ceros
	if(src.Lulqregen) src.verbs+=/mob/Shikai/verb/Ulquiorra2
	if(src.Lenjin) src.verbs+=/mob/Bankai/verb/yamamoto2
	if(src.Ldragonpunch) src.verbs+=/mob/Shikai/verb/dragon2
	if(src.Lzomdefend) src.verbs+=/mob/Shikai/verb/Zomari2
	if(src.Lsmash) src.verbs+=/mob/Bankai/verb/Sword_Smash
	if(src.Lskewer) src.verbs+=/mob/Shikai/verb/Gin2
	if(src.Lshakkahou) src.verbs+=/mob/kidou/verb/Shakkahou
	if(src.Lbyakurai) src.verbs+=/mob/kidou/verb/Byakurai
	if(src.Lsoukatsui) src.verbs+=/mob/kidou/verb/Soukatsui
	if(src.Ldiablo) src.verbs+=/mob/sado/verb/SadoTwo
	if(src.Llamuerte) src.verbs+=/mob/sado/verb/LaMuerte
	if(src.Lzekkou) src.verbs+=/mob/Shikai/verb/Renji2
	if(src.Lraikouhou) src.verbs+=/mob/kidou/verb/Raikouhou
	if(src.Lrikujoukourou) src.verbs+=/mob/kidou/verb/Rikujoukourou
	if(src.Lkurohitsugi) src.verbs+=/mob/kidou/verb/KuroHitsugi
	if(src.Lkakushitsuijaku) src.verbs+=/mob/kidou/verb/Kakushitsuijaku
	if(src.Lnake&&src.urahara) src.verbs+=/mob/Shikai/verb/Urahara2
	if(src.Lbolt) src.verbs+=/mob/Shikai/verb/ukitake2
	if(src.Lwave) src.verbs+=/mob/Shikai/verb/ukitake
	if(src.Ltsukishiro) src.verbs+=/mob/Shikai/verb/Rukia2
	if(src.Lbakuen) src.verbs+=/mob/Shikai/verb/Jakka2
	if(src.Lluppi2) src.verbs+=/mob/Shikai/verb/Luppi2
	if(src.Lyo) src.verbs+=/mob/Shikai/verb/yoyo
	if(src.hollowrank=="Gillian"||src.hollowrank=="Ajuuca"||src.hollowrank=="Vasterode") src.verbs+=/mob/kidou/verb/Ceros
	if(src.Lpequisa) src.verbs+=/mob/hollow/verb/Pequisa
	if(src.Lsadoarmone) src.verbs+=/mob/sado/verb/SadoOne
	if(src.Linouerelease) src.verbs+=/mob/orihime/verb/FairyRelease
	if(src.Lkesshun) src.verbs+=/mob/orihime/verb/Kesshun
	if(src.Ldevour) src.verbs+=/mob/hollow/verb/Devour
	if(src.Lsenkei) src.verbs+=/mob/Bankai/verb/Senkei
	if(src.Lstream) src.verbs+=/mob/Bankai/verb/Kaien2
	if(src.Lkaientoggle) src.verbs+=/mob/Shikai/verb/Kaien3
	if(src.Lblast&&src.ISsado) src.verbs+=/mob/sado/verb/Blast
	if(src.Lshunkou) src.verbs+=/mob/kidou/verb/Shunkou
	if(src.Lheal) src.verbs+=/mob/kidou/verb/HealKidou
	if(src.Lenkosen) src.verbs+=/mob/kidou/verb/Enkosen
	if(src.hasclothes["jintabat"]==1) src.verbs+=/mob/weaponist/verb/wieldbat2
	if(src.hasclothes["ururugun"]==1) src.verbs+=/mob/weaponist/verb/wieldlauncher2
	if(src.hasclothes["soccerball"]==1) src.verbs+=/mob/weaponist/verb/wieldball2
	if(src.hasclothes["kanonjicane"]==1) src.verbs+=/mob/weaponist/verb/wieldstaff2
	if(src.hasclothes["fightinggloves"]==1) src.verbs+=/mob/weaponist/verb/wieldgloves2
	if(src.hasclothes["kendo"]==1) src.verbs+=/mob/weaponist/verb/wieldkendo2
	if(src.Lssoukatsui) src.verbs+=/mob/kidou/verb/SorenSoukatsui
	if(src.Lhaien) src.verbs+=/mob/kidou/verb/Haien
	if(src.Lblast&&src.renji) src.verbs+=/mob/Bankai/verb/Renji2
	if(src.Lcustom)
		src.verbs+=/mob/Shikai/verb/Record_Positioning
		src.verbs+=/mob/Shikai/verb/Play_Positioning
	if(src.Lterasu) src.verbs+=/mob/Shikai/verb/Ichinose2
	if(src.Lrage) src.verbs+=/mob/Weaponist/verb/Rage
	if(src.ukitake&&src.Lwatertornado) src.verbs+=/mob/Bankai/verb/ukitake3
	if(src.sadoarmtwo) src.verbs+=/mob/sado/verb/Directo
	if(src.Lstrafe) src.verbs+=/mob/kidou/verb/Strafe
	if(src.Lhyourou) src.verbs+=/mob/Bankai/verb/Toushirou2
	if(src.Ltubes) src.verbs+=/mob/kidou/verb/Silver_Tubes
	if(src.Lseeleschneider) src.verbs+=/mob/kidou/verb/Seele_Schneider
	if(src.Lkanon) src.verbs+=/mob/kidou/verb/Kanonji
	if(src.Lreirelease)
		src.verbs+=/mob/pressure/verb/ReleasePressure
		src.verbs+=/mob/pressure/verb/Aura_Color
	if(src.Lcompress) src.verbs+=/mob/pressure/verb/ReiatsuSurpress
	if(src.Lzanshun) src.verbs+=/mob/orihime/verb/Zanshun
	if(src.Lparry) src.verbs+=/mob/intermediate/verb/Parry
	if(src.hasclothes["shovel"]==1||src.hasclothes["shovel"]==2) src.verbs+=/mob/intermediate/verb/Dig
	if(src.Lkisshun) src.verbs+=/mob/orihime/verb/Kisshun
	if(src.Lwolf) src.verbs+=/mob/Shikai/verb/Stark
	if(src.Ltarget) src.verbs+=/mob/Shikai/verb/Hinamori2
	if(src.Ltaunt) src.verbs+=/mob/jinta/verb/Taunt
	if(src.Lconstrict) src.verbs+=/mob/hollow/verb/Constrict
	if(src.Lweb) src.verbs+=/mob/hollow/verb/Web_Shot
	if(src.Lroar) src.verbs+=/mob/kidou/verb/HollowRoar
	if(src.Lreishower) src.verbs+=/mob/kidou/verb/ReiatsuShower
	if(src.Lmask) src.verbs+=/mob/vaizard/verb/Mask
	if(src.Lgarganta&&!src.temphollow) src.verbs+=/mob/hollow/verb/World_Go_To
	if(src.Lbala) src.verbs+=/mob/kidou/verb/Bala
	if(src.Lshootarrow) src.verbs+=/mob/kidou/verb/ShootArrow
	if(src.Lwieldbow) src.verbs+=/mob/kidou/verb/Wield_Bow
	if(src.Lsoulburial) src.verbs+=/mob/Shinigami/verb/Transport_Soul
	if(src.Lcolortoggle) src.verbs+=/mob/Shikai/verb/Shunsui2
	if(src.Lhirviendo) src.verbs+=/mob/Shikai/verb/Hirviendo
	if(src.Lcascada) src.verbs+=/mob/Shikai/verb/Cascada

mob/proc/Takeshikai()
	if(src.jakka&&jakka>=1)
		jakka--
	src.jakka = 0
	if(src.ukitake&&ukitake>=1)
		ukitake--
	src.ukitake = 0
	if(src.shunsui&&shunsui>=1)
		shunsui--
	src.shunsui = 0
	if(src.tousen&&tousen>=1)
		tousen--
	src.tousen = 0
	if(src.ichigo&&ichigo1>=1)
		ichigo1--
	src.ichigo = 0
	if(src.nell&&nell1>=1)
		nell1--
	src.nell = 0
	if(src.byakuya&&byakuya1>=1)
		byakuya1--
	src.byakuya = 0
	if(src.gin&&gin1>=1)
		gin1--
	src.gin = 0
	if(src.renji&&renji1>=1)
		renji1--
	src.renji = 0
	if(src.yumichika&&yumichika1>=1)
		yumichika1--
	src.yumichika = 0
	if(src.urahara&&urahara1>=1)
		urahara1--
	src.urahara = 0
	if(src.komamura&&komamura1>=1)
		komamura1--
	src.komamura = 0
	if(src.ikkaku&&ikkaku1>=1)
		ikkaku1--
	src.ikkaku=0
	if(src.jiroubou&&jiroubou1>=1)
		jiroubou1--
	src.jiroubou=0
	if(src.volcanica&&volcanica1>=1)
		volcanica1--
	src.volcanica=0
	if(src.luppi&&luppi1>=1)
		luppi1--
	src.luppi=0
	if(src.rukia&&rukia1>=1)
		rukia1--
	src.rukia=0
	if(src.kira&&kira1>=1)
		kira1--
	src.kira = 0
	if(src.tijereta&&tijereta1>=1)
		tijereta1--
	src.tijereta=0
	if(src.torro&&torro1>=1)
		torro1--
	src.torro=0
	if(src.mayuri&&mayuri1>=1)
		mayuri1--
	src.mayuri = 0
	if(src.toushirou&&toushirou1>=1)
		toushirou1--
	src.toushirou = 0
	src.gottonshikai=0
	if(src.isarrancar)
		src.hasShikai=0
		src.isarrancar = 2
	if(src.kenpachi&&kenpachi1>=1)
		kenpachi1--
	src.kenpachi = 0
	if(src.jiroubou&&jiroubou1>=1)
		jiroubou1--
	src.jiroubou = 0
	if(src.hinamori&&hinamori1>=1)
		hinamori1--
	if(src.isarrancar == 3)
		src.isarrancar = 2
	src.hinamori = 0
	src.hasBankai=0
	src.szayel=0
	src.zomari=0
	src.ulquiorra=0
	src.stark=0
	if(src.purchasepower&&src.shikaiclass=="Power")
		src.purchasepower=0
	if(src.purchasepower&&src.shikaiclass!="Power")
		src.purchasepower=0
		src.skillpoints+=250
	if(src.purchasespeed&&src.shikaiclass=="Speed")
		src.purchasespeed=0
	if(src.purchasespeed&&src.shikaiclass!="Speed")
		src.purchasespeed=0
		src.skillpoints+=250
	if(src.purchaseability&&src.shikaiclass=="Ability")
		src.purchaseability=0
	if(src.purchaseability&&src.shikaiclass!="Ability")
		src.purchaseability=0
		src.skillpoints+=250
	if(src.power==1)
		src.power=0
		src.skillpoints+=25
	if(src.power==2)
		src.power=0
		src.skillpoints+=85
	if(src.power==3)
		src.power=0
		src.skillpoints+=205
	if(src.speed==1)
		src.speed=0
		src.skillpoints+=25
	if(src.speed==2)
		src.speed=0
		src.skillpoints+=85
	if(src.speed==3)
		src.speed=0
		src.skillpoints+=205
	if(src.ability==1)
		src.ability=0
		src.skillpoints+=25
	if(src.ability==2)
		src.ability=0
		src.skillpoints+=85
	if(src.ability==3)
		src.ability=0
		src.skillpoints+=205
	src.ichinose = 0
	if(src.ichinose&&ichinose1>=1)
		ichinose1--
	if(src.grimm&&grimm1>=1)
		grimm1--
		src.grimm=0
	if(src.cirruci&&cirucci1>=1)
		cirucci1--
		src.cirruci=0
	if(src.tousen&&tousen1>=1)
		tousen1--
	if(src.dragon&&dragon1>=1)
		dragon1--
		src.dragon=0
	if(src.kaien&&kaien1>=1)
		kaien1--
	src.ulquiorra=0
	src.kaien=0
	src.gotit = 0
	src.hasclothes["eyepatch"]=0
	src.nnoitora=0
	src.wearingclothes["eyepatch"]=0
	spawn() BanSave()
	src.verbs -= typesof(/mob/Shikai/verb)
	src.verbs -= typesof(/mob/Bankai/verb)
	src.verbs -= typesof(/mob/Kenpachi/verb)

proc
	BanSave()
		var/savefile/F = new("BLN.sav")
		F["automatics"] << automatics
		F["eventbans"] << eventbans
		F["enforcers"] << enforcers
		F["honoraries"] << honoraries
		F["bannednames"] << bannednames
		F["loginmessage"] << loginmessage
		F["generalhelp"] << generalhelp
		F["techniquehelp"] << techniquehelp
		F["helptext"] << storytext
		F["hougyoku"] << hougyoku
		F["minimumpeople"] << minimumpeople
		F["maximumpeople"] << maximumpeople
		F["worldi"] << worldi
		F["survivalmap"]<<survivalmap
		F["EventPick"] << EventPick
		F["GH1Owners"] << GH1Owners
		F["GH2Owners"] << GH2Owners
		F["GH3Owners"] << GH3Owners
		F["oocbold"] << oocbold
		F["oocbold2"] << oocbold2
		F["oocbold3"] << oocbold3
		F["oocface"] << oocface
		F["oocsize"] << oocsize
		F["ooccolor"] << ooccolor
		F["ooccolor2"] << ooccolor2
		F["renji"] << renji1
		F["ichigo"] << ichigo1
		F["tousen"] << tousen1
		F["kenpachi"] << kenpachi1
		F["gin"] << gin1
		F["hinamori"] << hinamori1
		F["toushirou"] << toushirou1
		F["jiroubou"] << jiroubou1
		F["kira"] << kira1
		F["komamura"] << komamura1
		F["shunsui"] << shunsui1
		F["yumichika"] << yumichika1
		F["ikkaku"] << ikkaku1
		F["mayuri"] << mayuri1
		F["rukia"] << rukia1
		F["ukitake"] << ukitake1
		F["urahara"] << urahara1
		F["ichinose"] << ichinose1
		F["byakuya"] << byakuya1
		F["kaien"] << kaien1
		F["jakka"] << jakka1
		var/savefile/G = new("Guild.sav")
		G["guilds"] << guilds
proc
	BanLoad()
		if(fexists("BLN.sav"))
			var/savefile/F = new("BLN.sav")
			if(F["automatics"]&&istype(F["automatics"],/list)) F["automatics"] >> automatics
			if(F["eventbans"]&&istype(F["eventbans"],/list)) F["eventbans"] >> eventbans
			if(F["enforcers"]&&istype(F["enforcers"],/list)) F["enforcers"] >> enforcers
			if(F["bannednames"]&&istype(F["bannednames"],/list)) F["bannednames"] >> bannednames
			if(F["loginmessage"]) F["loginmessage"] >> loginmessage
			if(F["generalhelp"]) F["generalhelp"] >> generalhelp
			if(F["techniquehelp"]) F["techniquehelp"] >> techniquehelp
			if(F["helptext"]) F["helptext"] >> storytext
			if(F["hougyoku"]) F["hougyoku"] >> hougyoku
			if(F["minimumpeople"]) F["minimumpeople"] >> minimumpeople
			if(F["maximumpeople"]) F["maximumpeople"] >> maximumpeople
			if(F["worldi"]) F["worldi"] >> worldi
			if(F["survivalmap"]) F["survivalmap"] >> survivalmap
			if(F["EventPick"]) F["EventPick"] >> EventPick
			if(F["GH1Owners"]) F["GH1Owners"] >> GH1Owners
			if(F["GH2Owners"]) F["GH2Owners"] >> GH2Owners
			if(F["GH3Owners"]) F["GH3Owners"] >> GH3Owners
			if(F["oocbold"]) F["oocbold"] >> oocbold
			if(F["oocbold2"]) F["oocbold2"] >> oocbold2
			if(F["oocbold3"]) F["oocbold3"] >> oocbold3
			if(F["oocface"]) F["oocface"] >> oocface
			if(F["oocsize"]) F["oocsize"] >> oocsize
			if(F["ooccolor"]) F["ooccolor"] >> ooccolor
			if(F["ooccolor2"]) F["ooccolor2"] >> ooccolor2
			if(F["renji"]) F["renji"] >> renji1
			if(F["ichigo"]) F["ichigo"] >> ichigo1
			if(F["tousen"]) F["tousen"] >> tousen1
			if(F["kenpachi"]) F["kenpachi"] >> kenpachi1
			if(F["gin"]) F["gin"] >> gin1
			if(F["hinamori"]) F["hinamori"] >> hinamori1
			if(F["toushirou"]) F["toushirou"] >> toushirou1
			if(F["jiroubou"]) F["jiroubou"] >> jiroubou1
			if(F["kira"]) F["kira"] >> kira1
			if(F["komamura"]) F["komamura"] >> komamura1
			if(F["shunsui"]) F["shunsui"] >> shunsui1
			if(F["yumichika"]) F["yumichika"] >> yumichika1
			if(F["ikkaku"]) F["ikkaku"] >> ikkaku1
			if(F["mayuri"]) F["mayuri"] >> mayuri1
			if(F["rukia"]) F["rukia"] >> rukia1
			if(F["ukitake"]) F["ukitake"] >> ukitake1
			if(F["urahara"]) F["urahara"] >> urahara1
			if(F["ichinose"]) F["ichinose"] >> ichinose1
			if(F["byakuya"]) F["byakuya"] >> byakuya1
			if(F["kaien"]) F["kaien"] >> kaien1
			if(F["jakka"]) F["jakka"] >> jakka1
		if(fexists("Guild.sav"))
			var/savefile/G = new("Guild.sav")
			if(G["guilds"]&&istype(G["guilds"],/list)) G["guilds"] >> guilds