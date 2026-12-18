//15members, 1k* yen per slot up to 25 max, guild banking+log, guild ranking.
var/list/guilds = list()
guild
	var
		name
		leader
		coleader
		color
		insignia
		invades
		defends
		slots
		bank
		list/members=list()
	New(rname,rleader,rcoleader,rcolor,rinsignia,rinvades,rdefends,rslots,rbank)
		name = rname
		leader = rleader
		coleader = rcoleader
		color = rcolor
		insignia = rinsignia
		invades = rinvades
		defends = rdefends
		slots = rslots
		bank = rbank
		if(guilds&&istype(guilds,/list)) guilds += src
		else
			guilds = list()
			guilds += src

mob/standard/verb/Create_Guild()
	set hidden=1
	if(usr.z==8)
		usr<<"You cannot make a guild here."
		return
	if(usr.skillpoints<25)
		usr<<"You need 25 skillpoints to create a guild."
		return
	if(!usr.allowed2createguild)
		usr<<"You don't have the ability to create guilds."
		return
	if(usr.level<500||!usr.certify2)
		usr<<"Level 500 and certification level two are required to make guilds."
		return
	if(usr.inguild)
		usr<<"Leave your current guild if you wish to create a new one."
		return
	var/guildname=input("What would you like to name your guild? No HTML or obscene characters(ascii included).","Guild Creation: 25SP") as text
	guildname=cursefilter(capsfilter(html_encode(removeBreaks(guildname))))
	if(!namesfilter(guildname)||length(guildname)<3||length(guildname)>25)
		usr<<"Your guild name cannot contain anything other than letters, numbers, spaces, or underlines, and must be 3 letters minimum, 20 maximum."
		return
	if(usr.skillpoints<25)
		usr<<"You need 25 skillpoints to create a guild."
		return
	var/exists=0
	for(var/guild/x in guilds) if(x.name==guildname)
		if(usr.key==x.leader)
			usr<<"You have obtained leadership of '[guildname]', your guild."
			usr.guildname=guildname
			usr.inguild=3
		else usr<<"'[guildname]' has already been created by '[x.leader]'."
		exists++
		break
	if(exists)return
	new /guild(guildname,usr.key,"","#87cefa",'mouse.dmi',0,0,15,0)
	usr.skillpoints-=25
	usr.guildname=guildname
	usr.inguild=3
	usr<<"You have created the guild '[guildname]'."
	usr<<output("<center>[usr.guildname]","guildownwin.guildoutput")
//-----------------------------------------
mob/standard/verb/Guild_Invite(mob/M in players)
	set hidden=1
	ASSERT(M)
	if(!M.invitetoggle)
		usr<<"[M] doesn't want to be invited."
		return
	if(M.inguild)
		usr<<"[M] is already in the guild '<font color=[M.guildcolor]>[M.guildname]</font>'"
		return
	if(M.inhouse||M.joinedctf||M.intournament||M.ininvasion||M.defender||inrukiafight=="[M.name]"||inginfight=="[M.name]"||inikkakufight=="[M.name]"||inkenpachifight=="[M.name]"||inbyakuyafight=="[M.name]"||invaizardfight=="[M.name]"||ishidachallenger=="[M.name]"||sadochallenger=="[M.name]"||inrenjifight=="[M.name]"||usr.insadochallenge||inhinamorifight=="[M.name]"||inkirafight=="[M.name]"||intoushiroufight=="[M.name]"||inukitakefight=="[M.name]") return
	if(usr.inguild>=2)
		switch(input(M,"[usr] is inviting you into '[usr.guildname]', accept?","Guild Invite") in list("Yes","No"))
			if("Yes")
				if(M&&usr&&usr.inguild&&!M.inguild)
					var/pass=0
					for(var/guild/x in guilds) if(x.name==usr.guildname)
						if(x.slots>length(x.members)) x.members+=M
						else pass=x.slots
						break
					if(!pass)
						M.guildname=usr.guildname
						M.inguild=1
						M.guildcolor=usr.guildcolor
						M.mouse_over_pointer=usr.mouse_over_pointer
						M<<"You've joined [usr.guildname]."
						usr<<"[M] has joined [usr.guildname]."
					else usr<<"You have reached your maximum slot capacity of [pass][pass<25?", you can purchase up to 25 slots":""]."
			if("No")
				if(M&&usr) usr<<"[M] has rejected your offer to join [usr.guildname]."
	else usr<<"You're unable to recruit with your rank."
//-----------------------------------------
mob/standard/verb/Guild_Boot(mob/M in players)
	set hidden=1
	if(usr.inguild==1)return
	if(M.guildname==usr.guildname&&usr.inguild>=2&&M.inguild!=usr.inguild&&M.inguild!=3&&!M.inhouse)
		if(M.inguild==4&&usr.inguild==2) usr<<"You can't boot the Co-Leader."
		else
			for(var/guild/x in guilds) if(x.name==usr.guildname)
				if(x.coleader==M.key) x.coleader=""
				x.members-=M
				break
			M.inguild=0
			M.guildname=""
			M.guildcolor="#87cefa"
			M.mouse_over_pointer='mouse.dmi'
