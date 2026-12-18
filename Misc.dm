mob/hollow/verb/Ripoffmask()
	set category=null
	set name="Pry"
	if(usr.reiryoku<250)
		usr<<"You don't have enough reiryoku."
		return
	if(usr.removingarrmask||usr.inshikai) return
	switch(alert(usr,"Are you certain you wish to remove your mask[usr.hasclothes["onarrmask2"]==0?"":"s"]?","Mask Removal(Cost: 2SP)","Yes","No"))
		if("Yes")
			if(usr.skillpoints<2)
				usr<<"You need two skill points."
				return
			if(usr.hasclothes["onarrmask1"]==0&&usr.hasclothes["onarrmask2"]==0)
				usr<<"You don't have any masks on."
				return
			if(usr.reiryoku<250)
				usr<<"You don't have enough reiryoku."
				return
			if(usr.removingarrmask||usr.inshikai) return
			if(usr.hasclothes["onarrmask1"]==1||usr.hasclothes["onarrmask2"]==1) usr.overlays-=/obj/Ulquiorra
			if(usr.hasclothes["onarrmask1"]==2||usr.hasclothes["onarrmask2"]==2) usr.overlays-=/obj/Arrancar2
			if(usr.hasclothes["onarrmask1"]==3||usr.hasclothes["onarrmask2"]==3) usr.overlays-=/obj/Arrancar3
			if(usr.hasclothes["onarrmask1"]==4||usr.hasclothes["onarrmask2"]==4) usr.overlays-=/obj/Arrancar4
			if(usr.hasclothes["onarrmask1"]==5||usr.hasclothes["onarrmask2"]==5) usr.overlays-=/obj/Arrancar5
			if(usr.hasclothes["onarrmask1"]==6||usr.hasclothes["onarrmask2"]==6) usr.overlays-=/obj/Arrancar6
			if(usr.hasclothes["onarrmask1"]==7||usr.hasclothes["onarrmask2"]==7) usr.overlays-=/obj/Arrancar7
			if(usr.hasclothes["onarrmask1"]==8||usr.hasclothes["onarrmask2"]==8) usr.overlays-=/obj/Arrancar8
			if(usr.hasclothes["onarrmask1"]==9||usr.hasclothes["onarrmask2"]==9) usr.overlays-=/obj/Arrancar9
			if(usr.hasclothes["onarrmask1"]==10||usr.hasclothes["onarrmask2"]==10) usr.overlays-=/obj/Arrancar10
			if(usr.hasclothes["onarrmask1"]==11||usr.hasclothes["onarrmask2"]==11) usr.overlays-=/obj/Arrancar11
			if(usr.hasclothes["onarrmask1"]==12||usr.hasclothes["onarrmask2"]==12) usr.overlays-=/obj/Arrancar12
			if(usr.hasclothes["onarrmask1"]==13||usr.hasclothes["onarrmask2"]==13) usr.overlays-=/obj/Arrancar13
			if(usr.hasclothes["onarrmask1"]==14||usr.hasclothes["onarrmask2"]==14) usr.overlays-=/obj/Arrancar14
			if(usr.hasclothes["onarrmask1"]==15||usr.hasclothes["onarrmask2"]==15) usr.overlays-=/obj/Arrancar15
			if(usr.hasclothes["onarrmask1"]==16||usr.hasclothes["onarrmask2"]==16) usr.overlays-=/obj/Arrancar16
			if(usr.hasclothes["onarrmask1"]==17||usr.hasclothes["onarrmask2"]==17) usr.overlays-=/obj/Arrancar17
			if(usr.hasclothes["onarrmask1"]==18||usr.hasclothes["onarrmask2"]==18) usr.overlays-=/obj/Arrancar18
			usr.hasclothes["onarrmask1"]=0
			usr.hasclothes["onarrmask2"]=0
			usr.wearingclothes["arrmask1"]=0
			usr.wearingclothes["arrmask2"]=0
			usr.wearingclothes["arrmask3"]=0
			usr.wearingclothes["arrmask4"]=0
			usr.wearingclothes["arrmask5"]=0
			usr.wearingclothes["arrmask6"]=0
			usr.wearingclothes["arrmask7"]=0
			usr.wearingclothes["arrmask8"]=0
			usr.wearingclothes["arrmask9"]=0
			usr.wearingclothes["arrmask10"]=0
			usr.wearingclothes["arrmask11"]=0
			usr.wearingclothes["arrmask12"]=0
			usr.wearingclothes["arrmask13"]=0
			usr.wearingclothes["arrmask14"]=0
			usr.wearingclothes["arrmask15"]=0
			usr.wearingclothes["arrmask16"]=0
			usr.wearingclothes["arrmask17"]=0
			usr.wearingclothes["arrmask18"]=0
			usr.skillpoints-=2
			usr.reiryoku-=250
			usr.stam+=rand(1000,2500)
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.removingarrmask=1
			view(usr)<<"<font color=red>[usr]'s reiatsu explodes out of him as he rips off his mask!"
			var/obj/maskremoval/ABottomMiddle/A=new()
			usr.overlays+=A
			del(A)
			spawn(300) if(usr)
				usr.removingarrmask=0
				var/obj/maskremoval/ABottomMiddle/B=new()
				usr.overlays-=B
				del(B)
		if("No") return
mob/hollow/verb/Devour()
	set category=null
	if(!usr.devouring&&usr.z!=3&&usr.z!=5&&usr.z!=6)
		for(var/mob/M in get_step(usr,usr.dir))
			if(usr.Position=="Arrancar"&&M.stam<=M.Mstam/4.5)
				if(istype(M,/mob/enemies/MGHollow/))
					var/mob/enemies/specialmenos/S=new()
					S.loc=locate(M.x,M.y,M.z)
					S.attacker=usr
					step_towards(usr,S)
					if(usr.hollowrank=="Gillian")
						S.name="Gillian Arrancar"
						usr<<"<font color=red>Upon ripping the mask off the Menos Grande, it has evolved into a Gillian Arrancar!"
					if(usr.hollowrank=="Ajuuca")
						S.name="Ajuuca Arrancar"
						S.stam=12020
						S.Mstam=12020
						S.reiatsu=1100
						S.Mreiatsu=1100
						S.strength=1100
						S.Mstrength=1100
						usr<<"<font color=red>Upon ripping the mask off the Menos Grande, it has evolved into a Ajuuca Arrancar!"
					if(usr.hollowrank=="Vasterode")
						S.name="Vasterode Arrancar"
						S.stam=15020
						S.Mstam=15020
						S.reiatsu=1400
						S.Mreiatsu=1400
						S.strength=1400
						S.Mstrength=1400
						usr<<"<font color=red>Upon ripping the mask off the Menos Grande, it has evolved into a Vasterode Arrancar!"
					M.stam=0
					if(M&&(M.stam<=0||M.knockedout)) M.Death(usr)
					break
			if(M.wanderingsoul&&M.NPC)
				if(usr.z==1||usr.z==4||usr.z==9||usr.z==11)
					usr.basehollowkills+=1
					if(usr.basehollowkills>=50)
						usr.basehollowkills-=50
						usr.skillpoints+=2
						if(usr.basehollowkills<0) usr.basehollowkills=0
				usr.exp+=rand(1,100)
				usr.souls+=1
				usr.playerhollowkills+=1
				usr<<"You have devoured [M]! ([usr.souls])"
				usr.devouring=1
				spawn(25) usr.devouring=0
				if(M) del(M)
			if(M&&M.died&&M.realplayer&&!M.popup2)
				switch(rand(1,2))
					if(1)
						usr.devouring=1
						spawn(100) usr.devouring=0
						M.temphollow=0
						M.popup2=1
						if(!M.askedtobetemp)
							M.askedtobetemp=1
							switch(input(M,"Do you wish to become a temporary hollow? Becoming temporary will allow you to be sent to soul society as a normal soul if killed by a Shinigami.","Hollow") in list ("Temporary","Permanent"))
								if("Temporary")
									M.askedtobetemp=0
									M.temphollow=1
								else M.askedtobetemp=0
							M.popup2=0
						if(M.temphollow) M<<"[src] has devoured you! You have become a Temporary Hollow!<br>You must die to a Shinigami NPC to revert back into a Released Soul."
						else M<<"[src] has devoured you! You have become a Hollow!"
						M.overlays=list()
						if(!M.temphollow&&!M.popup2)
							M.popup2=1
							M.bat=0
							M.octo=0
							M.spider=0
							M.fishbone=0
							switch(input(M,"Pick a type of hollow, Bat types get a movement speed boost, Octo types can constrict, Spider types can shoot web to stun temporarily, Fishbones can initiate a powerful throw knockback technique.","Hollow") in list ("Bat","Octo","Spider","Fishbone"))
								if("Bat")
									M.bat=1
									var/A=rand(1,6)
									M.hollowcolor="[A]"
									if(A==1) M.icon='bathollow1.dmi'
									if(A==2) M.icon='bathollow2.dmi'
									if(A==3) M.icon='bathollow3.dmi'
									if(A==4) M.icon='bathollow4.dmi'
									if(A==5) M.icon='bathollow5.dmi'
									if(A==6) M.icon='bathollow6.dmi'
								if("Octo")
									M.octo=1
									var/A=rand(1,3)
									M.hollowcolor="[A]"
									if(A==1) M.icon='octohollow1.dmi'
									if(A==2) M.icon='octohollow2.dmi'
									if(A==3) M.icon='octohollow3.dmi'
								if("Spider")
									M.spider=1
									M.icon='spiderholloworange.dmi'
								if("Fishbone")
									M.fishbone=1
									var/A=pick("gray","blue","green","red")
									M.hollowcolor="[A]"
									if(A=="gray") M.icon='smallhollow-gray.dmi'
									if(A=="blue") M.icon='smallhollow-blue.dmi'
									if(A=="green") M.icon='smallhollow-green.dmi'
									if(A=="red") M.icon='smallhollow-red.dmi'
							M.popup2=0
						M.died=0
						M.IShollow=1
						M.race_identity="Hollow"
						for(var/obj/clothes/C in M.contents) del(C)
						M.strength=M.Mstrength
						usr.exp+=rand(1,100)
						if(usr.z==1||usr.z==4)
							usr.basehollowkills+=1
							if(usr.basehollowkills>=20)
								usr.basehollowkills=0
								usr.skillpoints+=2
						usr.souls+=1
						usr.playerhollowkills+=1
						M.stam=M.Mstam
						M.Position="Hollow"
						M.loc=locate(50,2,2)
					else
						usr<<"You have failed to capture them!"
						usr.devouring=1
						spawn(50) usr.devouring=0
