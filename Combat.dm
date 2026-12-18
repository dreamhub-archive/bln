obj
	HealthBar
		icon='healthbar.dmi'
		layer=999
		pixel_y=39
mob/intermediate/verb
	Parry()
		if(usr.knockedout) return
		if(usr.hasparried||usr.hasclothes["invincibilitypill"]==1)
			usr<<"You've recently parried."
			return
		if(usr.cantparry)
			usr<<"You can't expect to spam this to get it to work."
			return
		if(!usr.parrying)
			spawn() flick("punch",usr)
			usr.parrying=1
			var/damageinflicted=usr.stam
			usr.parry()
			if(usr.color=="Green") spawn(10)
				usr.parrying=0
				usr.hasparried=1
				if(usr.stam<damageinflicted) usr<<"You have successfully parried."
				else usr<<"Parry unsuccessful."
				spawn(60)
					usr<<"Your parry delay is over."
					usr.hasparried=0
			else
				if(usr.wearingclothes["fightinggloves"]==1) spawn(20)
					usr.parrying=0
					usr.hasparried=1
					if(usr.stam<damageinflicted) usr<<"You have successfully parried."
					else usr<<"Parry unsuccessful."
					spawn(100)
						usr<<"Your parry delay is over."
						usr.hasparried=0
				else spawn(3)
					usr.parrying=0
					usr.hasparried=1
					if(usr.stam<damageinflicted) usr<<"You have successfully parried."
					else usr<<"Parry unsuccessful."
					spawn(60)
						usr<<"Your parry delay is over."
						usr.hasparried=0
		else
			usr.cantparry=1
			spawn(60)
				usr.cantparry=0
				usr<<"Your parry delay is over."
				return
	Dig()
		if(usr.hasclothes["shovel"]==0) usr.verbs-=/mob/intermediate/verb/Dig
		else
			if(usr.knockedout||usr.goingshikai||usr.goingbankai||usr.animating||usr.resting||usr.Frozen||usr.stunned||usr.Moving||usr.digging||usr.hasdug||usr.joinedctf) return
			if(usr.IShollow&&!usr.isarrancar)
				usr<<"You're unable to operate this tool in your current state."
				return
			if(usr.fatigue>=100)
				if(usr.fatigue>100) usr.fatigue=100
				usr<<"You're fatigued."
				return
			for(var/turf/T in view(0,usr))
				var/quality=(usr.hasclothes["shovel"]==2?35:usr.hasclothes["shovel"]==1?50:50)
				usr.hasdug=1
				spawn(quality) if(usr) usr.hasdug=0
				if(T.diggable)
					if(T.beendug) usr<<"This spot has already been dug."
					else
						if(prob(quality)) usr.fatigue++
						usr.digging=1
						var/dirsav=usr.dir
						usr.dir=SOUTH
						var/roar=rand((usr.hasclothes["shovel"]==2?1:2),(usr.hasclothes["shovel"]==2?2:3))
						while(roar)
							if(usr.hasclothes["shovel"]==2) usr.digmetal()
							else usr.digwooden()
							flick("Sword Slash2",usr)
							roar--
							sleep(8)
						usr.dir=dirsav
						usr.digging=0
						if(usr&&T&&!T.beendug)
							if(usr.hasclothes["shovel"]==2&&usr.z!=8&&(istype(T,/turf/specialentrance)||istype(T,/turf/specialwater))) T.specialdug()
							else
								T.beendug=1
								T.dug()
								if(usr.z==1&&(istype(T,/turf/groundsnow)||istype(T,/turf/flysnow)))
									switch(rand(1,quality))
										if(1,2,3,4)
											var/obj/Yen_Drop/H=new(usr.loc)
											H.owner=usr
								else
									switch(rand(1,quality))
										if(1)
											var/obj/Health_Crystal/H=new(usr.loc)
											H.owner=usr
										if(2)
											var/obj/Reiatsu_Crystal/H=new(usr.loc)
											H.owner=usr
										if(3)
											var/obj/Fatigue_Crystal/H=new(usr.loc)
											H.owner=usr
										if(4)
											var/obj/Wound_Crystal/H=new(usr.loc)
											H.owner=usr
										if(5,6)
											var/obj/Yen_Drop/H=new(usr.loc)
											H.owner=usr
				else usr<<"You can't dig through this."
turf/proc/specialdug()
	if(istype(src,/turf/specialentrance))
		for(var/mob/M in view(0,src)) if(M.realplayer&&M in players)
			M<<"You've unlocked the entrance to a hidden area!"
			M.loc=locate(140,9,2)
	if(istype(src,/turf/specialwater))
		for(var/mob/M in view(0,src)) if(M.realplayer&&M in players)
			var/amount=10
			M.dir=SOUTH
			M.safe=1
			while(amount)
				M.dir=turn(M.dir,90)
				M.pixel_y-=2
				M.pixel_x=pick(-2,-1,1,2)
				amount--
				sleep(1)
			M.safe=0
			M.pixel_y=0
			M.pixel_x=0
			M.loc=locate(25,33,1)
turf/proc/dug()
	spawn(1800) if(src) src.beendug=0
	var/count=0
	for(var/obj/craterthing2/A in src) count++
	if(!count)
		var/obj/craterthing2/C=new()
		C.loc=src
mob/proc/barupdate(mob/M)
	if(!src||!M||!ismob(src)||!ismob(M)) return
	if(!src.spawnedbar&&src.realplayer)
		src.spawnedbar=1
		spawn(5) if(src) src.spawnedbar=0
		if(src.stam<0) src.stam=0
		if(src.reiryoku<0) src.reiryoku=0
		if(src.wound>100) src.wound=100
		if(src.fatigue>100) src.fatigue=100
		if(src.wound<0) src.wound=0
		if(src.fatigue<0) src.fatigue=0
		if(!src.regenerating&&src.stam>0&&src.reiryoku>0)
			var/stamina1=round(src.stam*100/src.Mstam)
			if(src.insurvival) stamina1=round(src.hitpoints*100/25)
			winset(src,"mhealth","value=[stamina1]")
			var/reiatsu1=round(src.reiryoku*100/src.Mreiryoku)
			winset(src,"mreiryoku","value=[reiatsu1]")
		winset(src,"mwound","value=[src.wound]")
		winset(src,"mfatigue","value=[src.fatigue]")
		if(M&&M.stam>0)
			if(M.wound>100) M.wound=100
			if(M.wound<0) M.wound=0
			var/stamina2=round(M.stam*100/M.Mstam)
			winset(src,"ohealth","value=[stamina2]")
			src<<output("<font color=#FFAE00>([M.name])</font>", "opponentname:1,1")
			src<<output("<font color=#00AEFF>([M.realplayer?"[M.ISshinigami&&!M.representative?"Shinigami":M.ISshinigami&&M.representative?"Vaizard":M.IShollow&&!M.isarrancar?"Hollow":M.IShollow&&M.isarrancar?"Arrancar":M.ISquincy?"Quincy":M.ISsado?"Sado":M.ISinoue?"Inoue":M.ISweaponist?"Weaponist":M.died?"Soul":"Human"]":"[M.Position]"])</font>", "opponentname:2,1")
			src<<output("<font color=#AEFF00>([M.level])</font>", "opponentname:3,1")
			winset(src,"owound","value=[M.wound]")

obj/var/spawnedbar=0
proc/Cbarupdate()
	for(var/obj/defense/BarrierConsole/B in world)
		if(!B.spawnedbar)
			B.spawnedbar=1
			var/stamina=round(barrierdefense*100/400000)
			var/obj/HealthBar/H=new()
			if(stamina>=100) H.icon_state="100"
			if(stamina>90&&stamina<100) H.icon_state="90"
			if(stamina>80&&stamina<90) H.icon_state="80"
			if(stamina>70&&stamina<80) H.icon_state="70"
			if(stamina>60&&stamina<70) H.icon_state="60"
			if(stamina>50&&stamina<60) H.icon_state="50"
			if(stamina>40&&stamina<50) H.icon_state="40"
			if(stamina>30&&stamina<40) H.icon_state="30"
			if(stamina>20&&stamina<30) H.icon_state="20"
			if(stamina>10&&stamina<20) H.icon_state="10"
			if(stamina>0&&stamina<10)
				H.icon_state="0"
				if(!barrierbroken)
					barrierbroken=1
					world<<"<font color=yellow><font size=3><b>Seireitei's reiatsu barrier is almost destroyed!"
			B.underlays+=H
			spawn(30)
				if(H)
					if(B) B.underlays=list()
					del(H)
				B.spawnedbar=0
		else return
