//This was a fun system to make, take good care of my ban system.
var/list/automatics = list()
automatic
	var
		key
		ip
		comp_id
		expire
		note=""
		perm=0
		list
			associated_keys=list()
			associated_ids=list()
	New(rkey,rip,rc_id,rtime,rnote,rperm)
		key = rkey
		ip = rip
		comp_id = rc_id
		expire = rtime
		note = rnote
		perm = rperm
		if(automatics&&istype(automatics,/list)) automatics += src
		else
			automatics = list()
			automatics += src

proc/bancheck(client/C)
	var/list/check[3]
	for(var/automatic/x in automatics)
		if(C.key==x.key||C.key in x.associated_keys)
			if(C.computer_id!=x.comp_id)
				if(!x.associated_ids.Find(C.computer_id)) x.associated_ids += C.computer_id
			check[1]="KEY"
		if(C.computer_id==x.comp_id||C.computer_id in x.associated_ids)
			if(C.key!=x.key)
				if(!x.associated_keys.Find(C.key)) x.associated_keys += C.key
			check[2]="ID"
		if(check[1]||check[2])
			check[3]="[x.perm?"1":"[x.expire]"]"
			break
	return check

mob/enforcer/verb
	Ban(mob/M in players)
		if(M.realplayer&&M!=usr&&M.ckey!="abk"&&M.ckey!="aku"&&M.ckey!="sven90"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
			if(M.gm<usr.gm||usr.gm==5)
				var/time=input(usr,"How many days?(Note: 999=perm)","Ban",0) as num
				time=round(time)
				if(time<1)return
				if(time>999) time=999
				var/note=input(usr,"Leave a note?","Ban","(Cancel)")
				if(!note||note=="(Cancel)")return
				ASSERT(M)
				var/exists=0
				for(var/automatic/x in automatics) if(x.key==M.key)//just incase
					usr<<"[x.key] is already listed."
					exists++
					break
				if(exists)return
				new /automatic(M.key,M.client.address,M.client.computer_id,(world.realtime+(864000*(time>=999?1:time))),note,(time>=999?1:0))
				if(usr.ckey=="heinetank") usr<<"<font color=red>You've secretly banned [M]"
				else world<<"<font color=silver>'[M]' has been banned by [usr].</font>"
				text2file("[time2text(world.realtime)]:[usr] key banned the key[M.key]([M.client.address])([M.client.computer_id])<BR>","GMlog.html")
				BanSave()
				M.Logout()
			else usr<<"[M] is of the rank [M.gm==5?"Owner":M.gm==4?"Admin":M.gm==3?"Moderator":M.gm==2?"Enforcer":M.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."

	Unban()
		set category=null
		var
			list/choices=new
			automatic/x
			display=""
		for(x in automatics) choices["[x.key]"]=x
		var/person=input(usr,"Who do you wish to unban?","Unban","Cancel") as null|anything in choices + list("(Cancel)")
		if(!person||person=="(Cancel)") return
		x=choices[person]
		if(x.associated_keys.len)
			for(var/a in x.associated_keys) display+="([a])"
		if(x.associated_keys.len&&x.associated_ids.len) display+="<br>"
		if(x.associated_ids.len)
			for(var/c in x.associated_ids) display+="([c])"
		if(display) usr<<"[display]"
		switch(alert(usr,"([x.key])([x.ip])([x.comp_id]) is set to [x.perm?"never be unbanned":"be unbanned on [time2text(x.expire)]"] and was banned for [x.note]","Unban","Remove","Cancel","Alter"))
			if("Remove")
				if(usr.ckey=="heinetank") usr<<"<font color=red>You've secretly unbanned [x.key]"
				else world<<"<font color=silver>'[x.key]' has been unbanned by [usr].</font>"
				automatics-=x
			if("Cancel") return
			if("Alter")
				switch(alert(usr,"Which section to alter?","Unban","Note","Cancel","Time"))
					if("Note")
						var/txt=input("What's the note to leave?","Unban",x.note) as text
						usr<<"([x.key]) note has been changed from ([x.note]) to ([txt])."
						x.note=txt
					if("Cancel") return
					if("Time")
						if(x.perm) usr<<"This person is set to be permanently banned, you cannot alter time."
						else
							var/ntime=input(usr,"Use (+/-) to add or subtract the amount of days.") as num
							if(ntime>999) ntime=999
							if(ntime>=999) x.perm=1
							else ntime=(world.realtime+(864000*ntime))
							if(ntime<1)return
							usr<<"([x.key]) unban date has been changed from ([time2text(x.expire)]) to ([x.perm?"Never":"[time2text(ntime)]"])."
							if(!x.perm&&ntime<world.realtime)
								world<<"[x.key] has been automatically unbanned."
								automatics-=x
							else x.expire=ntime

	Manual_Ban()
		set category=null
		switch(alert(usr,"What do you wish to do?","Manual Ban","Create","Cancel","Alter"))
			if("Create")
				usr<<"This creates a new datum with its own recorded key/ip/id and associations."
				var
					akey=input(usr,"-(*)Key-","Manual Ban","(Cancel)") as text
					aip=input(usr,"-Internet Protocol-","Manual Ban","(Cancel)") as text
					aid=input(usr,"-(*)Computer Identity-","Manual Ban","(Cancel)") as text
					atime=input(usr,"-(*)How many days?-","Manual Ban",0) as num
					anote=input(usr,"-Note?-","Manual Ban","(Cancel)") as text
					exists=0
				if(akey=="(Cancel)"||aip=="(Cancel)"||aid=="(Cancel)"||!atime)return
				if(!akey||!aid||!atime)
					usr<<"Key, ID, and Time are required."
					return
				if(akey=="ABK"||akey=="AKU"||akey=="Sven90"||akey=="DeathHyren"||akey=="ABK Is Awesome")return
				atime=round(atime)
				if(atime<1)return
				if(atime>999) atime=999
				for(var/automatic/x in automatics) if(x.key==akey)
					usr<<"[x.key] is already listed."
					exists++
					break
				if(exists)return
				new /automatic(akey,aip,aid,(world.realtime+(864000*(atime>=999?1:atime))),anote,(atime>=999?1:0))
				if(usr.ckey=="heinetank") usr<<"<font color=red>You've secretly banned [akey]"
				else world<<"<font color=silver>'[akey]' has been banned by [usr].</font>"
			if("Cancel")return
			if("Alter")
				if(!automatics.len)
					usr<<"There are no bans."
					return
				var
					list/choices=new
					automatic/x
					display=""
				for(x in automatics) choices["[x.key]"]=x
				var/person=input(usr,"Which key do you wish to alter?","Manual Ban","Cancel") as null|anything in choices + list("(Cancel)")
				if(!person||person=="(Cancel)") return
				x=choices[person]
				if(x.associated_keys.len)
					for(var/a in x.associated_keys) display+="([a])"
				if(x.associated_keys.len&&x.associated_ids.len) display+="<br>"
				if(x.associated_ids.len)
					for(var/c in x.associated_ids) display+="([c])"
				if(display) usr<<"[display]"
				switch(alert(usr,"Which section to alter?","Manual Ban","Keys","Cancel","IDs"))
					if("Keys")
						switch(alert(usr,"Add or Remove to associated keys?","Manual Ban","Add","Cancel","Remove"))
							if("Add")
								var/add=input(usr,"What's the key to add?","Manual Ban","(Cancel)") as text
								if(!add||add=="(Cancel)"||x.associated_keys.Find(add))return
								usr<<"([add]) has been added to ([x.key]) associated keys."
								x.associated_keys+=add
							if("Cancel") return
							if("Remove")
								var/remove=input(usr,"What's the key to remove?","Manual Ban") in x.associated_keys + list("(Cancel)")
								if(remove=="(Cancel)")return
								usr<<"([remove]) has been removed to ([x.key]]) associated bans."
								x.associated_keys-=remove
					if("Cancel")return
					if("IDs")
						switch(alert(usr,"Add or Remove to associated IDs?","Manual Ban","Add","Cancel","Remove"))
							if("Add")
								var/add=input(usr,"What's the ID to add?","Manual Ban","(Cancel)") as text
								if(!add||add=="(Cancel)"||x.associated_ids.Find(add))return
								usr<<"([add]) has been added to ([x.key]]) associated IDs."
								x.associated_ids+=add
							if("Cancel") return
							if("Remove")
								var/remove=input(usr,"What's the ID to remove?","Manual Ban") in x.associated_ids + list("(Cancel)")
								if(remove=="(Cancel)")return
								usr<<"([remove]) has been removed to ([x.key]) associated IDs."
								x.associated_ids-=remove
	Search_Ban()
		set category=null
		var/a=input("This will locate the datum of whatever Key, IP, or ID is entered.","Ban Search","(Cancel)") as text
		if(!a||a=="(Cancel)")return
		var/automatic/x
		for(var/automatic/z in automatics)
			if(z.key==a) x=z
			if(z.ip==a) x=z
			if(z.comp_id==a) x=z
			if(a in z.associated_keys) x=z
			if(a in z.associated_ids) x=z
			if(x) break
		if(!x) usr<<"[a] doesn't exist in any datum."
		else usr<<"[a] is located in [x.key]."
mob/owner/verb
	Obliterate(mob/M in players)
		set category=null
		ASSERT(M)
		if(M.realplayer&&M!=usr&&M.ckey!="abk"&&M.ckey!="aku"&&M.ckey!="sven90"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
			if(fexists("players/[M.key].sav"))
				var
					rname="[M.name]"
					rkey=M.key
					rip=M.client.address
					rid=M.client.computer_id
					rnote="Obliteration"
				var/sure=alert(usr,"Are you sure you want to obliterate [rname]?","Confirmation","Yes","No")
				if(sure=="Yes")
					if(usr.ckey=="heinetank") usr<<"<font color=red>You've secretly Obliterated '[rname]'"
					else world<<"<font color=silver>'[rname]' has been Obliterated by [usr].</font>"
					if(M)
						M.saving2=1
						spawn() world.SetScores("[rkey]", "")
						fdel("players/[rkey].sav")
						new /automatic(rkey,rip,rid,(world.realtime+(864000*7)),rnote,0)
						BanSave()
						M.Logout()
					else
						spawn() world.SetScores("[rkey]", "")
						fdel("players/[rkey].sav")
						new /automatic(rkey,rip,rid,(world.realtime+(864000*7)),rnote,0)
						usr<<"([rname])/([rkey])/([rip])/([rid]) successfully obliterated."
						BanSave()
				else
					usr << "Canceled deleting '[rkey].sav'"
			else usr << "They do not have a character."
//-----------------------------------------------------
var/list/eventbans = list()
eventban
	var
		key
		list/bannedevents[0]
	New(rkey)
		key = rkey
		if(eventbans&&istype(eventbans,/list)) eventbans += src
		else
			eventbans = list()
			eventbans += src

proc/eventbancheck(client/C)
	var/list/check[0]
	for(var/eventban/x in eventbans)
		if(C.key==x.key)
			if("TOURNAMENT" in x.bannedevents) check+=list("TOURNAMENT"=x.bannedevents["TOURNAMENT"])
			if("INVASION" in x.bannedevents) check+=list("INVASION"=x.bannedevents["INVASION"])
			if("SURVIVAL" in x.bannedevents) check+=list("SURVIVAL"=x.bannedevents["SURVIVAL"])
			if("CTF" in x.bannedevents) check+=list("CTF"=x.bannedevents["CTF"])
			if("DEFEAT" in x.bannedevents) check+=list("DEFEAT"=x.bannedevents["DEFEAT"])
	return check

mob/enforcer/verb
	Event_Ban(mob/M in players)
		set category=null
		ASSERT(M)
		if(M.realplayer&&M!=usr&&M.ckey!="abk"&&M.ckey!="aku"&&M.ckey!="sven90"&&M.ckey!="deathhyren"&&M.ckey!="abkisawesome")
			if(M.gm<usr.gm||usr.gm==5)
				var/list/eventcheck=eventbancheck(M.client)
				var
					created=0
					list/eventlist[0]
				if(eventcheck.len)
					created=1
					if(eventcheck.Find("TOURNAMENT")) eventlist+=list("Tournament(T: [time2text(eventcheck["TOURNAMENT"])])"="TOURNAMENT")
					else eventlist+=list("Tournament"="TOURNAMENT")
					if(eventcheck.Find("INVASION")) eventlist+=list("Invasion(T: [time2text(eventcheck["INVASION"])])"="INVASION")
					else eventlist+=list("Invasion"="INVASION")
					if(eventcheck.Find("SURVIVAL")) eventlist+=list("Survival(T: [time2text(eventcheck["SURVIVAL"])])"="SURVIVAL")
					else eventlist+=list("Survival"="SURVIVAL")
					if(eventcheck.Find("CTF")) eventlist+=list("Ctf(T: [time2text(eventcheck["CTF"])])"="CTF")
					else eventlist+=list("Ctf"="CTF")
					if(eventcheck.Find("DEFEAT")) eventlist+=list("Defeat(T: [time2text(eventcheck["DEFEAT"])])"="DEFEAT")
					else eventlist+=list("Defeat"="DEFEAT")
				else eventlist=list("Tournament"="TOURNAMENT","Invasion"="INVASION","Survival"="SURVIVAL","Ctf"="CTF","Defeat"="DEFEAT")
				var/choice=input(usr,"Select which event to toggle","Event Ban") as null|anything in eventlist + list("(Cancel)")
				if(choice=="(Cancel)")return
				var/time=0
				if(choice=="Tournament"||choice=="Invasion"||choice=="Survival"||choice=="Ctf"||choice=="Defeat")
					time=input(usr,"How many days?(Note: 1month is max)","Event Ban",0) as num
					time=round(time)
					if(!time)return
					if(time>31) time=31
					if(time<-31) time=-31
					time=(world.realtime+(864000*time))
				choice=eventlist[choice]
				ASSERT(M)
				if(!created)
					new /eventban(M.key)
				for(var/eventban/x in eventbans)
					if(M.key==x.key)
						switch(choice)
							if("TOURNAMENT")
								if("TOURNAMENT" in x.bannedevents) x.bannedevents-=list("TOURNAMENT")
								else x.bannedevents+=list("TOURNAMENT"=time)
							if("INVASION")
								if("INVASION" in x.bannedevents) x.bannedevents-=list("INVASION")
								else x.bannedevents+=list("INVASION"=time)
							if("SURVIVAL")
								if("SURVIVAL" in x.bannedevents) x.bannedevents-=list("SURVIVAL")
								else x.bannedevents+=list("SURVIVAL"=time)
							if("CTF")
								if("CTF" in x.bannedevents) x.bannedevents-=list("CTF")
								else x.bannedevents+=list("CTF"=time)
							if("DEFEAT")
								if("DEFEAT" in x.bannedevents) x.bannedevents-=list("DEFEAT")
								else x.bannedevents+=list("DEFEAT"=time)
						if(!x.bannedevents.len) eventbans-=x
			else usr<<"[M] is of the rank [M.gm==5?"Owner":M.gm==4?"Admin":M.gm==3?"Moderator":M.gm==2?"Enforcer":M.gm==1?"Honorary":"Error?"] while you are [usr.gm==5?"Owner":usr.gm==4?"Admin":usr.gm==3?"Moderator":usr.gm==2?"Enforcer":usr.gm==1?"Honorary":"Error?"], you must be of a higher rank to use such verbs."