mob/proc/tubes(mob/A)
	var/mob/M = src
	spawn() if(M) M.barupdate(A)
	spawn(10)switch(rand(1,4))
		if(1) M.blooddripright()
		if(2) M.blooddripleft()
	M.tubehit=1
	spawn()
		var/obj/kidou/Gritz/G=new(M.loc)
		G.owner=A
	if(A.realplayer)
		view(M)<<"[M] has been hit by [A]'s Volcore"
		for(var/mob/F in view(A))
			if(F&&F!=A) if(A.invisibility&&F.see_invisible) F<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[A] says: <font color=#b0c4de>Gritz!", "OutputPane.battleoutput")
			else A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[A] says: <font color=#b0c4de>Gritz!", "OutputPane.battleoutput")
	spawn(30) if(M&&A)
		M.tubehit=0
		if(A.realplayer)
			for(var/mob/F in view(A))
				if(F&&F!=A) if(A.invisibility&&F.see_invisible) F<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[A] says: <font color=#b0c4de>Haizen!", "OutputPane.battleoutput")
				else A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[A] says: <font color=#b0c4de>Haizen!", "OutputPane.battleoutput")
			var/obj/kidou/Haizen/G1=new()
			G1.owner=A
			G1.loc=locate(M.x,M.y+5,M.z)
			walk(G1,SOUTH)
obj/kidou
	Gritz
		icon = 'volcore.dmi'
		icon_state="Gritz"
		layer=999
		New()
			..()
			spawn(18) if(src) del(src)
			flick("Gritz",src)
	Volcore
		icon = 'volcore2.dmi'
		density = 1
		New()
			..()
			spawn(7)
				if(src&&src.owner.identity!="ichigo") del(src)
				else spawn(7) if(src) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if(M)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
					var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
					if(damage >= 1)
						if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
							M.dir=get_dir(M.loc,src.loc)
							spawn() if(M) M.Uraharastuff()
							return
						if(M.identity!="ichigo") src.loc=locate(0,0,0)
						if(M&&O)
							if(!M.realplayer&&!M.safe)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
							if(M.knockedout)
								O<<"They can only be killed by the Attack verb."
								del(src)
							if(M&&O&&src)
								if(M.identity=="ichigo")
									M.dir=turn(src.dir,180)
									flick("Sword Slash1",M)
									view(M)<<"[M] has knocked the [src] back at [O]!"
									src.owner=M
									src.loc=locate(M.x,M.y,M.z)
									walk(src,turn(src.dir,180))
									if(src.dir==NORTH) src.pixel_y=-32
									if(src.dir==SOUTH) src.pixel_y=0
									if(src.dir==EAST) src.pixel_x=-32
									if(src.dir==WEST) src.pixel_x=0
								else
									if(!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))) M.stam -= damage
									M.quincyhit2()
									spawn() M.tubes(O)
						if(M&&O&&M.stam<=0) M.Death(O)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/targetthing))
				var/obj/targetthing/T = A
				T.icon_state="hit"
				spawn(100) T.icon_state=""
				var/mob/O = src.owner
				O.exp+=rand(20,80)
				del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'

					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) return
	Haizen
		icon = 'volcore.dmi'
		icon_state="haizen"
		density = 1
		New()
			..()
			spawn(8) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return 1
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)

						spawn() if(M) M.Uraharastuff()
						return
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						del(src)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					M.quincyhit2()
					spawn(10) if(M) switch(rand(1,4))
						if(1) M.blooddripright()
						if(2) M.blooddripleft()
					view(M)<<"[M] has been hit by [O]'s Haizen for [damage] damage"
					if(M.stam<=0) M.Death(O)
					src.loc=locate(0,0,0)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/)) return 1
obj/kidou
	arrowtail
		icon = 'arrow.dmi'
		icon_state="trail"
		New()
			..()
			spawn(2) del(src)
obj/kidou
	seeleschneider
		name = "Seele Schneider"
		icon = 'Seele Schneider.dmi'
		density = 1
		New()
			..()
			spawn(35)del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(O)
					if(istype(M,/mob/enemies/survivalmobs))
						M.hitpoints-=1
						M.explode()
						if(M.hitpoints<=0) M.Death(O)
						del(src)
					if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
					var/damage = round(O.arrowpower*1.1-(M.Mreiryoku+M.reiryokuupgrade)/5)
					if(O&&O.finalform) damage = round(O.arrowpower*1.1-(M.Mreiryoku+M.reiryokuupgrade)/7)
					if(damage >= 1)
						if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
							M.dir=get_dir(M.loc,src.loc)
							spawn() if(M) M.Uraharastuff()
							return
						if(!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							del(src)
						spawn() if(M)
							M.quincyhit()
							M.quincyhit()
							M.quincyhit()
							M.quincyhit()
						spawn(10) if(M) switch(rand(1,4))
							if(1) M.blooddripright()
							if(2) M.blooddripleft()
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M) << "[M] has been hit by [O]'s Seele Schneider for [damage]"
						if(M.stam<=0) M.Death(O)
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
			if(istype(A,/obj/))
				var/obj/M = A
				src.loc=locate(M.x,M.y,M.z)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src&&src.dir==NORTH) src.y+=1
					if(src&&src.dir==SOUTH) src.y-=1
					if(src&&src.dir==WEST) src.x-=1
					if(src&&src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=1000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
mob/var/tmp/shooting=0
mob/kidou/verb
	Seele_Schneider()
		set category=null
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!usr.bowwield)
			usr<<"You must be wielding your bow!"
			return
		if(usr.knockedout) return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.insantaevent==2)
			usr<<"This has been disabled from usage in this event."
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.tubesdoing||usr.shakkahoudoing||usr.soukatsuidoing) return
		if(usr.reiryoku <= 60)
			usr<<"You dont have enough reiryoku, rest!"
			return
		if(usr.seeleschneider<1)
			usr<<"You don't have any more seele schneider arrows, talk to Ishida for more!"
			return
		else
			usr.shakkahoudoing = 1
			usr.arrowpower=round(usr.reiatsu/1.5)
			var/ranview=(1+usr.power)
			if(!usr.finalform&&!usr.finalbow) ranview+=1
			if(usr.finalform&&!usr.finalbow) ranview+=2
			if(usr.finalbow&&!usr.finalform) ranview+=3
			for(var/mob/M in oview(ranview,usr)) if(!M.knockedout&&!M.safe)
				spawn() if(M) M.drainflick()
				usr.arrowpower+=round(M.reiatsu/10)
				M.reiryoku-=(round(M.reiatsu/10)/2)
				if(M.reiryoku<=0) M.reiryoku=0
			var/obj/kidou/seeleschneider/S1 = new()
			S1.dir=usr.dir
			usr.seeleschneider-=1
			usr<<"[seeleschneider] seele schneider arrows remaining."
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			S1.owner = usr
			S1.loc = usr.loc
			walk(S1,usr.dir)
			spawn(4) if(S1)
				S1.icon_state="spark"
				walk(S1,0)
				var/counterthing=4
				while(counterthing>0)
					counterthing-=1
					if(S1) for(var/mob/M in oview(3,S1)) if(M!=usr&&!M.knockedout)
						spawn()
							if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
							else if(M)
								step_towards(M,S1)
								var/damage=round(usr.arrowpower/2-(M.Mreiryoku+M.reiryokuupgrade)/8)
								if(damage>=1)
									if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
										if(istype(M,/mob/enemies/SpiritBLN))
											usr.beingfollowed=0
											M.hasfollowing=null
											M.attacker=usr
											spawn()if(M)M.wakeUp()
										M.stam-=damage
										M.barupdate(usr);usr.barupdate(M)
										M.quincyhit()
										M.explode()
										view(M) << "[M] has been hit by [usr]'s Seele Schneider for [damage]"
										if(M.stam <= 0) M.Death(usr)
							if(istype(M,/mob/enemies/survivalmobs))
								M.hitpoints-=1
								spawn()
									M.quincyhit()
									M.explode()
								if(M.hitpoints<=0) M.Death(usr)
					sleep(5)
			usr.fatigue+=rand(1,6)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 100
			spawn(1800) usr.shakkahoudoing=0
	Strafe()
		set category=null
		if(usr.strafe)
			usr.strafe=0
			usr<<"You have stopped strafe mode, you can now change direction."
		else
			if(usr.bowwield)
				usr.strafe=1
				usr<<"You have initiated strafe mode, you can move without changing direction."
			else usr<<"You can only do this while wielding your bow."
	Silver_Tubes()
		set category=null
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(usr.knockedout) return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(!usr.bowwield)
			usr<<"You must be wielding your bow!"
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.tubesdoing||usr.shakkahoudoing||usr.soukatsuidoing) return
		if(usr.reiryoku <= 60)
			usr<<"You dont have enough reiryoku, rest!"
			return
		else
			usr.tubesdoing = 1
			flick("punch",usr)
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
				if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Volcore!", "OutputPane.battleoutput")
				else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Volcore!", "OutputPane.battleoutput")
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			var/obj/kidou/Volcore/S1 = new()
			S1.dir=usr.dir
			if(S1.dir==NORTH) S1.pixel_y=-32
			if(S1.dir==EAST) S1.pixel_x=-32
			S1.owner = usr
			S1.loc = usr.loc
			walk(S1,usr.dir)
			usr.fatigue+=rand(1,6)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 100
			spawn(2000) usr.tubesdoing=0