mob/standard/verb/Throw()
	set category=null
	if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
	if(usr.trwdly)return
	usr.trwdly=1
	spawn(2) usr.trwdly=0
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	/*if(usr.inscatter&&usr.byakuya) for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr)
		spawn()
			walk(K,0)
			step_towards(K,usr)
		break*/
	if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
	var/canthrow=1
	if(usr.renji&&!usr.doingrenjib&&(usr.inshikai||usr.inbankai))
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.reiryoku<=40)
			usr<<"Not enough reiryoku."
			return
		if(usr.bankaiout)
			usr.client.eye=usr
			usr.client.perspective=EYE_PERSPECTIVE
			for(var/obj/Bankai/RenjiHEAD/RH in world) if(RH.owner==usr) del(RH)
			for(var/obj/Bankai/RenjiTrail/L in world) if(L.owner==usr) del(L)
			usr.bankaiout=0
			usr.doingrenjib=1
			usr.momentum=0
			spawn(200) if(usr) usr.doingrenjib=0
			return
		if(!usr.homerun&&!usr.cantattack&&usr.renji&&!usr.inbankai&&usr.inshikai)
			if(prob(usr.shikaiM))
				canthrow=0
				flick("Sword Slash1",usr)
				usr.homerun=1
				if(usr.shikaiM<=99) switch(rand(1,35)) if(1) usr.shikaiM+=1
				spawn(usr.renjilength==4?25:usr.renjilength==5?42:usr.renjilength==6?60:60) if(usr) usr.homerun=0
				var/obj/slash/S4=new()
				S4.dir=usr.dir
				S4.loc=get_step(usr,usr.dir)
				spawn(1) if(S4) S4.explode()
				usr.Frozen=1
				usr.reiryoku-=round(usr.renjilength*6)
				usr.cantattack=1
				spawn(usr.speed==3?4:usr.speed==2?6:usr.speed==1?8:usr.speed==0?10:10) if(usr) usr.Frozen=0
				spawn(usr.speed==3?16:usr.speed==2?22:usr.speed==1?26:usr.speed==0?30:30) if(usr) usr.cantattack=0
				for(var/mob/M in get_step(usr,usr.dir))
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
					var/damage=round(usr.strength/1.5-M.defense/6)
					if(damage<1) damage=1
					spawn(2) if(M) M.SliceHit()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
						M.stam-=damage
						M.wound+=2
						if(M.stam<=0) M.Death(usr)
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
				sleep(1)
				var/obj/slash/S=new()
				S.dir=usr.dir
				if(S&&usr)
					if(usr.dir==NORTH) S.loc=locate(usr.x,min(200,(usr.y+2)),usr.z)
					if(usr.dir==SOUTH) S.loc=locate(usr.x,max(1,(usr.y-2)),usr.z)
					if(usr.dir==WEST) S.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
					if(usr.dir==EAST) S.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
					if(usr.dir==NORTHWEST) S.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
					if(usr.dir==NORTHEAST) S.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
					if(usr.dir==SOUTHWEST) S.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
					if(usr.dir==SOUTHEAST) S.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
					spawn(1) if(S) S.explode()
					for(var/mob/M in S.loc) if(!M.safe&&!M.NPC)
						var/damage=round(usr.strength/1.5-M.defense/6)
						if(damage<1) damage=1
						spawn(2) if(M) M.SliceHit()
						if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
							if(istype(M,/mob/enemies/SpiritBLN))
								usr.beingfollowed=0
								M.hasfollowing=null
								M.attacker=usr
								spawn()if(M)M.wakeUp()
							view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
							M.stam-=damage
							M.wound+=2
							if(M.stam<=0) M.Death(usr)
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
				if(usr.renjilength==5||usr.renjilength==6)
					sleep(1)
					var/obj/slash/S2=new()
					S2.dir=usr.dir
					if(S2&&usr)
						if(usr.dir==NORTH) S2.loc=locate(usr.x,min(200,(usr.y+3)),usr.z)
						if(usr.dir==SOUTH) S2.loc=locate(usr.x,max(1,(usr.y-3)),usr.z)
						if(usr.dir==WEST) S2.loc=locate(max(1,(usr.x-3)),usr.y,usr.z)
						if(usr.dir==EAST) S2.loc=locate(min(200,(usr.x+3)),usr.y,usr.z)
						if(usr.dir==NORTHWEST) S2.loc=locate(max(1,(usr.x-3)),min(200,(usr.y+3)),usr.z)
						if(usr.dir==NORTHEAST) S2.loc=locate(min(200,(usr.x+3)),min(200,(usr.y+3)),usr.z)
						if(usr.dir==SOUTHWEST) S2.loc=locate(max(1,(usr.x-3)),max(1,(usr.y-3)),usr.z)
						if(usr.dir==SOUTHEAST) S2.loc=locate(min(200,(usr.x+3)),max(1,(usr.y-3)),usr.z)
						spawn(1) if(S2) S2.explode()
						for(var/mob/M in S2.loc) if(!M.safe&&!M.NPC)
							var/damage=round(usr.strength/1.5-M.defense/6)
							if(damage<1) damage=1
							spawn(2) if(M) M.SliceHit()
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
								M.stam-=damage
								M.wound+=2
								if(M.stam<=0) M.Death(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
					sleep(1)
					var/obj/slash/S3=new()
					S3.dir=usr.dir
					if(S3&&usr)
						if(usr.dir==NORTH) S3.loc=locate(usr.x,min(200,(usr.y+4)),usr.z)
						if(usr.dir==SOUTH) S3.loc=locate(usr.x,max(1,(usr.y-4)),usr.z)
						if(usr.dir==WEST) S3.loc=locate(max(1,(usr.x-4)),usr.y,usr.z)
						if(usr.dir==EAST) S3.loc=locate(min(200,(usr.x+4)),usr.y,usr.z)
						if(usr.dir==NORTHWEST) S3.loc=locate(max(1,(usr.x-4)),min(200,(usr.y+4)),usr.z)
						if(usr.dir==NORTHEAST) S3.loc=locate(min(200,(usr.x+4)),min(200,(usr.y+4)),usr.z)
						if(usr.dir==SOUTHWEST) S3.loc=locate(max(1,(usr.x-4)),max(1,(usr.y-4)),usr.z)
						if(usr.dir==SOUTHEAST) S3.loc=locate(min(200,(usr.x+4)),max(1,(usr.y-4)),usr.z)
						spawn(1) if(S3) S3.explode()
						for(var/mob/M in S3.loc) if(!M.safe&&!M.NPC)
							var/damage=round(usr.strength/1.5-M.defense/6)
							if(damage<1) damage=1
							spawn(2) if(M) M.SliceHit()
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
								M.stam-=damage
								M.wound+=2
								if(M.stam<=0) M.Death(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
				if(usr.renjilength==6)
					sleep(1)
					var/obj/slash/S2=new()
					S2.dir=usr.dir
					if(S2&&usr)
						if(usr.dir==NORTH) S2.loc=locate(usr.x,min(200,(usr.y+5)),usr.z)
						if(usr.dir==SOUTH) S2.loc=locate(usr.x,max(1,(usr.y-5)),usr.z)
						if(usr.dir==WEST) S2.loc=locate(max(1,(usr.x-5)),usr.y,usr.z)
						if(usr.dir==EAST) S2.loc=locate(min(200,(usr.x+5)),usr.y,usr.z)
						if(usr.dir==NORTHWEST) S2.loc=locate(max(1,(usr.x-5)),min(200,(usr.y+5)),usr.z)
						if(usr.dir==NORTHEAST) S2.loc=locate(min(200,(usr.x+5)),min(200,(usr.y+5)),usr.z)
						if(usr.dir==SOUTHWEST) S2.loc=locate(max(1,(usr.x-5)),max(1,(usr.y-5)),usr.z)
						if(usr.dir==SOUTHEAST) S2.loc=locate(min(200,(usr.x+5)),max(1,(usr.y-5)),usr.z)
						spawn(1) if(S2) S2.explode()
						for(var/mob/M in S2.loc) if(!M.safe&&!M.NPC)
							var/damage=round(usr.strength/1.5-M.defense/6)
							if(damage<1) damage=1
							spawn(2) if(M) M.SliceHit()
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
								M.stam-=damage
								M.wound+=2
								if(M.stam<=0) M.Death(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
					sleep(1)
					var/obj/slash/S3=new()
					S3.dir=usr.dir
					if(S3&&usr)
						if(usr.dir==NORTH) S3.loc=locate(usr.x,min(200,(usr.y+6)),usr.z)
						if(usr.dir==SOUTH) S3.loc=locate(usr.x,max(1,(usr.y-6)),usr.z)
						if(usr.dir==WEST) S3.loc=locate(max(1,(usr.x-6)),usr.y,usr.z)
						if(usr.dir==EAST) S3.loc=locate(min(200,(usr.x+6)),usr.y,usr.z)
						if(usr.dir==NORTHWEST) S3.loc=locate(max(1,(usr.x-6)),min(200,(usr.y+6)),usr.z)
						if(usr.dir==NORTHEAST) S3.loc=locate(min(200,(usr.x+6)),min(200,(usr.y+6)),usr.z)
						if(usr.dir==SOUTHWEST) S3.loc=locate(max(1,(usr.x-6)),max(1,(usr.y-6)),usr.z)
						if(usr.dir==SOUTHEAST) S3.loc=locate(min(200,(usr.x+6)),max(1,(usr.y-6)),usr.z)
						spawn(1) if(S3) S3.explode()
						for(var/mob/M in S3.loc) if(!M.safe&&!M.NPC)
							var/damage=round(usr.strength/1.5-M.defense/6)
							if(damage<1) damage=1
							spawn(2) if(M) M.SliceHit()
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
								M.stam-=damage
								M.wound+=2
								if(M.stam<=0) M.Death(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
			else
				usr<<"The technique has failed!"
				usr.homerun=1
				if(usr.ability==0) spawn(50) usr.homerun=0
				if(usr.ability==1) spawn(46) usr.homerun=0
				if(usr.ability==2) spawn(42) usr.homerun=0
				if(usr.ability==3) spawn(36) usr.homerun=0
		else if(usr.inbankai&&!usr.goingbankai&&!usr.insurvival)
			if(!usr.bankaiout)
				if(usr.x==1||usr.x==200||usr.y==1||usr.y==200) return
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
				if(usr.reiryoku<=510)
					usr<<"Not enough reiryoku."
					return
				if(usr.insantaevent)
					usr<<"The power of santa renders this ability useless!"
					return
				var/obj/Bankai/RenjiHEAD/RH = new()
				RH.loc=locate(usr.x,usr.y,usr.z)
				RH.owner=usr
				RH.loc=get_step(usr,usr.dir)
				RH.dir=usr.dir
				var/obj/Bankai/RenjiTrail/T = new(RH.loc)
				T.owner=usr
				T.dir=RH.dir
				step(RH,RH.dir)
				usr.reiryoku-=500
				usr.client.eye=RH
				usr.client.perspective=EYE_PERSPECTIVE
				usr.bankaiout=1
				usr.momentum=0
				return
	if(usr.jiroubou&&!usr.doingnake&&!usr.doinghaba&&usr.reiryoku>=50&&!usr.goingshikai&&!usr.goingbankai)
		if(prob((usr.inbankai?(usr.bankaiM):(usr.shikaiM))))
			usr.reiryoku-=rand((usr.ability==3?10:usr.ability==2?20:usr.ability==1?30:40),(usr.ability==3?30:usr.ability==2?40:usr.ability==1?50:60))
			if(prob(usr.power==3?5:usr.power==2?10:usr.power==1?15:20)) usr.fatigue++
			usr.doinghaba=1
			if(usr.inbankai) spawn(usr.speed==3?200:usr.speed==2?250:usr.speed==1?300:350) if(usr) usr.doinghaba=0
			else spawn(usr.speed==3?150:usr.speed==2?200:usr.speed==1?250:300) if(usr) usr.doinghaba=0
			var
				angle=pick(-45,45)
				roar=0
			for(var/obj/spinblade/F in usr.shuriken) if(F&&!F.fired&&F.invisibility!=5)
				F.fired=1
				F.invisibility=5
				spawn(18) if(usr&&F)
					F.fired=0
					F.invisibility=0
					F.loc=usr.loc
				roar++
			if(!roar)
				usr<<"You've ran out of shuriken!"
				return
			flick("Sword Slash1",usr)
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,58)) if(1) usr.bankaiM+=1
			while(roar)
				var/obj/spinblade/SpinBlade9/S = new()
				S.owner=usr
				S.fired=1
				S.density=1
				usr.shuriken.Add(S)
				if(S&&usr) S.loc=usr.loc
				walk(S,turn(S.dir,((angle*(usr.inbankai?1:2))*roar)))
				spawn(2) if(usr&&S) S.shuriwalk(angle)
				roar--
				sleep(0)
		else
			usr.doingnake=1
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			spawn(50) if(usr) usr.doingnake=0
		return
	if(usr.stark&&usr.inshikai&&!usr.cantcero&&usr.reiryoku>1&&usr.dir!=SOUTHWEST&&usr.dir!=SOUTHEAST&&usr.dir!=NORTHWEST&&usr.dir!=NORTHEAST)
		canthrow=0
		flick("punch",usr)
		usr.reiryoku-=(usr.ability==3?5:usr.ability==2?10:usr.ability==1?15:usr.ability==0?20:20)
		usr.absorbedcero=0
		if(usr.shikaiM<100) switch(rand(1,70)) if(1) usr.shikaiM+=1
		if(prob(usr.power==3?10:usr.power==2?20:usr.power==1?30:usr.power==0?40:40)) usr.fatigue+=rand(0,1)
		usr.cantcero=1
		spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:usr.speed==0?5:5)) if(usr) usr.cantcero=0
		usr.Object_Projectile(/*icon=*/'cerostark.dmi',/*icon_state=*/"1",/*name=*/"Stark Cero",/*damage=*/round(usr.reiatsu/2.25),/*wound=*/0.5,/*hitpoint=*/0.5,/*trail_state=*/"2",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
	if(usr.hasclothes["fireworkgun"]==1&&usr.wearingclothes["fireworkgun"]==1&&(usr.dir==NORTH||usr.dir==WEST||usr.dir==SOUTH||usr.dir==EAST))
		canthrow=0
		flick("punch",usr)
		var/list
			space=list(-32,-30,-28,-26,-24,-22,-20,-18,-16,-14,-12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32)
			space2=list(-16,-14,-12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16)
		var/obj/fireworks/F=new()
		F.dir=usr.dir
		switch(F.dir)
			if(NORTH)
				F.pixel_x=pick(space2)
				F.pixel_y=16
			if(SOUTH)
				F.pixel_x=pick(space2)
				F.pixel_y=-16
			if(WEST)
				F.pixel_y=pick(space2)
				F.pixel_x=-16
			if(EAST)
				F.pixel_y=pick(space2)
				F.pixel_x=16
		F.loc=usr.loc
		spawn(4) if(F)
			walk(F,F.dir,1)
			spawn(rand(3,7)) if(F)
				walk(F,0)
				F.pixel_y=pick(space)
				F.pixel_x=pick(space)
				F.icon_state="explode"
	if(usr.ISquincy&&usr.bowwield&&!usr.changedstyle)
		canthrow=0
		usr.changedstyle=1
		spawn(30) if(usr) usr.changedstyle=0
		usr.overlays-='QuincyBow1H.dmi'
		usr.overlays-='QuincyBow1D.dmi'
		usr.overlays-='QuincyBow1V.dmi'
		usr.overlays-='QuincyBow2H.dmi'
		usr.overlays-='QuincyBow2D.dmi'
		if(usr.bowstyle==1&&usr.finalbow)
			var/icon/Q=new('final bow.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		if(usr.bowstyle==2&&usr.finalbow)
			var/icon/Q=new('final bowD.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		if(usr.bowstyle==3&&usr.finalbow)
			var/icon/Q=new('final bowH.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		if(usr.bowstyle==1&&!usr.finalbow)
			var/icon/Q=new('QuincyBow2V.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		if(usr.bowstyle==2&&!usr.finalbow)
			var/icon/Q=new('QuincyBow2D.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		if(usr.bowstyle==3&&!usr.finalbow)
			var/icon/Q=new('QuincyBow2H.dmi')
			Q.icon+="[usr.color_bow]"
			usr.overlays-=Q
			del(Q)
		usr.overlays-='QuincyBow2V.dmi'
		usr.overlays-='QuincyBow1H.dmi'
		usr.overlays-='QuincyBow1D.dmi'
		usr.overlays-='QuincyBow1V.dmi'
		usr.overlays-='QuincyBow2H.dmi'
		usr.overlays-='QuincyBowFFV.dmi'
		usr.overlays-='QuincyBowFFV.dmi'
		usr.overlays-='QuincyBow2D.dmi'
		usr.overlays-='QuincyBowFFVD.dmi'
		usr.overlays-='QuincyBowFFVH.dmi'
		usr.overlays-='QuincyBow2V.dmi'
		usr.overlays -= 'final bow.dmi'
		usr.bowstyle+=1
		if(usr.bowstyle>3) usr.bowstyle=1
		if(usr.bowstyle==1) usr<<"Activated range arrow mode, you now fire longer but less powerful."
		if(usr.bowstyle==2) usr<<"Activated tri arrow mode, you now fire a delayed three tile shot."
		if(usr.bowstyle==3) usr<<"Activated power arrow mode, you now fire slower but powerful."
		if(usr.sanreiM <= 99)
			if(usr.bowstyle==1) usr.overlays+='QuincyBow1V.dmi'
			if(usr.bowstyle==2) usr.overlays+='QuincyBow1D.dmi'
			if(usr.bowstyle==3) usr.overlays+='QuincyBow1H.dmi'
		if(!usr.finalform&&usr.sanreiM >= 100)
			if(usr.bowstyle==1&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2V.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==2&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2D.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==3&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2H.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			usr.overlays -= 'final bow.dmi'
			usr.overlays -= 'final bow.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBowFFVD.dmi'
			usr.overlays-='QuincyBowFFVH.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			if(usr.bowstyle==1)
				var/icon/Q=new('QuincyBow2V.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
			if(usr.bowstyle==2)
				var/icon/Q=new('QuincyBow2D.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
			if(usr.bowstyle==3)
				var/icon/Q=new('QuincyBow2H.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
		if(usr.finalform&&!usr.finalbow)
			if(usr.bowstyle==1&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2V.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==2&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2D.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==3&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2H.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			usr.overlays -= 'final bow.dmi'
			usr.overlays -= 'final bow.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBowFFVD.dmi'
			usr.overlays-='QuincyBowFFVH.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			if(usr.bowstyle==1) usr.overlays+='QuincyBowFFV.dmi'
			if(usr.bowstyle==2) usr.overlays+='QuincyBowFFVD.dmi'
			if(usr.bowstyle==3) usr.overlays+='QuincyBowFFVH.dmi'
		if(usr.finalbow&&!usr.finalform&&usr.certify1)
			if(usr.bowstyle==1&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2V.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==2&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2D.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			if(usr.bowstyle==3&&!usr.finalbow)
				var/icon/Q=new('QuincyBow2H.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays-=Q
				del(Q)
			usr.overlays -= 'final bow.dmi'
			usr.overlays -= 'final bow.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBowFFV.dmi'
			usr.overlays-='QuincyBowFFVD.dmi'
			usr.overlays-='QuincyBowFFVH.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			usr.overlays-='QuincyBow1H.dmi'
			usr.overlays-='QuincyBow1D.dmi'
			usr.overlays-='QuincyBow1V.dmi'
			usr.overlays-='QuincyBow2H.dmi'
			usr.overlays-='QuincyBow2D.dmi'
			usr.overlays-='QuincyBow2V.dmi'
			if(usr.bowstyle==1&&usr.finalbow)
				var/icon/Q=new('final bow.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
			if(usr.bowstyle==2&&usr.finalbow)
				var/icon/Q=new('final bowD.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
			if(usr.bowstyle==3&&usr.finalbow)
				var/icon/Q=new('final bowH.dmi')
				Q.icon+="[usr.color_bow]"
				usr.overlays+=Q
				del(Q)
	if(!usr.homerun&&!usr.cantattack&&((usr.color=="Red"&&usr.shunsui)||(usr.nnoitora&&usr.inshikai)))
		canthrow=0
		flick("Sword Slash1",usr)
		if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,50)) if(1) usr.shikaiM+=1
		usr.homerun=1
		usr.reiryoku-=10
		if(usr.speed==0) spawn(30) usr.homerun=0
		if(usr.speed==1) spawn(26) usr.homerun=0
		if(usr.speed==2) spawn(22) usr.homerun=0
		if(usr.speed==3) spawn(16) usr.homerun=0
		var/obj/slash/S = new()
		S.dir=usr.dir
		if(S&&usr)
			if(usr.dir==NORTH) S.loc=locate(usr.x,min(200,(usr.y+2)),usr.z)
			if(usr.dir==SOUTH) S.loc=locate(usr.x,max(1,(usr.y-2)),usr.z)
			if(usr.dir==WEST) S.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
			if(usr.dir==EAST) S.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
			if(usr.dir==NORTHWEST) S.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
			if(usr.dir==NORTHEAST) S.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
			if(usr.dir==SOUTHWEST) S.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
			if(usr.dir==SOUTHEAST) S.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
			usr.cantattack=1
			if(usr.speed==0) spawn(30) usr.cantattack=0
			if(usr.speed==1) spawn(26) usr.cantattack=0
			if(usr.speed==2) spawn(22) usr.cantattack=0
			if(usr.speed==3) spawn(16) usr.cantattack=0
			for(var/mob/M in S.loc) if(!M.safe&&!M.NPC)
				var/damage=round(usr.strength/1.6-M.defense/7)
				if(damage<1) damage=1
				spawn(1) if(M) M.explode()
				spawn(2) if(M) M.SliceHit()
				if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
					if(istype(M,/mob/enemies/SpiritBLN))
						usr.beingfollowed=0
						M.hasfollowing=null
						M.attacker=usr
						spawn()if(M)M.wakeUp()
					if(!M.realplayer&&!M.safe)
						if(M&&usr)
							M.attacker=usr
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
					view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
					M.stam-=damage
					M.wound+=2
					if(M.stam<=0) M.Death(usr)
				spawn() if(M) M.barupdate(usr);usr.barupdate(M)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
				var/damage=round(usr.strength/1.6-M.defense/7)
				if(damage<1) damage=1
				spawn(1) if(M) M.explode()
				spawn(2) if(M) M.SliceHit()
				if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
					if(istype(M,/mob/enemies/SpiritBLN))
						usr.beingfollowed=0
						M.hasfollowing=null
						M.attacker=usr
						spawn()if(M)M.wakeUp()
					if(!M.realplayer&&!M.safe)
						if(M&&usr)
							M.attacker=usr
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
					view(M)<<"[M] has been hit by [usr]'s Slash for [damage] damage"
					M.stam-=damage
					M.wound+=2
					if(M.stam<=0) M.Death(usr)
				spawn() if(M) M.barupdate(usr);usr.barupdate(M)
	if(!usr.homerun&&usr.kenpachi&&(usr.inshikai||usr.inbankai))
		canthrow=0
		flick("Sword Slash1",usr)
		usr.homerun=1
		if(usr.speed==0) spawn(25) usr.homerun=0
		if(usr.speed==1) spawn(20) usr.homerun=0
		if(usr.speed==2) spawn(15) usr.homerun=0
		if(usr.speed==3) spawn(10) usr.homerun=0
		var/obj/slash/S = new()
		S.dir=usr.dir
		if(S&&usr)
			if(usr.dir==NORTH) S.loc=locate(usr.x,min(200,(usr.y+2)),usr.z)
			if(usr.dir==SOUTH) S.loc=locate(usr.x,max(1,(usr.y-2)),usr.z)
			if(usr.dir==WEST) S.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
			if(usr.dir==EAST) S.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
			if(usr.dir==NORTHWEST) S.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
			if(usr.dir==NORTHEAST) S.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
			if(usr.dir==SOUTHWEST) S.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
			if(usr.dir==SOUTHEAST) S.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
			for(var/mob/M in S.loc)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
				var/damage=round((usr.strength/1.6)-(M.defense/7))
				if(damage<1) damage=1
				spawn(1) if(M) M.explode()
				spawn(2) if(M) M.SliceHit()
				if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
					if(istype(M,/mob/enemies/SpiritBLN))
						usr.beingfollowed=0
						M.hasfollowing=null
						M.attacker=usr
						spawn()if(M)M.wakeUp()
					view(M)<<"[M] has been hit by [usr]'s Z Slash for [damage] damage"
					M.stam-=damage
					M.wound+=2
					if(M.stam<=0) M.Death(usr)
				spawn() if(M) M.barupdate(usr);usr.barupdate(M)
	if(usr.wearingclothes["kendo"]==1&&!usr.kendoslash&&usr.ISweaponist)
		canthrow=0
		if(!usr.inshikai)
			flick("Sword Slash1",usr)
			usr.kendoslash=1
			spawn(100) if(usr) usr.kendoslash=0
			var/obj/slash/S = new()
			S.dir=usr.dir
			if(S&&usr)
				if(usr.dir==NORTH) S.loc=locate(usr.x,min(200,(usr.y+2)),usr.z)
				if(usr.dir==SOUTH) S.loc=locate(usr.x,max(1,(usr.y-2)),usr.z)
				if(usr.dir==WEST) S.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
				if(usr.dir==EAST) S.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
				if(usr.dir==NORTHWEST) S.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
				if(usr.dir==NORTHEAST) S.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
				if(usr.dir==SOUTHWEST) S.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
				if(usr.dir==SOUTHEAST) S.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
				for(var/mob/M in S.loc)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
					var/damage=round((usr.strength/1.7)+(usr.reiatsu/1.7)-(M.defense/4))
					if(damage<1) damage=1
					spawn(1) if(M) M.explode()
					spawn(2) if(M) M.SliceHit()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Kendo Slash for [damage] damage"
						M.stam-=damage
						M.wound+=2
						if(M.stam<=0) M.Death(usr)
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
		else
			flick("Sword Slash1",usr)
			usr.kendoslash=1
			spawn(300) if(usr) usr.kendoslash=0
			var/obj/slash/S = new()
			S.dir=usr.dir
			var/obj/slash/D = new()
			D.dir=usr.dir
			var/obj/slash/F = new()
			F.dir=usr.dir
			if(S&&usr)
				if(usr.dir==NORTH) S.loc=locate(usr.x,min(200,(usr.y+2)),usr.z)
				if(usr.dir==SOUTH) S.loc=locate(usr.x,max(1,(usr.y-2)),usr.z)
				if(usr.dir==WEST) S.loc=locate(max(1,(usr.x-2)),usr.y,usr.z)
				if(usr.dir==EAST) S.loc=locate(min(200,(usr.x+2)),usr.y,usr.z)
				if(usr.dir==NORTHWEST) S.loc=locate(max(1,(usr.x-2)),min(200,(usr.y+2)),usr.z)
				if(usr.dir==NORTHEAST) S.loc=locate(min(200,(usr.x+2)),min(200,(usr.y+2)),usr.z)
				if(usr.dir==SOUTHWEST) S.loc=locate(max(1,(usr.x-2)),max(1,(usr.y-2)),usr.z)
				if(usr.dir==SOUTHEAST) S.loc=locate(min(200,(usr.x+2)),max(1,(usr.y-2)),usr.z)
				for(var/mob/M in S.loc)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
					var/damage=round((usr.strength/1.7)+(usr.reiatsu/1.7)-(M.defense/4))
					if(damage<1) damage=1
					spawn(1) if(M) M.explode()
					spawn(2) if(M) M.SliceHit()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Kendo Slash for [damage] damage"
						M.stam-=damage
						M.wound+=2
						if(M.stam<=0) M.Death(usr)
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
			if(D&&usr)
				if(usr.dir==NORTH) D.loc=locate(usr.x,min(200,(usr.y+3)),usr.z)
				if(usr.dir==SOUTH) D.loc=locate(usr.x,max(1,(usr.y-3)),usr.z)
				if(usr.dir==WEST) D.loc=locate(max(1,(usr.x-3)),usr.y,usr.z)
				if(usr.dir==EAST) D.loc=locate(min(200,(usr.x+3)),usr.y,usr.z)
				if(usr.dir==NORTHWEST) D.loc=locate(max(1,(usr.x-3)),min(200,(usr.y+3)),usr.z)
				if(usr.dir==NORTHEAST) D.loc=locate(min(200,(usr.x+3)),min(200,(usr.y+3)),usr.z)
				if(usr.dir==SOUTHWEST) D.loc=locate(max(1,(usr.x-3)),max(1,(usr.y-3)),usr.z)
				if(usr.dir==SOUTHEAST) D.loc=locate(min(200,(usr.x+3)),max(1,(usr.y-3)),usr.z)
				for(var/mob/M in D.loc)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
					var/damage=round((usr.strength/1.7)+(usr.reiatsu/1.7)-(M.defense/4))
					if(damage<1) damage=1
					spawn(1) if(M) M.explode()
					spawn(2) if(M) M.SliceHit()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Kendo Slash for [damage] damage"
						M.stam-=damage
						M.wound+=2
						if(M.stam<=0) M.Death(usr)
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
			if(F&&usr)
				if(usr.dir==NORTH) F.loc=locate(usr.x,min(200,(usr.y+4)),usr.z)
				if(usr.dir==SOUTH) F.loc=locate(usr.x,max(1,(usr.y-4)),usr.z)
				if(usr.dir==WEST) F.loc=locate(max(1,(usr.x-4)),usr.y,usr.z)
				if(usr.dir==EAST) F.loc=locate(min(200,(usr.x+4)),usr.y,usr.z)
				if(usr.dir==NORTHWEST) F.loc=locate(max(1,(usr.x-4)),min(200,(usr.y+4)),usr.z)
				if(usr.dir==NORTHEAST) F.loc=locate(min(200,(usr.x+4)),min(200,(usr.y+4)),usr.z)
				if(usr.dir==SOUTHWEST) F.loc=locate(max(1,(usr.x-4)),max(1,(usr.y-4)),usr.z)
				if(usr.dir==SOUTHEAST) F.loc=locate(min(200,(usr.x+4)),max(1,(usr.y-4)),usr.z)
				for(var/mob/M in F.loc)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
					var/damage=round((usr.strength/1.7)+(usr.reiatsu/1.7)-(M.defense/4))
					if(damage<1) damage=1
					spawn(1) if(M) M.explode()
					spawn(2) if(M) M.SliceHit()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Kendo Slash for [damage] damage"
						M.stam-=damage
						M.wound+=2
						if(M.stam<=0) M.Death(usr)
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
	if(usr.ISweaponist&&usr.wearingclothes["fightinggloves"]==1&&usr.inshikai&&!usr.grappledelay)
		canthrow=0
		usr.grappledelay=1
		flick("punch",usr)
		usr.fatigue+=rand(0,2)
		spawn(600) usr.grappledelay=0
		for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
			if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
			if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
			usr.fatigue+=rand(1,5)
			var/damage=round((usr.strength/1.2)-(M.defense/4))
			if(damage>1)
				var/prepixel_x=M.pixel_x
				var/prepixel_y=M.pixel_y
				if(!M.resting) M.Frozen=1
				M.dir=EAST
				usr.dir=EAST
				usr.pixel_x=-18
				usr.loc=M.loc
				usr.Frozen=1
				flick("punch",usr)
				M.explode()
				sleep(4)
				usr.pixel_x=0
				usr.dir=SOUTH
				if(M)
					M.dir=SOUTH
					M.pixel_y=-18
					M.explode()
				flick("punch",usr)
				sleep(4)
				usr.pixel_x=14
				usr.dir=WEST
				if(M)
					M.dir=WEST
					M.pixel_y=0
					M.explode()
				flick("punch",usr)
				sleep(4)
				usr.pixel_x=0
				usr.dir=NORTH
				if(M)
					M.dir=NORTH
					M.pixel_y=14
					M.explode()
				flick("punch",usr)
				sleep(4)
				usr.dir=EAST
				usr.pixel_x=-18
				if(M)
					var/count=0
					var/loopamount=3
					if(!M.resting) M.Frozen=1
					M.dir=usr.dir
					M.pixel_x=prepixel_x
					M.pixel_y=prepixel_y
					while(loopamount)
						if(!M||!usr||!loopamount) break
						for(var/turf/T in oview(1,M)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(count||loopamount==1)
							M.explode()
							if(!M.resting) M.Frozen=0
							if(!usr.resting) usr.Frozen=0
							usr.pixel_x=0
							usr.pixel_y=0
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Grapple for [damage] damage"
								M.stam-=damage
								if(M.stam<=0) M.Death(usr)
							break
						if(!count)
							if(M.dir==NORTH) M.loc=locate(M.x,min(200,(M.y+1)),M.z)
							if(M.dir==SOUTH) M.loc=locate(M.x,max(1,(M.y-1)),M.z)
							if(M.dir==WEST) M.loc=locate(max(1,(M.x-1)),M.y,M.z)
							if(M.dir==EAST) M.loc=locate(min(200,(M.x+1)),M.y,M.z)
						loopamount--
						sleep(1)
		return
	if(usr.ISweaponist&&usr.wearingclothes["jintabat"]==1&&!usr.homerun)
		canthrow=0
		if(!usr.inshikai)
			usr.homerun=1
			flick("Sword Slash1",usr)
			usr.fatigue+=rand(0,2)
			spawn(100) usr.homerun=0
			for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
				if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
				var/damage=round((usr.strength/1.6)-(M.defense/6))
				if(damage>1)
					spawn() M.explode()
					var/count=0
					var/loopamount=6
					if(!M.resting) M.Frozen=1
					M.dir=usr.dir
					while(loopamount)
						if(!M||!usr||!loopamount) break
						for(var/turf/T in oview(1,M)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(count||loopamount==1)
							M.explode()
							if(!M.resting) M.Frozen=0
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								view(M)<<"[M] has been hit by [usr]'s Home Run for [damage] damage"
								M.stam-=damage
								if(M.stam<=0) M.Death(usr)
							break
						if(!count)
							if(M.dir==NORTH) M.loc=locate(M.x,min(200,(M.y+1)),M.z)
							if(M.dir==SOUTH) M.loc=locate(M.x,max(1,(M.y-1)),M.z)
							if(M.dir==WEST) M.loc=locate(max(1,(M.x-1)),M.y,M.z)
							if(M.dir==EAST) M.loc=locate(min(200,(M.x+1)),M.y,M.z)
						loopamount--
						sleep(1)
		else
			usr.homerun=1
			flick("Sword Slash1",usr)
			usr.fatigue+=rand(0,2)
			spawn(450) usr.homerun=0
			for(var/turf/T in oview(2,usr)) spawn() if(usr.loc!=T) T.explode()
			for(var/mob/M in oview(2,usr)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
				var/damage=round((usr.strength/1.6)-(M.defense/6))
				if(damage<1) damage=1
				if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
					if(istype(M,/mob/enemies/SpiritBLN))
						usr.beingfollowed=0
						M.hasfollowing=null
						M.attacker=usr
						spawn()if(M)M.wakeUp()
					view(M)<<"[M] has been hit by [usr]'s Bat Smash for [damage] damage"
					M.stam-=damage
					M.wound++
					spawn() if(M) M.barupdate(usr);usr.barupdate(M)
					if(M.stam<=0) M.Death(usr)
				else
					if(istype(M,/mob/enemies/survivalmobs))
						M.hitpoints-=1
						M.explode()
						if(M.hitpoints<=0) M.Death(usr)
		return
	if(usr.fishbone&&!usr.homerun&&!usr.bat&&!usr.octo&&!usr.spider)
		canthrow=0
		usr.homerun=1
		flick("punch",usr)
		usr.fatigue+=rand(0,3)
		spawn(100) usr.homerun=0
		for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.cantattack&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
			if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
			if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
			var/damage=round((usr.strength/1.6)-(M.defense/6))
			if(damage>1)
				spawn() M.explode()
				var/count=0
				var/loopamount=6
				if(!M.resting) M.Frozen=1
				M.dir=usr.dir
				while(loopamount)
					if(!M||!usr||!loopamount) break
					for(var/turf/T in oview(1,M)) if(T.density) count++
					for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
					for(var/mob/T in get_step(M,M.dir)) count++
					if(count||loopamount==1)
						M.explode()
						if(!M.resting) M.Frozen=0
						if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
							if(istype(M,/mob/enemies/SpiritBLN))
								usr.beingfollowed=0
								M.hasfollowing=null
								M.attacker=usr
								spawn()if(M)M.wakeUp()
							view(M)<<"[M] has been hit by [usr] for [damage] damage"
							M.stam-=damage
							if(M.stam<=0) M.Death(usr)
						break
					if(!count)
						if(M.dir==NORTH) M.loc=locate(M.x,min(200,(M.y+1)),M.z)
						if(M.dir==SOUTH) M.loc=locate(M.x,max(1,(M.y-1)),M.z)
						if(M.dir==WEST) M.loc=locate(max(1,(M.x-1)),M.y,M.z)
						if(M.dir==EAST) M.loc=locate(min(200,(M.x+1)),M.y,M.z)
					loopamount--
					sleep(1)
		return
	if(usr.ISweaponist&&usr.hasclothes["soccerball"]==1&&usr.wearingclothes["soccerball"]==1&&!usr.soccerfiring&&!usr.doingsoccer&&!usr.resting&&usr.fatigue<=99&&usr.reiryoku>20)
		canthrow=0
		usr.reiryoku-=20
		usr.fatigue+=rand(1,2)
		usr.doingsoccer=1
		usr.soccerfiring=1
		spawn() usr.SoccerFire()
	if(usr.isarrancar&&usr.inshikai&&usr.volcanica&&!usr.homerun)
		if(!usr.chargingblast)
			usr<<"You must be charging your Fire Blast."
			return
		var/roar=0
		canthrow=0
		usr.fatigue+=rand(0,3)
		flick("Sword Slash1",usr)
		for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!usr.died&&!usr.resting)
			if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
			if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human"))) return
			if(prob(usr.shikaiM))
				var/damage=round(usr.strength-(M.defense/6))
				if(damage>1)
					for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
						if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Fire Punch!", "OutputPane.battleoutput")
						else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Fire Punch!", "OutputPane.battleoutput")
					spawn() M.explode()
					var/count=0
					var/loopamount=6
					if(!M.resting) M.Frozen=1
					M.dir=usr.dir
					while(loopamount)
						if(!M||!usr||!loopamount) break
						for(var/turf/T in oview(1,M)) if(T.density) count++
						for(var/obj/T in get_step(M,M.dir)) if(T.density) count++
						for(var/mob/T in get_step(M,M.dir)) count++
						if(count||loopamount==1)
							M.explode()
							if(!M.resting) M.Frozen=0
							if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								roar=1
								M.stam-=damage
								view(usr)<<"[M] has been hit by [usr]'s Fire Punch for [damage] damage"
								if(M.stam<=0) M.Death(usr)
							break
						if(!count)
							if(M.dir==NORTH) M.loc=locate(M.x,min(200,(M.y+1)),M.z)
							if(M.dir==SOUTH) M.loc=locate(M.x,max(1,(M.y-1)),M.z)
							if(M.dir==WEST) M.loc=locate(max(1,(M.x-1)),M.y,M.z)
							if(M.dir==EAST) M.loc=locate(min(200,(M.x+1)),M.y,M.z)
						loopamount--
						sleep(1)
			else
				roar=1
				usr<<"The move failed."
		usr.overlays-='volcanicafire.dmi'
		usr.overlays-='volcanicafire.dmi'
		usr.homerun=1
		usr.chargingblast=0
		if(!roar)
			usr<<"You've missed Fire Punch!"
			spawn(50) if(usr) usr.homerun=0
		else spawn(200) if(usr) usr.homerun=0
		return
	if(usr.inrelease&&usr.ISinoue)
		if(usr.doingfairy||usr.cantattack)return
		canthrow=0
		var/count=0
		if(usr.onfairythrow==1&&!usr.doingfairy)
			for(var/obj/fairies/Fairy1/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy1/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=2
		if(usr.onfairythrow==2&&!usr.doingfairy)
			for(var/obj/fairies/Fairy2/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy2/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=3
		if(usr.onfairythrow==3&&!usr.doingfairy)
			for(var/obj/fairies/Fairy3/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy3/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=4
		if(usr.onfairythrow==4&&!usr.doingfairy)
			for(var/obj/fairies/Fairy4/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy4/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=5
		if(usr.onfairythrow==5&&!usr.doingfairy)
			for(var/obj/fairies/Fairy5/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy5/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=6
		if(usr.onfairythrow==6&&!usr.doingfairy)
			for(var/obj/fairies/Fairy6/F in usr.fairies) if(F&&!F.fired&&F.invisibility!=5)
				count++
				break
			if(count)
				for(var/obj/fairies/Fairy6/L in usr.fairies) if(L)
					if(!L.owner) del(L)
					if(L.owner==usr)
						L.density=1
						L.fired=1
						flick("punch",usr)
						if(L&&usr) walk(L,usr.dir)
						usr.firingshuriken=1
						if(usr.fairyrange) spawn(7)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
						else spawn(5)
							usr.firingshuriken=0
							if(L) L.density=0
							if(L&&usr) walk_towards(L,usr)
							spawn(7) if(L&&usr)
								L.loc=locate(usr.x,usr.y,usr.z)
								L.fired=0
								if(L) walk(L,0)
				usr.doingfairy=1
				spawn((usr.speed==3?3:usr.speed==2?4:usr.speed==1?5:6)) if(usr) usr.doingfairy=0
			usr.onfairythrow=1
	else
		if(!usr.knockedout&&!usr.insurvival&&!usr.throwingperson&&canthrow)
			for(var/mob/M in get_step(usr,usr.dir)) if(M.realplayer&&M!=usr)
				usr.throwingperson=1
				spawn(5)
					if(usr) usr.throwingperson=0
					if(M&&usr) step(M,usr.dir)
				break
mob/proc/newlocate(mob/x)
	if(!x.knockedout)
		var/turf/t = null
		var/list/dirs = list(NORTH, NORTHEAST, EAST, SOUTHEAST, SOUTH, SOUTHWEST, WEST, NORTHWEST)
		dirs-=src.dir
		do
			var/dir = pick(dirs)
			dirs -= dir
			if(x&&x in oview(src))t = get_step(x, dir)
		while((!t || t.density) && dirs.len)
		if(t in oview(src))
			var/counterthing=0
			for(var/mob/M in t) counterthing++
			for(var/obj/M in t) counterthing++
			if(!counterthing) if(src&&t)src.loc=t
		if(x) src.dir = get_dir(src, x)
		if(x&&x.inhyren) x.dir = get_dir(x, src)
		if(src.identity=="spirit"&&(src.dir==NORTH||src.dir==WEST||src.dir==EAST||src.dir==SOUTH)&&prob(20)) spawn() src.spiritattack(x)
mob/proc/newlocate3(mob/x)
	if(!x.knockedout)
		var/turf/t = null
		var/list/dirs = list(NORTH, NORTHEAST, EAST, SOUTHEAST, SOUTH, SOUTHWEST, WEST, NORTHWEST)
		dirs-=src.dir
		do
			var/dir = pick(dirs)
			dirs -= dir
			if(x&&x in oview(src))t = get_step(x, dir)
		while((!t || t.density) && dirs.len)
		if(t in oview(src))
			var/counterthing=0
			for(var/mob/M in t) counterthing++
			for(var/obj/M in t) counterthing++
			if(!counterthing) if(src&&t)src.loc=t
		if(x) src.dir = get_dir(src, x)
		if(x&&x.inhyren) x.dir = get_dir(x, src)
		if(src.identity=="spirit"&&(src.dir==NORTH||src.dir==WEST||src.dir==EAST||src.dir==SOUTH)&&prob(20)) spawn() src.spiritattack(x)
mob/standard/verb/Attack()
	set category=null
	if(usr.atkdly)return
	usr.atkdly=1
	spawn(2) if(usr) usr.atkdly=0
	if(usr.knockedout||usr.Frozen||usr.stunned||usr.eviserating||usr.attackingbankai||usr.attackdelaything||usr.cantattack||usr.bloodmistU||usr.shadowsparring||usr.luppifrozen||usr.reiatsutraining||usr.tubehit||usr.inyoruichichallenge||usr.doingfairy) return
	if(usr.bowwield&&(usr.seeleschneider<=0||!usr.Lseeleschneider))
		usr<<"Cannot hand to hand with a bow."
		return
	if(usr.safe)
		usr<<"Safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.fatigue>=100)
		usr.fatigue=100
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		usr<<"You are too tired, rest."
		return
	if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
	if(usr.ISshinigami&&!usr.representative&&!usr.barrierhelped&&seireiteiinvasion)
		for(var/obj/defense/BarrierConsole/B in get_step(usr,usr.dir))
			if(barrierdefense<400000)
				if(usr.wieldingsword) flick("Sword Slash1",usr)
				else flick("punch",usr)
				if(!usr.captain&&!usr.fukutaichou)
					barrierdefense+=300
					usr.barrierhelped=1
					Cbarupdate()
					spawn(8)usr.barrierhelped=0
				if(usr.fukutaichou&&!usr.captain)
					barrierdefense+=350
					usr.barrierhelped=1
					Cbarupdate()
					spawn(8)usr.barrierhelped=0
				if(usr.captain&&!usr.fukutaichou)
					barrierdefense+=400
					usr.barrierhelped=1
					Cbarupdate()
					spawn(8)usr.barrierhelped=0
				if(barrierdefense>=200000&&barrierbroken)
					barrierbroken=0
					world<<"<font color=yellow><font size=3><b>Seireitei's reiatsu barrier has been repaired."
					for(var/obj/defense/ReiatsuBarrier/R in world) if(R.invisibility==4) R.invisibility=0
	if(usr.ISweaponist&&usr.wearingclothes["ururugun"]==1&&!usr.firinggun)
		if(usr.reiryoku<=10) usr<<"You don't have enough reiryoku for this."
		else
			if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&(usr.dir==NORTH||usr.dir==SOUTH||usr.dir==WEST||usr.dir==EAST))
				usr.firinggun=1
				flick("punch",usr)
				if(!usr.inshikai)
					usr.Object_Projectile(/*icon=*/'bullets.dmi',/*icon_state=*/"",/*name=*/"Bullets",/*damage=*/(usr.reiatsu/(usr.ability==3?3.50:usr.ability==2?3.75:usr.ability==1?4:usr.ability==0?4.25:4.25)),/*wound=*/0.50,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount=*/1,/*distance=*/7,/*stun=*/0,/*speed=*/1,/*pierce=*/0)
					usr.reiryoku-=rand(1,4)
					usr.lastarrow+=1
					if(usr.lastarrow>3) usr.lastarrow=0
					if(usr.insurvival) spawn(3) usr.firinggun=0
					else spawn(2) usr.firinggun=0
				else
					usr.Object_Projectile(/*icon=*/'fireshot.dmi',/*icon_state=*/"",/*name=*/"Fireball",/*damage=*/(usr.reiatsu/(usr.ability==3?3:usr.ability==2?3.25:usr.ability==1?3.50:usr.ability==0?3.75:3.75)),/*wound=*/0.50,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount=*/1,/*distance=*/7,/*stun=*/0,/*speed=*/1,/*pierce=*/0)
					sleep(1)
					if(usr)
						usr.Object_Projectile(/*icon=*/'fireshot.dmi',/*icon_state=*/"",/*name=*/"Fireball",/*damage=*/(usr.reiatsu/(usr.ability==3?3:usr.ability==2?3.25:usr.ability==1?3.50:usr.ability==0?3.75:3.75)),/*wound=*/0.50,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount=*/1,/*distance=*/5,/*stun=*/0,/*speed=*/1,/*pierce=*/0)
						usr.reiryoku-=rand(1,4)
						usr.lastarrow+=1
						if(usr.lastarrow>3) usr.lastarrow=0
						if(usr.insurvival) spawn(3) usr.firinggun=0
						else spawn(2) usr.firinggun=0
	for(var/obj/orihime/Zanshun/Z in get_step(usr,usr.dir))
		if(Z.owner!=usr&&!usr.barrierhelped)
			usr.barrierhelped=1
			spawn(usr.attackspeed) usr.barrierhelped=0
			if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wieldingsword&&(!usr.isarrancar||usr.isarrancar&&!usr.inshikai||usr.isarrancar&&usr.inshikai&&!usr.grimm&&!usr.tijereta&&!usr.zomari)) flick("Sword Slash1",usr)
			else flick("punch",usr)
			Z.hitcount-=1
			if(Z.hitcount<=0)
				var/mob/O=Z.owner
				O.tsubakiout=0
				del(Z)
	for(var/obj/Bankai/RenjiTrail/RT in get_step(usr,usr.dir))
		usr.cantattack=1
		if(!usr.armhindered)
			if(usr.inhyren) spawn(usr.attackspeed-2) usr.cantattack=0
			else spawn(usr.attackspeed) usr.cantattack=0
		else
			if(usr.inhyren) spawn(usr.attackspeed+3) usr.cantattack=0
			else spawn(usr.attackspeed+5) usr.cantattack=0
		if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wieldingsword&&(!usr.isarrancar||usr.isarrancar&&!usr.inshikai||usr.isarrancar&&usr.inshikai&&!usr.grimm&&!usr.tijereta&&!usr.zomari)) flick("Sword Slash1",usr)
		else
			if(usr.ISquincy&&usr.seeleschneider>=1&&usr.Lseeleschneider)
				usr.overlays+='seelemelee.dmi'
				spawn(20) usr.overlays-='seelemelee.dmi'
			flick("punch",usr)
		var/rawrz=25
		if(usr.power) rawrz=(25+(15*usr.power))
		if(prob(rawrz))
			if(RT.life==2) RT.overlays+='renjibankaimove.dmi'
			if(RT.life>=1) RT.life-=1
			else del(RT)
	for(var/mob/M in get_step(usr,usr.dir))
		if((usr.killed&&M.knockedout)||M.goingshikai||M.goingbankai||M.animating||(usr.ininvasion&&M.ininvasion)||usr.firinggun||usr.barrierhelped) return
		if(M.safe) {usr<<"They are safe.";return}
		if(!M.realplayer&&M.race_identity==usr.race_identity||!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"||usr.race_identity=="Human")) return
		usr.cantattack=1
		if(!usr.armhindered)
			if(usr.inhyren&&(!usr.wearingclothes["fightinggloves"]==1||(usr.wearingclothes["fightinggloves"]==1&&!usr.inshikai))) spawn(usr.attackspeed-2) usr.cantattack=0
			else spawn(usr.attackspeed) usr.cantattack=0
		else
			if(usr.inhyren&&(!usr.wearingclothes["fightinggloves"]==1||(usr.wearingclothes["fightinggloves"]==1&&!usr.inshikai))) spawn(usr.attackspeed+3) usr.cantattack=0
			else spawn(usr.attackspeed+5) usr.cantattack=0
		var/powerhit=0
		if(usr.wearingclothes["jintabat"]==1||usr.wearingclothes["kanonjicane"]==1||usr.wieldingsword&&(!usr.isarrancar||usr.isarrancar&&!usr.inshikai||usr.isarrancar&&usr.inshikai&&!usr.grimm&&!usr.tijereta&&!usr.zomari))
			flick("Sword Slash1",usr)
			if(prob(usr.critical==3?20:usr.critical==2?15:usr.critical==1?10:5))
				powerhit=1
				spawn() if(M) M.SliceHit()
		else
			if(usr.ISquincy&&usr.seeleschneider>=1&&usr.Lseeleschneider)
				usr.overlays+='seelemelee.dmi'
				spawn(20) usr.overlays-='seelemelee.dmi'
			flick("punch",usr)
			if(prob(usr.critical==3?20:usr.critical==2?15:usr.critical==1?10:5))
				powerhit=1
				spawn() if(M) M.PhysicalHit()
		if(usr.inguild&&usr.inhouse)
			if(istype(M,/mob/NPCs/guildmasters))
				usr.attackingbankai=1
				spawn(10) if(usr) usr.attackingbankai=0
				if(M.name=="|Courage| Triforce of Earth")
					if(GH2Owners!="[usr.guildname]")
						if(M.stam>=1)
							M.stam-=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
							spawn() usr.barupdate(M)
						else M.Death(usr)
					else if(M.stam<M.Mstam)
						M.stam+=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
						spawn() usr.barupdate(M)
				if(M.name=="|Wisdom| Triforce of SS")
					if(GH3Owners!="[usr.guildname]")
						if(M.stam>=1)
							M.stam-=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
							spawn() usr.barupdate(M)
						else M.Death(usr)
					else if(M.stam<M.Mstam)
						M.stam+=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
						spawn() usr.barupdate(M)
				if(M.name=="|Power| Triforce of HM")
					if(GH1Owners!="[usr.guildname]")
						if(M.stam>=1)
							M.stam-=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
							spawn() usr.barupdate(M)
						else M.Death(usr)
					else if(M.stam<M.Mstam)
						M.stam+=(usr.inguild==4?2500:usr.inguild==3?2500:usr.inguild==2?2000:1500)
						spawn() usr.barupdate(M)
		if(seireiteiinvasion&&!invasionregis&&(usr.ininvasion||usr.defender))
			if(istype(M,/mob/NPCs/Captain_Commander))
				usr.attackingbankai=1
				spawn(10) if(usr) src.attackingbankai=0
				if(usr.ininvasion)
					if(M.stam>=1)
						M.stam-=2000
						spawn() usr.barupdate(M)
					else M.Death(usr)
				if(usr.defender)
					if(M.stam<M.Mstam)
						M.stam+=2000
						spawn() usr.barupdate(M)
					else M.stam=M.Mstam
		if(lasnochesinvasion&&!invasionregis&&(usr.ininvasion||usr.defender))
			if(istype(M,/mob/NPCs/Aizen))
				usr.attackingbankai=1
				spawn(10) if(usr) src.attackingbankai=0
				if(usr.ininvasion)
					if(M.stam>=1)
						M.stam-=2000
						spawn() usr.barupdate(M)
					else M.Death(usr)
				if(usr.defender)
					if(M.stam<M.Mstam)
						M.stam+=2000
						spawn() usr.barupdate(M)
					else M.stam=M.Mstam
		if(usr.insurvival&&survival)
			if(istype(M,/mob/enemies/survivalmobs))
				usr.cantattack=1
				spawn(usr.attackspeed) if(usr) usr.cantattack=0
				M.hitpoints-=1
				if(M.hitpoints<=0) if(usr&&M) M.Death(usr)
		if(usr.insantaevent&&santaevent)
			if(istype(M,/mob/enemies/Ichigo))
				if(!usr.hitsanta)
					usr.hitsanta=1
				if(M.attacker&&M.attacker!=usr)
					if(usr.stam<M.savedstam)
						M.savedstam=usr.stam
						M.attacker=usr
						step_towards(usr,M)
		if(istype(M,/mob/enemies/SpiritBLN))
			usr.beingfollowed=0
			M.hasfollowing=null
			M.attacker=usr
			spawn()if(M)M.wakeUp()
		if(istype(M,/mob/enemies))
			if(!M.wanderingsoul)
				if(usr.level>=150)
					if(M.hollow)
						M.attacker=usr
						step_towards(usr,M)
					if(!M.realplayer&&M.shinigaminpc||!M.realplayer&&M.isvaizard||!M.realplayer&&M.arrancarnpc)
						if(!usr.died)
							M.attacker=usr
							M.hasfollowing=null
							step_towards(usr,M)
							if(prob(40))
								if(M.dir==NORTH) switch(rand(1,2))
									if(1) step(M,NORTHWEST)
									if(2) step(M,NORTHEAST)
								if(M.dir==SOUTH) switch(rand(1,2))
									if(1) step(M,SOUTHWEST)
									if(2) step(M,SOUTHEAST)
								if(M.dir==EAST) switch(rand(1,2))
									if(1) step(M,NORTHEAST)
									if(2) step(M,SOUTHEAST)
								if(M.dir==WEST) switch(rand(1,2))
									if(1) step(M,NORTHWEST)
									if(2) step(M,SOUTHWEST)
								if(M.dir==NORTHWEST) switch(rand(1,2))
									if(1) step(M,NORTH)
									if(2) step(M,WEST)
								if(M.dir==SOUTHWEST) switch(rand(1,2))
									if(1) step(M,WEST)
									if(2) step(M,SOUTH)
								if(M.dir==SOUTHEAST) switch(rand(1,2))
									if(1) step(M,EAST)
									if(2) step(M,SOUTH)
								if(M.dir==NORTHEAST) switch(rand(1,2))
									if(1) step(M,NORTH)
									if(2) step(M,EAST)
		if(usr.ISsado&&usr.muerte&&!M.NPC&&!M.knockedout)
			if(!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
				spawn() if(M)
					view(usr)<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de><font color=#b0c4de>La MuertE.", "OutputPane.battleoutput")
					M.muerte(usr)
					usr.muerte=0
					usr.overlays-='sadocharge2.dmi'
		if(usr.zomari&&usr.inshikai&&!usr.bodyhindering&&!M.armhindered&&!M.leghindered&&M.realplayer)
			if(!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
				if(usr.hinderingtoggle==2)
					M.armhindered=1
					var/timer=100
					if(usr.ability) timer+=(50*usr.ability)
					spawn(timer) if(M) M.armhindered=0
					usr.bodyhindering=1
					spawn(600) if(usr) usr.bodyhindering=0
					M<<"[usr] has hindered your attacking speed by claiming control over one of your arms."
					usr<<"You've successfully hindered the attacking speed of [M]."
					if(usr.shikaiM<100) if(prob(10)) usr.shikaiM+=1
				else
					M.leghindered=1
					M<<"[usr] has hindered your movement speed by claiming control over one of your your legs."
					var/timer=100
					if(usr.ability) timer+=(50*usr.ability)
					spawn(timer) if(M) M.leghindered=0
					usr.bodyhindering=1
					spawn(600) if(usr) usr.bodyhindering=0
					if(usr.shikaiM<100) if(prob(10)) usr.shikaiM+=1
					usr<<"You've successfully hindered the movement of [M]."
		if(usr.torro&&usr.inshikai&&!usr.canplow&&!usr.insurvival)
			if(usr.inshikai&&usr.shikaiM<100) if(prob(2)) usr.shikaiM+=1
			usr.canplow=1
			usr.loc=M.loc
			spawn(70) usr.canplow=0
		if(M&&usr&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&(!M.NPC||M.NPC==1&&M.enemynpc==2&&usr.level<150))
			if(M.invisibility&&!usr.see_invisible) return
			if(usr.invisibility&&!M.see_invisible) {usr<<"Can't interact with those of low reiatsu.";return}
			if(usr.seeleschneider>=1&&usr.Lseeleschneider)
				var/damage=round((usr.reiatsu/(powerhit?1.65:1.85))-((M.Mreiryoku+M.reiryokuupgrade+M.Mdefense)/3.5))
				if(damage<10) damage=10
				if(M.squadnum=="11"||M.isarrancar) damage-=(round(damage/10))
				if(!M.bloodmistU||M.bloodmistU&&M.dir==usr.dir)
					var/wascountered=0
					if(M.realplayer)
						if(!M.knockedout&&(M.ikkaku&&(M.inshikai||M.inbankai)||M.wearingclothes["kendo"]==1))
							if(prob(M.inswordspin?100:15))
								wascountered=1
								if(!M.wearingclothes["kendo"]==1)
									var/counterdamage=round(damage/2.2)
									if(damage>=1)
										usr.stam-=counterdamage
										usr.effectdamage(counterdamage,"o")
										usr<<"[M] has countered your hit for [counterdamage]."
										M<<"You've countered [usr]'s hit for [counterdamage]."
										spawn() M.LevelUp()
										spawn() usr.LevelUp()
										if(usr.stam<=0) usr.Death(M)
										if(M.shikaiM<100) switch(rand(1,3)) if(1) M.shikaiM+=1
										spawn(15) switch(rand(1,4))
											if(1) usr.blooddripright()
											if(2) usr.blooddripleft()
								else usr<<"[M] has blocked your hit."
					if(get_step(M,M.dir)==usr.loc&&!wascountered)
						if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
							damage=round(damage/2)
							M.stam-=damage
							if(damage>=1)
								M.effectdamage(damage,"y")
								if(!M.knockedout&&usr.level>=150&&M.level>=150&&!M.insurvival) M.wound+=1
								switch(rand(1,90))if(1)
									usr<<"Your seele schneider breaks, you currently hold [usr.seeleschneider] seele schneider arrows."
									usr.seeleschneider-=1
					else if(!wascountered&&M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						damage=round(damage)
						if(damage>=1)
							M.stam-=damage
							M.effectdamage(damage,"r")
							if(!M.knockedout&&usr.level>=150&&M.level>=150&&!M.insurvival) M.wound+=2
							switch(rand(1,90))if(1)
								usr<<"Your seele schneider breaks, you currently hold [usr.seeleschneider] seele schneider arrows."
								usr.seeleschneider-=1
			else
				var/damage=round((usr.strength/(powerhit?1.55:1.75))-(M.defense/3.5))
				if(damage<10) damage=10
				if(M.squadnum=="11"||M.isarrancar) damage-=(round(damage/10))
				if(!M.bloodmistU||M.bloodmistU&&M.dir==usr.dir||M.undershield&&!get_step(M,M.dir)==usr.loc)
					var/wascountered=0
					if(M.realplayer)
						if(!M.knockedout&&(M.ikkaku&&(M.inshikai||M.inbankai)||M.wearingclothes["kendo"]==1))
							if(prob(M.inswordspin?100:20))
								wascountered=1
								if(!M.wearingclothes["kendo"]==1)
									var/counterdamage=round(damage/2.2)
									usr.stam-=counterdamage
									usr.effectdamage(counterdamage,"o")
									usr<<"[M] has countered your hit."
									M<<"You've countered [usr]'s hit."
									spawn() M.LevelUp()
									spawn() usr.LevelUp()
									if(usr.stam<=0) usr.Death(M)
									if(M.shikaiM<100) switch(rand(1,3)) if(1) M.shikaiM+=1
									spawn(15) switch(rand(1,4))
										if(1) usr.blooddripright()
										if(2) usr.blooddripleft()
								else usr<<"[M] has blocked your hit."
						if(usr.hinamori&&!M.knockedout&&!wascountered&&(usr.inshikai||usr.inbankai)) if(prob(20))
							var/damagerei = round(usr.reiatsu/3-M.Mreiryoku+M.reiryokuupgrade/8)
							if(damagerei>1&&M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
								damage+=damagerei
								M.explode()
								usr<<"You've unleashed a reiatsu enhanced melee strike."
								M<<"[usr] unleashed a reiatsu enhanced melee strike."
								spawn(15) if(M) if(prob(50)) M.bloodsplat()
						if(usr.yumichika&&!M.knockedout&&!wascountered&&(usr.inshikai||usr.inbankai)&&M.reiryoku>5)
							if(usr.inbankai&&usr.bankaiM<100) if(prob(2)) usr.bankaiM+=1
							if(usr.shikaiM<100) if(prob(4)) usr.shikaiM+=1
							var/sucked=round(usr.reiatsu/30)
							if(usr.ability) sucked+=(10*usr.ability)
							M.reiryoku-=sucked
							if(usr.reiryoku<usr.Mreiryoku) usr.reiryoku+=sucked
					if(get_step(M,M.dir)==usr.loc&&!wascountered)
						if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
							if(!M.knockedout&&((usr.level>=150&&M.level>=150)||(usr.level<150&&M.level<150))&&!M.insurvival)
								damage=round(damage/2.5)
								if(damage>=1)
									M.stam-=damage
									M.effectdamage(damage,"y")
									if(usr.level<150)
										if(istype(M,/mob/enemies/Bully))
											M.attacker=usr
											spawn()if(M)M.wakeUp()
									if(M.level>=150) M.wound+=1
									if(M.realplayer)
										if(usr.mayuri&&usr.inshikai&&!M.knockedout)
											if(usr.shikaitoggle&&!usr.canparalyze&&!M.paralyzed)
												M<<"You have been paralyzed by [usr]!"
												usr<<"You paralyzed [M]!"
												M.Frozen=1
												M.paralyzed=1
												usr.canparalyze=1
												spawn(150) if(usr) usr.canparalyze=0
												spawn(usr.ability?(5*usr.ability):5) if(M)
													M.paralyzed=0
													M.Frozen=0
											if(!usr.shikaitoggle&&!usr.canpoison&&!M.poisoned)
												M<<"You have been poisoned by [usr]!"
												usr<<"You poisoned [M]!"
												M.poisoned=1
												spawn(300) if(M)
													M<<"You are no longer poisoned."
													usr<<"[M] is no longer poisoned."
													M.poisoned=0
												usr.canpoison=1
												spawn(450) if(usr) usr.canpoison=0
											if(usr.inbankai&&usr.bankaiM<100) if(prob(2)) usr.bankaiM+=1
											if(usr.shikaiM<100) if(prob(4)) usr.shikaiM+=1
										if(usr.kira&&!M.knockedout&&M.Move_Delay==2&&(usr.inshikai||usr.inbankai))
											var/count=0
											for(var/turf/T in M.loc) if(T.cantshunpo==1) count++
											if(!count)
												if(usr.inbankai&&usr.bankaiM<100) if(prob(2)) usr.bankaiM+=1
												if(usr.shikaiM<100) if(prob(4)) usr.shikaiM+=1
												var/SD=2
												if(usr.speed) SD+=usr.speed
												M.Move_Delay=SD
												var/timer=30
												if(usr.ability) timer+=(10*usr.ability)
												spawn(timer) if(M) M.Move_Delay=2
											else usr<<"Your slowdown doesn't work in shunpo free areas."
					else
						if(!wascountered&&M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
							if(!M.knockedout&&((usr.level>=150&&M.level>=150)||(usr.level<150&&M.level<150))&&!M.insurvival)
								damage=round(damage)
								if(usr.dir==M.dir)
									if(M.level>=150) M.wound+=3
									if(usr.color=="White") damage+=round(damage/4)
									M.effectdamage(damage,"r")
								else
									damage=round(damage/1.75)
									if(M.level>=150) M.wound+=2
									M.effectdamage(damage,"o")
								M.stam-=damage
							if(usr.level<150)
								if(istype(M,/mob/enemies/Bully))
									M.attacker=usr
									spawn()if(M)M.wakeUp()
					if(usr.inhyren&&usr.fatigue<=99&&!M.NPC&&(!usr.wearingclothes["fightinggloves"]==1||(usr.wearingclothes["fightinggloves"]==1&&!usr.inshikai)))
						usr.flash()
						if(M)usr.newlocate(M)
						usr.flash()
						if(usr.color!="Blue")
							if(usr.speed==0) usr.fatigue+=rand(1,3)
							if(usr.speed==1) usr.fatigue+=rand(1,2)
							if(usr.speed==2) if(prob(75)) usr.fatigue+=1
							if(usr.speed==3) if(prob(50)) usr.fatigue+=rand(0,1)
			spawn() if(M&&usr)
				M.barupdate(usr)
				usr.barupdate(M)
			if(M&&(M.stam<=0||M.knockedout)) M.Death(usr)
		break
mob/proc/DeathTime()
	src.allowedtogo=0
	src.allowedtogo=1
	if(hougyoku=="Earth"&&(src.ISsado||src.ISquincy||src.ISweaponist||src.ISinoue||src.ISshinigami&&src.representative)||hougyoku=="Seireitei"&&src.ISshinigami&&!src.representative||hougyoku=="HuecoMundo"&&src.IShollow) src.leavetime=round((src.level/10)*1.5)
	else src.leavetime=round((src.level/10)*3)
	while(src.allowedtogo)
		src.leavetime-=1
		if(src.leavetime<=0)
			src.allowedtogo=0
			break
		sleep(10)
mob/proc/Death(mob/M)
	var/mob/A = src
	var/mob/E = M
	if(A.ohpeed&&E.ohpeed) return
	if(A.ohpeed)
		A.LvlUp()
		view(A)<<"[A] has reversed reality."
		A.stam=A.Mstam
		A.wound=0
		E.stam=0
		E.Death(A)
		return
	if(A&&!A.safe&&!A.ohpeed)
		if(A.realplayer&&A.level<150&&!A.gigai)
			A<<"You cannot die with less than 150 level."
			E<<"They cannot die with less than 150 level."
			return
		if(A.asleep)
			Frozen = 0
			asleep = 0
			icon_state = ""
		if(istype(M,/mob/enemies/Copy))
			M.NPC=1
			E=M.owner
			spawn(7) del(M)
		if(istype(M,/mob/enemies)&&M.ambushnpc)
			M.NPC=1
			spawn(5) del(M)
		if(istype(M,/mob/enemies/HollowSelf))
			invaizardfight=0
			src.hasfought=1
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/HollowSelf))
			src.NPC=1
			if(E.isvaizard)
				E.cangetmask=1
				E.loc=locate(8,193,8)
				E.Savemob()
				invaizardfight=0
				E.exp+=rand(0,100)
				E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(src,/mob/orihime/trilink))
			if(!src.NPC)
				src.NPC=1
				del(src)
		if(istype(src,/mob/NPCs/Captain_Commander))
			src.NPC=1
			src.loc=locate(0,0,0)
			if(seireiteiinvasion)
				yamamotolife=0
				barrierbroken=1
				barrierdefense=0
				for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				world<<output("<font color=yellow><b><font size=2>The invaders have successfully overthrown Seireitei.", "eventoutput.eventoutput")
				for(var/mob/B in players)
					if(B.watching&&B.client.eye==src)
						B.watching=0
						B.overlays-='watching.dmi'
						B.client.eye=B
						B.client.perspective=EYE_PERSPECTIVE
					if(B.ininvasion)
						B.exp+=15000
						B<<"+15000 winner experience."
						if(B.trohanquest==1&&!B.trohanquestinvasion) B.trohanquestinvasion=1
						B.overlays-=image('redtag.dmi',icon_state="[B.level>=1400?"god":"normal"]")
					if(B.defender) B.overlays-=image('bluetag.dmi',icon_state="[B.level>=1400?"god":"normal"]")
					if(B.defender||B.ininvasion)
						B.defender=0
						B.ininvasion=0
						B.safe=1
						B.loc=locate(8,193,8)
			spawn(7) if(src) del(src)
			return
		if(istype(src,/mob/NPCs/guildmasters/GHMaster1))
			src.NPC=1
			src.loc=locate(0,0,0)
			for(var/guild/x in guilds) if(x.name==E.guildname)
				x.invades++
				break
			txt1="captured"
			spawn() PurgeGH1()
			spawn(7) del(src)
			return
		if(istype(src,/mob/NPCs/guildmasters/GHMaster2))
			src.NPC=1
			src.loc=locate(0,0,0)
			for(var/guild/x in guilds) if(x.name==E.guildname)
				x.invades++
				break
			txt2="captured"
			spawn() PurgeGH2()
			spawn(7) del(src)
			return
		if(istype(src,/mob/NPCs/guildmasters/GHMaster3))
			src.NPC=1
			src.loc=locate(0,0,0)
			for(var/guild/x in guilds) if(x.name==E.guildname)
				x.invades++
				break
			txt3="captured"
			spawn() PurgeGH3()
			spawn(7) del(src)
			return
		if(istype(src,/mob/NPCs/Aizen))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.loc=locate(0,0,0)
			if(lasnochesinvasion)
				aizenlife=0
				world<<output("<font color=yellow><b><font size=2>The invaders have successfully overthrown Las Noches.", "eventoutput.eventoutput")
				for(var/mob/B in players)
					if(B.watching&&B.client.eye==src)
						B.watching=0
						B.overlays-='watching.dmi'
						B.client.eye=B
						B.client.perspective=EYE_PERSPECTIVE
					if(B.ininvasion)
						B.exp+=15000
						B<<"+15000 winner experience."
						if(B.level>=1400)
							B.exp+=round(src.killpoints)
							B<<"+[round(src.killpoints)] gods image bonus."
						if(B.trohanquest==1&&!B.trohanquestinvasion) B.trohanquestinvasion=1
						B.overlays-=image('redtag.dmi',icon_state="[B.level>=1400?"god":"normal"]")
					if(B.defender) B.overlays-=image('bluetag.dmi',icon_state="[B.level>=1400?"god":"normal"]")
					if(B.defender||B.ininvasion)
						B.defender=0
						B.ininvasion=0
						B.safe=1
						B.loc=locate(8,193,8)
			spawn(7) if(src) del(src)
			return
		if(istype(src,/mob/enemies/Ichigo))
			if(src.expcheck) return
			src.expcheck=1
			if(!src.NPC)
				src.NPC=1
				src.loc=locate(0,0,0)
				if(santaevent==1)
					for(var/mob/B in players) if(B.realplayer)
						B<<output("<font color=red><b>[E] has slain Kurosaki, Ichigo!", "eventoutput.eventoutput")
						if(B.watching)
							B.watching=0
							B.overlays-='watching.dmi'
							B.client.eye=B
							B.client.perspective=EYE_PERSPECTIVE
						if(B.insantaevent)
							B.insantaevent=0
							if(B.hitsanta)
								B.hitsanta=0
								B.exp+=25000
								B<<"+25000 winner experience."
								if(B.level>=1400)
									B.exp+=round(src.killpoints)
									B<<"+[round(src.killpoints)] gods image bonus."
								B.hasclothes["santa"]=1
								if(B.trohanquest==1&&!B.trohanquestichigo) B.trohanquestichigo=1
							else B<<"You have failed to damage Kurosaki, Ichigo thusly obtain no prize."
						if(B.x>149&&B.y<51&&B.z==10)
							B.safe=1
							B.loc=locate(8,193,8)
					santaevent=0
					spawn() Events()
				spawn(7) if(src) del(src)
				return
		if(istype(src,/mob/enemies/SpiritBLN))
			if(!src.NPC)
				src.NPC=1
				E.haskilledspirit=1
				var/obj/HougCore/HC=new(src.loc)
				HC.owner=E
				view(src)<<output("<font face=tahoma><font color=silver>{<font color=blue>View<font color=silver>}<font color=#87ceeb>[src] says: <font color=#b0c4de>.. You have set me free.. Thank you, [E]..","OutputPane.battleoutput")
				src.loc=locate(0,0,0)
				spawn(7) if(src) del(src)
				return
		if(istype(M,/mob/enemies/Ichigo)) src.insantaevent=0
		if(istype(src,/mob/targetdummies/HollowTarget1))
			new /obj/gargantaeffect(src.loc)
			src.NPC=1
			hollowchallengekills+=1
			E<<"<br>Ishida: [ishidakills]"
			E<<"You: [hollowchallengekills]"
			del(src)
			return
		if(istype(src,/mob/targetdummies/HollowTarget3))
			del(src)
			return
		if(istype(src,/mob/enemies/survivalmobs))
			E.survivalkills+=1
			switch(rand(1,30))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
			del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Rukia))
			if(inrukiafight=="[src.name]") inrukiafight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Rukia))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatrukia+=1
			E.pastdelay=1
			if(inrukiafight=="[E.name]") inrukiafight=""
			if(E.in_team) E.distribute_exp(4500,src.name,E)
			else
				E.exp+=4500
				E<<"+4500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Hinamori))
			if(inhinamorifight=="[src.name]") inhinamorifight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Hinamori))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beathinamori+=1
			E.pastdelay=1
			if(inhinamorifight=="[E.name]") inhinamorifight=""
			if(E.in_team) E.distribute_exp(5500,src.name,E)
			else
				E.exp+=5500
				E<<"+5500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Renji))
			if(inrenjifight=="[src.name]") inrenjifight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Renji))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatrenji+=1
			E.pastdelay=1
			if(inrenjifight=="[E.name]") inrenjifight=""
			if(E.in_team) E.distribute_exp(6500,src.name,E)
			else
				E.exp+=6500
				E<<"+6500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Kira))
			if(inkirafight=="[src.name]") inkirafight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Kira))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatkira+=1
			if(inkirafight=="[E.name]") inkirafight=""
			E.pastdelay=1
			if(E.in_team) E.distribute_exp(7500,src.name,E)
			else
				E.exp+=7500
				E<<"+7500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Ikkaku))
			if(inikkakufight=="[src.name]") inikkakufight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Ikkaku))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatikkaku+=1
			if(inikkakufight=="[E.name]") inikkakufight=""
			E.pastdelay=1
			if(E.in_team) E.distribute_exp(8500,src.name,E)
			else
				E.exp+=8500
				E<<"+8500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Toushirou))
			if(intoushiroufight=="[src.name]") intoushiroufight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Toushirou))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beattoushirou+=1
			if(intoushiroufight=="[E.name]") intoushiroufight=""
			E.pastdelay=1
			if(E.in_team) E.distribute_exp(9500,src.name,E)
			else
				E.exp+=9500
				E<<"+9500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Gin))
			if(inginfight=="[src.name]") inginfight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Gin))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatgin+=1
			if(inginfight=="[E.name]") inginfight=""
			E.pastdelay=1
			if(E.in_team) E.distribute_exp(10500,src.name,E)
			else
				E.exp+=10500
				E<<"+10500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Byakuya))
			if(inbyakuyafight=="[src.name]") inbyakuyafight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Byakuya))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatbyakuya+=1
			E.pastdelay=1
			if(inbyakuyafight=="[E.name]") inbyakuyafight=""
			if(E.in_team) E.distribute_exp(11500,src.name,E)
			else
				E.exp+=11500
				E<<"+11500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Ukitake))
			if(inukitakefight=="[src.name]") inukitakefight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Ukitake))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatukitake+=1
			E.pastdelay=1
			if(inukitakefight=="[E.name]") inukitakefight=""
			if(E.in_team) E.distribute_exp(12500,src.name,E)
			else
				E.exp+=12500
				E<<"+12500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/PastBattle/Kenpachi))
			if(inkenpachifight=="[src.name]") inkenpachifight=""
			M.NPC=1
			spawn(5) del(M)
		if(istype(src,/mob/enemies/PastBattle/Kenpachi))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			src.flash()
			src.bloodsplat()
			E.loc=locate(8,193,8)
			E.beatkenpachi+=1
			E.pastdelay=1
			if(inkenpachifight=="[E.name]") inkenpachifight=""
			if(E.in_team) E.distribute_exp(13500,src.name,E)
			else
				E.exp+=13500
				E<<"+13500 experience."
			spawn() E.LevelUp()
			spawn(7) del(src)
			return
		if(istype(src,/mob/enemies/Copy))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			spawn(7) del(src)
			return
		if(istype(M,/mob/enemies/BankaiDoll))
			if(src.expcheck) return
			src.expcheck=1
			inbankaifight=0
			M.NPC=1
			spawn(5) del(M)
			return
		if(istype(src,/mob/enemies/BankaiDoll))
			if(src.expcheck) return
			src.expcheck=1
			src.NPC=1
			if(E.ikkaku)
				E.verbs+=/mob/Bankai/verb/Sword_Throw
				E.verbs+=/mob/Bankai/verb/Sword_Spin
			if(E.mayuri)
				E.verbs+=/mob/Bankai/verb/Poison_Gas
				E.verbs+=/mob/Bankai/verb/Poison_Swords
			if(E.byakuya) E.verbs+=/mob/Bankai/verb/Kageyoshi
			if(E.ichinose) E.verbs+=/mob/Bankai/verb/Ichibankai
			if(E.yumichika) E.verbs +=/mob/Bankai/verb/Yumichika
			if(E.kira) E.verbs +=/mob/Bankai/verb/Kira
			if(!E.kenpachi) E.verbs+=/mob/Bankai/verb/BaseBankai
			if(!E.kenpachi) src<<"[E.swordname] has taught you the extent of Bankai!"
			else E<<"You have learned to tap into your hidden reiatsu!"
			E.hasBankai=1
			E.loc=locate(8,193,8)
			E.Savemob()
			inbankaifight=0
			E.exp+=rand(0,100)
			E.LevelUp()
			spawn(5) del(src)
			return
		if(istype(src,/mob/enemies/Bully)&&src.NPC==1&&(E&&E.level<150))
			src.NPC=2
			if(E.in_team) E.distribute_exp(100,src.name,E)
			else E.exp+=100
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.flash()
			src.bloodsplat()
			src.loc=locate(0,0,0)
			spawn(600) if(src)//there increased bully respawn for everyone.
				src.deactivated=0
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.NPC=1
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/Wandering_Drunk)&&!src.NPC)
			src.NPC=1
			src.flash()
			src.bloodsplat()
			if(E.in_team) E.distribute_exp(225,src.name,E)
			else E.exp+=225
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(3500) if(src)
				src.deactivated=0
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/Wandering_Fighter)&&!src.NPC)
			src.NPC=1
			src.flash()
			src.bloodsplat()
			if(E.in_team) E.distribute_exp(400,src.name,E)
			else E.exp+=400
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(3500) if(src)
				src.deactivated=0
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/WHollow)&&!src.NPC)
			E.weakhollowkills+=1
			src.bloodsplat()
			src.flash()
			src.NPC=1
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			if(istype(src,/mob/enemies/WHollow/SmallBatHollow/))
				if(E.in_team) E.distribute_exp(rand(80,150),src.name,E)
				else E.exp+=rand(80,150)
			if(istype(src,/mob/enemies/WHollow/SmallOctoHollow/))
				if(E.in_team) E.distribute_exp(rand(100,250),src.name,E)
				else E.exp+=rand(100,250)
			if(istype(src,/mob/enemies/WHollow/SmallSpiderHollow/))
				if(E.in_team) E.distribute_exp(rand(120,270),src.name,E)
				else E.exp+=rand(120,270)
			if(istype(src,/mob/enemies/WHollow/SmallFishboneHollow/))
				if(E.in_team) E.distribute_exp(rand(140,290),src.name,E)
				else E.exp+=rand(140,290)
			if(quincykilling>shinigamikilling&&(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist))
				if(E.in_team) E.distribute_exp(rand(5,25),"None",E)
				else E.exp+=rand(5,25)
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			if(E.akanecollect&&E.akaneparts<50) switch(rand(1,10)) if(1)
				E.akaneparts+=1
				E<<"You snag a severed part of the hollow. ([E.akaneparts])"
				E.opobjective="When collected 50 hollow parts, talk to Akane. You have [E.akaneparts]."
			src.loc=locate(0,0,0)
			if(E.findakane==5)
				E.findakane=6
				if(E.in_team) E.distribute_exp(600,src.name,E)
				else E.exp+=600
				E.objective="Talk to Akane."
				E.LevelUp()
				E<<"You've defeated the Weak Hollow, now return to Akane!"
			spawn(3500) if(src)
				src.deactivated=0
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/MEHollow)&&!src.NPC)
			E.medhollowkills+=1
			src.flash()
			src.bloodsplat()
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(istype(src,/mob/enemies/MEHollow/MediumBatHollow/))
				if(E.in_team) E.distribute_exp(rand(260,410),src.name,E)
				else E.exp+=rand(260,410)
			if(istype(src,/mob/enemies/MEHollow/MediumOctoHollow/))
				if(E.in_team) E.distribute_exp(rand(280,430),src.name,E)
				else E.exp+=rand(280,430)
			if(istype(src,/mob/enemies/MEHollow/MediumSpiderHollow/))
				if(E.in_team) E.distribute_exp(rand(300,450),src.name,E)
				else E.exp+=rand(300,450)
			if(istype(src,/mob/enemies/MEHollow/MediumFishboneHollow/))
				if(E.in_team) E.distribute_exp(rand(320,470),src.name,E)
				else E.exp+=rand(320,470)
			if(quincykilling>shinigamikilling&&(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist))
				if(E.in_team) E.distribute_exp(rand(10,30),"None",E)
				else E.exp+=rand(10,30)
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.NPC=1
			src.deactivated=1
			src.loc=locate(0,0,0)
			if(E.akanecollect&&E.akaneparts<50) switch(rand(1,10)) if(1)
				E.akaneparts+=1
				E<<"You snag a severed part of the hollow. ([E.akaneparts])"
				E.opobjective="When collected 50 hollow parts, talk to Akane. You have [E.akaneparts]."
			spawn(3500) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/SHollow)&&!src.NPC)
			E.stronghollowkills+=1
			src.flash()
			src.bloodsplat()
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(istype(src,/mob/enemies/SHollow/StrongBatHollow/))
				if(E.in_team) E.distribute_exp(rand(340,490),src.name,E)
				else E.exp+=rand(340,490)
			if(istype(src,/mob/enemies/SHollow/StrongOctoHollow/))
				if(E.in_team) E.distribute_exp(rand(360,510),src.name,E)
				else E.exp+=rand(360,510)
			if(istype(src,/mob/enemies/SHollow/StrongSpiderHollow/))
				if(E.in_team) E.distribute_exp(rand(380,530),src.name,E)
				else E.exp+=rand(380,530)
			if(istype(src,/mob/enemies/SHollow/StrongFishboneHollow/))
				if(E.in_team) E.distribute_exp(rand(400,550),src.name,E)
				else E.exp+=rand(400,550)
			if(quincykilling>shinigamikilling&&(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist))
				if(E.in_team) E.distribute_exp(rand(25,50),"None",E)
				else E.exp+=rand(25,50)
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.NPC=1
			src.deactivated=1
			if(E.akanecollect&&E.akaneparts<50) switch(rand(1,10)) if(1)
				E.akaneparts+=1
				E<<"You snag a severed part of the hollow. ([E.akaneparts])"
				E.opobjective="When collected 50 hollow parts, talk to Akane. You have [E.akaneparts]."
			src.loc=locate(0,0,0)
			spawn(3500) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/MGHollow)&&!src.NPC)
			E.superhollowkills+=1
			src.flash()
			src.bloodsplat()
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(E.in_team) E.distribute_exp(rand(750,1000),src.name,E)
			else E.exp+=rand(750,1000)
			if(quincykilling>shinigamikilling&&(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist))
				if(E.in_team) E.distribute_exp(rand(100,200),"None",E)
				else E.exp+=rand(100,200)
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.NPC=1
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(3500) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/Arranca)&&!src.NPC)
			E.superhollowkills+=1
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(E.in_team) E.distribute_exp(rand(600,900),src.name,E)
			else E.exp+=rand(600,900)
			E.beingfollowed=0
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			src.NPC=1
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(5000) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/Arranca2)&&!src.NPC)
			E.superhollowkills+=1
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(E.in_team) E.distribute_exp(rand(850,1100),src.name,E)
			else E.exp+=rand(850,1100)
			E.beingfollowed=0
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			src.NPC=1
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(5000) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/Arranca3)&&!src.NPC)
			E.superhollowkills+=1
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			if(E.z==9||E.z==4||E.z==11)
				E.basehollowkills+=1
				if(E.basehollowkills>=200)
					E.basehollowkills=0
					E.skillpoints+=2
			if(E.in_team) E.distribute_exp(rand(900,1600),src.name,E)
			else E.exp+=rand(900,1600)
			if(!seireiteiinvasion&&!lasnochesinvasion&&src.hougyokuguard&&!hougyokucaptured&&hougyoku=="HuecoMundo")
				world<<"<font color=green><b><font size=2>A guard for Hueco Mundo's Hougyoku has been killed."
				hougyokuguards-=1
				E.killedguard=1
				if(hougyokuguards<=0) world<<"<font color=green><b><font size=2>Hueco Mundo's Hougyoku is unprotected!"
				if(src.hougyokuguard) spawn(5) del(src)
			E.beingfollowed=0
			spawn()
				if(E.ISquincy||E.ISsado||E.ISinoue||E.ISweaponist)
					if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
					else quincykilling+=1
				if(E.ISshinigami)
					if(hougyoku=="Seireitei"&&prob(30)) shinigamikilling+=2
					else shinigamikilling+=1
			E.LevelUp()
			src.NPC=1
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			spawn(5000) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.strength=src.Mstrength
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				if(src.ambushnpc) del(src)
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				new /obj/gargantaeffect(src.loc)
			return
		if(istype(src,/mob/enemies/specialmenos)&&!src.NPC)
			E.beingfollowed=0
			src.flash()
			src.bloodsplat()
			if(E.Position=="Arrancar")
				var/amo=0
				if(findtext("[src.name]","Vasterode")) amo=30
				if(findtext("[src.name]","Ajuuca")) amo=15
				if(findtext("[src.name]","Gillian")) amo=5
				if(prob(amo))
					if(src.maskarran==1&&E.hasclothes["arrmask1"]==0)
						E.hasclothes["arrmask1"]=1
						E<<"You've obtained Cifer, Ulquiorra's mask!"
					if(src.maskarran==2&&E.hasclothes["arrmask2"]==0)
						E.hasclothes["arrmask2"]=1
						E<<"You've obtained Iceringer's mask!"
					if(src.maskarran==3&&E.hasclothes["arrmask3"]==0)
						E.hasclothes["arrmask3"]=1
						E<<"You've obtained Linker, D-Roy's mask!"
					if(src.maskarran==4&&E.hasclothes["arrmask4"]==0)
						E.hasclothes["arrmask4"]=1
						E<<"You've obtained Prophet ABK's mask!"
					if(src.maskarran==5&&E.hasclothes["arrmask5"]==0)
						E.hasclothes["arrmask5"]=1
						E<<"You've obtained Jaegerjaquez, Grimmjow's mask!"
					if(src.maskarran==6&&E.hasclothes["arrmask6"]==0)
						E.hasclothes["arrmask6"]=1
						E<<"You've obtained Margera, Wonderweiss's mask!"
					if(src.maskarran==7&&E.hasclothes["arrmask7"]==0)
						E.hasclothes["arrmask7"]=1
						E<<"You've obtained Jiruga, Nnoitra's mask!"
					if(src.maskarran==8&&E.hasclothes["arrmask8"]==0)
						E.hasclothes["arrmask8"]=1
						E<<"You've obtained Mosqueda, Gantenbainne's mask!"
					if(src.maskarran==9&&E.hasclothes["arrmask9"]==0)
						E.hasclothes["arrmask9"]=1
						E<<"You've obtained Luisenbarn, Baraggan's mask!"
					if(src.maskarran==10&&E.hasclothes["arrmask10"]==0)
						E.hasclothes["arrmask10"]=1
						E<<"You've obtained Luppi's mask!"
					if(src.maskarran==11&&E.hasclothes["arrmask11"]==0)
						E.hasclothes["arrmask11"]=1
						E<<"You've obtained Greendina, Nakeem's mask!"
					if(src.maskarran==12&&E.hasclothes["arrmask12"]==0)
						E.hasclothes["arrmask12"]=1
						E<<"You've obtained Nelliel Tu Odelschwanck's mask!"
					if(src.maskarran==13&&E.hasclothes["arrmask13"]==0)
						E.hasclothes["arrmask13"]=1
						E<<"You've obtained Kufang, Shawlong's mask!"
					if(src.maskarran==14&&E.hasclothes["arrmask14"]==0)
						E.hasclothes["arrmask14"]=1
						E<<"You've obtained Szayel Aporro Granz's mask!"
					if(src.maskarran==15&&E.hasclothes["arrmask15"]==0)
						E.hasclothes["arrmask15"]=1
						E<<"You've obtained Riyalgo, Yammy's mask!"
					if(src.maskarran==16&&E.hasclothes["arrmask16"]==0)
						E.hasclothes["arrmask16"]=1
						E<<"You've obtained Arruruerio, Aaroniero's mask!"
					if(src.maskarran==17&&E.hasclothes["arrmask17"]==0)
						E.hasclothes["arrmask17"]=1
						E<<"You've obtained Thunderwitch, Chirucchi's mask!"
					if(src.maskarran==18&&E.hasclothes["arrmask18"]==0)
						E.hasclothes["arrmask18"]=1
						E<<"You've obtained Gingerback, Lilynette's mask!"
				else E<<"You were unable to obtain the mask."
			del(src)
			return
		if(istype(src,/mob/enemies/Shinigami)&&!src.NPC)
			if(!seireiteiinvasion)
				if(E.in_team) E.distribute_exp(rand(600,700),src.name,E)
				else E.exp+=rand(600,700)
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			E.LevelUp()
			E.beingfollowed=0
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			src.loc=locate(0,0,0)
			if(seireiteiinvasion)
				spawn(2200) if(src)
					src.deactivated=0
					src.NPC=0
					var/mob/L=src.attacker
					src.overlays-='yumiover.dmi'
					src.overlays-='yumiover.dmi'
					if(L) L.beingfollowed=0
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.icon_state=""
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.underlays=list()
					src.stam=src.Mstam
					src.wound=0
					src.dir=SOUTH
					src.woken=0
					if(src.ambushnpc) del(src)
					src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			else
				spawn(5000) if(src)
					src.deactivated=0
					src.NPC=0
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.icon_state=""
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.overlays-='yumiover.dmi'
					src.overlays-='yumiover.dmi'
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.underlays=list()
					src.stam=src.Mstam
					src.wound=0
					src.dir=SOUTH
					src.woken=0
					if(src.ambushnpc) del(src)
					src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/Shinigami2)&&!src.NPC)
			if(!seireiteiinvasion)
				if(E.in_team) E.distribute_exp(rand(700,1200),src.name,E)
				else E.exp+=rand(700,1200)
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			E.LevelUp()
			E.beingfollowed=0
			src.NPC=1
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.deactivated=1
			if(src.isguard&&SeireiteiDoor>0)
				SeireiteiDoor-=1
				if(SeireiteiDoor==0) for(var/mob/L in players) if(L.z==3||L.z==5) L<<"<font color=yellow><font size=3>The Seireitei gates have been pried open!"
				del(src)
			else
				src.loc=locate(0,0,0)
				if(seireiteiinvasion)
					spawn(2200) if(src)
						src.deactivated=0
						src.NPC=0
						var/mob/L=src.attacker
						if(L) L.beingfollowed=0
						src.overlays-='yumiover.dmi'
						src.overlays-='yumiover.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.icon_state=""
						src.hasfollowing=null
						src.strength=src.Mstrength
						src.inshikai=0
						src.inbankai=0
						src.attacker=null
						src.underlays=list()
						src.stam=src.Mstam
						src.wound=0
						src.dir=SOUTH
						src.woken=0
						if(src.ambushnpc) del(src)
						src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
				else
					spawn(5000) if(src)
						src.deactivated=0
						src.NPC=0
						var/mob/L=src.attacker
						src.overlays-='yumiover.dmi'
						src.overlays-='yumiover.dmi'
						if(L) L.beingfollowed=0
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.overlays-='Zanpaktou.dmi'
						src.icon_state=""
						src.hasfollowing=null
						src.strength=src.Mstrength
						src.inshikai=0
						src.inbankai=0
						src.attacker=null
						src.underlays=list()
						src.stam=src.Mstam
						src.wound=0
						src.dir=SOUTH
						src.woken=0
						if(src.ambushnpc) del(src)
						src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/RogueShinigami)&&!src.NPC)
			if(E.in_team) E.distribute_exp(rand(100,1400),src.name,E)
			else E.exp+=rand(100,1400)
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			E.LevelUp()
			E.beingfollowed=0
			if(!seireiteiinvasion&&!lasnochesinvasion&&src.hougyokuguard&&!hougyokucaptured&&hougyoku=="Earth")
				world<<"<font color=green><b><font size=2>A guard for Earth's Hougyoku has been killed."
				hougyokuguards-=1
				E.killedguard=1
				if(hougyokuguards<=0) world<<"<font color=green><b><font size=2>Earth's Hougyoku is unprotected!"
				if(src.hougyokuguard) spawn(5) del(src)
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			src.NPC=1
			src.loc=locate(0,0,0)
			spawn(5) if(src&&src.ambushnpc) del(src)
			spawn(5000) if(src)
				src.deactivated=0
				src.NPC=0
				var/mob/L=src.attacker
				if(L) L.beingfollowed=0
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.overlays-='Zanpaktou.dmi'
				src.icon_state=""
				src.hasfollowing=null
				src.strength=src.Mstrength
				src.overlays-='yumiover.dmi'
				src.overlays-='yumiover.dmi'
				src.inshikai=0
				src.inbankai=0
				src.attacker=null
				src.underlays=list()
				src.stam=src.Mstam
				src.wound=0
				src.dir=SOUTH
				src.woken=0
				src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(istype(src,/mob/enemies/Shinigami3)&&!src.NPC)
			if(!seireiteiinvasion)
				if(E.in_team) E.distribute_exp(rand(900,1600),src.name,E)
				else E.exp+=rand(900,1600)
			src.flash()
			src.bloodsplat()
			src.overlays-=/obj/fullRR
			E.LevelUp()
			src.NPC=1
			if(src.level*2.1>=E.level) switch(rand(1,13))
				if(1)
					var/obj/Health_Crystal/H = new(src.loc)
					H.owner=E
				if(2)
					var/obj/Reiatsu_Crystal/H = new(src.loc)
					H.owner=E
				if(3)
					var/obj/Fatigue_Crystal/H = new(src.loc)
					H.owner=E
				if(4)
					var/obj/Wound_Crystal/H = new(src.loc)
					H.owner=E
				if(5||6)
					var/obj/Yen_Drop/H = new(src.loc)
					H.owner=E
				//if(7)
				//	var/obj/Egg_Drop/H = new(src.loc)
				//	H.owner=E
			E.beingfollowed=0
			if(!seireiteiinvasion&&!lasnochesinvasion&&src.hougyokuguard&&!hougyokucaptured&&hougyoku=="Seireitei")
				world<<"<font color=green><b><font size=2>A guard for Seireitei's Hougyoku has been killed."
				hougyokuguards-=1
				E.killedguard=1
				if(hougyokuguards<1) world<<"<font color=green><b><font size=2>Seireitei's Hougyoku is unprotected!"
				if(src.hougyokuguard) spawn(5) del(src)
			src.deactivated=1
			src.loc=locate(0,0,0)
			if(seireiteiinvasion)
				spawn(2200) if(src)
					src.deactivated=0
					src.NPC=0
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.icon_state=""
					src.overlays-='yumiover.dmi'
					src.overlays-='yumiover.dmi'
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.underlays=list()
					src.stam=src.Mstam
					src.wound=0
					src.dir=SOUTH
					src.woken=0
					if(src.ambushnpc) del(src)
					src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			else
				spawn(5000) if(src)
					src.deactivated=0
					src.NPC=0
					var/mob/L=src.attacker
					if(L) L.beingfollowed=0
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.overlays-='Zanpaktou.dmi'
					src.icon_state=""
					src.hasfollowing=null
					src.strength=src.Mstrength
					src.inshikai=0
					src.inbankai=0
					src.attacker=null
					src.overlays-='yumiover.dmi'
					src.overlays-='yumiover.dmi'
					src.underlays=list()
					src.stam=src.Mstam
					src.wound=0
					src.dir=SOUTH
					src.woken=0
					if(src.ambushnpc) del(src)
					src.loc=locate(src.startloc[1],src.startloc[2],src.startloc[3])
			return
		if(A.realplayer&&!A.ISshinigami&&!A.ISquincy&&!A.IShollow&&!A.died&&!A.ISinoue&&!A.ISsado&&!A.ISweaponist)
			if(E.realplayer&&!E.killed)
				if(A.knockedout&&!A.ohpeed&&!A.joinedctf&&!E.joinedctf&&!E.ultimatehaxing&&(A.lasthit==E.name||A.lasthit=="K.O."))
					E.killed=1
					switch(alert(E,"Do you wish to kill [A]?",,"Yes","No")) if("Yes")
						if(A&&E) switch(alert(E,"Are you SURE you wish to kill [A]?",,"Yes","No"))
							if("Yes")
								if(A&&E&&get_step(A,E.dir)&&A.knockedout)
									A.bloodsplat()
									E.flash()
									A.stam=0
									A.inlasnoches=0
									spawn(10) if(E) E.killed=0
									if(tournament)
										if(E==(combatant1||combatant3)&&A==combatant2)
											for(var/mob/T in players) if(T.realplayer)
												T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
												if(T.watching&&T.client.eye==A)
													T<<"Automatically switching view from [A] to [E]."
													T.client.eye=E
													T.client.perspective=EYE_PERSPECTIVE
											for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
											for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
											var/listcount1=0
											var/listcount2=0
											for(var/mob/H in tournamentfighters) listcount1++
											for(var/mob/H in tournamentfighters2) listcount2++
											if(listcount1<=0&&listcount2>=1) workingonlist=2
											if(listcount2<=0&&listcount1>=1) workingonlist=1
											E.loc=locate(171,37,7)
											E.safe=1
											A.loc=locate(8,193,8)
											A.intournament=0
											A.infight=0
											loserdelcared=1
										if(A==(combatant1||combatant3)&&E==combatant2)
											for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
											for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
											E.loc=locate(171,37,7)
											var/listcount1=0
											var/listcount2=0
											for(var/mob/H in tournamentfighters) listcount1++
											for(var/mob/H in tournamentfighters2) listcount2++
											if(listcount1<=0&&listcount2>=1) workingonlist=2
											if(listcount2<=0&&listcount1>=1) workingonlist=1
											A.intournament=0
											A.loc=locate(8,193,8)
											E.safe=1
											A.infight=0
											for(var/mob/T in players) if(T.realplayer)
												T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
												if(T.watching&&T.client.eye==A)
													T<<"Automatically switching view from [A] to [E]."
													T.client.eye=E
													T.client.perspective=EYE_PERSPECTIVE
											loserdelcared=1
									A.stam=A.Mstam
									A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
									A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
									A.lasthit=null
									A.ininvasion=0
									A.wound=0
									A.kesshundoing=0
									if(A.yen>1)
										var/obj/Yen_Drop/H = new(src.loc)
										H.owner=E
										H.incriment=round(A.yen/4)
										A.yen-=H.incriment
									A.hitsanta=0
									A.defender=0
									A.tournamentstam=0
									if(A&&E&&E.level>=150&&A.level>=150&&E.lastkill!=A.name)//A=Victim, E=Killer.
										if(A.level>E.level)//if A has higher level, than E, then E is awarded bonus KP for their kill
											var/diff=(A.level-E.level)*2
											if(diff>=250)
												E.killpoints+=diff
												A.killpoints-=diff
											else
												E.killpoints+=250
												A.killpoints-=250//if E is in an invasion, the base KP award is 1/3 A's level
										if(E.inhouse)
											E.killpoints+=(A.level/3)
											A.killpoints-=(A.level/3)//if E is not in an invasion, the KP award is equal to A's level
										else
											E.killpoints+=A.level
											A.killpoints-=A.level
									if(A.inguild==3||A.inguild==4)
										var/count4GO=0
										if(A.inguild==4)
											for(var/mob/GO in players) if(GO.inguild==3&&GO.guildname==A.guildname&&GO.inhouse==A.inhouse)
												count4GO++
										if(!count4GO)
											if(GH1Raiders=="[A.guildname]")
												for(var/guild/x in guilds) if(x.name==E.guildname)
													x.defends++
													break
												txt1="defended"
												PurgeGH1()
											if(GH2Raiders=="[A.guildname]")
												for(var/guild/x in guilds) if(x.name==E.guildname)
													x.defends++
													break
												txt2="defended"
												PurgeGH2()
											if(GH3Raiders=="[A.guildname]")
												for(var/guild/x in guilds) if(x.name==E.guildname)
													x.defends++
													break
												txt3="defended"
												PurgeGH3()
									A.loc=locate(8,193,8)
									A.safe=1
									E.cantattack=0
									A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
									A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
									A.chargingblast=0
									E.killed=0
									A.inhouse=0
									E.lastkill=A.name
									if(E.client&&A.insantaevent==2)
										E.stam=0
										E.loc=locate(8,193,8)
										E.insantaevent=0
										E<<"You've been booted from the event for killing one of your team mates."
									A.overlays-='yumiover.dmi'
									A.overlays-='yumiover.dmi'
									A.overlays-='yumiover.dmi'
									A.knockedout=0
									A.Frozen=0
									A.insantaevent=0
									if(A.travelling)
										spawn(1800) if(A&&A.travelling) A.travelling=0
									A.doing=0
									A.overlays-='ko.dmi'
									spawn() A.Regeneration()
									A.overlays-='sadocharge.dmi'
									A.chargingblast=0
									if(A) A.strength=A.Mstrength
									spawn() src.Savemob()
									if(caughtby) caughtby = 0
									spawn() A.DeathTime()
									switch(alert(A,"Do you wish to respawn as a normal human or have your soul released?",,"I want to stay alive!","Release my soul.")) if("Release my soul.")
										A.loc=locate(9,105,6)
										world<<"<font color=red><b>[src] has been killed by [E], releasing their soul!"
										src.skillpoints-=20
										src.skillpointdeduction=1
										src<<"Dying as a normal Human has cost you your skill points."
										if(A.icon=='BLN Base.dmi') A.icon='DEAD Base.dmi'
										if(A.icon=='BLN Base Tan.dmi') A.icon='DEAD Base Tan.dmi'
										if(A.icon=='BLN Base Black.dmi') A.icon='DEAD Base Black.dmi'
										A.died=1
										A.overlays+='soulchain.dmi'
								else
									E.killed=0
									return
							else
								E.killed=0
								return
						else
							E.killed=0
							return
					else
						E.killed=0
						return
				else if(!A.knockedout)
					for(var/mob/S in view()) if(S.realplayer&&S in players&&A.invisibility&&S.see_invisible) S<<"[A] is knocked out!"
					A.knockedout=1
					if(E.client&&A.insantaevent==2)
						E.stam=0
						E.insantaevent=0
						E.Death(A)
						E<<"You've been knocked out for knocking out one of your team mates."
					A.lasthit=E.name
					A.Frozen=1
					A.overlays-='sadocharge.dmi'
					if(holdinghougyoku=="[A.name]")
						var/obj/Hougyoku/H=new()
						if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
						if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
						if(hougyoku=="Earth") H.loc=locate(194,10,2)
						holdinghougyoku="None"
						world<<"<font color=white><font size=2>[A] has been knocked out, forcing the Hougyoku back into the hands of [hougyoku]."
					if(A.joinedctf)
						if(A.redflag)
							A.redflag=0
							A.overlays-='redflagtag.dmi'
							for(var/mob/N in players) if(N.realplayer)
								N<<output("<font color=yellow>[A] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
							for(var/obj/flag/FlagR/FR in world)
								FR.loc=A.loc
								FR.invisibility=0
						if(A.blueflag)
							A.blueflag=0
							A.overlays-='blueflagtag.dmi'
							for(var/mob/N in players) if(N.realplayer)
								N<<output("<font color=yellow>[A] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
							for(var/obj/flag/FlagB/FB in world)
								FB.loc=A.loc
								FB.invisibility=0
						spawn(900)if(A&&ctf&&A.joinedctf&&!ctfregis)
							A.stam=1
							A.stam+=round(A.Mstam/4)
							A.reiryoku+=round(A.Mreiryoku/4)
							A.fatigue-=25
							A.wound=0
							if(A.reiryoku>A.Mreiryoku)A.reiryoku=A.Mreiryoku
							if(A.fatigue<0)A.fatigue=0
							var/rx=1
							var/ry=1
							switch(rand(1,2))
								if(1)
									rx=rand(59,128)
									ry=rand(176,194)
								if(2)
									rx=rand(62,131)
									ry=rand(138,157)
							A.loc=locate(rx,ry,10)
					if(E&&E.realplayer)
						if(E.in_team) E.distribute_exp(A.level,A.name,E.client)
						else E.exp+=A.level
					E.killed=0
					if(tournament)
						if(E==(combatant1||combatant3)&&A==combatant2)
							for(var/mob/T in players) if(T.realplayer)
								T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
								if(T.watching&&T.client.eye==A)
									T<<"Automatically switching view from [A] to [E]."
									T.client.eye=E
									T.client.perspective=EYE_PERSPECTIVE
							for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
							for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
							var/listcount1=0
							var/listcount2=0
							for(var/mob/H in tournamentfighters) listcount1++
							for(var/mob/H in tournamentfighters2) listcount2++
							if(listcount1<=0&&listcount2>=1) workingonlist=2
							if(listcount2<=0&&listcount1>=1) workingonlist=1
							E.loc=locate(171,37,7)
							E.safe=1
							A.loc=locate(8,193,8)
							A.intournament=0
							A.infight=0
							loserdelcared=1
						if(A==(combatant1||combatant3)&&E==combatant2)
							for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
							for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
							E.loc=locate(171,37,7)
							var/listcount1=0
							var/listcount2=0
							for(var/mob/H in tournamentfighters) listcount1++
							for(var/mob/H in tournamentfighters2) listcount2++
							if(listcount1<=0&&listcount2>=1) workingonlist=2
							if(listcount2<=0&&listcount1>=1) workingonlist=1
							A.intournament=0
							A.loc=locate(8,193,8)
							E.safe=1
							A.infight=0
							for(var/mob/T in players) if(T.realplayer)
								T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
								if(T.watching&&T.client.eye==A)
									T<<"Automatically switching view from [A] to [E]."
									T.client.eye=E
									T.client.perspective=EYE_PERSPECTIVE
							loserdelcared=1
					A.doing=1
					E.cantattack=0
					A.overlays-='yumiover.dmi'
					A.overlays-='yumiover.dmi'
					A.chargingblast=0
					A.stam=0
					A.tournamentstam=0
					A.kesshundoing=0
					A.overlays+='ko.dmi'
					if(A.ISinoue&&A.bloodmistU)
						for(var/mob/orihime/trilink/K in A.fairies) if(K&&K.owner==A) del(K)
						for(var/obj/fairies/Fairy2/F2 in A.fairies) if(F2&&F2.owner==A) F2.invisibility=0
						for(var/obj/fairies/Fairy3/F3 in A.fairies) if(F3&&F3.owner==A) F3.invisibility=0
						for(var/obj/fairies/Fairy5/F5 in A.fairies) if(F5&&F5.owner==A) F5.invisibility=0
						A.bloodmistU=0
						A<<"You stop Santen Kesshun."
						A.kesshundoing=0
					spawn(900) if(A.knockedout)
						A.doing=0
						A.overlays-='ko.dmi'
						A.Frozen=0
						if(A.wound>=100) A.wound=99
						spawn() A.Regeneration()
						A.knockedout=0
			else if(!E.killed&&!E.realplayer)
				A.bloodsplat()
				E.flash()
				if(E.client&&A.insantaevent==2)
					E.stam=0
					E.insantaevent=0
					E.Death(A)
					E<<"You've been knocked out for knocking out one of your team mates."
				A.stam=0
				spawn(10) if(E) E.killed=0
				A.loc=locate(8,193,8)
				A.chargingblast=0
				A.overlays-='sadocharge.dmi'
				A.overlays-='ko.dmi'
				A.stam=A.Mstam
				A.safe=1
				if(tournament)
					if(E==(combatant1||combatant3)&&A==combatant2)
						for(var/mob/T in players) if(T.realplayer)
							T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
							if(T.watching&&T.client.eye==A)
								T<<"Automatically switching view from [A] to [E]."
								T.client.eye=E
								T.client.perspective=EYE_PERSPECTIVE
						for(var/mob/C in tournamentfighters) if(C&&A&&C==A)
							tournamentfighters-=C
							break
						for(var/mob/C in tournamentfighters2) if(C&&A&&C==A)
							tournamentfighters2-=C
							break
						var/listcount1=0
						var/listcount2=0
						for(var/mob/H in tournamentfighters) listcount1++
						for(var/mob/H in tournamentfighters2) listcount2++
						if(listcount1<=0&&listcount2>=1) workingonlist=2
						if(listcount2<=0&&listcount1>=1) workingonlist=1
						E.loc=locate(171,37,7)
						E.safe=1
						A.loc=locate(8,193,8)
						A.intournament=0
						A.infight=0
						A.tournamentstam=0
						loserdelcared=1
					if(A==(combatant1||combatant3)&&E==combatant2)
						for(var/mob/C in tournamentfighters) if(C&&A&&C==A)
							tournamentfighters-=C
							break
						for(var/mob/C in tournamentfighters2) if(C&&A&&C==A)
							tournamentfighters2-=C
							break
						E.loc=locate(171,37,7)
						var/listcount1=0
						var/listcount2=0
						for(var/mob/H in tournamentfighters) listcount1++
						for(var/mob/H in tournamentfighters2) listcount2++
						if(listcount1<=0&&listcount2>=1) workingonlist=2
						if(listcount2<=0&&listcount1>=1) workingonlist=1
						A.intournament=0
						A.loc=locate(8,193,8)
						E.safe=1
						A.infight=0
						for(var/mob/T in players) if(T.realplayer)
							T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
							if(T.watching&&T.client.eye==A)
								T<<"Automatically switching view from [A] to [E]."
								T.client.eye=E
								T.client.perspective=EYE_PERSPECTIVE
						loserdelcared=1
				A.overlays-='yumiover.dmi'
				A.overlays-='yumiover.dmi'
				A.overlays-='yumiover.dmi'
				E.cantattack=0
				A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
				A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
				A.inlasnoches=0
				A.ininvasion=0
				A.insantaevent=0
				A.wound=0
				A.kesshundoing=0
				if(A.hitsanta) A.hitsanta=0
				A.defender=0
				E.killed=0
				A.knockedout=0
				A.lasthit=null
				A.Frozen=0
				A.tournamentstam=0
				if(A.travelling)
					spawn(1800) if(A&&A.travelling) A.travelling=0
				A.doing=0
				spawn() A.Regeneration()
				if(A) A.strength=A.Mstrength
				spawn() src.Savemob()
				if(caughtby) caughtby = 0
				spawn() A.DeathTime()
				switch(alert(A,"Do you wish to respawn as a normal human or have your soul released?",,"I want to stay alive!","Release my soul.")) if("Release my soul.")
					A.loc=locate(9,105,6)
					world<<"<font color=red><b>[src] has been killed by [E], releasing their soul!"
					src.skillpoints-=20
					src.skillpointdeduction=1
					src<<"Dying as a normal Human has cost you your skill points."
					if(A.icon=='BLN Base.dmi') A.icon='DEAD Base.dmi'
					if(A.icon=='BLN Base Tan.dmi') A.icon='DEAD Base Tan.dmi'
					if(A.icon=='BLN Base Black.dmi') A.icon='DEAD Base Black.dmi'
					A.died=1
					A.overlays+='soulchain.dmi'
		else
			if(A.realplayer)
				if(A.IShollow||A.ISshinigami||A.ISquincy||A.ISinoue||A.ISsado||A.ISweaponist) A.died=0
				if(E.realplayer&&!E.killed)
					if(A.knockedout&&!A.ohpeed&&!A.joinedctf&&!E.joinedctf&&!E.ultimatehaxing&&A.lasthit==E.name||A.knockedout&&A.lasthit=="K.O.")
						E.killed=1
						switch(alert(E,"Do you wish to kill [A]?",,"Yes","No")) if("Yes")
							if(A&&E) switch(alert(E,"Are you SURE you wish to kill [A]?",,"Yes","No"))
								if("Yes")
									if(A&&E&&get_step(A,E.dir)&&A.knockedout)
										if(A.ISshinigami&&!A.representative&&E.ISshinigami&&!E.representative&&A.z==3&&E.z==3)
											E.killed=0
											E<<"You cannot kill a comrade Shinigami in the confines of your home base."
											return
										if(A.temphollow&&A.IShollow&&E.shinigaminpc)
											if(A.playerbase=="White") A.icon='DEAD Base.dmi'
											if(A.playerbase=="Tan") A.icon='DEAD Base Tan.dmi'
											if(A.playerbase=="Black") A.icon='DEAD Base Black.dmi'
											A.died=1
											A.IShollow=0
											A.temphollow=0
											A.Position="Human"
											A.Lgarganta=0
											A.verbs-=/mob/hollow/verb/World_Go_To
										if(A.inguild==3||A.inguild==4)
											var/count4GO=0
											if(A.inguild==4)
												for(var/mob/GO in players) if(GO.inguild==3&&GO.guildname==A.guildname&&GO.inhouse==A.inhouse)
													count4GO++
											if(!count4GO)
												if(GH1Raiders=="[A.guildname]")
													for(var/guild/x in guilds) if(x.name==E.guildname)
														x.defends++
														break
													txt1="defended"
													PurgeGH1()
												if(GH2Raiders=="[A.guildname]")
													for(var/guild/x in guilds) if(x.name==E.guildname)
														x.defends++
														break
													txt2="defended"
													PurgeGH2()
												if(GH3Raiders=="[A.guildname]")
													for(var/guild/x in guilds) if(x.name==E.guildname)
														x.defends++
														break
													txt3="defended"
													PurgeGH3()
										if(A.captain&&E.squadnum==A.squadnum)
											world<<"<font size=2><font color=blue>[E] has defeaten his captain in battle and claimed his rank."
											spawn()A.TakeCaptain()
											spawn(2)E.MakeCaptain()
										A.askedresolve=0
										A.inhouse=0
										A.inlasnoches=0
										if(E.client&&A.insantaevent==2)
											E.stam=0
											E.insantaevent=0
											E.loc=locate(8,193,8)
											E<<"You've been booted from the event for killing one of your team mates."
										A.overlays-='yumiover.dmi'
										A.ininvasion=0
										A.insantaevent=0
										if(A.hitsanta) A.hitsanta=0
										A.defender=0
										A.wound=0
										if(A.yen>1)
											var/obj/Yen_Drop/H = new(src.loc)
											H.owner=E
											H.incriment=round(A.yen/4)
											A.yen-=H.incriment
										A.overlays-='yumiover.dmi'
										if(tournament)
											if(E==(combatant1||combatant3)&&A==combatant2)
												for(var/mob/T in players) if(T.realplayer)
													T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
													if(T.watching&&T.client.eye==A)
														T<<"Automatically switching view from [A] to [E]."
														T.client.eye=E
														T.client.perspective=EYE_PERSPECTIVE
												for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
												for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
												var/listcount1=0
												var/listcount2=0
												for(var/mob/H in tournamentfighters) listcount1++
												for(var/mob/H in tournamentfighters2) listcount2++
												if(listcount1<=0&&listcount2>=1) workingonlist=2
												if(listcount2<=0&&listcount1>=1) workingonlist=1
												E.loc=locate(171,37,7)
												E.safe=1
												A.loc=locate(8,193,8)
												A.intournament=0
												A.infight=0
												loserdelcared=1
											if(A==(combatant1||combatant3)&&E==combatant2)
												for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
												for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
												E.loc=locate(171,37,7)
												var/listcount1=0
												var/listcount2=0
												for(var/mob/H in tournamentfighters) listcount1++
												for(var/mob/H in tournamentfighters2) listcount2++
												if(listcount1<=0&&listcount2>=1) workingonlist=2
												if(listcount2<=0&&listcount1>=1) workingonlist=1
												A.intournament=0
												A.loc=locate(8,193,8)
												E.safe=1
												A.infight=0
												for(var/mob/T in players) if(T.realplayer)
													T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
													if(T.watching&&T.client.eye==A)
														T<<"Automatically switching view from [A] to [E]."
														T.client.eye=E
														T.client.perspective=EYE_PERSPECTIVE
												loserdelcared=1
										A.overlays-='yumiover.dmi'
										A.chargingblast=0
										A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
										A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
										A.overlays-='ko.dmi'
										A.bloodsplat()
										E.flash()
										A.overlays-='sadocharge.dmi'
										A.stam=0
										A.kesshundoing=0
										A.tournamentstam=0
										if(A&&E&&E.level>=150&&A.level>=150&&E.lastkill!=A.name)//A=Victim, E=Killer.
											if(A.level>E.level)//if A has higher level, than E, then E is awarded bonus KP for their kill
												var/diff=(A.level-E.level)*2
												if(diff>=250)
													E.killpoints+=diff
													A.killpoints-=diff
												else
													E.killpoints+=250
													A.killpoints-=250//if E is in an invasion, the base KP award is 1/3 A's level
											if(E.inhouse)
												E.killpoints+=(A.level/3)
												A.killpoints-=(A.level/3)//if E is not in an invasion, the KP award is equal to A's level
											else
												E.killpoints+=A.level
												A.killpoints-=A.level
										E.lastkill=A.name
										if(!E.ISshinigami&&!E.IShollow&&A.IShollow)
											if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
											else quincykilling+=1
										if(E.ISshinigami&&A.IShollow) shinigamikilling+=1
										A.hasclothes["hellbutterfly"]=0
										spawn() A.DeathTime()
										if(A.IShollow)
											if(E.z==1||E.z==4||E.z==11)
												E.basehollowkills+=1
												if(E.basehollowkills>=200)
													E.basehollowkills=0
													E.skillpoints+=2
										spawn(10) if(E) E.killed=0
										if(caughtby) caughtby = 0
										if(A.travelling)
											spawn(1800) if(A&&A.travelling) A.travelling=0
										A.loc=locate(8,193,8)
										src<<"To leave, just walk up to any wall."
										A.safe=1
										E.cantattack=0
										A.overlays-='sadocharge.dmi'
										A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
										A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
										A.overlays-='volcanicafire.dmi'
										A.momentum=1
										A.chargingblast=0
										if(A.hasBankai||A.isarrancar&&A.hasShikai) A.Stats2()
										if(A.strength>A.Mstrength) A.strength=A.Mstrength
										if(A.reiryoku>A.Mreiryoku) A.reiryoku=A.Mreiryoku
										if(A.stam>A.Mstam) A.stam=A.Mstam
										if(E.realplayer)
											if(E.in_team) E.distribute_exp(A.level,A.name,E.client)
											else E.exp+=A.level
											E.LevelUp()
										if(src&&A.ISquincy&&A.bowwield)
											A.overlays-='QuincyBow1H.dmi'
											A.overlays-='QuincyBow1D.dmi'
											A.overlays-='QuincyBow1V.dmi'
											A.overlays-='QuincyBow2H.dmi'
											A.overlays-='QuincyBow2D.dmi'
											A.overlays-='QuincyBow2V.dmi'
											A.overlays-='QuincyBow1H.dmi'
											A.overlays-='QuincyBow1D.dmi'
											A.overlays-='QuincyBow1V.dmi'
											A.overlays-='QuincyBow2H.dmi'
											A.overlays-='QuincyBow2D.dmi'
											A.overlays-='QuincyBow2V.dmi'
											A.bowwield=0
											A.icon_state=""
										if(A.hyouOUT)
											for(var/obj/shikai/HyourinmaruHead/L in world) if(L&&L.owner==src) del(L)
											for(var/obj/shikai/HyourinmaruTrail/L in world) if(L&&L.owner==src) del(L)
											A.hyouOUT=0
										if(A.bankaiout) for(var/obj/Bankai/L in world) if(L.owner==src) del(L)
										A.client.eye=A
										A.stam=A.Mstam
										A.doing=0
										A.strength=A.Mstrength
										if(!A.ISsado)
											for(var/obj/K in world) if(K.owner==A) del(K)
										E.killed=0
										E.cantattack=0
										if(holdinghougyoku=="[A.name]")
											var/obj/Hougyoku/H=new()
											if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
											if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
											if(hougyoku=="Earth") H.loc=locate(194,10,2)
											holdinghougyoku="None"
											world<<"<font color=white><font size=2>[A] has been killed, forcing the Hougyoku back into the hands of [hougyoku]."
										if(A.joinedctf)
											if(A.redflag)
												A.redflag=0
												A.overlays-='redflagtag.dmi'
												for(var/mob/N in players) if(N.realplayer)
													N<<output("<font color=yellow>[A] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
												for(var/obj/flag/FlagR/FR in world)
													FR.loc=A.loc
													FR.invisibility=0
											if(A.blueflag)
												A.blueflag=0
												A.overlays-='blueflagtag.dmi'
												for(var/mob/N in players) if(N.realplayer)
													N<<output("<font color=yellow>[A] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
												for(var/obj/flag/FlagB/FB in world)
													FB.loc=A.loc
													FB.invisibility=0
											spawn(900)if(A&&ctf&&A.joinedctf&&!ctfregis)
												A.stam=1
												A.stam+=round(A.Mstam/4)
												A.reiryoku+=round(A.Mreiryoku/4)
												A.fatigue-=25
												A.wound=0
												if(A.reiryoku>A.Mreiryoku)A.reiryoku=A.Mreiryoku
												if(A.fatigue<0)A.fatigue=0
												var/rx=1
												var/ry=1
												switch(rand(1,2))
													if(1)
														rx=rand(59,128)
														ry=rand(176,194)
													if(2)
														rx=rand(62,131)
														ry=rand(138,157)
												A.loc=locate(rx,ry,10)
										A.lasthit=null
										E.LevelUp()
										A.knockedout=0
										A.Frozen=0
										spawn() A.Regeneration()
										A.chargingblast=0
										world<<"<font color=red><b>[src] has been killed by [M]"
									else
										E.killed=0
										return
								else
									E.killed=0
									return
							else
								E.killed=0
								return
						else
							E.killed=0
							return
					else if(!A.knockedout)
						if(A.isvaizard&&A.level>=400&&!A.inhalfmask&&(!A.Lmask||A.mask==6))
							switch(rand(1,6)) if(1)
								view(src)<<"[src] starts to lose control of himself!"
								switch(rand(1,2))
									if(1) A.overlays+='Vaizard maskhalf.dmi'
									if(2) A.overlays+='ichigomaskhalf.dmi'
								A.encounter+=1
								A.inhalfmask=1
								E.cantattack=0
								A.stam+=round(A.Mstam/5)
								A.Move_Delay=2
								spawn(600) if(src)
									A.overlays-='ichigomaskhalf.dmi'
									A.overlays-='ichigomaskhalf.dmi'
									A.overlays-='Vaizard maskhalf.dmi'
									A.overlays-='Vaizard maskhalf.dmi'
									A.inhalfmask=0
								return
						if(A.ISshinigami&&!A.representative&&E.ISshinigami&&!E.representative&&A.z==3&&E.z==3)
							E.killed=0
							E<<"You cannot kill a comrade Shinigami in the confines of your home base."
							return
						for(var/mob/S in view()) if(S.realplayer&&S in players&&A.invisibility&&S.see_invisible) S<<"[A] is knocked out!"
						A.knockedout=1
						if(E.client&&A.insantaevent==2)
							E.stam=0
							E.insantaevent=0
							E.Death(A)
							E<<"You've been knocked out for knocking out one of your team mates."
						A.lasthit=E.name
						A.overlays-='sadocharge.dmi'
						A.overlays-='volcanicafire.dmi'
						E.cantattack=0
						A.Frozen=1
						if(holdinghougyoku=="[A.name]")
							var/obj/Hougyoku/H=new()
							if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
							if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
							if(hougyoku=="Earth") H.loc=locate(194,10,2)
							holdinghougyoku="None"
							world<<"<font color=white><font size=2>[A] has been knocked out, forcing the Hougyoku back into the hands of [hougyoku]."
						if(A.joinedctf)
							if(A.redflag)
								A.redflag=0
								A.overlays-='redflagtag.dmi'
								for(var/mob/N in players) if(N.realplayer)
									N<<output("<font color=yellow>[A] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
								for(var/obj/flag/FlagR/FR in world)
									FR.loc=A.loc
									FR.invisibility=0
							if(A.blueflag)
								A.blueflag=0
								A.overlays-='blueflagtag.dmi'
								for(var/mob/N in players) if(N.realplayer)
									N<<output("<font color=yellow>[A] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
								for(var/obj/flag/FlagB/FB in world)
									FB.loc=A.loc
									FB.invisibility=0
							spawn(900)if(A&&ctf&&A.joinedctf&&!ctfregis)
								A.stam=1
								A.stam+=round(A.Mstam/4)
								A.reiryoku+=round(A.Mreiryoku/4)
								A.fatigue-=25
								A.wound=0
								if(A.reiryoku>A.Mreiryoku)A.reiryoku=A.Mreiryoku
								if(A.fatigue<0)A.fatigue=0
								var/rx=1
								var/ry=1
								switch(rand(1,2))
									if(1)
										rx=rand(59,128)
										ry=rand(176,194)
									if(2)
										rx=rand(62,131)
										ry=rand(138,157)
								A.loc=locate(rx,ry,10)
						E.killed=0
						if(tournament)
							if(E==(combatant1||combatant3)&&A==combatant2)
								for(var/mob/T in players) if(T.realplayer)
									T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
									if(T.watching&&T.client.eye==A)
										T<<"Automatically switching view from [A] to [E]."
										T.client.eye=E
										T.client.perspective=EYE_PERSPECTIVE
								for(var/mob/C in tournamentfighters) if(C&&A&&C==A)
									tournamentfighters-=C
									break
								for(var/mob/C in tournamentfighters2) if(C&&A&&C==A)
									tournamentfighters2-=C
									break
								var/listcount1=0
								var/listcount2=0
								for(var/mob/H in tournamentfighters) listcount1++
								for(var/mob/H in tournamentfighters2) listcount2++
								if(listcount1<=0&&listcount2>=1) workingonlist=2
								if(listcount2<=0&&listcount1>=1) workingonlist=1
								E.loc=locate(171,37,7)
								E.safe=1
								A.loc=locate(8,193,8)
								A.intournament=0
								A.infight=0
								loserdelcared=1
							if(A==(combatant1||combatant3)&&E==combatant2)
								for(var/mob/C in tournamentfighters) if(C&&A&&C==A)
									tournamentfighters-=C
									break
								for(var/mob/C in tournamentfighters2) if(C&&A&&C==A)
									tournamentfighters2-=C
									break
								E.loc=locate(171,37,7)
								var/listcount1=0
								var/listcount2=0
								for(var/mob/H in tournamentfighters) listcount1++
								for(var/mob/H in tournamentfighters2) listcount2++
								if(listcount1<=0&&listcount2>=1) workingonlist=2
								if(listcount2<=0&&listcount1>=1) workingonlist=1
								A.intournament=0
								A.loc=locate(8,193,8)
								E.safe=1
								A.infight=0
								for(var/mob/T in players) if(T.realplayer)
									T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
									if(T.watching&&T.client.eye==A)
										T<<"Automatically switching view from [A] to [E]."
										T.client.eye=E
										T.client.perspective=EYE_PERSPECTIVE
								loserdelcared=1
						A.doing=1
						A.tournamentstam=0
						A.chargingblast=0
						A.stam=0
						A.kesshundoing=0
						A.overlays-='yumiover.dmi'
						A.overlays-='yumiover.dmi'
						A.overlays+='ko.dmi'
						if(A.ISinoue&&A.bloodmistU)
							for(var/mob/orihime/trilink/K in A.fairies) if(K&&K.owner==A) del(K)
							for(var/obj/fairies/Fairy2/F2 in A.fairies) if(F2&&F2.owner==A) F2.invisibility=0
							for(var/obj/fairies/Fairy3/F3 in A.fairies) if(F3&&F3.owner==A) F3.invisibility=0
							for(var/obj/fairies/Fairy5/F5 in A.fairies) if(F5&&F5.owner==A) F5.invisibility=0
							A.bloodmistU=0
							A<<"You stop Santen Kesshun."
							A.kesshundoing=0
						spawn(900) if(A.knockedout)
							A.doing=0
							A.overlays-='ko.dmi'
							A.Frozen=0
							if(A.wound>=100) A.wound=99
							spawn() A.Regeneration()
							A.knockedout=0
				else if(!E.killed&&E.enemynpc)
					if(A.temphollow&&A.IShollow&&E.shinigaminpc)
						if(A.playerbase=="White") A.icon='DEAD Base.dmi'
						if(A.playerbase=="Tan") A.icon='DEAD Base Tan.dmi'
						if(A.playerbase=="Black") A.icon='DEAD Base Black.dmi'
						A.died=1
						A.IShollow=0
						A.temphollow=0
						A.Position="Human"
						A.Lgarganta=0
						A.verbs-=/mob/hollow/verb/World_Go_To
					if(A.inguild==3||A.inguild==4)
						var/count4GO=0
						if(A.inguild==4)
							for(var/mob/GO in players) if(GO.inguild==3&&GO.guildname==A.guildname&&GO.inhouse==A.inhouse)
								count4GO++
						if(!count4GO)
							if(GH1Raiders=="[A.guildname]")
								for(var/guild/x in guilds) if(x.name==E.guildname)
									x.defends++
									break
								txt1="defended"
								PurgeGH1()
							if(GH2Raiders=="[A.guildname]")
								for(var/guild/x in guilds) if(x.name==E.guildname)
									x.defends++
									break
								txt2="defended"
								PurgeGH2()
							if(GH3Raiders=="[A.guildname]")
								for(var/guild/x in guilds) if(x.name==E.guildname)
									x.defends++
									break
								txt3="defended"
								PurgeGH3()
					A.askedresolve=0
					A.inlasnoches=0
					A.bloodsplat()
					if(E.client&&A.insantaevent==2)
						E.stam=0
						E.insantaevent=0
						E.Death(A)
						E<<"You've been knocked out for knocking out one of your team mates."
					A.overlays-='yumiover.dmi'
					A.ininvasion=0
					A.insantaevent=0
					if(A.hitsanta) A.hitsanta=0
					A.defender=0
					A.wound=0
					A.overlays-='yumiover.dmi'
					A.chargingblast=0
					A.inhouse=0
					A.overlays-='yumiover.dmi'
					A.overlays-='yumiover.dmi'
					A.overlays-='sadocharge.dmi'
					if(tournament)
						if(E==(combatant1||combatant3)&&A==combatant2)
							for(var/mob/T in players) if(T.realplayer)
								T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
								if(T.watching&&T.client.eye==A)
									T<<"Automatically switching view from [A] to [E]."
									T.client.eye=E
									T.client.perspective=EYE_PERSPECTIVE
							for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
							for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
							var/listcount1=0
							var/listcount2=0
							for(var/mob/H in tournamentfighters) listcount1++
							for(var/mob/H in tournamentfighters2) listcount2++
							if(listcount1<=0&&listcount2>=1) workingonlist=2
							if(listcount2<=0&&listcount1>=1) workingonlist=1
							E.loc=locate(171,37,7)
							E.safe=1
							A.loc=locate(8,193,8)
							A.intournament=0
							A.infight=0
							loserdelcared=1
						if(A==(combatant1||combatant3)&&E==combatant2)
							for(var/mob/C in tournamentfighters) if(C&&A&&C==A) tournamentfighters-=C
							for(var/mob/C in tournamentfighters2) if(C&&A&&C==A) tournamentfighters2-=C
							E.loc=locate(171,37,7)
							var/listcount1=0
							var/listcount2=0
							for(var/mob/H in tournamentfighters) listcount1++
							for(var/mob/H in tournamentfighters2) listcount2++
							if(listcount1<=0&&listcount2>=1) workingonlist=2
							if(listcount2<=0&&listcount1>=1) workingonlist=1
							A.intournament=0
							A.loc=locate(8,193,8)
							E.safe=1
							A.infight=0
							for(var/mob/T in players) if(T.realplayer)
								T<<output("</b><font color=green size=2>[A] has lost.", "eventoutput.eventoutput")
								if(T.watching&&T.client.eye==A)
									T<<"Automatically switching view from [A] to [E]."
									T.client.eye=E
									T.client.perspective=EYE_PERSPECTIVE
							loserdelcared=1
					E.flash()
					A.stam=0
					A.overlays-='ko.dmi'
					E.killed=0
					A.hasclothes["hellbutterfly"]=0
					A.overlays-=image('redtag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
					A.overlays-=image('bluetag.dmi',icon_state="[A.level>=1400?"god":"normal"]")
					A.lasthit=null
					A.tournamentstam=0
					A.kesshundoing=0
					spawn() A.DeathTime()
					if(caughtby) caughtby = 0
					A.loc=locate(8,193,8)
					src<<"To leave, just walk up to any wall."
					A.safe=1
					E.cantattack=0
					if(A.travelling)
						spawn(1800) if(A&&A.travelling) A.travelling=0
					A.momentum=1
					if(holdinghougyoku=="[A.name]")
						var/obj/Hougyoku/H=new()
						if(hougyoku=="Seireitei") H.loc=locate(100,66,8)
						if(hougyoku=="HuecoMundo") H.loc=locate(83,180,8)
						if(hougyoku=="Earth") H.loc=locate(194,10,2)
						holdinghougyoku="None"
						world<<"<font color=white><font size=2>[A] has been killed, forcing the Hougyoku back into the hands of [hougyoku]."
					if(A.joinedctf)
						if(A.redflag)
							A.redflag=0
							A.overlays-='redflagtag.dmi'
							for(var/mob/N in players) if(N.realplayer)
								N<<output("<font color=yellow>[A] has dropped the <font color=red>Red Flag<font color=yellow>.", "eventoutput.eventoutput")
							for(var/obj/flag/FlagR/FR in world)
								FR.loc=A.loc
								FR.invisibility=0
						if(A.blueflag)
							A.blueflag=0
							A.overlays-='blueflagtag.dmi'
							for(var/mob/N in players) if(N.realplayer)
								N<<output("<font color=yellow>[A] has dropped the <font color=blue>Blue Flag<font color=yellow>.", "eventoutput.eventoutput")
							for(var/obj/flag/FlagB/FB in world)
								FB.loc=A.loc
								FB.invisibility=0
						spawn(900)if(A&&ctf&&A.joinedctf&&!ctfregis)
							A.stam=1
							A.stam+=round(A.Mstam/4)
							A.reiryoku+=round(A.Mreiryoku/4)
							A.fatigue-=25
							A.wound=0
							if(A.reiryoku>A.Mreiryoku)A.reiryoku=A.Mreiryoku
							if(A.fatigue<0)A.fatigue=0
							var/rx=1
							var/ry=1
							switch(rand(1,2))
								if(1)
									rx=rand(59,128)
									ry=rand(176,194)
								if(2)
									rx=rand(62,131)
									ry=rand(138,157)
							A.loc=locate(rx,ry,10)
					if(A.hasBankai||A.isarrancar&&A.hasShikai) A.Stats2()
					if(A.strength>A.Mstrength) A.strength=A.Mstrength
					if(A.reiryoku>A.Mreiryoku) A.reiatsu=A.Mreiryoku
					if(A.stam>A.Mstam) A.stam=A.Mstam
					if(E.realplayer)
						if(E.in_team) E.distribute_exp(A.level,A.name,E.client)
						else E.exp+=A.level
						E.LevelUp()
					if(src&&A.ISquincy&&A.bowwield)
						A.overlays-='QuincyBow1H.dmi'
						A.overlays-='QuincyBow1D.dmi'
						A.overlays-='QuincyBow1V.dmi'
						A.overlays-='QuincyBow2H.dmi'
						A.overlays-='QuincyBow2D.dmi'
						A.overlays-='QuincyBow2V.dmi'
						A.overlays-='QuincyBow1H.dmi'
						A.overlays-='QuincyBow1D.dmi'
						A.overlays-='QuincyBow1V.dmi'
						A.overlays-='QuincyBow2H.dmi'
						A.overlays-='QuincyBow2D.dmi'
						A.overlays-='QuincyBow2V.dmi'
						A.bowwield=0
						A.icon_state=""
					if(A.hyouOUT)
						for(var/obj/shikai/HyourinmaruHead/L in world) if(L&&L.owner==src) del(L)
						for(var/obj/shikai/HyourinmaruTrail/L in world) if(L&&L.owner==src) del(L)
						A.hyouOUT=0
					if(A.bankaiout) for(var/obj/Bankai/L in world) if(L.owner==src) del(L)
					A.client.eye=A
					A.stam=A.Mstam
					A.doing=0
					A.strength=A.Mstrength
					if(!E.ISshinigami&&!E.IShollow&&A.IShollow)
						if(hougyoku=="Earth"&&prob(30)) quincykilling+=2
						else quincykilling+=1
					if(E.ISshinigami&&A.IShollow) shinigamikilling+=1
					if(A.IShollow)
						if(E.z==1||E.z==4||E.z==11)
							E.basehollowkills+=1
							if(E.basehollowkills>=200)
								E.basehollowkills=0
								E.skillpoints+=2
					E.cantattack=0
					E.LevelUp()
					A.knockedout=0
					A.chargingblast=0
					A.Frozen=0
					spawn() A.Regeneration()
					world<<"<font color=red><b>[src] has been killed by [M]"
	else if(src) A.stam=A.Mstam
mob/proc
	drainflick()
		if(!src.draining)
			src.draining=1
			var/obj/drain/E=new()
			E.loc=src.loc
			flick("drain",E)
			sleep(10)
			if(src) src.draining=0
	gainflick()
		if(!src.gaining)
			src.gaining=1
			var/obj/drain/E=new()
			E.loc=src.loc
			flick("gain",E)
			sleep(10)
			if(src) src.gaining=0
	PhysicalHit()
		var/obj/physical/E=new()
		E.loc=src.loc
		switch(rand(1,2))
			if(1)flick("physical",E)
			if(2)flick("physical2",E)
	SliceHit()
		var/obj/physical/E=new()
		E.loc=src.loc
		if(src.ukitake||src.shunsui) flick("doubleslice",E)
		else flick("slice",E)
	LvlUp()
		spawn()
			var/obj/lvlup/E=new()
			E.loc=src.loc
			flick("flick",E)
		spawn()
			var/obj/lvlup/E=new()
			E.loc=src.loc
			flick("flick2",E)
obj
	drain
		icon='reidrain.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(6) del(src)
	lvlup
		icon='d42.dmi'
		name=""
		layer=5
		New()
			..()
			spawn(60) del(src)
	physical
		icon='hitovers.dmi'
		name=""
		layer=5
		New()
			..()
			src.pixel_y=rand(-10,10)
			src.pixel_x=rand(-8,8)
			spawn(6) del(src)
	slash
		icon='slash.dmi'
		layer=5
		New()
			..()
			if(prob(50)) flick("1",src)
			else flick("2",src)
			spawn(5) del(src)
mob/standard/verb/DualSpar()
	set name="Dual Sparring"
	set hidden=1
obj/densify
	icon='logbarrier.dmi'
	density=1
obj/tourn
	denseconfig1
		density=0
	denseconfig2
		density=0
	denseconfig3
		density=0
	denseconfig4
		density=0
	denseconfig5
		density=0
turf/jailcellwall
	icon='logbarrier.dmi'
	density=1
	name=""
obj/jailcelldoor
	density=1
	locked=1
	verb
		Lock_Or_Unlock_Door()
			set src in oview(1)
			set category=null
			if(!usr.captain)
				if(usr.gm)
					if(src.locked)
						src.locked=0
						for(var/mob/M in players) if(M.captain||M.gm) M<<"<font color=green><font size=3>A jail cell has been opened."
					else
						src.locked=1
						for(var/mob/M in players) if(M.captain||M.gm) M<<"<font color=green><font size=3>A jail cell has been locked."
				else
					usr<<"Only a captain can unlock/lock the jail cell door."
					return
			else
				if(src.locked)
					src.locked=0
					for(var/mob/M in players) if(M.captain||M.gm) M<<"<font color=green><font size=3>A jail cell has been opened."
				else
					src.locked=1
					for(var/mob/M in players) if(M.captain||M.gm) M<<"<font color=green><font size=3>A jail cell has been locked."
		Leave_Or_Enter_Cell()
			set src in oview(1)
			set category=null
			if(src.locked)
				usr<<"The cell is locked."
				return
			else usr.loc=src.loc
mob/standard/verb
	Reiatsu_Train()
		set hidden=1
		return
		if(usr.reiatsutraining)
			usr.cantrainrei=1
			usr.reiatsutraining=0
			usr.reinorth=0
			usr.reisouth=0
			usr.reiwest=0
			usr.reieast=0
			usr.reitrainentered=0
			usr.overlays-='reiatsutrain.dmi'
			usr.overlays-='reiatsutrain.dmi'
			usr.icon_state=""
			sleep(40)
			usr.cantrainrei=0
			return
		if(usr.knockedout||!usr.cansave) return
		if(usr.Mreiatsu>=usr.reicap)
			usr<<"Your reiatsu cannot raise anymore with this means of training! EPU and using your techniques are the alternatives!"
			return
		if(usr.bloodmistU) return
		if(usr.inshikai||usr.inbankai||usr.inrelease)
			usr<<"Not while in a released state."
			return
		if(usr.wieldingsword)
			usr<<"Not while wielding your sword."
			return
		if(usr.cantrainrei)
			usr<<"Wait the delay."
			return
		if(usr.allowedtogo)
			usr<<"Wait until you leave the death box."
			return
		if(usr.bowwield)
			usr<<"Cannot train while holding the bow."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.goingbankai) return
		if(usr.trainingcool) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.logtraining) return
		if(usr.resting) return
		if(!usr.reiatsutraining)
			usr.reiatsutraining=1
			usr.icon_state="Rest"
			usr.overlays+='reiatsutrain.dmi'
			var/icon/reiarrow='reidir.dmi'
			while(usr.reiatsutraining)
				if(usr.reiryoku<=0||usr.fatigue>=100)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					usr.cantrainrei=1
					if(usr.fatigue>=100) usr<<"You are fatigued!"
					else usr.<<"You have run out of reiatsu!"
					usr.reiatsutraining=0
					usr.overlays-='reiatsutrain.dmi'
					usr.icon_state=""
					spawn(40) usr.cantrainrei=0
					break
				else
					usr.reitrainentered=0
					usr.reinorth=0
					usr.reisouth=0
					usr.reiwest=0
					usr.reieast=0
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					var/space=pick(" ","  ","   ","    ")
					switch(rand(1,4))
						if(1)
							usr.reinorth=1
							usr<<"[space]<IMG CLASS=icon SRC=\ref[reiarrow] ICONSTATE='north'>"
						if(2)
							usr.reisouth=1
							usr<<"[space]<IMG CLASS=icon SRC=\ref[reiarrow] ICONSTATE='south'>"
						if(3)
							usr.reiwest=1
							usr<<"[space]<IMG CLASS=icon SRC=\ref[reiarrow] ICONSTATE='west'>"
						if(4)
							usr.reieast=1
							usr<<"[space]<IMG CLASS=icon SRC=\ref[reiarrow] ICONSTATE='east'>"
				sleep(10)
	Rest()
		set category=null
		if(usr.strength<usr.Mstrength) usr.strength=usr.Mstrength
		if(usr.inrelease||usr.inreleasediablo||usr.healingperson||usr.pilldelay==2||usr.inshunkou||usr.roaring||usr.animating||usr.Frozen) return
		if(usr.reiatsutraining) return
		if(usr.inscatter)
			for(var/obj/shikai/byakuya/K in usr.petals) if(K.owner==usr) del(K)
			usr.inscatter=0
			return
		if(usr.bowwield)
			usr<<"Cannot rest while holding the bow."
			return
		if(usr.releasingreiatsu||usr.surpressing) return
		if(usr.goingshikai||usr.inshikai||usr.goingbankai||usr.inbankai) return
		if(usr.shadowsparring)
			usr<<"Can't rest while in Shadow Sparring."
			return
		if(usr.wieldingsword)
			usr<<"Not while wielding your Zanpakutou."
			return
		if(usr.logtraining)
			usr<<"Can't rest while the training is initiated."
			return
		if(usr.resting)
			usr<<"You are already resting."
			return
		if(usr.knockedout)
			usr<<"You're knocked out."
			return
		if(usr.fatigue>=25)
			usr<<"You begin to Rest."
			usr.resting=1
			usr.Frozen = 1
			sleep(50)
			usr.Savemob()
			usr.beingfollowed=0
			usr.momentum=1
			if(usr.hasBankai||usr.isarrancar&&usr.hasShikai)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.overlays-='HihiouZabimaru.dmi'
			usr.overlays-='HihiouZabimaru.dmi'
			usr.overlays-='HihiouZabimaru.dmi'
			usr.doing=1
			usr.cantrain=1
			if(usr) usr.cantattack=0
			usr.canrest=0
			if(usr.strength<=0) usr.strength=0
			if(usr.reiryoku<=0) usr.reiatsu=0
			if(usr.stam<=0) usr.stam=0
			usr.icon_state = "Rest"
			spawn()usr.rest()
		else usr<<"You can only rest when over 25% fatigue."
mob/proc/rest()
	if(!src.canrest)
		while(1)
			if(src.resting&&src.fatigue>1)
				src.fatigue-=rand(2,5)
				if(src.fatigue<=0) src.fatigue=0
				if(src.reiryoku<0) src.reiryoku=1
				src.reiryoku+=rand(2,10)
				if(src.reiryoku>=src.Mreiryoku) src.reiryoku=src.Mreiryoku
				if(src.strength<src.Mstrength) src.strength=src.Mstrength
				if(src.defense<src.Mdefense) src.defense=src.Mdefense
				if(src.reiatsu<src.Mreiatsu) src.reiatsu=src.Mreiatsu
				if(src.viewstat!=5&&!src.statdly) src.Stats2()
				if(src.fatigue<=0)
					src.resting = 0
					src.Frozen = 0
					src.fatigue=0
					if(src.wound>=1&&src.wound<10) src.wound=0
					else if(src.wound>=10) src.wound-=10
					if(src.viewstat!=5&&!src.statdly) src.Stats2()
					src.canrest=1
					src.icon_state = ""
					src.doing=0
					break
				if(src.knockedout)
					src.resting = 0
					src.canrest=1
					src.icon_state = ""
					src.doing=1
					break
				sleep(15)
			else
				src.resting = 0
				src.Frozen = 0
				if(src.wound>=1&&src.wound<10) src.wound=0
				else if(src.wound>=10) src.wound-=10
				src.icon_state = ""
				src.doing=0
				if(src.stam>src.Mstam) src.stam=src.Mstam
				if(src.reiryoku>=src.Mreiryoku) src.reiryoku=src.Mreiryoku
				if(src.strength<src.Mstrength) src.strength=src.Mstrength
				if(src.defense<src.Mdefense) src.defense=src.Mdefense
				if(src.reiatsu<src.Mreiatsu) src.reiatsu=src.Mreiatsu
				if(src.fatigue>=0) src.fatigue=0
				src.canrest=1
				break
	else return
turf/proc/explode()
	var/count=0
	for(var/obj/craterthing/A in src) count++
	for(var/obj/craterthing2/A in src) count++
	var/obj/explode/E=new()
	if(src.invisibility) E.invisibility=1
	E.loc=src
	flick("plode",E)
	if(!count)
		var/obj/craterthing/C=new()
		C.loc=src
obj
	explode
		icon='explosion.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(6) del(src)
	wolf_explode
		icon='wolfexplosion.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(5) del(src)
	qexplode
		icon='qhit.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(15) del(src)
	qexplode2
		icon='volcore.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(9) del(src)
	craterthing
		name=""
		icon='crater.dmi'
		New()
			..()
			spawn(500) del(src)
	craterthing2
		name=""
		icon='crater.dmi'
		New()
			..()
			spawn(1800) del(src)
	craterthing3
		name=""
		icon='crater.dmi'
	cracks
		name=""
		icon='cracks.dmi'
		New()
			..()
			spawn(500) del(src)
	blooddripright
		icon='blood.dmi'
		name=""
		New()
			..()
			spawn(500) del(src)
	blooddripleft
		icon='blood2.dmi'
		name=""
		New()
			..()
			spawn(500) del(src)
	bloodsprayright
		icon='blood3.dmi'
		name=""
		New()
			..()
			spawn(500) del(src)
	bloodsprayleft
		icon='blood4.dmi'
		name=""
		New()
			..()
			spawn(500) del(src)
	bloodsplat
		icon='blood5.dmi'
		name=""
		New()
			..()
			spawn(500) del(src)
	flash
		icon='flash.dmi'
		name=""
		layer=9999
		New()
			..()
			spawn(17) del(src)
	densify
		icon='logbarrier.dmi'
		density=1
	frozen
		icon='frozenblast.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(33) del(src)
	frozen2
		icon='frozenblast.dmi'
		name=""
		layer=99999
		New()
			..()
			spawn(75) if(src) del(src)
	parry
		icon='hitovers.dmi'
		name=""
		layer=9999
		New()
			..()
			spawn(4) del(src)
	digwooden
		icon='shovelwooden.dmi'
		name=""
		layer=9999
		New()
			..()
			spawn(8) del(src)
	digmetal
		icon='shovelmetal.dmi'
		name=""
		layer=9999
		New()
			..()
			spawn(8) del(src)
	hakuren1
		icon='rukia1.dmi'
		name=""
		New()
			..()
			spawn(7) del(src)
	hakuren2
		icon='rukia1.dmi'
		name=""
		New()
			..()
			spawn(7) del(src)
	proc/explode()
		var/count=0
		for(var/obj/craterthing/A in src.loc) count++
		for(var/obj/craterthing2/A in src.loc) count++
		if(!count)
			var/obj/explode/E=new()
			E.loc=src.loc
			E.pixel_y=rand(-12,12)
			E.pixel_x=rand(-12,12)
			flick("plode",E)
			var/obj/explode/E1=new()
			E1.loc=src.loc
			E1.pixel_y=rand(-12,12)
			E1.pixel_x=rand(-12,12)
			flick("plode",E1)
			var/obj/explode/E2=new()
			E2.loc=src.loc
			E2.pixel_y=rand(-12,12)
			E2.pixel_x=rand(-12,12)
			flick("plode",E2)
			var/obj/craterthing/C=new()
			C.loc=src.loc
	proc/wolfexplode()
		var/count=0
		for(var/obj/craterthing/A in src.loc) count++
		var/obj/wolf_explode/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("explode",E)
		if(!count)
			var/obj/craterthing/C=new()
			C.loc=src.loc
mob
	proc/hakurenhit()
		var/obj/frozen/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("flick",E)
	proc/ethereffect()
		var/obj/frozen2/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("flick2",E)
	proc/hakureneffect()
		src.icon_state="Sword Stance"
		var/obj/hakuren1/E=new()
		var/obj/hakuren2/F=new()
		F.loc=src.loc
		E.loc=src.loc
		E.dir=src.dir
		F.dir=src.dir
		if(src.dir==NORTH)
			E.y+=1
			E.x-=1
			F.y+=1
			F.x+=1
		if(src.dir==SOUTH)
			E.y-=1
			E.x-=1
			F.y-=1
			F.x+=1
		if(src.dir==WEST)
			E.x-=1
			F.x-=1
			E.y+=1
			F.y-=1
		if(src.dir==EAST)
			E.x+=1
			F.x+=1
			E.y+=1
			F.y-=1
		if(src.invisibility) E.invisibility=1
		if(src.invisibility) F.invisibility=1
		flick("rightntop",E)
		flick("leftnbottom",F)
		spawn(20) src.icon_state=null
	proc/explode()
		var/count=0
		for(var/obj/craterthing/A in src.loc) count++
		for(var/obj/craterthing2/A in src.loc) count++
		var/obj/explode/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("plode",E)
		if(!count)
			var/obj/craterthing/C=new()
			C.loc=src.loc
	proc/quincyhit()
		var/obj/qexplode/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("hit",E)
	proc/quincyhit2()
		var/obj/qexplode2/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("impact",E)
	proc/blooddripright()
		var/obj/blooddripright/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("1",E)
	proc/blooddripleft()
		var/obj/blooddripleft/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("1",E)
	proc/bloodsprayright()
		var/obj/bloodsprayright/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("1",E)
	proc/bloodsprayleft()
		var/obj/bloodsprayleft/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("1",E)
	proc/bloodsplat()
		var/obj/bloodsplat/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
		flick("1",E)
	proc/flash()
		var/obj/flash/E=new()
		if(src.invisibility) E.invisibility=1
		E.loc=src.loc
	proc/parry()
		var/obj/parry/E=new()
		E.loc=src.loc
		flick("parry",E)
	proc/digwooden()
		var/obj/digwooden/E=new()
		E.loc=src.loc
		flick("Sword Slash2",E)
	proc/digmetal()
		var/obj/digmetal/E=new()
		E.loc=src.loc
		flick("Sword Slash2",E)
turf/proc/destroy()
	var/obj/explode/E=new()
	E.loc=src.loc
	flick("plode",E)
	var/obj/cracks/C=new()
	switch(rand(1,6))
		if(1) C.icon_state="1"
		if(2) C.icon_state="2"
		if(3) C.icon_state="3"
		if(4) C.icon_state="4"
		if(5) C.icon_state="5"
		if(6) C.icon_state="6"
	C.loc=src.loc
obj
	Post
		icon='log.dmi'
		icon_state=""
		NV=""
		density=1
		layer=99999999999999999
		verb
			Hit()
				set src in oview(1)
				set category="Training"
				if(usr.knockedout) return
				if(usr.bowwield)
					usr<<"Cannot train while holding the bow."
					return
				if(usr.fatigue>=100)
					var/randomtext=rand(1,10000)
					var/spacer=pick(" ","  ","   ","    ","     ","      ","       ","        ","         ","          ")
					usr<<"[spacer]You are fatigued([randomtext])."
					return
				if(usr.goingbankai||usr.inbankai||usr.inrelease||usr.inbankai||usr.inshikai||usr.finalform) return
				if(usr.trainingcool)
					usr<<"Theres a rest between post shut-offs, wait."
					return
				if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
				if(src.beingused&&src.hituser!=usr)
					usr<<"You cannot use it without being the one to initiate it."
					return
				if(usr.resting) return
				if(usr.cantrain)
					if(src.hituser==usr)
						for(var/obj/Post/L in get_step(usr,usr.dir))
							if(src.hitplace=="SOUTH")
								if(src in get_step(usr,NORTH))
									if(src)
										usr.cantrain=0
										flick("punch",usr)
										usr.fatigue+=rand(1,2)
										usr.random=rand(1,3)
										usr.exp+=rand(0,7)
										spawn() usr.LevelUp()
										if(usr.random==1)
											src.icon_state="n"
											src.hitplace="NORTH"
										if(usr.random==2)
											src.icon_state="w"
											src.hitplace="WEST"
										if(usr.random==3)
											src.icon_state="e"
											src.hitplace="EAST"
										if(usr) usr.cantrain=1
										usr.LevelUp()
										return
								else
									usr<<"You have hit the wrong side!"
									usr<<"You stop training."
									src.beingused=0
									flick("punch",usr)
									src.hituser=null
									usr.logtraining=0
									src.icon_state=""
									usr.cantrain=1
									src.hitplace=""
									src.icon='log.dmi'
									src.overlays=0
									for(var/obj/densify/D in world) if(D&&D.owner==usr) del(D)
									usr.trainingcool=1
									sleep(60)
									if(usr) usr.trainingcool=0
									return
							if(src.hitplace=="NORTH")
								if(src in get_step(usr,SOUTH))
									if(src)
										if(usr.newguy&&!usr.trainlearn)
											usr.trainlearn=1
											usr<<"Your short tutorial is finished! It's now up to you to learn the rest using the forums and whatever guides the game's players may prove to be, don't be stupid! This is a roleplaying game and most actions require a legitamate Roleplaying reason, if you don't know how to roleplay or don't know what it is, look it up on the forums, roleplaying is fun when everyone does it, and this is going to strive to become more strict to enforce roleplaying rules."
											usr<<"~Read the NEW rules at our forums by clicking <a href=http://bln.flagrun.net>here</a>. And welcome to Bleach: Las Noches~"
										usr.cantrain=0
										usr.fatigue+=rand(1,2)
										usr.random=rand(1,3)
										usr.exp+=rand(0,7)
										spawn() usr.LevelUp()
										flick("punch",usr)
										if(usr.random==1)
											src.icon_state="s"
											src.hitplace="SOUTH"
										if(usr.random==2)
											src.icon_state="w"
											src.hitplace="WEST"
										if(usr.random==3)
											src.icon_state="e"
											src.hitplace="EAST"
										usr.LevelUp()
										if(usr) usr.cantrain=1
										return
								else
									usr<<"You have hit the wrong side!"
									usr<<"You stop training."
									src.beingused=0
									src.hituser=null
									usr.logtraining=0
									src.icon_state=""
									src.hitplace=""
									src.overlays=0
									flick("punch",usr)
									src.icon='log.dmi'
									usr.cantrain=1
									for(var/obj/densify/D in world) if(D&&D.owner==usr) del(D)
									usr.trainingcool=1
									sleep(60)
									if(usr) usr.trainingcool=0
									return
							if(src.hitplace=="EAST")
								if(src in get_step(usr,WEST))
									if(src)
										usr.cantrain=0
										usr.fatigue+=rand(1,2)
										usr.random=rand(1,3)
										usr.exp+=rand(0,7)
										spawn() usr.LevelUp()
										flick("punch",usr)
										if(usr.random==1)
											src.icon_state="s"
											src.hitplace="SOUTH"
										if(usr.random==2)
											src.icon_state="n"
											src.hitplace="NORTH"
										if(usr.random==3)
											src.icon_state="w"
											src.hitplace="WEST"
										if(usr) usr.cantrain=1
										usr.LevelUp()
										return
								else
									usr<<"You have hit the wrong side!"
									usr<<"You stop training."
									src.beingused=0
									src.hituser=null
									usr.logtraining=0
									src.icon_state=""
									src.icon='log.dmi'
									src.overlays=0
									flick("punch",usr)
									src.hitplace=""
									usr.cantrain=1
									for(var/obj/densify/D in world) if(D&&D.owner==usr) del(D)
									usr.trainingcool=1
									sleep(60)
									if(usr) usr.trainingcool=0
									return
							if(src.hitplace=="WEST")
								if(src in get_step(usr,EAST))
									if(src)
										usr.cantrain=0
										usr.fatigue+=rand(1,2)
										usr.random=rand(1,3)
										usr.exp+=rand(0,7)
										flick("punch",usr)
										spawn() usr.LevelUp()
										if(usr.random==1)
											src.icon_state="s"
											src.hitplace="SOUTH"
										if(usr.random==2)
											src.icon_state="n"
											src.hitplace="NORTH"
										if(usr.random==3)
											src.icon_state="e"
											src.hitplace="EAST"
										if(usr) usr.cantrain=1
										usr.LevelUp()
										return
								else
									usr<<"You have hit the wrong side!"
									usr<<"You stop training."
									src.beingused=0
									src.hituser=null
									usr.logtraining=0
									flick("punch",usr)
									src.icon='log.dmi'
									src.overlays=0
									src.icon_state=""
									src.hitplace=""
									usr.cantrain=1
									for(var/obj/densify/D in world) if(D&&D.owner==usr) del(D)
									usr.trainingcool=1
									sleep(60)
									if(usr) usr.trainingcool=0
									return

			Initiate_Training_Sequence(obj/O in get_step(usr,usr.dir))
				set src in oview(1)
				set category="Training"
				if(usr.knockedout) return
				if(usr.shadowsparring||usr.reiatsutraining||usr.inrelease||usr.inbankai||usr.inshikai||usr.finalform) return
				if(usr.reiatsutraining) return
				if(usr.bowwield)
					usr<<"Cannot train while holding the bow."
					return
				src.icon_state=""
				if(usr.goingbankai) return
				if(usr.trainingcool)
					usr<<"Theres a rest between log shut offs, wait."
					return
				if(usr.resting) return
				if(!src.beingused) if(usr.cantrain)
					for(var/obj/densify/DD in oview(2,src)) del(DD)
					var/obj/densify/D1=new()
					D1.loc=src.loc
					D1.y+=2
					var/obj/densify/D2=new()
					D2.loc=src.loc
					D2.y-=2
					var/obj/densify/D3=new()
					D3.loc=src.loc
					D3.x+=2
					var/obj/densify/D4=new()
					D4.loc=src.loc
					D4.x-=2
					var/obj/densify/D5=new()
					D5.loc=src.loc
					D5.y-=2
					D5.x-=1
					var/obj/densify/D6=new()
					D6.loc=src.loc
					D6.y-=2
					D6.x+=2
					var/obj/densify/D7=new()
					D7.loc=src.loc
					D7.y-=2
					D7.x-=1
					var/obj/densify/D8=new()
					D8.loc=src.loc
					D8.y-=2
					D8.x+=1
					var/obj/densify/D9=new()
					D9.loc=src.loc
					D9.y-=1
					D9.x+=2
					var/obj/densify/D10=new()
					D10.loc=src.loc
					D10.y-=1
					D10.x-=2
					var/obj/densify/D11=new()
					D11.loc=src.loc
					D11.y+=1
					D11.x-=2
					var/obj/densify/D12=new()
					D12.loc=src.loc
					D12.y+=1
					D12.x+=2
					var/obj/densify/D13=new()
					D13.loc=src.loc
					D13.y+=2
					D13.x+=2
					var/obj/densify/D14=new()
					D14.loc=src.loc
					D14.y+=2
					D14.x-=2
					var/obj/densify/D15=new()
					D15.loc=src.loc
					D15.y+=2
					D15.x-=1
					var/obj/densify/D16=new()
					D16.loc=src.loc
					D16.y+=2
					D16.x+=1
					var/obj/densify/D17=new()
					D17.loc=src.loc
					D17.y-=2
					D17.x-=2
					D1.owner=usr
					D2.owner=usr
					D3.owner=usr
					D4.owner=usr
					D5.owner=usr
					D6.owner=usr
					D7.owner=usr
					D8.owner=usr
					D9.owner=usr
					D10.owner=usr
					D11.owner=usr
					D12.owner=usr
					D13.owner=usr
					D14.owner=usr
					D15.owner=usr
					D16.owner=usr
					D17.owner=usr
					src.beingused=1
					usr.logtraining=1
					for(var/mob/M in oview(2,src)) if(M!=usr)
						M.loc=D2.loc
						M.y-=1
					usr<<"Objective: Hit the sides that highlight."
					usr<<"To stop training hit this verb again."
					src.hituser=usr
					usr.random=rand(1,4)
					if(usr.random==1)
						src.icon_state="s"
						src.hitplace="SOUTH"
						src.overlays=0
						var/icon/I = new('logover.dmi')
						var/RED=rand(90,230)
						var/GREEN=rand(90,230)
						var/BLUE=rand(90,230)
						I.icon+=rgb(RED,GREEN,BLUE)
						src.overlays+=I
						del(I)
					if(usr.random==2)
						src.icon_state="n"
						src.hitplace="NORTH"
						src.overlays=0
						var/icon/I = new('logover.dmi')
						var/RED=rand(90,230)
						var/GREEN=rand(90,230)
						var/BLUE=rand(90,230)
						I.icon+=rgb(RED,GREEN,BLUE)
						src.overlays+=I
						del(I)
					if(usr.random==3)
						src.icon_state="w"
						src.hitplace="WEST"
						src.overlays=0
						var/icon/I = new('logover.dmi')
						var/RED=rand(90,230)
						var/GREEN=rand(90,230)
						var/BLUE=rand(90,230)
						I.icon+=rgb(RED,GREEN,BLUE)
						src.overlays+=I
						del(I)
					if(usr.random==4)
						src.icon_state="e"
						src.hitplace="EAST"
						src.overlays=0
						var/icon/I = new('logover.dmi')
						var/RED=rand(90,230)
						var/GREEN=rand(90,230)
						var/BLUE=rand(90,230)
						I.icon+=rgb(RED,GREEN,BLUE)
						src.overlays+=I
						del(I)
				else
					src.beingused=0
					src.hituser=null
					usr.logtraining=0
					src.icon_state=""
					src.icon='log.dmi'
					src.hitplace=""
					for(var/obj/densify/D in world) if(D&&D.owner==usr) del(D)