//-----------------------------------------
mob/standard/verb/Leave_Guild()
	set hidden=1
	if(usr.inguild)
		if(usr.z==8)
			usr<<"You cannot leave a guild here."
			return
		if(usr.inguild==4)
			for(var/guild/x in guilds) if(x.name==usr.guildname)
				if(x.coleader==usr.key) x.coleader=""
				x.members-=usr
				break
		if(usr.inguild==3)
			for(var/mob/M in players) if(M.guildname==usr.guildname&&M!=usr)
				M.inguild=0
				M.guildname=""
				M.guildcolor="#87cefa"
				M.mouse_over_pointer='mouse.dmi'
				M<<"[usr] has disbanded '[usr.guildname]'."
			for(var/guild/x in guilds) if(x.name==usr.guildname)
				guilds-=x
				break
		usr<<"You have left [usr.guildname]."
		usr.inguild=0
		usr.guildname=""
		usr.guildcolor="#87cefa"
		usr.mouse_over_pointer='mouse.dmi'
		usr<<output(null,"guildownwin.guildoutput")
		usr<<output(null,"guildownwin.guildinfo")
	else usr<<"You aren't in a guild."
//-----------------------------------------
mob/standard/verb/Guild_Promotion(mob/M in players)
	set hidden=1
	ASSERT(M)
	if(!M.realplayer||!usr.inguild||!M.inguild||usr.inhouse||M.inhouse||M.guildname!=usr.guildname||M.inguild==3||M.inguild==4)return
	switch(M.inguild)
		if(1)
			M.inguild=2
			M<<"You've been promoted to: Recruiter."
			usr<<"[M] has been promoted to: Recruiter."
		if(2)
			var/guild/x
			for(x in guilds) if(x.name==usr.guildname)
				x=x
				break
			if(!x.coleader)
				x.coleader=M.key
				M.inguild=4
				M<<"You've been promoted to: Co-Leader."
				usr<<"[M] has been promoted to: Co-Leader."
			else
				switch(alert("'[x.coleader]' is already the Co-Leader, pick.","Guild Promotion","Keep","Remove","Replace"))
					if("Keep") return
					if("Remove")
						for(var/mob/N in players) if(N.key==x.coleader) N.inguild=1
						usr<<"Co-Leader: '[x.coleader]' has been removed."
						x.coleader=""
					if("Replace")
						ASSERT(M)
						for(var/mob/N in players) if(N.key==x.coleader) N.inguild=1
						usr<<"Co-Leader: '[x.coleader]' has been replaced with '[M.key]'."
						M.inguild=4
						x.coleader=M.key
//-----------------------------------------
mob/standard/verb/Guild_Demotion(mob/M in players)
	set hidden=1
	ASSERT(M)
	if(!M.realplayer||usr.inguild!=3||M.inguild==3||M.inguild==1||M.guildname!=usr.guildname)return
	switch(M.inguild)
		if(2)
			M.inguild=1
			M<<"You've been demoted to: Member."
			usr<<"[M] has been demoted to: Member."
		if(4)
			for(var/guild/x in guilds) if(x.name==usr.guildname)
				if(x.coleader==M.key) x.coleader=""
				break
			M.inguild=2
			M<<"You've been demoted to: Recruiter."
			usr<<"[M] has been demoted to: Recruiter."
//-----------------------------------------
mob/standard/verb/uploadguildsign()
	set hidden=1
	if(!usr.inguild||usr.inguild!=3)return
	usr<<"<b>Specifications:</b> Must be within 32x32p, in .dmi format, and less than or equal to 5kb."
	var/icon/I=input("Select the insignia","Guild Insignia") as icon
	var/obj/A=new()
	A.name="[I]"
	if(findtextEx(A.name,".dmi"))
		if(length(file(I))<=5000)
			for(var/guild/x in guilds) if(x.name==usr.guildname)
				x.insignia=I
				break
			usr.mouse_over_pointer=I
			for(var/mob/M in players) if(M.realplayer&&M!=usr&&usr.guildname==M.guildname) M.mouse_over_pointer=I
		else usr<<"<b>Error:</b> Must be less than or equal to 5kb."
	else usr<<"<b>Error:</b> Must be in .dmi format."
	del(A)
//-----------------------------------------
mob/standard/verb/guildcolor()
	set hidden=1
	if(!usr.inguild||usr.inguild!=3)return
	usr.guildcolor=input(usr,"Select the color choice for your Guild.","Guild Color",usr.guildcolor) as color
	for(var/guild/x in guilds) if(x.name==usr.guildname)
		x.color=usr.guildcolor
		break
	for(var/mob/M in players) if(M.realplayer&&usr.guildname==M.guildname) M.guildcolor=usr.guildcolor
//-----------------------------------------
mob/standard/verb/checkguild()
	set hidden=1
	var
		list/choices=new
		guild/x
	for(x in guilds) choices["[x.name]"]=x
	var/choice=input(usr,"Which guild do you wish to check out?","Guild Check") as null|anything in choices + list("(Cancel)")
	if(!choice||choice=="(Cancel)") return
	x=choices[choice]
	usr<<output(null,"guildownwin.guildoutput")
	usr<<output(null,"guildownwin.guildinfo")
	usr<<output("<center>[choice]","guildownwin.guildoutput")
	usr<<output("Invades: [x.invades]<br>Defends: [x.defends]","guildownwin.guildinfo")
//-----------------------------------------
mob/standard/verb/guildmanage()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"guildownwin",2)
	usr<<output(null,"guildownwin.guildoutput")
	if(usr.inguild)
		usr<<output("<center>[usr.guildname]","guildownwin.guildoutput")
		for(var/guild/x in guilds) if(x.name==usr.guildname)
			usr<<output("Invades: [x.invades]<br>Defends: [x.defends]","guildownwin.guildinfo")
			break
//-----------------------------------------
mob/standard/verb/guildclose()
	set hidden=1
	if(!usr.cansave)
		usr<<"Must be logged in for this feature."
		return
	winshow(usr,"guildownwin",0)
	usr<<output(null,"guildownwin.guildoutput")
	usr<<output(null,"guildownwin.guildinfo")
//-----------------------------------------