obj/var/tmp/bumped=0
obj/kidou
	ACeros
		name = "Cero"
		icon = 'cerobig.dmi'
		invisibility=1
		icon_state="1"
		density = 1
		New()
			..()
			var/mob/O = src.owner
			spawn(7) del(src)
			spawn(8) if(!src.bumped)
				spawn() for(var/obj/kidou/L in world) if(O&&L.owner==O&&L!=src) del(L)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(!M.realplayer&&!istype(M,/mob/orihime/trilink))del(src)
				else
					if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
					if(M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating||istype(O,/mob/enemies/MGHollow/)&&istype(M,/mob/enemies/MGHollow/))
						src.loc=locate(M.x,M.y,M.z)
						return
					if(M.inshikai&&M.nell)
						M.gainflick()
						M.absorbedcero=1
						for(var/obj/kidou/L in range(M)) if(O&&L.owner==O) del(src)
					else
						var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/8)
						if(damage>0)
							if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
								M.dir=get_dir(M.loc,src.loc)
								spawn() if(M) M.Uraharastuff()
								return
							src.bumped=1
							if(!M.realplayer&&!M.safe)
								if(M&&O)
									M.attacker=O
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
							if(M.knockedout) return
							spawn() if(M) M.barupdate(O);O.barupdate(M)
							spawn(1) if(src&&M) step(M,src.dir)
							if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)
								M.stam -= damage
								M.wound+=1
								view(M)<<"[M] has been hit by Menos Grande's Enhanced Cero for [damage]"
							if(M.stam<=0) M.Death(O)
					walk(src,0)
					if(M) src.loc=locate(M.x,M.y,M.z)
					spawn() if(M)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(5) if(M)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(10) if(M)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(15) if(M)
						M.PhysicalHit()
						M.PhysicalHit()
					spawn(16)
						for(var/obj/kidou/L in world) if(L.owner==O&&L!=src) del(L)
						del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) del(src)
		Move()
			..()
			if(src.canlaytrail)
				var/obj/Object_Trail/T = new()
				var/mob/O = src.owner
				T.name=""
				T.icon='cerobig.dmi'
				T.icon_state="2"
				T.traillife=7
				spawn(-1) T.traildelete()
				src.canlaytrail=0
				spawn(1) if(src) src.canlaytrail=1
				T.dir=src.dir
				T.pixel_x=src.pixel_x
				T.pixel_y=src.pixel_y
				T.loc=src.loc
				if(src.dir == NORTH) T.y-=1
				if(src.dir == SOUTH) T.y+=1
				if(src.dir == WEST) T.x+=1
				if(src.dir == EAST) T.x-=1
				if(O&&T&&T.loc==O.loc)del(T)

mob/kidou/verb
	HollowRoar()
		set category=null
		set name = "Roar"
		if(!usr.canroar&&usr.roaring)
			usr.roaring=0
			usr.strength-=round(((usr.Mstrength*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mstrength))
			usr.reiatsu-=round(((usr.Mreiatsu*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mreiatsu))
			usr.defense-=round(((usr.Mdefense*(usr.speed==3?1.2:usr.speed==2?1.15:usr.speed==1?1.1:1.05))-usr.Mdefense))
			usr.reiryokuupgrade-=round(((usr.Mreiryoku*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05))-usr.Mreiryoku))
			if(usr.strength<usr.Mstrength) usr.strength=usr.Mstrength
			if(usr.reiatsu<usr.Mreiatsu) usr.reiatsu=usr.Mreiatsu
			if(usr.defense<usr.Mdefense) usr.defense=usr.Mdefense
			if(usr.reiryokuupgrade>0) usr.reiryokuupgrade=0
			for(var/obj/kidou/R in world) if(R.owner==usr) del(R)
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players&&usr.invisibility&&M.see_invisible&&M!=usr) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] ends their vicious roar.","OutputPane.battleoutput")
			usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] ends their vicious roar.","OutputPane.battleoutput")
			spawn(30) if(usr)
				usr.overlays-='Floor Effect.dmi'
				usr.overlays-='Floor Effect.dmi'
			usr.canroar=1
			spawn(600) if(usr) usr.canroar=0
		if(!usr.canroar)
			if(usr.knockedout) return
			if(usr.safe)
				usr<<"Not in a safe zone."
				return
			if(usr.level<=449)
				usr<<"You need to be level 450+ to use this."
				return
			if(!PVP)
				usr<<"PvP has been disabled."
				return
			if(usr.fatigue>=100)
				usr.fatigue=100
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				usr<<"You are too tired, rest."
				return
			if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
			if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
			if(!usr.roaring)
				usr.overlays+='Floor Effect.dmi'
				var/obj/kidou/Roar/R1=new()
				var/obj/kidou/Roar/R2=new()
				var/obj/kidou/Roar/R3=new()
				var/obj/kidou/Roar/R4=new()
				R1.dir=NORTH
				R2.dir=SOUTH
				R3.dir=EAST
				R4.dir=WEST
				R1.owner=usr
				R2.owner=usr
				R3.owner=usr
				R4.owner=usr
				R1.loc=locate(usr.x,usr.y+1,usr.z)
				R2.loc=locate(usr.x,usr.y-1,usr.z)
				R3.loc=locate(usr.x+1,usr.y,usr.z)
				R4.loc=locate(usr.x-1,usr.y,usr.z)
				var/obj/kidou/Knockbackwave/N=new()
				var/obj/kidou/Knockbackwave/S=new()
				var/obj/kidou/Knockbackwave/E=new()
				var/obj/kidou/Knockbackwave/W=new()
				var/obj/kidou/Knockbackwave/NE=new()
				var/obj/kidou/Knockbackwave/NW=new()
				var/obj/kidou/Knockbackwave/SW=new()
				var/obj/kidou/Knockbackwave/SE=new()
				N.owner=usr
				S.owner=usr
				E.owner=usr
				W.owner=usr
				NW.owner=usr
				NE.owner=usr
				SW.owner=usr
				SE.owner=usr
				walk(N,NORTH)
				walk(S,SOUTH)
				walk(W,WEST)
				walk(E,EAST)
				walk(SW,SOUTHWEST)
				walk(SE,SOUTHEAST)
				walk(NE,NORTHEAST)
				walk(NW,NORTHWEST)
				for(var/mob/M in view(usr)) if(M.realplayer&&M in players&&usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] lets out a piercing roar!","OutputPane.battleoutput")
				usr.roaring=1
				usr.strength+=round(((usr.Mstrength*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mstrength))
				usr.reiatsu+=round(((usr.Mreiatsu*(usr.power==3?1.2:usr.power==2?1.15:usr.power==1?1.1:1.05))-usr.Mreiatsu))
				usr.defense+=round(((usr.Mdefense*(usr.speed==3?1.2:usr.speed==2?1.15:usr.speed==1?1.1:1.05))-usr.Mdefense))
				usr.reiryokuupgrade+=round(((usr.Mreiryoku*(usr.ability==3?1.2:usr.ability==2?1.15:usr.ability==1?1.1:1.05))-usr.Mreiryoku))
				spawn while(usr.roaring)
					if(usr.reiryoku>=10&&usr.fatigue<100&&!usr.killed&&!usr.knockedout)
						if(N) N.loc=locate(usr.x,usr.y+1,usr.z)
						if(S) S.loc=locate(usr.x,usr.y-1,usr.z)
						if(W) W.loc=locate(usr.x-1,usr.y,usr.z)
						if(E) E.loc=locate(usr.x+1,usr.y,usr.z)
						if(NE) NE.loc=locate(usr.x+1,usr.y+1,usr.z)
						if(NW) NW.loc=locate(usr.x-1,usr.y+1,usr.z)
						if(SE) SE.loc=locate(usr.x+1,usr.y-1,usr.z)
						if(SW) SW.loc=locate(usr.x-1,usr.y-1,usr.z)
						if(R1) if(R1.loc!=locate(usr.x,usr.y+1,usr.z)) R1.loc=locate(usr.x,usr.y+1,usr.z)
						if(R2) if(R2.loc!=locate(usr.x,usr.y-1,usr.z)) R2.loc=locate(usr.x,usr.y-1,usr.z)
						if(R3) if(R3.loc!=locate(usr.x+1,usr.y,usr.z)) R3.loc=locate(usr.x+1,usr.y,usr.z)
						if(R4) if(R4.loc!=locate(usr.x-1,usr.y,usr.z)) R4.loc=locate(usr.x-1,usr.y,usr.z)
						if(usr.inshikai)
							usr.reiryoku-=rand(4,8)
							if(prob(rand(20,30))) usr.fatigue+=2
						else
							usr.reiryoku-=rand(2,4)
							if(prob(rand(10,20))) usr.fatigue+=2
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					else
						var/mob/kidou/L = usr
						L.HollowRoar()
					sleep(4)
		else usr<<"Must wait before doing this again."
	unroar()
		set hidden=1
obj/kidou
	Knockbackwave
		icon='roar.dmi'
		icon_state="knockback"
		invisibility=1
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/3.7-(M.Mreiryoku+M.reiryokuupgrade)/6.5)
				if(!M.realplayer&&!M.safe)
					if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
				if(M.knockedout) return
				spawn() if(M) M.barupdate(O);O.barupdate(M)
				if(M.realplayer&&!O.insurvival) step(M,src.dir)
				if(damage>0) if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage/3)
				if(M.stam<=0) M.Death(O)
				if(M&&O) src.loc=locate(M.x,M.y,M.z)
			if(istype(A,/turf/))
				var/turf/T = A
				if(src&&T) src.loc=locate(T.x,T.y,T.z)
			if(istype(A,/obj/))
				var/obj/T = A
				if(src&&T) src.loc=locate(T.x,T.y,T.z)
obj/kidou/cero1
	icon='cerosmall.dmi'
	icon_state="2"
	invisibility=1
	New()
		..()
		spawn(10) del(src)
obj/kidou/cero2
	icon='cerobig.dmi'
	invisibility=1
	icon_state="2"
	New()
		..()
		spawn(10) del(src)
obj/kidou/Roar
	icon='roar.dmi'
	invisibility=1
	density=0
mob/kidou/verb
	Hirenkyaku()
		set category=null
		if(usr.fatigue>=100)
			usr<<"You are too fatigued."
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			return
		if(usr.hyrencooldown)
			usr<<"You're still delayed for Hirenkyaku."
			return
		if(inrukiafight=="[usr.name]"||inginfight=="[usr.name]"||inikkakufight=="[usr.name]"||inkenpachifight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inrenjifight=="[usr.name]"||inhinamorifight=="[usr.name]"||inkirafight=="[usr.name]"||intoushiroufight=="[usr.name]"||inukitakefight=="[usr.name]")
			usr<<"Cannot hirenkyaku during past battles."
			return
		if(usr.x>=1&&usr.y>=53&&usr.z==3)
			usr<<"Cannot do this inside Seireitei."
			return
		if(usr.x>=1&&usr.y>=132&&usr.z==8)
			usr<<"Cannot do this inside Las Noches."
			return
		if(usr.z==8&&usr.x>135&&usr.x<170&&usr.y>=1&&usr.y<30) return
		if(usr.redflag||usr.blueflag||usr.knockedout||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.inhyren||usr.Frozen||usr.stunned||usr.doingshunpo||usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.injailroom||yoruichichallenger=="[usr.name]"||usr.popup2) return
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		usr.inhyren=1
		usr.hyrencooldown=1
		var/duration=100
		if(usr.speed) duration=(100+(20*usr.speed))
		usr<<"[duration==100?"Ten":""][duration==120?"Twelve":""][duration==140?"Fourteen":""][duration==160?"Sixteen":""] seconds to double click Non-Dense turfs to teleport to."
		usr.flash()
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		spawn(duration) if(usr)
			usr<<"Time up."
			usr.inhyren=0
			spawn(100) if(usr) usr.hyrencooldown=0
	Shunpo()
		set category=null
		if(usr.fatigue>=100)
			usr<<"You are too fatigued."
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			return
		if(usr.hyrencooldown)
			usr<<"You're still delayed for Shunpo."
			return
		if(inrukiafight=="[usr.name]"||inginfight=="[usr.name]"||inikkakufight=="[usr.name]"||inkenpachifight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inrenjifight=="[usr.name]"||inhinamorifight=="[usr.name]"||inkirafight=="[usr.name]"||intoushiroufight=="[usr.name]"||inukitakefight=="[usr.name]")
			usr<<"Cannot shunpo during past battles."
			return
		if(usr.x>=1&&usr.y>=53&&usr.z==3&&(!usr.ISshinigami||usr.ISshinigami&&usr.representative))
			usr<<"Cannot do this inside Seireitei."
			return
		if(usr.x>=1&&usr.y>=132&&usr.z==8)
			usr<<"Cannot do this inside Las Noches."
			return
		if(usr.z==8&&usr.x>135&&usr.x<170&&usr.y>=1&&usr.y<30) return
		if(usr.redflag||usr.blueflag||usr.knockedout||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.inhyren||usr.Frozen||usr.stunned||usr.doingshunpo||usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.injailroom||yoruichichallenger=="[usr.name]"||usr.popup2) return
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		usr.inhyren=1
		usr.hyrencooldown=1
		var/duration=60
		if(usr.speed) duration=(60+(20*usr.speed))
		usr<<"[duration==60?"Six":""][duration==80?"Eight":""][duration==100?"Ten":""][duration==120?"Twelve":""] seconds to double click Non-Dense turfs to teleport to."
		usr.flash()
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		spawn(duration) if(usr)
			usr<<"Time up."
			usr.inhyren=0
			spawn(100) if(usr) usr.hyrencooldown=0
		if(usr.kira&&usr.inbankai&&usr.shot)
			var/location=usr.loc
			for(var/mob/M in view(usr))if(M&&M.runningfrom==usr.name)
				if(usr.inhyren&&usr.fatigue<=99)
					usr.flash()
					if(M&&M in view(usr))usr.newlocate(M)
					usr.flash()
					usr.attackspeed=3
					if(usr.speed==0) usr.fatigue+=rand(1,6)
					if(usr.speed==1) usr.fatigue+=rand(1,4)
					if(usr.speed==2) switch(rand(1,2)) if(1) usr.fatigue+=rand(1,2)
					if(usr.speed==3) switch(rand(1,4)) if(1) usr.fatigue+=rand(0,1)
					var/mob/standard/A = usr
					A.Attack()
				break
			usr.shot=0
			usr.attackspeed=10
			if(usr.speed==1) usr.attackspeed=9
			if(usr.speed==2) usr.attackspeed=8
			if(usr.speed==3) usr.attackspeed=7
			usr.flash()
			usr.loc=location
			usr.flash()
	Sonido()
		set category=null
		if(usr.fatigue>=100)
			usr<<"You are too fatigued."
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			return
		if(usr.hyrencooldown)
			usr<<"You're still delayed for Shunpo."
			return
		if(inrukiafight=="[usr.name]"||inginfight=="[usr.name]"||inikkakufight=="[usr.name]"||inkenpachifight=="[usr.name]"||inbyakuyafight=="[usr.name]"||inrenjifight=="[usr.name]"||inhinamorifight=="[usr.name]"||inkirafight=="[usr.name]"||intoushiroufight=="[usr.name]"||inukitakefight=="[usr.name]")
			usr<<"Cannot sonido during past battles."
			return
		if(usr.x>=1&&usr.y>=53&&usr.z==3)
			usr<<"Cannot do this inside Seireitei."
			return
		if(usr.x>=166&&usr.y>=26&&usr.z==2)
			usr<<"Cannot do this inside Uraharas."
			return
		if(usr.z==8&&usr.x>135&&usr.x<170&&usr.y>=1&&usr.y<30) return
		if(usr.redflag||usr.blueflag||usr.knockedout||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.inhyren||usr.Frozen||usr.stunned||usr.doingshunpo||usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout||usr.injailroom||yoruichichallenger=="[usr.name]"||usr.popup2) return
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		usr.inhyren=1
		usr.hyrencooldown=1
		var/duration=60
		if(usr.speed) duration=(60+(20*usr.speed))
		usr<<"[duration==60?"Six":""][duration==80?"Eight":""][duration==100?"Ten":""][duration==120?"Twelve":""] seconds to double click Non-Dense turfs to teleport to."
		usr.flash()
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		spawn(duration) if(usr)
			usr<<"Time up."
			usr.inhyren=0
			spawn(100) if(usr) usr.hyrencooldown=0
mob/hollow/verb
	World_Go_To()
		set category=null
		set name="Garganta"
		if(!canliveagain||usr.infight||usr.intournament||usr.joinedctf||usr.inhouse||usr.insurvival||usr.insantaevent||usr.ininvasion||usr.defender||yoruichichallenger=="[usr.name]")
			usr<<"Disabled at this time."
			return
		if(usr.fatigue>=25)
			usr<<"Too much fatigue to do this."
			return
		if(usr.stam<usr.Mstam)
			usr<<"You require full stamina."
			return
		if(usr.doing||usr.viewing||usr.gigai||usr.gargantapopup||usr.allowedtogo||usr.canbeambushed||usr.logtraining||usr.Frozen||usr.stunned||usr.knockedout||inrukiafight=="[usr.name]"||inginfight=="[usr.name]"||inikkakufight=="[usr.name]"||inkenpachifight=="[usr.name]"||inbyakuyafight=="[usr.name]"||invaizardfight=="[usr.name]"||ishidachallenger=="[usr.name]"||sadochallenger=="[usr.name]"||yoruichichallenger=="[usr.name]"||inrenjifight=="[usr.name]"||usr.insadochallenge||inhinamorifight=="[usr.name]"||inkirafight=="[usr.name]"||intoushiroufight=="[usr.name]"||inukitakefight=="[usr.name]") return
		if(usr.travelling)
			usr<<"You must wait a five minutes before using this again."
			return
		if(usr.cangarganta)
			usr<<"Because you have used Sonido recently, you have just initiated the one minute countdown before you can use this again."
			spawn(600) if(usr) usr.cangarganta=0
			return
		if(usr.x>=1&&usr.y>=53&&usr.z==3)
			usr<<"Cannot use this in Seireitei."
			return
		if(!garganta)
			usr<<"The ability to garganta is closed."
			return
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		usr.gargantapopup=1
		usr.travelling=1
		usr.Frozen=1
		new /obj/gargantaeffect(usr.loc)
		sleep(12)
		if(usr&&!usr.knockedout)
			usr.Frozen=0
			usr.gargantapopup=0
			if(!usr.allowedtogo)
				usr.loc=locate(9,105,6)
				usr.fatigue+=50
				if(usr.fatigue>=100) usr.fatigue=100
mob/hollow/verb
	Constrict()
		if(usr.bat||usr.spider||usr.fishbone)
			usr.verbs-=/mob/hollow/verb/Constrict
			usr.Lconstrict=0
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doingnake) return
		if(!usr.homerun)
			usr.homerun=1
			spawn(200) usr.homerun=0
			for(var/mob/M in get_step(usr,usr.dir)) if(!M.safe&&!M.NPC)
				flick("punch",usr)
				spawn(26)
					usr.pixel_x=0
					usr.pixel_y=0
					usr.Frozen=0
				var/damage=round(usr.strength/1.7-M.defense/6)
				if(damage>1)
					usr.Frozen=1
					M.explode()
					spawn(1) if(M)M.PhysicalHit()
					spawn(2) if(M)M.PhysicalHit()
					spawn(3) if(M)M.PhysicalHit()
					M.PhysicalHit()
					M.PhysicalHit()
					M.PhysicalHit()
					M.quincyhit()
					M.Frozen=1
					sleep(10)
					if(M)
						flick("punch",usr)
						spawn(1) if(M)M.PhysicalHit()
						spawn(2) if(M)M.PhysicalHit()
						spawn(3) if(M)M.PhysicalHit()
						spawn(4) if(M)M.PhysicalHit()
						spawn(5) if(M)M.PhysicalHit()
						spawn(6) if(M)M.PhysicalHit()
						M.quincyhit()
					sleep(10)
					if(M)
						flick("punch",usr)
						spawn(1) if(M)M.PhysicalHit()
						spawn(2) if(M)M.PhysicalHit()
						spawn(3) if(M)M.PhysicalHit()
						spawn(4) if(M)M.PhysicalHit()
						spawn(5) if(M)M.PhysicalHit()
						spawn(6) if(M)M.PhysicalHit()
						spawn(7) if(M)M.PhysicalHit()
						spawn(8) if(M)M.PhysicalHit()
						spawn(9) if(M)M.PhysicalHit()
						spawn(10) if(M)M.PhysicalHit()
						spawn(11) if(M)M.PhysicalHit()
						spawn(12) if(M)M.PhysicalHit()
						spawn(13) if(M)M.PhysicalHit()
						spawn(14) if(M)M.PhysicalHit()
						spawn(15) if(M)M.PhysicalHit()
						spawn(16) if(M)M.PhysicalHit()
						spawn(17) if(M)M.PhysicalHit()
						spawn(18) if(M)M.PhysicalHit()
						spawn(19) if(M)M.PhysicalHit()
						spawn(20) if(M)M.PhysicalHit()
						step_away(usr,M)
						M.quincyhit()
						M.quincyhit()
						M.explode()
						M.quincyhit()
						M.Frozen=0
						M.stam-=damage
						if(M&&(M.stam<=0||M.knockedout)) M.Death(usr)
mob/proc/bakudou(var/a as num)
	src.Move_Delay=6.4
	src.slowed=1
	src.overlays+='bakudou.dmi'
	spawn(a) if(src)
		src.Move_Delay=2
		src.slowed=0
		src.overlays-='bakudou.dmi'
		src.overlays-='bakudou.dmi'

mob/hollow/verb
	Pequisa()
		set category=null
		set name = "Pequisa"
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.reiryoku <=100)
			usr<<"You dont have enough reiryoku, rest!"
			return
		else
			usr.doing = 1
			flick("punch",usr)
			usr.reiryoku -= 99
			usr.fatigue+=rand(1,6)
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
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
			spawn(46) usr.doing=0
mob/standard/verb/closekidouwin()
	set hidden =1
	winshow(usr,"newkidouwindow",0)
obj/rai
	Raikouhoubottom
		icon='raikoho.dmi'
		invisibility=1
		layer=MOB_LAYER+99
		New()
			..()
			overlays+=/obj/rai/Raikouhoutop
			spawn(30) del(src)
	Raikouhoutop
		icon='raikohotop.dmi'
		pixel_y=32
		invisibility=1
		layer=MOB_LAYER+99

obj/fairies
	density=0
	layer=MOB_LAYER+1
	name=""
	Fairy1
		icon='fairies.dmi'
		icon_state="1"
	Fairy2
		icon='fairies.dmi'
		icon_state="2"
	Fairy3
		icon='fairies.dmi'
		icon_state="3"
	Fairy4
		icon='fairies.dmi'
		icon_state="4"
	Fairy5
		icon='fairies.dmi'
		icon_state="5"
	Fairy6
		icon='fairies.dmi'
		icon_state="6"
	Del()
		var/mob/O=src.owner
		O.fairies.Remove(src)
		..()
	Bump(A)
		if(!src.owner) del(src)
		if(ismob(A))
			var/mob/M = A
			var/mob/O = src.owner
			if(istype(M,/mob/enemies/survivalmobs))
				M.hitpoints-=0.20
				if(M.hitpoints<=0) M.Death(O)
			if(M&&M!=O&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&M!=O&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&M!=O&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&M!=O&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU) return
			if(M&&O)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage=1
				if(O.Mstrength>O.Mreiatsu) damage=round((O.strength/(O.power==3?4.5:O.power==2?5:O.power==1?5.5:O.power==0?6:6))-(M.defense/10))
				else damage=round((O.reiatsu/(O.power==3?4.5:O.power==2?5:O.power==1?5.5:O.power==0?6:6))-(M.defense/10))
				if(M.knockedout&&!M.died&&!M.safe&&!M.NPC)
					O<<"They can only be killed by the Attack verb."
					return
				if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai))
					M.dir=get_dir(M.loc,src.loc)
					spawn() if(M) M.Uraharastuff()
					return
				if(!M.realplayer&&!M.safe&&!istype(M,/mob/orihime/trilink))
					if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
				if(damage>=1&&M!=O)
					src.loc=locate(M.x,M.y,M.z)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)M.stam -= round(damage/2)
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					spawn(10) if(M) switch(rand(1,10))
						if(1) M.blooddripright()
						if(2) M.blooddripleft()
				if(M.stam<=0) M.Death(O)
				if(M==O)
					src.loc=locate(M.x,M.y,M.z)
					if(!O.firingshuriken)
						src.fired=0
						src.density=0
						walk(src,0)
					return
		if(istype(A,/obj/defense)&&barrierdefense>0) return
		if(istype(A,/turf/))
			var/turf/T=A
			if(!T.indestructable)
				if(src.dir==NORTH) src.y+=1
				if(src.dir==SOUTH) src.y-=1
				if(src.dir==WEST) src.x-=1
				if(src.dir==EAST) src.x+=1
				src.explode()
		if(istype(A,/obj/Bankai/RenjiTrail))
			var/obj/Bankai/RenjiTrail/T = A
			if(prob(4)) del(T)
			else return
		if(istype(A,/obj/)&&!istype(A,/obj/Bankai/Yamafire/)&&!istype(A,/obj/jakka/Shoen))
			var/obj/M = A
			src.loc=locate(M.x,M.y,M.z)
mob/orihime
	trilink
		icon='orihimeshield.dmi'
		name="Santen Kesshun"
		density=1
		layer=MOB_LAYER+99
		pixel_x=-16
		see_invisible=1
		race_identity="Human"
		New()
			..()
			flick("spawn",src)
		Del()
			src.density=0
			flick("break",src)
			var/mob/O=src.owner
			if(O&&O.fairies.Find(src)) O.fairies.Remove(src)
			if(survival_players.Find(src)) survival_players-=src
			sleep(7)
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M=A
				src.loc=locate(M.x,M.y,M.z)
				M.loc=locate(src.x,src.y,src.z)
mob/orihime/verb/Kisshun()
	set name="Souten Kisshun"
	set category=null
	if(usr.usingkesshun) return
	if(usr.healing&&usr.healingperson==null)
		usr.healing=0
		usr.healingperson=null
		usr.overlays-='orihime2.dmi'
		usr.overlays-='orihime2.dmi'
		usr.Frozen=0
		usr.overlays-='orihime2.dmi'
		for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=0
		for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=0
		usr.doing=1
		sleep(50)
		usr.doing=0
		return
	for(var/mob/M in players) if(M.healing&&usr.healingperson==M)
		M.healing=0
		usr.healingperson=null
		M.overlays-='orihime2.dmi'
		M.overlays-='orihime2.dmi'
		M.overlays-='orihime2.dmi'
		for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=0
		for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=0
		usr<<"You stop healing [M]."
		usr.doing=1
		spawn(50) usr.doing=0
		break
		return
	if(usr.knockedout) return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(usr.doing||usr.viewing||usr.gigai) return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.inrelease)
		if(prob(usr.kisshunM))
			var/count=0
			for(var/mob/M in get_step(usr,usr.dir)) if(M.realplayer&&players.Find(M)&&!M.healing&&!M.drinking&&!M.doingfood&&!M.eatingramen&&!M.eatingsalad&&!M.eatingriceballs)
				count++
				if(M.stam<M.Mstam)
					M.overlays+='orihime2.dmi'
					M.healing=1
					for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=5
					for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=5
					usr.healingperson=M
					spawn while(M&&M.healing&&usr.inrelease)
						if(M&&M.stam<M.Mstam&&usr.reiryoku>10&&M in oview(1,usr))
							var/increase=M.Mstam/155
							if(usr.ability==1) increase=M.Mstam/150
							if(usr.ability==2) increase=M.Mstam/130
							if(usr.ability==3) increase=M.Mstam/110
							M.stam+=round(increase)
							if(prob(20)) M.wound-=0.5
							if(M.knockedout&&M.stam>=M.Mstam/4)
								M.knockedout=0
								M.overlays-='ko.dmi'
								M.Frozen=0
								spawn() M.Regeneration()
								M.doing=0
								view(M)<<"[usr] has revived [M] from knocked out"
							if(usr.kisshunM<100) switch(rand(1,25)) if(1) usr.kisshunM+=1
							usr.reiryoku-=rand(5,55)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							sleep(10)
						else
							for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=0
							for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=0
							usr<<"You stop healing."
							usr.healingperson=null
							if(M)
								M.overlays-='orihime2.dmi'
								M.overlays-='orihime2.dmi'
								M.overlays-='orihime2.dmi'
								M.healing=0
							break
				else usr<<"They don't need to be healed."
				break
			if(!count&&!usr.healing&&!usr.drinking&&!usr.doingfood&&!usr.eatingramen&&!usr.eatingsalad&&!usr.eatingriceballs)
				if(usr.stam<usr.Mstam)
					usr.overlays+='orihime2.dmi'
					usr.healing=1
					usr.Frozen=1
					for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=5
					for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=5
					spawn while(usr.healing&&usr.inrelease)
						if(usr.stam<usr.Mstam&&usr.reiryoku>10)
							var/increase=usr.Mstam/220
							if(usr.ability==1) increase=usr.Mstam/300
							if(usr.ability==2) increase=usr.Mstam/250
							if(usr.ability==3) increase=usr.Mstam/200
							usr.stam+=round(increase)
							if(usr.ability==0) usr.reiryoku-=rand(5,8)
							if(usr.ability==1) usr.reiryoku-=rand(4,7)
							if(usr.ability==2) usr.reiryoku-=rand(3,6)
							if(usr.ability==3) usr.reiryoku-=rand(5,7)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							sleep(10)
						else
							usr.overlays-='orihime2.dmi'
							usr.overlays-='orihime2.dmi'
							usr.Frozen=0
							usr.overlays-='orihime2.dmi'
							for(var/obj/fairies/Fairy1/F1 in usr.fairies) if(F1&&F1.owner==usr) F1.invisibility=0
							for(var/obj/fairies/Fairy6/F6 in usr.fairies) if(F6&&F6.owner==usr) F6.invisibility=0
							usr<<"You stop healing."
							usr.healingperson=null
							usr.healing=0
							break
				else usr<<"You don't require healing."
		else
			usr<<"You failed!"
			usr.doing=1
			sleep(50)
			usr.doing=0
	else
		usr<<"You must release your fairies!"
mob/proc/inoueshield()
	src.undershield=1
	spawn(12) if(src) src.undershield=0
mob/orihime/verb/Kesshun()
	set name="Santen Kesshun"
	set category=null
	if(usr.healingperson) return
	if(usr.usingkesshun)
		for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
		for(var/obj/fairies/Fairy2/F2 in usr.fairies) if(F2&&F2.owner==usr) F2.invisibility=0
		for(var/obj/fairies/Fairy3/F3 in usr.fairies) if(F3&&F3.owner==usr) F3.invisibility=0
		for(var/obj/fairies/Fairy5/F5 in usr.fairies) if(F5&&F5.owner==usr) F5.invisibility=0
		usr.usingkesshun=0
		usr<<"You stop Santen Kesshun."
		if(!usr.intournament)
			spawn(300) if(usr) src.randomhit=2
			spawn(1200) if(usr) usr.kesshundoing=0
		return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(usr.kesshundoing||usr.viewing||usr.gigai||usr.doing||usr.knockedout) return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.inrelease)
		if(prob(usr.kesshunM))
			if(!usr.usingkesshun)
				if(usr.reiryoku<=40)
					usr<<"Not enough reiryoku."
					return
				for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
				for(var/obj/fairies/Fairy2/F2 in usr.fairies) if(F2&&F2.owner==usr) F2.invisibility=5
				for(var/obj/fairies/Fairy3/F3 in usr.fairies) if(F3&&F3.owner==usr) F3.invisibility=5
				for(var/obj/fairies/Fairy5/F5 in usr.fairies) if(F5&&F5.owner==usr) F5.invisibility=5
				if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
				usr.fairyshield=0
				usr.usingkesshun=1
				usr.kesshundoing=1
				usr.reiryoku-=39
				var/mob/orihime/trilink/K1=new(usr.loc)
				usr.loc=K1.loc
				usr.fairies.Add(K1)
				K1.owner=usr
				K1.Mstam=round(((usr.stam/(usr.speed==1?2.75:usr.speed==2?2.5:usr.speed==3?2.25:usr.speed==0?3:3))+(usr.reiryoku/(usr.speed==1?1.2:usr.speed==2?1.1:usr.speed==3?1:usr.speed==0?1.3:1.3))))
				K1.stam=K1.Mstam
				K1.hitpoints=round(((usr.hitpoints/(usr.speed==1?2.75:usr.speed==2?2.5:usr.speed==3?2.25:usr.speed==0?3:3))))
				K1.defense=usr.Mdefense
				K1.Mreiryoku=usr.Mreiryoku
				K1.level=usr.level
				K1.guildname=usr.guildname
				K1.inguild=usr.inguild
				K1.inhouse=usr.inhouse
				K1.insurvival=usr.insurvival
				K1.joinedctf=usr.joinedctf
				K1.redteam=usr.redteam
				K1.blueteam=usr.blueteam
				K1.name="[usr.name]'s Santen Kesshun"
				if(K1.insurvival) survival_players+=K1
				walk_towards(K1,usr)
				var/deletercheck=0
				while(usr.usingkesshun)
					if(K1&&usr.reiryoku>10&&usr.inrelease&&!deletercheck)
						if(K1 in range(usr))
							for(var/mob/M in K1.loc) if(M.realplayer)
								if(M==usr&&usr.kesshunM<100) switch(rand(1,75)) if(1) usr.kesshunM+=1
								M.inoueshield()
						else
							if(usr.z==K1.z) walk_towards(K1,usr)
							else deletercheck=1
						usr.reiryoku-=(usr.ability==3?rand(3,5):usr.ability==2?rand(4,6):usr.ability==1?rand(5,7):usr.ability==0?rand(6,8):rand(6,8))
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					else
						for(var/mob/orihime/trilink/K in usr.fairies) if(K&&K.owner==usr) del(K)
						for(var/obj/fairies/Fairy2/F2 in usr.fairies) if(F2&&F2.owner==usr) F2.invisibility=0
						for(var/obj/fairies/Fairy3/F3 in usr.fairies) if(F3&&F3.owner==usr) F3.invisibility=0
						for(var/obj/fairies/Fairy5/F5 in usr.fairies) if(F5&&F5.owner==usr) F5.invisibility=0
						if(!usr.intournament)
							spawn(deletercheck?300:1200) if(usr) usr.kesshundoing=0
							spawn(300) if(usr) src.randomhit=2
						usr.usingkesshun=0
						break
					sleep(12)
		else
			usr<<"You failed!"
			usr.kesshundoing=1
			sleep(50)
			usr.kesshundoing=0
	else usr<<"You must release your fairies!"
obj/orihime
	Zanshun
		name = "Zanshun"
		icon = 'orihime1.dmi'
		icon_state="1"
		density = 1
		layer=MOB_LAYER+1
		hitcount=0
		Del()
			var/mob/O=src.owner
			O.fairies.Remove(src)
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(src&&src.hitbysenbon)
					walk(src,0)
					return
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage=round(((O.strength+O.reiatsu)/(O.power==3?3:O.power==2?3.3:O.power==1?3.6:3.9))-((M.Mreiryoku+M.reiryokuupgrade)/5))
				if(M.knockedout)
					O<<"They can only be killed by the Attack verb."
					for(var/obj/fairies/Fairy4/F in O.fairies) if(F)
						if(F.owner==O)
							F.invisibility=0
							break
					if(src&&M) return
				if(damage >= 1)
					walk(src,0)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)
						spawn() if(M) M.Uraharastuff()
						return
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					src.hitcount-=1
					src.hitbysenbon=1
					spawn(24-(O.power+O.speed+O.ability)) if(src) src.hitbysenbon=0
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					spawn(10) if(M) switch(rand(1,4))
						if(1) if(!M.IShollow) M.blooddripright()
						if(2) if(!M.IShollow) M.blooddripleft()
					if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
					view(M) << "[M] has been hit by [O]'s Kouten Zanshun for [damage] damage"
					if(M.stam<=0) M.Death(O)
					if(src.hitcount<=0)
						O.tsubakiout=0
						del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(istype(A,/obj/)) return
mob/orihime/verb
	Zanshun()
		set name = "Kouten Zanshun"
		set category=null
		if(usr.tsubakiout)
			usr.tsubakiout=0
			usr<<"You bring back your fairy."
			for(var/obj/orihime/Zanshun/A in usr.fairies) if(A.owner==usr) del(A)
			for(var/obj/fairies/Fairy4/F in usr.fairies) if(F)
				if(F.owner==usr) F.invisibility=0
			return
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
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.doingzanshun) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.inrelease)
			if(usr.reiryoku <= 25)
				usr<<"You dont have enough reiryoku, rest!"
				return
			if(prob(usr.zanshunM))
				usr.doingzanshun = 1
				spawn(1200) if(usr) usr.doingzanshun=0
				usr.reiryoku -= 25
				usr.fatigue+=rand(0,2)
				if(usr.zanshunM<100) if(prob(20)) usr.zanshunM+=1
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				for(var/mob/M in view()) if(M.realplayer&&M in players) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Kouten Zanshun!", "OutputPane.battleoutput")
				flick("punch",usr)
				for(var/obj/fairies/Fairy4/F in usr.fairies) if(F)
					if(F.owner==usr) F.invisibility=5
				var/obj/orihime/Zanshun/S = new()
				S.icon_state="[usr.level>=500&&usr.level<1000?2:usr.level>1000?3:1]"
				S.hitcount=(usr.power==3?10:usr.power==2?8:usr.power==1?6:usr.power==0?4:4)
				usr.fairies.Add(S)
				S.owner = usr
				S.loc=usr.loc
				var/roar=0
				walk(S,usr.dir)
				sleep(5)
				walk(S,0)
				for(var/mob/M in view(0,S))
					roar=1
					break
				if(S&&roar) del(S)
				else usr.tsubakiout=1
				spawn(600) if(S&&usr.tsubakiout)
					usr.tsubakiout=0
					for(var/obj/fairies/Fairy4/F in usr.fairies) if(F)
						if(F&&usr&&F.owner==usr) F.invisibility=0
					del(S)
			else
				usr.doingzanshun=1
				usr<<"The move failed."
				usr.fatigue+=rand(1,7)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(30) usr.doingzanshun=0
		else
			usr<<"You must release your fairies!"
/*Sado Stuff*/
obj/sado
	Blast2UpperRight
		icon = 'sadoblast2.dmi'
		icon_state="upperright"
		pixel_y=32
	Blast2UpperLeft
		icon = 'sadoblast2.dmi'
		icon_state="upperleft"
		pixel_y=32
		pixel_x=-32
	Blast2LowerLeft
		icon = 'sadoblast2.dmi'
		icon_state="lowerleft"
		pixel_x=-32

obj/sado
	fullmuerte
		icon='LaMuerte.dmi'
		name=""
		pixel_x=-32
		layer=MOB_LAYER+5
		New()
			..()
			spawn(5) if(src) src.layer=TURF_LAYER+1
			spawn(1800) if(src) del(src)
mob/proc/muerte(mob/M)
	if(M&&src)
		var/damage = round((M.strength/1.5+M.reiatsu/1.5)-((src.defense/6)+(src.reiryoku+src.reiryokuupgrade/6)))
		if(src.NPC||src.died||src.safe) return
		if(src.knockedout)
			M<<"They can only be killed by the Attack verb."
			return
		if(damage >= 1&&src&&M)
			var/obj/sado/fullmuerte/A=new()
			A.loc=src.loc
			if(!src.realplayer&&!src.woken&&!src.safe)src.attacker=M
			src.stam -= damage
			M.reiryoku-=500
			view(M) << "[src] has been hit by [M]'s La Muerte for [damage]"
			spawn() if(src) src.barupdate(M);M.barupdate(src);src.barupdate(M)
			if(src.stam<=0&&src&&M) src.Death(M)
mob/sado/verb
	LaMuerte()
		set category=null
		set name = "La Muerte"
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen||usr.stunned||usr.doingmuerte) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.chargingblast) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
		if(usr.inreleasediablo)
			usr.muerte=1
			usr.doingmuerte=1
			usr.overlays+='sadocharge2.dmi'
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			step(usr,usr.dir)
			usr<<"You've initiated La Muerte, land a hit within 10 seconds!"
			spawn(100) if(usr&&usr.muerte)
				usr.muerte=0
				usr.overlays-='sadocharge2.dmi'
			spawn(1800) if(usr) usr.doingmuerte=0
mob/var/tmp/lreiatsu=0
mob/sado/verb
	Directo()
		set category=null
		set name = "Cancel Blast"
		if(usr.chargingblast)
			usr.chargingblast=0
			usr.overlays-='sadocharge.dmi'
			usr.overlays-='sadocharge.dmi'
			if(usr.lreiatsu>0) usr.reiryoku=usr.lreiatsu
			usr.lreiatsu=0
			usr.doingsadoblast1=1
			spawn(15) if(usr) usr.doingsadoblast1=0
		else usr<<"You're not charging a blast."
obj/sado
	DirectoSouthLeft
		icon = 'sadoblast3.dmi'
		icon_state="southleft"
		pixel_x=-32
	DirectoSouthRight
		icon = 'sadoblast3.dmi'
		icon_state="southright"
		pixel_x=32
	DirectoNorthLeft
		icon = 'sadoblast3.dmi'
		icon_state="northleft"
		pixel_x=-32
	DirectoNorthRight
		icon = 'sadoblast3.dmi'
		icon_state="northright"
		pixel_x=32
	DirectoWestLeft
		icon = 'sadoblast3.dmi'
		icon_state="westleft"
		pixel_y=32
	DirectoWestRight
		icon = 'sadoblast3.dmi'
		icon_state="westright"
		pixel_y=-32
	DirectoEastLeft
		icon = 'sadoblast3.dmi'
		icon_state="eastleft"
		pixel_y=32
	DirectoEastRight
		icon = 'sadoblast3.dmi'
		icon_state="eastright"
		pixel_y=-32
obj/sado
	DirectoTrailEndSouth
		name = ""
		icon = 'sadoblast3.dmi'
		icon_state="tendsouth"
		pixel_y=32
	DirectoTrailEndNorth
		name = ""
		icon = 'sadoblast3.dmi'
		icon_state="tendnorth"
		pixel_y=-32
	DirectoTrailEndEast
		name = ""
		icon = 'sadoblast3.dmi'
		icon_state="tendeast"
		pixel_x=-32
	DirectoTrailEndWest
		name = ""
		icon = 'sadoblast3.dmi'
		icon_state="tendwest"
		pixel_x=32
/*End Sado Stuff*/
mob/kidou/verb
	KuroHitsugi()
		set category=null
		set name = "90. Kuro Hitsugi"
		if(usr.knockedout) return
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
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.kidoudoing||usr.reiatsutraining||usr.soukatsuidoing||usr.byakuraidoing||usr.shakkahoudoing||usr.kurodoing) return
		if(usr.reiryoku <= 1000)
			usr<<"You don't have enough reiryoku."
			return
		if(prob(usr.kurohitsugiM))
			usr.kidoudoing=1
			flick("punch",usr)
			usr.kurodoing = 1
			usr.fatigue+=rand(10,30)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 100
			usr<<"Click someone under ten seconds to use this Kidou on them."
			spawn(100) usr.kurodoing=0
			spawn(300) usr.kidoudoing=0
		else
			usr.soukatsuidoing=1
			usr<<"The move failed."
			usr.fatigue+=rand(1,7)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			spawn(30) usr.soukatsuidoing=0
obj/kidou/Hitsugi
	icon='coffin.dmi'
	icon_state="blank"
	invisibility=1
	layer=9999999999999999999999999
	New()
		..()
		spawn(300) del(src)

obj/shield
	icon='Sheild.dmi'
	layer=99999
	density=1
	New()
		..()
		spawn(150) del(src)
mob/proc/SoccerFire()
	if(src.speed==0) spawn(60) src.doingsoccer=0
	if(src.speed==1) spawn(50) src.doingsoccer=0
	if(src.speed==2) spawn(40) src.doingsoccer=0
	if(src.speed==3) spawn(30) src.doingsoccer=0
	var/obj/karin/Soccerballfire/S=new()
	S.loc=src.loc
	S.owner=src
	walk(S,src.dir)
	src.overlays-='soccerball.dmi'
	src.overlays-='soccerball.dmi'
	if(src.power==0) spawn(3) if(S&&usr) walk_towards(S,usr)
	if(src.power==1) spawn(4) if(S&&usr) walk_towards(S,usr)
	if(src.power==2) spawn(5) if(S&&usr) walk_towards(S,usr)
	if(src.power==3) spawn(6) if(S&&usr) walk_towards(S,usr)
	spawn(20) if(S) del(S)
obj/karin
	Soccerballfire
		name = ""
		icon = 'soccerball.dmi'
		icon_state="fire"
		density = 1
		Del()
			var/mob/O=src.owner
			if(O)
				O.soccerfiring=0
				O.overlays+='soccerball.dmi'
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					if(prob(75)) M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					spawn() if(src&&O) walk_towards(O,src)
				if(M&&O&&src)
					if(M&&M.bloodmistU&&(src.dir==SOUTH&&M.dir==NORTH||src.dir==NORTH&&M.dir==SOUTH||src.dir==EAST&&M.dir==WEST||src.dir==WEST&&M.dir==EAST)) return
					if(M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating) return
					var/damage = 0
					if(O.inshikai)
						if(O.reiryoku>=O.Mstrength) damage = round(O.reiatsu/2.1-(M.Mreiryoku+M.reiryokuupgrade)/10)
						else damage = round(O.strength/2.1-(M.defense)/10)
					else
						if(O.reiryoku>=O.Mstrength) damage = round(O.reiatsu/1.9-(M.Mreiryoku+M.reiryokuupgrade)/10)
						else damage = round(O.strength/1.9-(M.defense)/10)
					if(M.knockedout) return
					if(damage >= 1&&M!=O&&!src.hitting)
						if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
							M.dir=get_dir(M.loc,src.loc)
							spawn() if(M) M.Uraharastuff()
							return
						if(!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						M.explode()
						view(M) << "[M] has been hit by [O]'s Soccerball for [damage] damage"
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						if(M.stam<=0&&!M.knockedout) M.Death(O)
						spawn() if(src&&O) walk_towards(O,src)
					else if(M==O) del(src)
			if(istype(A,/turf/))
				var/mob/O = src.owner
				spawn() if(src&&O) walk_towards(O,src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
			if(istype(A,/obj/))
				var/mob/O = src.owner
				spawn() if(src&&O) walk_towards(O,src)
obj/kanonji
	Kanonball
		name = ""
		icon = 'goldenkanonball.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M==O)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if(src&&M)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) del(src)
					if(src&&M)
						var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/15)
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							del(src)
						if(damage >= 1)
							if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
								M.dir=get_dir(M.loc,src.loc)
								spawn() if(M) M.Uraharastuff()
								return
							if(!M.realplayer&&!M.safe)
								if(M&&O)
									M.attacker=O
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
							if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)
								M.stam -= damage
								M.wound+=1
								spawn() if(M) M.barupdate(O);O.barupdate(M)
								M.explode()
								step(M,M.dir)
								if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
								view(M) << "[M] has been hit by [O]'s Golden Kanonball for [damage] damage"
								if(M.stam<=0) M.Death(O)
					if(src) del(src)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=3000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/obj/targetthing))
				var/obj/targetthing/T = A
				T.icon_state="hit"
				spawn(100) T.icon_state=""
				var/mob/O = src.owner
				O.exp+=rand(20,80)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density) del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'

					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) return
mob/kidou/verb
	Kanonji()
		set category=null
		set name = "Kanonball"
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(usr.knockedout) return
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
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.byakuraidoing) return
		if(usr.reiryoku <= 60)
			usr<<"You dont have enough reiryoku, rest!"
			return
		else
			usr.byakuraidoing = 1
			spawn(50) usr.byakuraidoing=0
			flick("punch",usr)
			for(var/mob/M in view(usr)) if(M.realplayer&&M in players) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Golden... KANONBALL!", "OutputPane.battleoutput")
			var/obj/kanonji/Kanonball/S = new()
			S.owner = usr
			S.loc = usr.loc
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 60
			var/timerness=0
			if(usr.wearingclothes["kanonjicane"]==1)
				walk(S,usr.dir,0)
				if(usr.inshikai) timerness=6
				spawn(7) if(usr) del(S)
			else
				walk(S,usr.dir,4)
				if(usr.inshikai) timerness=24
				spawn(28) if(usr) del(S)
			if(timerness)
				spawn(timerness) if(S)
					for(var/turf/T in oview(1,S)) spawn() if(usr.loc!=T) T.explode()
					for(var/mob/M in oview(1,S)) spawn() if(M&&M!=usr)
						var/damage=round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/8)
						if(!M.safe&&!M.died&&!M.NPC)
							if((!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) usr<<"You can't damage NPCs of your own position."
							else
								spawn() if(M) M.barupdate(usr);usr.barupdate(M)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								if(M) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)M.stam -=damage;M.wound+=2
								if(M.stam <= 0) M.Death(usr)
						else
							if(istype(M,/mob/enemies/survivalmobs))
								M.hitpoints-=1
								M.explode()
								if(M.hitpoints<=0) M.Death(usr)
obj/jinta
	Taunt
		name = ""
		icon = 'taunts.dmi'
		density = 0
		pixel_y=32
		New()
			..()
			spawn(70) del(src)
mob/jinta/verb
	Taunt()
		set category=null
		set name = "Taunt"
		if(usr.inshikai)
			usr<<"You don't seem to be in the mood.."
			return
		if(usr.hasusedtaunt)
			usr<<"You've used taunt recently."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(usr.knockedout) return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.fatigue>=75)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.shakkahoudoing) return
		if(usr.reiryoku <= 250)
			usr<<"You dont have enough reiryoku, rest!"
			return
		else
			usr.hasusedtaunt=1
			flick("punch",usr)
			usr.fatigue+=25
			for(var/mob/M in view(usr)) if(M!=usr&&!M.insurvival&&!M.insantaevent&&M.realplayer&&M in players)
				if(M&&usr&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
					M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] taunts you!", "OutputPane.battleoutput")
					M.UndoRelease()
					M.overlays+='angry.dmi'
					spawn(300) if(M) M.overlays-='angry.dmi'
			var/obj/jinta/Taunt/S = new(usr.loc)
			S.owner = usr
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			switch(rand(1,3))
				if(1) S.icon_state="Laugh"
				if(2) S.icon_state="Snicker"
				if(3) S.icon_state="Tongue"
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 250
			spawn(3200) if(usr) usr.hasusedtaunt=0
obj/ururu
	Rockets
		name = ""
		icon = 'rockets.dmi'
		density = 1
		layer=99
		New()
			..()
			spawn(150) if(src) del(src)
		Del()
			src.explode()
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					src.explode()
					del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/1.4-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(O.ability==1) damage = round(O.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(O.ability==2) damage = round(O.reiatsu/1.2-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(O.ability==3) damage = round(O.reiatsu/1.1-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)
						spawn() if(M) M.Uraharastuff()
						return
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						del(src)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					spawn(10) if(M) switch(rand(1,4))
						if(1) M.blooddripright()
						if(2) M.blooddripleft()
					if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
					view(M) << "[M] has been hit by [O]'s Rockets for [damage] damage"

					M.explode()
					if(M.stam<=0) M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=3000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/obj/targetthing))
				var/obj/targetthing/T = A
				T.icon_state="hit"
				spawn(100) T.icon_state=""
				var/mob/O = src.owner
				O.exp+=rand(20,80)
				src.explode()
				del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'

					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) return
		Move()
			..()
			if(src.dir!=NORTHWEST&&src.dir!=NORTHEAST&&src.dir!=SOUTHWEST&&src.dir!=SOUTHEAST)
				var/obj/ururu/rockettrail/T = new()
				if(src.dir == NORTH)
					T.loc = src.loc
					T.y = src.y-1
					T.dir = src.dir
				if(src.dir == SOUTH)
					T.loc = src.loc
					T.y = src.y+1
					T.dir = src.dir
				if(src.dir == WEST)
					T.loc = src.loc
					T.x = src.x+1
					T.dir = src.dir
				if(src.dir == EAST)
					T.loc = src.loc
					T.x = src.x-1
					T.dir = src.dir
				var/mob/O = src.owner
				for(var/obj/ururu/rockettrail/L in O.loc) if(L) del(L)
			else
				var/obj/ururu/rockettrail/T = new()
				var/obj/ururu/rockettrail/TO = new()
				if(src.dir == NORTHWEST)
					T.loc = src.loc
					T.y = src.y-1
					T.dir = src.dir
					T.x = src.x+1
					TO.loc = src.loc
					TO.y = src.y-1
					TO.x = src.x+1
					TO.dir = src.dir
					TO.pixel_y=16
					TO.pixel_x=-16
				if(src.dir == SOUTHWEST)
					T.loc = src.loc
					T.y = src.y+1
					T.x = src.x+1
					T.dir = src.dir
					TO.loc = src.loc
					TO.y = src.y+1
					TO.x = src.x+1
					TO.dir = src.dir
					TO.pixel_y=-16
					TO.pixel_x=-16
				if(src.dir == SOUTHEAST)
					T.loc = src.loc
					T.x = src.x-1
					T.y= src.y+1
					T.dir = src.dir
					TO.loc = src.loc
					TO.y = src.y+1
					TO.x = src.x-1
					TO.dir = src.dir
					TO.pixel_y=-16
					TO.pixel_x=16
				if(src.dir == NORTHEAST)
					T.loc = src.loc
					T.y = src.y-1
					T.x = src.x-1
					T.dir = src.dir
					TO.loc = src.loc
					TO.y = src.y-1
					TO.x = src.x-1
					TO.dir = src.dir
					TO.pixel_y=16
					TO.pixel_x=16
				var/mob/O = src.owner
				for(var/obj/ururu/rockettrail/L in O.loc) if(L) del(L)
obj/ururu/rockettrail
	icon='rockets.dmi'
	icon_state="trail"
	density=0
	New()
		..()
		spawn(10) del(src)
obj/rage/auratop
	icon='rageaura.dmi'
	icon_state="top"
	pixel_y=32
	layer=99
obj/rage/aura
	icon='rageaura.dmi'
	layer=99

obj/kidou
	Hadouken
		name = "Hadouken"
		icon = 'hadouken.dmi'
		density = 1
		invisibility=1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.Mreiatsu/1.3-M.Mreiatsu/7)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						del(src)
					M.stam -= damage
					spawn() if(M) M.barupdate()
					M.explode()
					view(M) << "[M] has been hit by [O]'s Hadouken for [damage] damage"
					if(M.stam<=0) M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/targetthing))
				var/obj/targetthing/T = A
				T.icon_state="hit"
				spawn(100) T.icon_state=""
				var/mob/O = src.owner
				O.exp+=rand(20,80)
				O.LevelUp()
				del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					switch(rand(1,4)) if(1) T.life-=rand(0,1)
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) del(src)
obj/kidou
	Kamehamehatail
		icon='kamehameha.dmi'
		icon_state="tail"
		density=0
		invisibility=1
		New()
			..()
			spawn(15) del(src)
	Kamehamehahead
		name="Kamehameha"
		icon='kamehameha.dmi'
		icon_state="head"
		density = 1
		invisibility=1
		New()
			..()
			spawn(50) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.Mreiatsu)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						del(src)
					M.stam -= damage
					step(M,src.dir)
					src.thit=1
					spawn() if(M) M.barupdate()
					if(M.stam<=0) M.Death(O)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(!src.thit)
						if(src.dir==NORTH) src.y+=1
						if(src.dir==SOUTH) src.y-=1
						if(src.dir==WEST) src.x-=1
						if(src.dir==EAST) src.x+=1
						src.explode()
					else del(src)
				else del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					switch(rand(1,4)) if(1) T.life-=rand(0,1)
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) del(src)
		Move()
			..()
			var/obj/kidou/Kamehamehatail/T=new()
			T.dir=src.dir
			if(src.dir==NORTH) T.loc=locate(src.x,src.y-1,src.z)
			if(src.dir==SOUTH) T.loc=locate(src.x,src.y+1,src.z)
			if(src.dir==WEST) T.loc=locate(src.x+1,src.y,src.z)
			if(src.dir==EAST) T.loc=locate(src.x-1,src.y,src.z)

obj
	SoukyokuHead
		icon='soukyoku.dmi'
		icon_state="1"
		name="Soukyoku"
		New()
			..()
			overlays+=/obj/SoukyokuTop
			overlays+=/obj/SoukyokuMid
			overlays+=/obj/SoukyokuBottom
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = 1000000
				if(damage >= 1)
					if(!M.realplayer&&!M.safe)

						spawn() if(M) M.attacker=O
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						del(src)
					M.stam -= damage
					spawn() if(M) M.barupdate()
					spawn(10)
						switch(rand(1,4))
							if(1) if(!M.IShollow) M.blooddripright()
							if(2) if(!M.IShollow) M.blooddripleft()
					view(M) << "[M] has been executed."
					if(M.stam<=0) M.Death(O)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)

			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density) del(src)
			if(istype(A,/obj/targetthing))
				var/obj/targetthing/T = A
				T.icon_state="hit"
				spawn(100) T.icon_state=""
				var/mob/O = src.owner
				O.exp+=rand(20,80)
				O.LevelUp()
				del(src)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'

					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/)) return

	SoukyokuTop
		icon='soukyoku.dmi'
		icon_state="2"
		pixel_y=-32
	SoukyokuMid
		icon='soukyoku.dmi'
		icon_state="3"
		pixel_y=-64
	SoukyokuBottom
		icon='soukyoku.dmi'
		icon_state="4"
		pixel_y=-96