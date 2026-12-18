obj/commander
	invisibility=1
	AuraMid
		icon='CC aura.dmi'
		icon_state=""
		layer=MOB_LAYER+99
		pixel_x=-32
obj/kenpachi
	invisibility=1
	AuraBottomMiddle
		icon='bigkenpachi.dmi'
		icon_state="bottommiddle"
		New()
			..()
			src.overlays+=/obj/kenpachi/AuraBottomRight
			src.overlays+=/obj/kenpachi/AuraBottomLeft
			src.overlays+=/obj/kenpachi/AuraMiddleRight
			src.overlays+=/obj/kenpachi/AuraMiddleLeft
			src.overlays+=/obj/kenpachi/AuraMiddle
			src.overlays+=/obj/kenpachi/AuraTopRight
			src.overlays+=/obj/kenpachi/AuraTopLeft
			src.overlays+=/obj/kenpachi/AuraTopMiddle
			src.overlays+=/obj/kenpachi/RocksLeft
			src.overlays+=/obj/kenpachi/RocksRight
			src.overlays+=/obj/kenpachi/RocksMiddle
	RocksLeft
		icon='bigkenpachi.dmi'
		icon_state="rocksleft"
		pixel_x=-32
	RocksRight
		icon='bigkenpachi.dmi'
		icon_state="rocksright"
		pixel_x=32
	RocksMiddle
		icon='bigkenpachi.dmi'
		icon_state="rocksmiddle"
		layer=MOB_LAYER+99
	AuraBottomRight
		icon='bigkenpachi.dmi'
		icon_state="bottomright"
		pixel_x=32
	AuraBottomLeft
		icon='bigkenpachi.dmi'
		icon_state="bottomleft"
		pixel_x=-32
	AuraMiddleRight
		icon='bigkenpachi.dmi'
		icon_state="middleright"
		pixel_y=32
		pixel_x=32
	AuraMiddleLeft
		icon='bigkenpachi.dmi'
		icon_state="middleleft"
		pixel_x=-32
		pixel_y=32
	AuraMiddle
		icon='bigkenpachi.dmi'
		icon_state="middle"
		pixel_y=32
	AuraTopLeft
		icon='bigkenpachi.dmi'
		icon_state="topleft"
		pixel_y=64
		pixel_x=-32
	AuraTopRight
		icon='bigkenpachi.dmi'
		icon_state="topright"
		pixel_y=64
		pixel_x=32
	AuraTopMiddle
		icon='bigkenpachi.dmi'
		icon_state="topmiddle"
		pixel_y=64
obj/maskremoval
	invisibility=1
	ABottomMiddle
		icon='maskremoval.dmi'
		icon_state="bottommiddle"
		layer=MOB_LAYER+1
		New()
			..()
			src.overlays+=/obj/maskremoval/ABottomRight
			src.overlays+=/obj/maskremoval/ABottomLeft
			src.overlays+=/obj/maskremoval/AMiddleRight
			src.overlays+=/obj/maskremoval/AMiddleLeft
			src.overlays+=/obj/maskremoval/AMiddle
			src.overlays+=/obj/maskremoval/ATopRight
			src.overlays+=/obj/maskremoval/ATopLeft
			src.overlays+=/obj/maskremoval/ATopMiddle
	ABottomRight
		icon='maskremoval.dmi'
		icon_state="bottomright"
		pixel_x=32
		layer=MOB_LAYER+1
	ABottomLeft
		icon='maskremoval.dmi'
		icon_state="bottomleft"
		pixel_x=-32
		layer=MOB_LAYER+1
	AMiddleRight
		icon='maskremoval.dmi'
		icon_state="middleright"
		pixel_y=32
		pixel_x=32
		layer=MOB_LAYER+1
	AMiddleLeft
		icon='maskremoval.dmi'
		icon_state="middleleft"
		pixel_x=-32
		pixel_y=32
		layer=MOB_LAYER+1
	AMiddle
		icon='maskremoval.dmi'
		icon_state="middle"
		pixel_y=32
		layer=MOB_LAYER+1
	ATopLeft
		icon='maskremoval.dmi'
		icon_state="topleft"
		pixel_y=64
		pixel_x=-32
		layer=MOB_LAYER+1
	ATopRight
		icon='maskremoval.dmi'
		icon_state="topright"
		pixel_y=64
		pixel_x=32
		layer=MOB_LAYER+1
	ATopMiddle
		icon='maskremoval.dmi'
		icon_state="topmiddle"
		pixel_y=64
		layer=MOB_LAYER+1
obj/Bankai
	invisibility=1
	baboonsnake0
		New()
			..()
			src.overlays+=/obj/Bankai/baboonsnake00
			src.overlays+=/obj/Bankai/baboonsnake10
			src.overlays+=/obj/Bankai/baboonsnake20
			src.overlays+=/obj/Bankai/baboonsnake30
			src.underlays+=/obj/Bankai/baboonsnake01
			src.underlays+=/obj/Bankai/baboonsnake11
			src.underlays+=/obj/Bankai/baboonsnake21
			src.underlays+=/obj/Bankai/baboonsnake02
			src.underlays+=/obj/Bankai/baboonsnake12
			src.underlays+=/obj/Bankai/baboonsnake22
			src.underlays+=/obj/Bankai/baboonsnake13
			src.underlays+=/obj/Bankai/baboonsnake23
			spawn(30) if(src) del(src)
	baboonsnake00
		icon='baboonsnake.dmi'
		icon_state="0,0"
		pixel_x=16
		pixel_y=16
		layer=MOB_LAYER+1
	baboonsnake10
		icon='baboonsnake.dmi'
		icon_state="1,0"
		pixel_x=48
		pixel_y=16
		layer=MOB_LAYER+1
	baboonsnake20
		icon='baboonsnake.dmi'
		icon_state="2,0"
		pixel_x=80
		pixel_y=16
		layer=MOB_LAYER+1
	baboonsnake30
		icon='baboonsnake.dmi'
		icon_state="3,0"
		pixel_x=112
		pixel_y=16
		layer=MOB_LAYER+1
	baboonsnake01
		icon='baboonsnake.dmi'
		icon_state="0,1"
		pixel_x=16
		pixel_y=48
	baboonsnake11
		icon='baboonsnake.dmi'
		icon_state="1,1"
		pixel_y=48
		pixel_x=48
	baboonsnake21
		icon='baboonsnake.dmi'
		icon_state="2,1"
		pixel_y=48
		pixel_x=80
	baboonsnake02
		icon='baboonsnake.dmi'
		icon_state="0,2"
		pixel_y=80
		pixel_x=16
	baboonsnake12
		icon='baboonsnake.dmi'
		icon_state="1,2"
		pixel_y=80
		pixel_x=48
	baboonsnake22
		icon='baboonsnake.dmi'
		icon_state="2,2"
		pixel_y=80
		pixel_x=80
	baboonsnake13
		icon='baboonsnake.dmi'
		icon_state="1,3"
		pixel_y=112
		pixel_x=48
	baboonsnake23
		icon='baboonsnake.dmi'
		icon_state="2,3"
		pixel_y=112
		pixel_x=80
obj/spinblade
	invisibility=1
	density=0
	SpinBlade1
		icon='Z_Jiroubou.dmi'
		icon_state="nw"
	SpinBlade2
		icon='Z_Jiroubou.dmi'
		icon_state="ne"
	SpinBlade3
		icon='Z_Jiroubou.dmi'
		icon_state="sw"
	SpinBlade4
		icon='Z_Jiroubou.dmi'
		icon_state="se"
	SpinBlade5
		icon='Z_Jiroubou.dmi'
		icon_state="n"
	SpinBlade6
		icon='Z_Jiroubou.dmi'
		icon_state="w"
	SpinBlade7
		icon='Z_Jiroubou.dmi'
		icon_state="e"
	SpinBlade8
		icon='Z_Jiroubou.dmi'
		icon_state="s"
	SpinBlade9
		icon='Z_Jiroubou.dmi'
		icon_state="c"
	Del()
		var/mob/O=src.owner
		O.shuriken.Remove(src)
		..()
	Bump(A)
		if(!src.owner) del(src)
		if(ismob(A))
			var/mob/M = A
			var/mob/O = src.owner
			if(istype(M,/mob/enemies/survivalmobs))
				M.hitpoints-=0.25
				if(M.hitpoints<=0) M.Death(O)
			if(M&&M!=O&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&M!=O&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&M!=O&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&M!=O&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU) return
			if(M&&O)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage=round((O.reiatsu/(O.power==3?4:O.power==2?4.5:O.power==1?5:5.5))-((M.reiryoku+M.reiryokuupgrade)/8))
				if(M.knockedout&&!M.died&&!M.safe&&!M.NPC)
					src.loc=locate(M.x,M.y,M.z)
					return
				if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai))
					M.dir=get_dir(M.loc,src.loc)
					spawn() if(M) M.Uraharastuff()
					return
				if(!M.realplayer&&!M.safe)
					if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
				if(damage>=1&&M!=O)
					src.loc=locate(M.x,M.y,M.z)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)M.stam -= round(damage)
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					spawn(10) if(M) switch(rand(1,20))
						if(1) M.bloodsprayright()
						if(2) M.bloodsprayleft()
						if(3) M.blooddripright()
						if(4) M.blooddripleft()
				if(M.stam<=0) M.Death(O)
				if(M==O)
					src.loc=locate(M.x,M.y,M.z)
					if(!O.firingshuriken)
						src.fired=0
						src.density=0
						walk(src,0)
					return
		if(istype(A,/obj/defense)&&barrierdefense>0) return
		if(istype(A,/turf/)&&istype(src,/obj/spinblade/SpinBlade9))
			var/turf/T=A
			if(!T.indestructable)
				if(src.dir==NORTH) src.loc=locate(src.x,min(200,(src.x+1)),src.z)
				if(src.dir==SOUTH) src.loc=locate(src.x,max(1,(src.y-1)),src.z)
				if(src.dir==WEST) src.loc=locate(max(1,(src.x-1)),src.y,src.z)
				if(src.dir==EAST) src.loc=locate(min(200,(src.x+1)),src.y,src.z)
				if(src.dir==NORTHWEST) src.loc=locate(max(1,(src.x-1)),min(200,(src.x+1)),src.z)
				if(src.dir==NORTHEAST) src.loc=locate(min(200,(src.x+1)),min(200,(src.x+1)),src.z)
				if(src.dir==SOUTHWEST) src.loc=locate(max(1,(src.x-1)),max(1,(src.y-1)),src.z)
				if(src.dir==SOUTHEAST) src.loc=locate(min(200,(src.x+1)),max(1,(src.y-1)),src.z)
				src.explode()
		if(istype(A,/obj/Bankai/RenjiTrail))
			var/obj/Bankai/RenjiTrail/T = A
			if(prob(4)) del(T)
			else return
		if(istype(A,/obj/Bankai/RenjiTrail))
			var/obj/Bankai/RenjiTrail/T = A
			if(prob(5))
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else del(T)
		if(istype(A,/obj/)&&!istype(A,/obj/Bankai/Yamafire/)&&!istype(A,/obj/jakka/Shoen))
			var/obj/M = A
			src.loc=locate(M.x,M.y,M.z)

obj/bankai
	poison2
		icon = 'poisongas.dmi'
		density = 1
		New()
			..()
			spawn(64) del(src)

mob/proc/SoukEffect(var/a as num)
	var
		count=0
		loopamount=4
	if(!src.resting) src.Frozen=1
	src.stunned=1
	if(src.realplayer) src<<"You've been stunned!"
	while(loopamount)
		if(!src||!loopamount) break
		for(var/turf/T in oview(1,src)) if(T.density) count++
		for(var/obj/T in get_step(src,src.dir)) if(T.density) count++
		for(var/mob/T in get_step(src,src.dir)) count++
		if(count||loopamount==1)
			src.explode()
			if(!src.resting) src.Frozen=0
			break
		if(!count)
			if(src.dir==NORTH) src.loc=locate(src.x,min(200,(src.y+1)),src.z)
			if(src.dir==SOUTH) src.loc=locate(src.x,max(1,(src.y-1)),src.z)
			if(src.dir==WEST) src.loc=locate(max(1,(src.x-1)),src.y,src.z)
			if(src.dir==EAST) src.loc=locate(min(200,(src.x+1)),src.y,src.z)
		loopamount--
		sleep(1)
	spawn(a) if(src)
		if(src.realplayer) src<<"You are unstunned."
		src.stunned=0

mob/proc/Paralyze(var/a as num)
	src.stunned=1
	if(src.realplayer) src<<"You've been frozen!"
	spawn(a) if(src)
		if(src.realplayer) src<<"You are unfrozen."
		src.stunned=0

mob/proc/Blinded(var/a as num)
	var/roar=src.sight
	src.sight=1
	if(src.realplayer) src<<"You've been blinded!"
	spawn(a) if(src)
		if(src.realplayer) src<<"You are unblinded."
		src.sight=roar

obj/bankai
	poison
		icon = 'poisongas.dmi'
		density = 0
		layer=9999
		New()
			..()
			spawn(60) del(src)

obj/Bankai
	invisibility=1
	Toushiback
		icon='toushi1.dmi'
		layer=MOB_LAYER+99
	MayuriBottomRight
		icon='mayuribankai.dmi'
		icon_state="bottomright"
		density=1
		New()
			..()
			overlays+=/obj/Bankai/MayuriBottomRightRight
			overlays+=/obj/Bankai/MayuriBottomLeft
			overlays+=/obj/Bankai/MayuriMidRight
			overlays+=/obj/Bankai/MayuriMidLeft
			overlays+=/obj/Bankai/MayuriUpLeft
			overlays+=/obj/Bankai/MayuriUpRight
			overlays+=/obj/Bankai/MayuriMidRightRight
	MayuriBottomRightRight
		icon='mayuribankai.dmi'
		icon_state="bottomrightright"
		density=1
		pixel_x=32
	MayuriBottomLeft
		icon='mayuribankai.dmi'
		icon_state="bottomleft"
		density=1
		pixel_x=-32
	MayuriMidRight
		icon='mayuribankai.dmi'
		icon_state="midright"
		density=1
		pixel_y=32
	MayuriMidRightRight
		icon='mayuribankai.dmi'
		icon_state="midrightright"
		density=1
		pixel_y=32
		pixel_x=32
	MayuriMidLeft
		icon='mayuribankai.dmi'
		icon_state="midleft"
		density=1
		pixel_y=32
		pixel_x=-32
	MayuriUpRight
		icon='mayuribankai.dmi'
		icon_state="upright"
		density=1
		pixel_y=64
	MayuriUpLeft
		icon='mayuribankai.dmi'
		icon_state="upleft"
		density=1
		pixel_y=64
		pixel_x=-32
obj/shikai
	ShunsuiMiddle
		icon='blank.dmi'
		layer=999
		New()
			..()
			overlays+=/obj/shikai/ShunsuiNorth
			overlays+=/obj/shikai/ShunsuiSouth
			overlays+=/obj/shikai/ShunsuiEast
			overlays+=/obj/shikai/ShunsuiWest
	ShunsuiNorth
		layer=999
		icon='Shunsui-swords-north.dmi'
		pixel_y=32
	ShunsuiSouth
		layer=999
		icon='Shunsui-swords-south.dmi'
		pixel_y=-32
	ShunsuiEast
		layer=999
		icon='Shunsui-swords-east.dmi'
		pixel_x=32
	ShunsuiWest
		layer=999
		icon='Shunsui-swords-west.dmi'
		pixel_x=-32
obj/Szayel
	RightWings
		icon='szayelright.dmi'
		pixel_x=32
	LeftWings
		icon='szayelleft.dmi'
		pixel_x=-32
obj/Nnoitora
	layer=98
	TopLeft
		icon='Ntopleft.dmi'
		pixel_x=-32
		pixel_y=32
	TopMid
		icon='Ntopmid.dmi'
		pixel_y=32
	TopRight
		icon='Ntopright.dmi'
		pixel_x=32
		pixel_y=32
	MidLeft
		icon='Nmidleft.dmi'
		pixel_x=-32
	MidMid
		icon='Nmidmid.dmi'
	MidRight
		icon='Nmidright.dmi'
		pixel_x=32
obj/Ulquiorra
	fullulq
		icon='ulqres.dmi'
		pixel_x=-32
mob/Shikai/verb
	Stark()
		set category=null
		set name = "Soul Wolves"
		if(!usr.inshikai)
			usr<<"Can only be done in your release."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.Frozen) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.byakuraidoing||usr.shakkahoudoing||usr.soukatsuidoing) return
		if(usr.reiryoku <= 350)
			usr<<"You dont have enough reiryoku!"
			return
		else
			usr.soukatsuidoing=1
			usr.reiryoku-=150
			usr.firingwolf=1
			spawn(14) usr.firingwolf=0
			if(usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			spawn(600) usr.soukatsuidoing=0
			var/obj/Shikai/Wolf/W = new(usr.loc)
			W.owner=usr
			walk(W,usr.dir,1)
			var/obj/Shikai/Wolf/A = new(usr.loc)
			A.owner=usr
			walk(A,usr.dir,1)
			if(usr.dir==SOUTH||usr.dir==NORTH)
				W.x-=1
				A.x+=1
			if(usr.dir==WEST||usr.dir==EAST)
				W.y-=1
				A.y+=1
			spawn(14)
				if(A)
					A.icon=null
					A.wolfexplode()
				if(W)
					W.icon=null
					W.wolfexplode()
				spawn() if(A) for(var/mob/M in range(2,A)) if(M&&usr&&A&&M!=usr)
					if(istype(M,/mob/enemies/survivalmobs))
						M.hitpoints-=1
						M.explode()
						if(M.hitpoints<=0) M.Death(usr)
					if(M.NPC||M.died||M.safe||istype(usr,/mob/enemies/MGHollow/)&&istype(M,/mob/enemies/MGHollow/))
						A.loc=M.loc
						return
					else
						var/damage = round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
						if(damage>0)
							if(A&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||A&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||A&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||A&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2)
								M.dir=get_dir(M.loc,A.loc)
								spawn() if(M) M.Uraharastuff()
								return
							A.bumped=1
							if(!M.realplayer&&!M.safe)
								if(M&&usr)
									M.attacker=usr
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
							if(M.knockedout) return
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
							spawn(1) if(A&&M) step(M,A.dir)
							if(M&&usr&&M!=usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))) M.stam -= round(damage)
							if(M.stam<=0) M.Death(usr)
					del(A)
				spawn() if(W) for(var/mob/M in range(2,W)) if(M&&usr&&W&&M!=usr)
					if(istype(M,/mob/enemies/survivalmobs))
						M.hitpoints-=1
						M.explode()
						if(M.hitpoints<=0) M.Death(usr)
					if(M.NPC||M.died||M.safe||istype(usr,/mob/enemies/MGHollow/)&&istype(M,/mob/enemies/MGHollow/))
						W.loc=M.loc
						return
					else
						var/damage = round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
						if(damage>0)
							if(W&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||W&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||W&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||W&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2)
								M.dir=get_dir(M.loc,W.loc)
								spawn() if(M) M.Uraharastuff()
								return
							W.bumped=1
							if(!M.realplayer&&!M.safe)
								if(M&&usr)
									M.attacker=usr
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
							if(M.knockedout) return
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
							spawn(1) if(W&&M) step(M,W.dir)
							if(M&&usr&&M!=usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))) M.stam -= round(damage)
							if(M.stam<=0) M.Death(usr)
					del(W)
obj/Shikai
	Wolf
		icon = 'coyoteStarkRes.dmi'
		icon_state="wolves"
		density = 1
		New()
			..()
			spawn(20) del(src)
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
				if(M.NPC||M.died||M.safe||M==O)
					src.loc=locate(M.x,M.y,M.z)
					return
				if(M.inshikai&&M.nell)
					M.gainflick()
					M.absorbedcero=1
					for(var/obj/kidou/L in range(M)) if(O&&L.owner==O) del(src)
				else
					var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/3.5)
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
						src.icon=null
						src.wolfexplode()
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						spawn(1) if(src&&M) step(M,src.dir)
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage/4.5)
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

mob/var
	clone=0
	owner
mob/proc/SzayelCopy(mob/M)
	var/mob/enemies/Copy/C=new()
	if(C&&src)
		C.Position=src.Position
		C.loc=src.loc
		C.Mstam=src.Mstam/4
		C.stam=C.Mstam
		C.Mstrength=src.Mstrength/4
		C.strength=src.strength/4
		C.reiatsu=src.reiatsu/4
		C.Mreiatsu=src.Mreiatsu/4
		C.reiryoku=0
		C.defense=0
		C.icon=src.icon
		C.overlays=src.overlays
		C.owner=M
		C.underlays=src.underlays
		C.name="[src.name] Copy"
		step(C,src.dir)
		C.attacker=src
		spawn() if(C) C.wakeUp()
		if(src.wieldingsword) C.wieldingsword=1
		if(src.ISquincy)
			C.ISquincy=1
			C.icon_state="Bow Stance"
obj/Shikai
	SzayelInk
		icon = 'Grimm.dmi'
		icon_state="one"
		density = 1
		invisibility=1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				if(!M.realplayer) del(src)
				if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
					M.dir=get_dir(M.loc,src.loc)
					spawn() if(M) M.Uraharastuff()
					return
				if(M.knockedout)
					O<<"They can only be killed by the Attack verb."
					del(src)
				spawn() if(M&&M.realplayer)
					if(O.shikaiM<100) switch(rand(1,30)) if(1) O.shikaiM+=1
					M.SzayelCopy(O)
				view(M) << "[M] has been hit by [O]'s Ink Strike"
				if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
				src.loc=null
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
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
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
			if(istype(A,/obj/Shikai/SzayelInk))
				var/obj/Shikai/SzayelInk/T = A
				src.loc=T.loc
			else if(istype(A,/obj)) del(src)
mob/proc/shawlonghit(mob/M)
	src.eviserating=1
	var/oldloc=src.loc
	if(M&&src)
		spawn() src.newlocate(M)
		flick("punch",src)
		var/damage=round(src.strength/4-M.defense/8)
		spawn()M.explode()
		spawn()M.SliceHit()
		if(M&&src&&!src.insurvival&&!M.insurvival&&(!M.realplayer||src.guildname!=M.guildname||src.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&!src.undershield&&M.owner!=src) M.stam-=damage
		if(M.stam<=0&&!M.knockedout) M.Death(src)
		spawn() if(M) M.barupdate(src);src.barupdate(M)
	sleep(3)
	if(M&&src)
		src.newlocate(M)
		flick("punch",src)
		var/damage=round(src.strength/4-M.defense/8)
		spawn(1)M.explode()
		spawn(2)M.SliceHit()
		if(M&&src&&!src.insurvival&&!M.insurvival&&(!M.realplayer||src.guildname!=M.guildname||src.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&!src.undershield&&M.owner!=src) M.stam-=damage
		if(M.stam<=0&&!M.knockedout) M.Death(src)
		spawn() if(M) M.barupdate(src);src.barupdate(M)
	sleep(8)
	if(M&&src)
		src.newlocate(M)
		flick("punch",src)
		var/damage=round(src.strength/4-M.defense/8)
		spawn(1)M.explode()
		spawn(2)M.SliceHit()
		if(M&&src&&!src.insurvival&&!M.insurvival&&(!M.realplayer||src.guildname!=M.guildname||src.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&!src.undershield&&M.owner!=src) M.stam-=damage
		if(M.stam<=0&&!M.knockedout) M.Death(src)
		spawn() if(M) M.barupdate(src);src.barupdate(M)
	src.loc=oldloc
	src.eviserating=0
mob/Shikai/verb
	Shawlong()
		set category=null
		set name = "Eviscerate"
		if(!usr.inshikai)
			usr<<"Can only be done in your release."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.Frozen) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.byakuraidoing||usr.shakkahoudoing||usr.soukatsuidoing) return
		if(usr.reiryoku <= 350)
			usr<<"You dont have enough reiryoku!"
			return
		else
			usr<<"Initiating Eviscerate.."
			usr.soukatsuidoing=1
			usr.reiryoku-=150
			if(usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			spawn(3000) usr.soukatsuidoing=0
			if(usr.speed==0)
				usr.fatigue+=rand(5,10)
				for(var/mob/M in players& get_step(usr,usr.dir)) if(M&&!M.safe&&!M.died&&!M.knockedout&&!M.NPC) usr.shawlonghit(M)
			if(usr.speed==1)
				usr.fatigue+=rand(4,9)
				for(var/mob/M in players& oview(1)) if(M&&!M.safe&&!M.died&&!M.knockedout&&!M.NPC) usr.shawlonghit(M)
			if(usr.speed==2)
				usr.fatigue+=rand(3,8)
				for(var/mob/M in players& oview(2)) if(M&&!M.safe&&!M.died&&!M.knockedout&&!M.NPC) usr.shawlonghit(M)
			if(usr.speed==3)
				usr.fatigue+=rand(2,7)
				for(var/mob/M in players& oview(3)) if(M&&!M.safe&&!M.died&&!M.knockedout&&!M.NPC) usr.shawlonghit(M)
	Barragan()
		set category=null
		set name = "Drain Radius"
		if(usr.drainradius==3)
			usr.drainradius=1
			usr<<"Your drain radius is now set to three tiles and has made your resurreccion drain your reiatsu at the normal rate."
			return
		if(usr.drainradius==2)
			usr.drainradius=3
			usr<<"Your drain radius is now set to five tiles and has made your resurreccion drain your reiatsu at two times the normal rate and has increased the power of your health draining capabilities."
			return
		if(usr.drainradius==1)
			usr.drainradius=2
			usr<<"Your drain radius is now set to four tiles and has made your resurreccion drain your reiatsu at four times the normal rate and has increased the power of your fatigue draining capabilities."
			return
	Szayel1()
		set category=null
		set name = "Body Imitation"
		if(!usr.inshikai)
			usr<<"Can only be done in your release."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(usr.knockedout||usr.insurvival) return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.Frozen) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr<<"You are too tired, rest."
			return
		if(usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(usr.shadowsparring||usr.reiatsutraining||usr.byakuraidoing) return
		if(usr.reiryoku <= 200)
			usr<<"You dont have enough reiryoku!"
			return
		else
			usr.byakuraidoing = 1
			if(usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			spawn()
				var/obj/Shikai/SzayelInk/I = new()
				var/obj/Shikai/SzayelInk/J = new()
				var/obj/Shikai/SzayelInk/K = new()
				I.loc=usr.loc
				I.owner=usr
				walk(I,NORTH,1)
				J.loc=usr.loc
				J.owner=usr
				walk(J,NORTH,1)
				K.loc=usr.loc
				K.owner=usr
				walk(K,NORTH,1)
				J.x-=1
				I.x+=1
			spawn()
				var/obj/Shikai/SzayelInk/I = new()
				var/obj/Shikai/SzayelInk/J = new()
				var/obj/Shikai/SzayelInk/K = new()
				I.loc=usr.loc
				I.owner=usr
				walk(I,SOUTH,1)
				J.loc=usr.loc
				J.owner=usr
				walk(J,SOUTH,1)
				K.loc=usr.loc
				K.owner=usr
				walk(K,SOUTH,1)
				J.x-=1
				I.x+=1
			spawn()
				var/obj/Shikai/SzayelInk/I = new()
				var/obj/Shikai/SzayelInk/J = new()
				var/obj/Shikai/SzayelInk/K = new()
				I.loc=usr.loc
				I.owner=usr
				walk(I,WEST,1)
				J.loc=usr.loc
				J.owner=usr
				walk(J,WEST,1)
				K.loc=usr.loc
				K.owner=usr
				walk(K,WEST,1)
				J.y-=1
				I.y+=1
			spawn()
				var/obj/Shikai/SzayelInk/I = new()
				var/obj/Shikai/SzayelInk/J = new()
				var/obj/Shikai/SzayelInk/K = new()
				I.loc=usr.loc
				I.owner=usr
				walk(I,EAST,1)
				J.loc=usr.loc
				J.owner=usr
				walk(J,EAST,1)
				K.loc=usr.loc
				K.owner=usr
				walk(K,EAST,1)
				J.y-=1
				I.y+=1
			usr.fatigue+=rand(1,4)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.reiryoku -= 20
			spawn(200) usr.byakuraidoing=0
obj/cirrucileft
	icon = 'cirucci.dmi'
	icon_state = "left"
	pixel_x = -32
obj/cirruciright
	icon = 'cirucci.dmi'
	icon_state = "right"
	pixel_x = 32
obj/dragoneast
	icon = 'dragonfist.dmi'
	icon_state = "Tail E"
	pixel_x = -32
obj/dragonwest
	icon = 'dragonfist.dmi'
	icon_state = "Tail W"
	pixel_x = 32
obj/nellfeet
	icon = 'Nell.dmi'
	icon_state = "legs"
	pixel_y = -32
obj/assbottomE
	icon = 'Nell.dmi'
	icon_state = "Horse ass bottom E"
	pixel_x=-32
	pixel_y=-32
obj/assbottomW
	icon = 'Nell.dmi'
	icon_state = "Horse ass bottom W"
	pixel_x=32
	pixel_y=-32
obj/nellass
	icon = 'Nell.dmi'
	icon_state = "Horse ass W"
	pixel_x = 32
obj/nellassa
	icon = 'Nell.dmi'
	icon_state = "Horse ass E"
	pixel_x = -32
obj/shikai
	luppi
		icon = 'luppiattack.dmi'
		icon_state="head"
		density = 1
		New()
			..()
			spawn(10) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if(M)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
					var/damage = round((O.reiatsu/1.3)-(M.Mreiryoku/2.3))
					if(O.shikaiM>90)
						damage = round((O.reiatsu/1.2)-(M.Mreiryoku/2.3))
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
							M.stam=0
							M.Death(O)
							return
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M)<<"[M] has been hit by [O]'s Tenticles for [damage] damage!"
						if(M.stam<=0) M.Death(O)
						else if(src&&M)
							if(M.ISinoue)
								for(var/obj/fairies/F in M.fairies)
									F.loc=locate(M.x,M.y,M.z)
									F.fired=0
									F.density=0
									walk(F,0)
							if(M.jiroubou)
								for(var/obj/spinblade/B in M.shuriken)
									B.loc=locate(M.x,M.y,M.z)
									B.fired=0
									B.density=0
									walk(B,0)
							M.luppifrozen=1
							M.overlays+='luppifrozen.dmi'
							src.stopped=1
							src.loc=locate(M.x,M.y,M.z)
							M.luppistun()
			if(istype(A,/obj/defense)&&barrierdefense>0) return
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
			else if(istype(A,/obj/)) return 0
		Move()
			..()
			if(src.forwardzabimaru)
				var/obj/shikai/luppi1/T = new()
				if(src.icon_state=="head1") T.icon_state="trail1"
				var/mob/O = src.owner
				T.owner=O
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
				for(var/obj/shikai/luppi1/R in O.loc) if(R) del(R)
mob/proc/luppistun()
	spawn(5) if(src)
		src.luppifrozen=0
		src.luppifrozenby=null
		src.overlays-='luppifrozen.dmi'
		src.overlays-='luppifrozen.dmi'
obj/shikai
	luppi1
		icon='luppiattack.dmi'
		icon_state="trail"
		density=0
		New()
			..()
			spawn(10) del(src)
mob/Shinigami/verb
	Transport_Soul()
		set category=null
		set name="Soul Burial"
		for(var/mob/M in get_step(usr,usr.dir))
			if(usr.asking) return
			if(M.immunitytoburial&&!M.realplayer)
				usr<<"Wait, it just spawned."
				return
			if(usr.z==7||usr.z==3||usr.z==5) return
			if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
			if(!usr.wieldingsword)
				usr<<"You must unsheath your Zanpakutou."
				return
			if(M.died&&M.realplayer)
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.asking=1
				M<<"[usr] sends you to soul society."
				M.soulburied=1
				M.overlays-='soulchain.dmi'
				M.loc=locate(94,41,3)
				usr.exp+=rand(300,1000)
				usr.asking=0
				usr.souls+=1
				usr<<"[M] has been sent to soul society. ([usr.souls])"
			else if(!M.realplayer&&M.wanderingsoul&&M.NPC)
				usr.exp+=rand(1,100)
				usr.souls+=1
				usr<<"[M] has been sent to soul society. ([usr.souls])"
				del(M)

obj/shikai/Nback
	icon = 'Nell.dmi'
	icon_state = "back spear throw"
	pixel_y=-32
obj/shikai/Nfront
	icon = 'Nell.dmi'
	icon_state = "front spear throw"
	pixel_y=32

obj/shikai/Sback
	icon = 'Nell.dmi'
	icon_state = "back spear throw"
	pixel_y=32
obj/shikai/Sfront
	icon = 'Nell.dmi'
	icon_state = "front spear throw"
	pixel_y=-32

obj/shikai/Wback
	icon = 'Nell.dmi'
	icon_state = "back spear throw"
	pixel_x=32
obj/shikai/Wfront
	icon = 'Nell.dmi'
	icon_state = "front spear throw"
	pixel_x=-32

obj/shikai/Eback
	icon = 'Nell.dmi'
	icon_state = "back spear throw"
	pixel_x=-32
obj/shikai/Efront
	icon = 'Nell.dmi'
	icon_state = "front spear throw"
	pixel_x=32
obj/var/direction
obj/shikai
	KomamuraShoulder
		icon='komamurashikai.dmi'
		icon_state="shoulder"
		layer=9999
	KomamuraArm
		icon='komamurashikai.dmi'
		icon_state="arm"
		layer=9999
	KomamuraHand
		icon='komamurashikai.dmi'
		icon_state="hand"
		density=0
		layer=9999
		New()
			..()
			spawn(7) del(src)
mob/var/tmp/shurinum=1
mob/Shikai/verb/Jiroubou()
	set name="Habatakinasai Ichi"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.doing||usr.viewing||usr.gigai||usr.doingnake||usr.goingbankai) return
	if(usr.inshikai||usr.inbankai)
		if(usr.spinbladeout)
			if(prob(usr.shikaiM))
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				var
					count1=0
					count2=0
					count3=0
					count4=0
					count5=0
					count6=0
					count7=0
					count8=0
				for(var/obj/spinblade/F in usr.shuriken) if(F&&!F.fired&&F.invisibility!=5)
					if(istype(F,/obj/spinblade/SpinBlade1)) count1=1
					if(istype(F,/obj/spinblade/SpinBlade2)) count2=1
					if(istype(F,/obj/spinblade/SpinBlade3)) count3=1
					if(istype(F,/obj/spinblade/SpinBlade4)) count4=1
					if(usr.inbankai)
						if(istype(F,/obj/spinblade/SpinBlade5)) count5=1
						if(istype(F,/obj/spinblade/SpinBlade6)) count6=1
						if(istype(F,/obj/spinblade/SpinBlade7)) count7=1
						if(istype(F,/obj/spinblade/SpinBlade8)) count8=1
				if(usr.shurinum==1&&!count1) usr.shurinum=2
				if(usr.shurinum==2&&!count2) usr.shurinum=3
				if(usr.shurinum==3&&!count3) usr.shurinum=4
				if(usr.shurinum==4&&!count4) usr.shurinum=5
				if(usr.shurinum==5&&!count5) usr.shurinum=6
				if(usr.shurinum==6&&!count6) usr.shurinum=7
				if(usr.shurinum==7&&!count7) usr.shurinum=8
				if(usr.shurinum==8&&!count8) usr.shurinum=1
				if((usr.inbankai&&!count1&&!count2&&!count3&&!count4&&!count5&&!count6&&!count7&&!count8)||(!usr.inbankai&&!count1&&!count2&&!count3&&!count4))
					usr<<"You are out of shuriken!"
					usr.doingnake=1
					spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
					return
				if(usr.shikaiM<100) switch(rand(1,50)) if(1) usr.shikaiM+=1
				switch(usr.shurinum)
					if(1)
						for(var/obj/spinblade/SpinBlade1/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(usr&&L)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=2
					if(2)
						for(var/obj/spinblade/SpinBlade2/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=3
					if(3)
						for(var/obj/spinblade/SpinBlade3/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=4
					if(4)
						for(var/obj/spinblade/SpinBlade4/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=(usr.inbankai?5:1)
					if(5)
						for(var/obj/spinblade/SpinBlade5/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=6
					if(6)
						for(var/obj/spinblade/SpinBlade6/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=7
					if(7)
						for(var/obj/spinblade/SpinBlade7/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=8
					if(8)
						for(var/obj/spinblade/SpinBlade8/L in usr.shuriken) if(L)
							if(!L.owner) del(L)
							if(L.owner==usr)
								L.density=1
								L.fired=1
								flick("punch",usr)
								if(L&&usr) walk(L,usr.dir)
								usr.firingshuriken=1
								spawn(7) if(L&&usr)
									usr.firingshuriken=0
									if(L&&usr) walk_towards(L,usr)
									spawn(7) if(L&&usr)
										L.loc=locate(usr.x,usr.y,usr.z)
										L.fired=0
										L.density=0
										if(L) walk(L,0)
						usr.doingnake=1
						spawn((usr.speed==3?2:usr.speed==2?3:usr.speed==1?4:5)) if(usr) usr.doingnake=0
						usr.shurinum=1
			else
				usr<<"Failed!"
				usr.doingnake=1
				spawn(15) usr.doingnake=0

obj/proc/shuriwalk(Aangle)
	var
		roar=8
		angle=Aangle
	while(src&&roar)
		walk(src,turn(src.dir,angle))
		roar--
		sleep(src.icon_state=="EffectEther"?3:2)
	del(src)

obj/proc/cascadawalk(Acycle)
	var/cycle=Acycle
	var/roar=6
	var/meow=(cycle==9?2:cycle==8?2:cycle==7?2:cycle==6?2:cycle==5?4:cycle==4?4:cycle==3?4:cycle==2?4:0)
	if(src.owner.power) roar=(roar*src.owner.power)
	sleep(2)
	if(src)
		if(cycle!=1)
			while(src&&roar)
				walk(src,turn(src.dir,-90),meow)
				roar--
				sleep(8)
		else sleep((8*roar))
		if(src) del(src)
obj/proc/quakewalk()
	set background=1
	if(src.target)
		var/woken=1
		while(1&&woken)
			var/mob/L=src.target
			if(L in oview(1,src))
				step_towards(src,L)
				view(L)<<"[L] has been hit by [src.owner]'s Quake!"
				src.icon_state="EffectQuakeFinale"
				spawn(51) if(src) del(src)
				spawn() L.quakeeffect()
				src.target=null
				woken=0
				break
			else step_to(src,L)
			sleep(3)

mob/proc/quakeeffect()
	var
		icon/I=src.icon
		list/O=src.overlays.Copy()
		PX=src.pixel_x
		PY=src.pixel_y
	if(src.gender=="female") src.icon='soulfemale.dmi'
	else src.icon='soulmale.dmi'
	src.overlays.Cut()
	src.Move_Delay+=3
	src.pixel_x=0
	src.pixel_y=0
	spawn(150) if(src)
		src.icon=I
		src.overlays=O
		src.Move_Delay-=3
		src.pixel_x=PX
		src.pixel_y=PY

obj/shikai
	komamuratrail
		icon='craterseries.dmi'
		icon_state="crater"
		density=0
		New()
			..()
			spawn(200) del(src)
obj/shikai
	komamuradust
		icon='craterseries.dmi'
		icon_state="dust"
		density=0
		New()
			..()
			spawn(2) del(src)
obj/shikai
	komamurasmoke
		icon='craterseries.dmi'
		icon_state="smoke"
		density=0
		New()
			..()
			spawn(15) del(src)
obj/shikai
	fulltsukishiro
		icon='tsukishiro.dmi'
		density=0
		layer=MOB_LAYER+4
		pixel_x=-32
		pixel_y=-16
		New()
			..()
			spawn(35) if(src) del(src)
	Tsukishiro
		density=0
		New()
			..()
			spawn(35) if(src) del(src)
		Move()
			..()
			var/obj/shikai/Tsukishiro/T = new()
			T.owner=src.owner
			T.dir=src.dir
			if(src.dir==NORTH) T.loc=locate(src.x,src.y-1,src.z)
			if(src.dir==SOUTH) T.loc=locate(src.x,src.y+1,src.z)
			if(src.dir==WEST) T.loc=locate(src.x+1,src.y,src.z)
			if(src.dir==EAST) T.loc=locate(src.x-1,src.y,src.z)
obj/shikai
	ichigo6
		icon = 'kuroigetsuga.dmi'
		density = 1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(M)
					if(M==O)
						src.loc=locate(M.x,M.y,M.z)
						return
					var/damage=round(O.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/6)
					if(damage>=1)
						M.explode()
						M.stam -= damage
						src.loc=locate(M.x,M.y,M.z)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M)<<"[M] has been hit for [damage] damage!"
						if(M.stam<=0)
							if(O.attacker==M) O.savedstam=999999
							M.Death(O)
						else
							if(M.realplayer&&O.attacker!=M)
								if(M.stam<O.savedstam)
									O.savedstam=M.stam
									O.attacker=M
									step_towards(O,M)
					else
						src.loc=locate(M.x,M.y,M.z)
						return
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(istype(A,/obj/Bankai/Yamafire))
				var/obj/Bankai/Yamafire/F = A
				del(F)
			else if(istype(A,/obj/)) return
mob/Shikai/verb/Hinamori2(mob/M in oview(6))
	set name="Target"
	set category=null
	if(usr.inshikai||usr.inbankai)
		if(M) usr.blasttarget=M.name
		if(M) usr<<"[M] is now targetted."
		spawn(600) usr.blasttarget=null
	else usr<<"Must be in shikai or bankai."
mob/Shikai/verb/Hinamori()
	set name="Reiatsu Blast"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inshikai||usr.inbankai)
		if(usr.reiryoku<=40)
			usr<<"Not enough reiryoku."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(prob(usr.shikaiM))
			usr.doing=1
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			flick("Sword Slash1",usr)
			usr.reiryoku-=50

			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
			if(usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			if(usr.inshikai||usr.inbankai)
				if(usr.shikaiM<100)
					var/obj/shikai/hinamori/K = new()
					K.loc=usr.loc
					K.owner=usr
					walk(K,usr.dir)
				else
					if(usr.blasttarget==null)
						var/obj/shikai/hinamori/K = new()
						K.loc=usr.loc
						K.owner=usr
						walk(K,usr.dir)
					else
						var/blastloc=0
						for(var/mob/M in oview(7)) if(usr.blasttarget==M.name) blastloc=M.loc
						var/obj/shikai/hinamori/K = new()
						K.loc=usr.loc
						K.owner=usr
						if(blastloc==0) walk(K,usr.dir)
						else walk_towards(K,blastloc,2)
			if(usr.inshikai&&!usr.inbankai) spawn(40) usr.doing=0
			if(!usr.inshikai&&usr.inbankai) spawn(20) usr.doing=0
		else
			usr<<"The technique failed!"
	else
		usr<<"You must be in Shikai!"
obj/shikai
	hinamori
		icon = 'hinamori.dmi'
		density = 1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M)
					if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M&&M.undershield) del(src)
					if(src&&M)
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) del(src)
						if(src&&M)
							var/damage = round(O.reiatsu/1.4-(M.Mreiryoku+M.reiryokuupgrade)/7)
							if(O.power==2) damage = round(O.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/7)
							if(O.power==3) damage = round(O.reiatsu/1.2-(M.Mreiryoku+M.reiryokuupgrade)/7)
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
								if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
								spawn() if(M) M.barupdate(O);O.barupdate(M)
								M.explode()
								view(M)<<"[M] has been hit for [damage] damage!"
								if(M.stam<=0) M.Death(O)
							del(src)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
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
mob/var
	position1x=0
	position1y=0
	position2x=0
	position2y=0
	position3x=0
	position3y=0
	position4x=0
	position4y=0
	tmp/playback=0
	tmp/positioning=0
	tmp/doingplayback=0
obj/marker
mob/Shikai/verb
	Record_Positioning()
		if(!usr.positioning&&usr.realplayer)
			usr.positioning=1
			alert(usr,"This is a system to create your own unique technique with your release, you will be asked to click four places on your screen, those places will be locations the petals travel to each time you click the Play Positioning verb. They will travel from spot to spot in order of clicks.")
			alert(usr,"Please click the first place on your screen the petals will travel to after you close this.")
			usr<<"<b><font color=red size=2>ONLY CLICK THE SCREEN DO NOT CLICK THE INTERFACE."
			usr.positioning=2
	Play_Positioning()
		if(!usr.certify1)
			usr<<"You have been stripped of certify one."
			return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		if(usr.usingsenkei)
			usr<<"Cannot do this in Senkei."
			return
		if(usr.inscatter&&!usr.playback&&!usr.doingplayback)
			usr.playback=1
			var/distance1x=usr.x-usr.position1x
			if(usr.position1x<0) distance1x=usr.x+abs(usr.position1x)
			var/distance1y=usr.y-usr.position1y
			if(usr.position1y<0) distance1y=usr.y+abs(usr.position1y)
			var/distance2x=usr.x-usr.position2x
			if(usr.position2x<0) distance2x=usr.x+abs(usr.position2x)
			var/distance2y=usr.y-usr.position2y
			if(usr.position2y<0) distance2y=usr.y+abs(usr.position2y)
			var/distance3x=usr.x-usr.position3x
			if(usr.position3x<0) distance3x=usr.x+abs(usr.position3x)
			var/distance3y=usr.y-usr.position3y
			if(usr.position3y<0) distance3y=usr.y+abs(usr.position3y)
			var/distance4x=usr.x-usr.position4x
			if(usr.position4x<0) distance4x=usr.x+abs(usr.position4x)
			var/distance4y=usr.y-usr.position4y
			if(usr.position4y<0) distance4y=usr.y+abs(usr.position4y)
			var/obj/marker/M1=new()
			M1.owner=usr
			M1.loc=locate(distance1x,distance1y,usr.z)
			var/obj/marker/M2=new()
			M2.owner=usr
			M2.loc=locate(distance2x,distance2y,usr.z)
			var/obj/marker/M3=new()
			M3.owner=usr
			M3.loc=locate(distance3x,distance3y,usr.z)
			var/obj/marker/M4=new()
			M4.owner=usr
			M4.loc=locate(distance4x,distance4y,usr.z)
			for(var/obj/shikai/byakuya/K in usr.petals) spawn() if(K&&M1&&M2&&M3&&M4&&K.owner==usr)
				walk(K,0)
				K.loc=locate(distance1x,distance1y,usr.z)
				walk_towards(K,M2,1)
				sleep(get_dist(K,M2))
				if(K&&M3&&usr.playback==1)
					walk(K,0)
					walk_towards(K,M3,1)
					usr.playback=2
				sleep(get_dist(K,M3))
				if(K&&M4&&usr.playback==2)
					walk(K,0)
					walk_towards(K,M4,1)
					usr.playback=3
				sleep(get_dist(K,M4))
				if(K&&M1&&usr.playback==3)
					walk(K,0)
					walk_towards(K,M1,1)
					usr.playback=4
				sleep(get_dist(K,M1))
				if(K&&usr.playback==4)
					walk(K,0)
					usr.playback=0
				del(M1)
				del(M2)
				del(M3)
				del(M4)
			usr.doingplayback=1
			spawn(50) usr.doingplayback=0
obj/shikai
	byakuya2
		icon = 'senbonzakura.dmi'
		density = 0
		New()
			..()
			spawn(600) del(src)
		Move()
			..()
			var/obj/shikai/byakuya3/T = new()
			T.loc=src.loc
	byakuya3
		icon = 'senbonzakura.dmi'
		density = 0
		New()
			..()
			spawn(600) del(src)
	byakuya
		icon = 'senbonzakura.dmi'
		density = 1
		layer=OBJ_LAYER+99
		New()
			..()
			var/mob/O = src.owner
			spawn(1000) if(O)
				if(O.inscatter&&!O.inbankai)
					O.inbankai=0
					O.inscatter=0
					O.inkageyoshi=0
					O.usingsenkei=0
				if(src) del(src)
		Del()
			var/mob/O=src.owner
			if(O) O.petals.Remove(src)
			..()
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(src&&M.hitbysenbon)
					walk(src,0)
					return
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					walk(src,0)
					return
				if(M&&O)
					if(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)
						walk(src,0)
						return
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
					var/damage=round((O.reiatsu/(O.power==3?1.1:O.power==2?1.2:O.power==1?1.3:1.4))-((M.Mreiryoku+M.reiryokuupgrade)/5))
					if(damage >= 1)
						walk(src,0)
						if(!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							return
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage/1.8)
						M.hitbysenbon=1
						spawn(16-(O.power+O.speed+O.ability)) if(M) M.hitbysenbon=0
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M)<<"[M] has been hit for [round(damage/1.8)] damage!"
						if(M.stam<=0) M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density) return
			if(istype(A,/obj/shikai/byakuya1))
				var/obj/N = A
				if(src) if(N) src.loc=locate(N.x,N.y,N.z)
			if(istype(A,/obj/shikai/byakuya))
				walk(src,0)
				return
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
					src.loc=T.loc
				else
					T.icon='renjibankaimove.dmi'
					del(T)
			if(istype(A,/obj/)) return
		Move()
			..()
			var/mob/O = src.owner
			if(O.knockedout)
				O.inscatter=0
				O.inbankai=0
				O.usingsenkei=0
				O.inkageyoshi=0
				for(var/obj/bankai/Kageyoshi1/A in world) if(A.owner==O) del(A)
				del(src)
			if(!O.inbankai)
				if(O&&(O.reiryoku<=0||O.safe))
					O.inscatter=0
					if(O.safe) O<<"Not in a safe zone."
					del(src)
				var/obj/shikai/byakuya1/T = new()
				if(src.dir == NORTH) T.loc=locate(src.x,src.y-1,src.z)
				if(src.dir == SOUTH) T.loc=locate(src.x,src.y+1,src.z)
				if(src.dir == WEST) T.loc=locate(src.x+1,src.y,src.z)
				if(src.dir == EAST) T.loc=locate(src.x-1,src.y,src.z)
				if(src.dir == NORTHWEST) T.loc=locate(src.x+1,src.y-1,src.z)
				if(src.dir == SOUTHWEST) T.loc=locate(src.x+1,src.y+1,src.z)
				if(src.dir == NORTHEAST) T.loc=locate(src.x-1,src.y-1,src.z)
				if(src.dir == SOUTHEAST) T.loc=locate(src.x-1,src.y+1,src.z)
				for(var/obj/shikai/byakuya1/B in src.loc) if(src.owner==B.owner) del(B)
			if(O.inbankai)
				if(O.reiryoku<=0)
					O.inbankai=0
					O.inscatter=0
					del(src)
				var/obj/shikai/byakuya1/T = new()
				if(src.dir == NORTH) T.loc=locate(src.x,src.y-1,src.z)
				if(src.dir == SOUTH) T.loc=locate(src.x,src.y+1,src.z)
				if(src.dir == WEST) T.loc=locate(src.x+1,src.y,src.z)
				if(src.dir == EAST) T.loc=locate(src.x-1,src.y,src.z)
				if(src.dir == NORTHWEST) T.loc=locate(src.x+1,src.y-1,src.z)
				if(src.dir == SOUTHWEST) T.loc=locate(src.x+1,src.y+1,src.z)
				if(src.dir == NORTHEAST) T.loc=locate(src.x-1,src.y-1,src.z)
				if(src.dir == SOUTHEAST) T.loc=locate(src.x-1,src.y+1,src.z)
client
	DblClick(area/O,turf/X)
		if(usr.doingshunpo||usr.popup2)return
		for(var/mob/M in X)
			if(M!=usr) usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>You have double clicked:</b> [M]</font>"
			if(M!=usr&&(usr.cansense||usr.gm))
				if(M.isarrancar&&M.espadarank!="") usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>You spy a tatoo of the number <i>[M.espadarank=="Cero"?"zero":M.espadarank=="Primera"?"one":M.espadarank=="Segunda"?"two":M.espadarank=="Tercera"?"three":M.espadarank=="Cuarta"?"four":M.espadarank=="Quinta"?"five":M.espadarank=="Sexta"?"six":M.espadarank=="Septima"?"seven":M.espadarank=="Octava"?"eight":M.espadarank=="Novena"?"nine":"ten"]</i> on [M].</font>"
				if(M.stam>1&&M.strength>1&&M.reiatsu>1&&M.Mreiryoku>1&&M.defense>1)
					usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>Stamina:</b> [round((M.stam*100)/M.Mstam)]%</font>"
					usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>Reiryoku:</b> [round((M.reiryoku*100)/M.Mreiryoku)]%</font>"
					if(usr.level>=1400)
						var/TOTAL=round(M.Mstrength+M.Mreiatsu+M.Mdefense+M.Mreiryoku)
						usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>-Stat Distribution-</b></font>"
						usr<<"  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Strength:</b> [M.level>=1400?"???":"[round((M.Mstrength*100)/TOTAL)]"]%</font>"
						usr<<"  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Defense:</b> [M.level>=1400?"???":"[round((M.Mdefense*100)/TOTAL)]"]%</font>"
						usr<<"  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Reiatsu:</b> [M.level>=1400?"???":"[round((M.Mreiatsu*100)/TOTAL)]"]%</font>"
						usr<<"  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Reiryoku:</b> [M.level>=1400?"???":"[round((M.Mreiryoku*100)/TOTAL)]"]%</font>"
					if(usr.gm&&!M.gm&&M.realplayer)
						usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>-GM Section-</b></font>"
						usr<<"  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Key:</b> [M.key]<br>  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>IP:</b> [M.client.address]<br>  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>ID:</b> [M.client.computer_id]<br>  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>OID:</b> [M.savedID]<br>  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Inactivity:</b> [M.client.inactivity]<br>  <b><font color=[M.inguild?"[M.guildcolor]":"white"]>Byond Version:</b> [M.client.byond_version]"
					if(M.level>usr.level)
						var/roar=round(M.level-usr.level)
						usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>[M] appears to be[roar>=100&&roar<300?"":roar>=300&&roar<500?" a lot":roar>=500?" extremely":" slightly"] stronger than you.</font>"
					if(usr.level>M.level)
						var/roar=round(usr.level-M.level)
						usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>[M] appears to be[roar>=100&&roar<300?"":roar>=300&&roar<500?" a lot":roar>=500?" extremely":" slightly"] weaker than you.</font>"
					if(usr.level==M.level) usr<<"<b><font color=[M.inguild?"[M.guildcolor]":"white"]>[M] appears to be equally as strong as you.</font>"
			break
		if(!istype(O,/obj/)&&!istype(X,/obj/))
			if(X&&usr.inhyren&&!X.density&&!X.cantshunpo&&!usr.doingshunpo&&!usr.joinedctf&&!usr.tubehit)
				if(!usr.redflag&&!usr.blueflag&&!usr.safe&&!usr.doing&&!usr.resting&&!usr.viewing&!usr.Frozen&&usr.fatigue<=99)
					usr.doingshunpo=1
					if(!usr.speed) spawn(10) usr.doingshunpo=0
					if(usr.speed==1) spawn(9) usr.doingshunpo=0
					if(usr.speed==2) spawn(8) usr.doingshunpo=0
					if(usr.speed==3) spawn(7) usr.doingshunpo=0
					spawn() usr.flash()
					if(X&&X in oview(usr)) usr.Move(X)
					spawn() usr.flash()
					if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
					if(prob(10)) if(usr.shunpoM<100) usr.shunpoM+=1
					if(usr.color!="Blue")
						if(usr.shunpoM<=10) usr.fatigue+=rand(1,7)
						if(usr.shunpoM<=20&&usr.shunpoM>10) if(prob(95)) usr.fatigue+=rand(1,7)
						if(usr.shunpoM<=30&&usr.shunpoM>20) if(prob(90)) usr.fatigue+=rand(1,6)
						if(usr.shunpoM<=40&&usr.shunpoM>30) if(prob(85)) usr.fatigue+=rand(1,6)
						if(usr.shunpoM<=50&&usr.shunpoM>40) if(prob(80)) usr.fatigue+=rand(1,5)
						if(usr.shunpoM<=60&&usr.shunpoM>50) if(prob(75)) usr.fatigue+=rand(1,5)
						if(usr.shunpoM<=70&&usr.shunpoM>60) if(prob(70)) usr.fatigue+=rand(1,4)
						if(usr.shunpoM<=80&&usr.shunpoM>70) if(prob(65)) usr.fatigue+=rand(1,4)
						if(usr.shunpoM<=85&&usr.shunpoM>80) if(prob(60)) usr.fatigue+=rand(1,3)
						if(usr.shunpoM<=90&&usr.shunpoM>80) if(prob(55)) usr.fatigue+=rand(1,3)
						if(usr.shunpoM<=90&&usr.shunpoM>80) if(prob(50)) usr.fatigue+=rand(1,2)
						if(usr.shunpoM<=99&&usr.shunpoM>90) if(prob(45)) usr.fatigue+=rand(1,2)
						if(usr.shunpoM>=100)
							usr.shunpoM=100
							if(prob(40)) usr.fatigue+=1
		..()
mob/var
	spawnedE[0]
	spawnedSS[0]
	spawnedHM[0]
client
	Click(object,location,control,params)
		if(usr&&usr.realplayer&&!usr.knockedout&&!usr.spawnselecting)
			if(usr.doingshunpo)return
			if(istype(object,/obj/maps))
				if(istype(object,/obj/maps/pointers/)) return
				if(istype(object,/obj/maps/warps))
					for(var/obj/maps/x in usr.client.screen) spawn(1) if(x) del(x)
					if(!istype(object,/obj/maps/warps/exit))
						new /obj/maps/warps/exit(usr.client)
					else usr.colorizing=0
					var/makemark=0
					if(istype(object,/obj/maps/warps/citywest))
						new /obj/maps/westforest(usr.client)
						new /obj/maps/warps/westcity(usr.client)
						if(usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==9) makemark=1
					if(istype(object,/obj/maps/warps/citysouth))
						new /obj/maps/southforest(usr.client)
						new /obj/maps/warps/southcity(usr.client)
						if(usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==4) makemark=1
					if(istype(object,/obj/maps/warps/cityeast))
						new /obj/maps/eastforest(usr.client)
						new /obj/maps/warps/eastcity(usr.client)
						if(usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==11) makemark=1
					if(istype(object,/obj/maps/warps/westcity)||istype(object,/obj/maps/warps/eastcity)||istype(object,/obj/maps/warps/southcity))
						new /obj/maps/city(usr.client)
						new /obj/maps/warps/citywest(usr.client)
						new /obj/maps/warps/cityeast(usr.client)
						new /obj/maps/warps/citysouth(usr.client)
						if(usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==1) makemark=1
					if(istype(object,/obj/maps/warps/southss))
						new /obj/maps/soulsociety(usr.client)
						new /obj/maps/warps/sssouth(usr.client)
						if(usr.spawnedSS&&usr.spawnedSS.len&&usr.spawnedSS[3]==3) makemark=2
					if(istype(object,/obj/maps/warps/sssouth))
						new /obj/maps/rukongai(usr.client)
						new /obj/maps/warps/southss(usr.client)
						if(usr.spawnedSS&&usr.spawnedSS.len&&usr.spawnedSS[3]==5) makemark=2
					switch(makemark)
						if(1)
							var/obj/maps/pointers/marker/C=new(usr.client)
							C.screen_loc="1:[round((round((usr.spawnedE[1]*480)/100)/world.maxx)*100)-16],1:[round((round((usr.spawnedE[2]*480)/100)/world.maxx)*100)]"
						if(2)
							var/obj/maps/pointers/marker/C=new(usr.client)
							C.screen_loc="1:[round((round((usr.spawnedSS[1]*480)/100)/world.maxx)*100)-16],1:[round((round((usr.spawnedSS[2]*480)/100)/world.maxx)*100)]"
				else
					var/obj/A=object
					var/list/p=params2list(params)
					var/nx=max(1,round((round((text2num(p["icon-x"])/480)*100)*world.maxx)/100))
					var/ny=max(1,round((round((text2num(p["icon-y"])/480)*100)*world.maxy)/100))
					if(istype(A,/obj/maps/huecomundo))
						if(nx>100||ny>100)
							mob<<"You need a clear area to spawn in."
							return
					if(istype(A,/obj/maps/soulsociety))
						if((nx>=1&&nx<=34&&ny>=62&&ny<=162)||(nx>=35&&nx<=43&&ny>=152&&ny<=162)||(nx>=177&&nx<=200&&ny>=62&&ny<=200)||(nx>=156&&nx<=176&&ny>=152&&ny<=200)||(nx>=42&&nx<=156&&ny>=192&&ny<=200))
							mob<<"You need a clear area to spawn in."
							return
					var/turf/T
					for(T in world) if(T.x==nx&&T.y==ny&&T.z==A.mapz)
						T=T
						break
					if(T.density) mob<<"You need a clear area to spawn in."
					else
						usr.spawnselecting=1
						var/obj/maps/pointers/clicker/C=new(usr.client)
						C.screen_loc="1:[round((text2num(p["icon-x"])))-16],1:[round((text2num(p["icon-y"])))]"
						switch(alert(usr,"Save spawn selection for [A.mapz==1?"City":A.mapz==2?"Hueco Mundo":A.mapz==3?"Soul Society":A.mapz==4?"South Forest":A.mapz==5?"Rukongai":A.mapz==9?"West Forest":A.mapz==11?"East Forest":"Error"] at ([nx],[ny])?","Spawn Selection","Yes","No"))
							if("Yes")
								var/ns=""
								for(var/obj/maps/pointers/clicker/x in usr.client.screen) if(x)
									ns="[x.screen_loc]"
									del(x)
								if(((istype(A,/obj/maps/city)||istype(A,/obj/maps/westforest)||istype(A,/obj/maps/southforest)||istype(A,/obj/maps/eastforest))&&usr.spawnedE&&usr.spawnedE.len&&usr.spawnedE[3]==A.mapz)||((istype(A,/obj/maps/soulsociety)||istype(A,/obj/maps/rukongai))&&usr.spawnedSS&&usr.spawnedSS.len&&usr.spawnedSS[3]==A.mapz)||(istype(A,/obj/maps/huecomundo)&&usr.spawnedHM&&usr.spawnedHM.len&&usr.spawnedHM[3]==A.mapz))
									for(var/obj/maps/pointers/marker/w in usr.client.screen) if(w) w.screen_loc="[ns]"
								else
									var/obj/maps/pointers/marker/w=new(usr.client)
									w.screen_loc="[ns]"
								usr.spawnselecting=0
								if(istype(A,/obj/maps/city)||istype(A,/obj/maps/westforest)||istype(A,/obj/maps/southforest)||istype(A,/obj/maps/eastforest)) mob.spawnedE=list(nx,ny,A.mapz)
								if(istype(A,/obj/maps/soulsociety)||istype(A,/obj/maps/rukongai)) mob.spawnedSS=list(nx,ny,A.mapz)
								if(istype(A,/obj/maps/huecomundo)) mob.spawnedHM=list(nx,ny,A.mapz)
							if("No")
								for(var/obj/maps/pointers/clicker/x in usr.client.screen) if(x) del(x)
								usr.spawnselecting=0
			if(istype(object,/turf/)||istype(location,/turf/))
				var/turf/X=location
				if(usr.positioning==2)
					usr.position1x=usr.x-X.x
					usr.position1y=usr.y-X.y
					alert(usr,"Please click the second place on your screen the petals will travel to after you close this.")
					usr.positioning=3
					return
				if(usr.positioning==3)
					usr.position2x=usr.x-X.x
					usr.position2y=usr.y-X.y
					alert(usr,"Please click the third place on your screen the petals will travel to after you close this.")
					usr.positioning=4
					return
				if(usr.positioning==4)
					usr.position3x=usr.x-X.x
					usr.position3y=usr.y-X.y
					alert(usr,"Please click the fourth and final place on your screen the petals will travel to after you close this.")
					usr.positioning=5
					return
				if(usr.positioning==5)
					usr.position4x=usr.x-X.x
					usr.position4y=usr.y-X.y
					alert(usr,"You're done recording movement path, use the verb Play Recording while in your release to view it.")
					usr.positioning=0
					return
				if(X in oview(usr))
					if(usr.ISweaponist&&usr.wearingclothes["ururugun"]==1&&!usr.firinglauncher&&!usr.safe&&PVP&&!usr.knockedout&&!usr.Frozen&&usr.fatigue<99&&!usr.doing&&!usr.resting&&!usr.viewing&&!usr.shadowsparring&&!usr.reiatsutraining)
						flick("punch",usr)
						usr.firinglauncher=1
						var/meowness=60
						if(usr.speed) meowness=(90-(10*usr.speed))
						spawn(meowness) if(usr) usr.firinglauncher=0
						if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
						var/obj/ururu/Rockets/R1=new()
						R1.loc=locate(usr.x,usr.y,usr.z)
						R1.owner=usr
						switch(rand(1,2)) if(1) usr.fatigue+=rand(0,1)
						if(R1) walk_towards(R1,X)
						spawn(14) if(R1)
							for(var/mob/M in oview(1,R1)) if(usr!=M)
								if(M&&usr&&(M.NPC||M.died||M.safe||M==usr||M&&R1.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&R1.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&R1.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&R1.dir==WEST&&M.dir==EAST&&M.bloodmistU||usr.invisibility&&!M.see_invisible)) R1.explode()
								else
									var/damage = round(usr.reiatsu/1.6-(M.Mreiryoku+M.reiryokuupgrade)/10)
									if(usr.ability==1) damage = round(usr.reiatsu/1.5-(M.Mreiryoku+M.reiryokuupgrade)/10)
									if(usr.ability==2) damage = round(usr.reiatsu/1.4-(M.Mreiryoku+M.reiryokuupgrade)/10)
									if(usr.ability==3) damage = round(usr.reiatsu/1.3-M.reiatsu/10)
									if(damage >= 1)
										if(R1&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||R1&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||R1&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||R1&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2)
											M.dir=get_dir(M.loc,R1.loc)
											spawn() if(M) M.Uraharastuff()
											return
										if(!M.realplayer&&!M.safe)
											if(M&&usr)
												M.attacker=usr
												if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
										if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
											if(istype(M,/mob/enemies/SpiritBLN))
												usr.beingfollowed=0
												M.hasfollowing=null
												M.attacker=usr
												spawn()if(M)M.wakeUp()
											M.stam-=damage
											M.wound+=1
											view(M)<<"[M] has been hit by [usr]'s Rockets for [damage] damage"
											M.explode()
										spawn() if(M) M.barupdate(usr);usr.barupdate(M)
										spawn(10) if(M) switch(rand(1,4))
											if(1) M.blooddripright()
											if(2) M.blooddripleft()
										if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&usr) M.newlocate(usr)
										if(M.stam<=0&&!M.knockedout) M.Death(usr)
							del(R1)
					if(usr&&(usr.inscatter||usr.tsubakiout||usr.usingsenkei||usr.supershunpo||usr.usingkesshun||(usr.komamura&&usr.inbankai)))
						if(usr.inscatter&&!usr.playback)
							if(usr.reiryoku>20)
								for(var/obj/shikai/byakuya/B in usr.petals) if(B.owner==usr) walk_towards(B,X)
								if(prob(usr.power+usr.speed+usr.ability)) usr.reiryoku-=1
							else usr<<"Not enough reiryoku."
						if(usr.tsubakiout)
							for(var/obj/orihime/Zanshun/Z in usr.fairies) if(Z.owner==usr)
								walk_towards(Z,X)
								break
						if(!usr.tsubakiout)
							for(var/mob/orihime/trilink/Z in usr.fairies) if(Z.owner==usr)
								var/list/EPIC_LIST=list()
								for(var/mob/N in X) if(N.realplayer)
									EPIC_LIST+=N
								if(EPIC_LIST.len)
									var/mob/P=EPIC_LIST[1]
									walk_towards(Z,P,0)
								else walk_towards(Z,X)
								break
						if(usr.usingsenkei)
							if(usr.reiryoku>=50)
								if(!usr.doingsenkei)
									if(usr.bankaiM<100) if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
									usr.doingsenkei=1
									spawn(30) usr.doingsenkei=0
									var/obj/bankai/Senkei1/H = new()
									H.loc=locate(usr.x,usr.y,usr.z)
									H.owner=usr
									walk_towards(H,X)
									usr.reiryoku-=50
							else usr<<"Not enough reiryoku."
						if(usr.komamura&&usr.inbankai)
							for(var/obj/Bankai/Komamura/Komamura2/K in view(usr)) if(K.owner==usr)
								var/list/EPIC_LIST=list()
								for(var/mob/N in X) if(N.realplayer)
									EPIC_LIST+=N
								if(EPIC_LIST.len)
									var/mob/P=EPIC_LIST[1]
									walk_towards(K,P,7)
								else walk_towards(K,X,7)
								break
		..()
obj/shikai
	byakuya1
		icon='senbonzakura.dmi'
		density=1
		New()
			..()
			spawn(15) del(src)
obj/bankai
	Senkei1
		icon='senkei.dmi'
		density=1
		invisibility=1
		layer=9999
		New()
			..()
			spawn(15) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
					del(src)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) del(src)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage=0
				damage=(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/7)/2
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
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
					M.explode()
					if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
					M.bloodsplat()
					M.blooddripright()
					M.blooddripleft()
					M.bloodsprayright()
					M.bloodsprayleft()
					view(M)<<"[M] has been hit by [O]'s Senkei for [damage] damage"
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					flick("hit",src)
					walk(src,0)
					if(M.stam<=0) M.Death(O)
				spawn(10) if(src) del(src)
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
obj/shikai
	ginclose
		icon = 'ginshikai2.dmi'
		density = 0
		New()
			..()
			spawn(18) del(src)
mob/Shikai/verb
	Gin2()
		set name="Close Range Skewer"
		set category=null
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.speed==0||usr.speed==1)
			usr<<"You require Speed Two."
			return
		if(usr.inshikai||usr.inbankai)
			if(usr.reiryoku<=100)
				usr<<"Not enough reiryoku."
				return
			if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.extending||usr.doingskewer) return
			if(prob(usr.shikaiM))
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.doingskewer=1
				usr.icon_state="Sword Slash1"
				usr.reiryoku-=25
				usr.Frozen=1
				spawn((usr.speed==3?25:usr.speed==2?40:usr.speed==1?55:70))
					usr.doingskewer=0
					usr.icon_state=null
					usr.Frozen=0
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
				if(usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
				if(usr.inbankai&&usr.bankaiM>=100||usr.inshikai&&usr.shikaiM>=100)
					var/obj/shikai/ginclose/K1 = new()
					K1.loc=usr.loc
					K1.owner=usr
					step(K1,NORTH)
					var/obj/shikai/ginclose/K2 = new()
					K2.loc=usr.loc
					K2.owner=usr
					step(K2,SOUTH)
					var/obj/shikai/ginclose/K3 = new()
					K3.loc=usr.loc
					K3.owner=usr
					step(K3,EAST)
					var/obj/shikai/ginclose/K4 = new()
					K4.loc=usr.loc
					K4.owner=usr
					step(K4,WEST)
					var/obj/shikai/ginclose/Kn1 = new()
					Kn1.loc=usr.loc
					Kn1.owner=usr
					step(Kn1,NORTHWEST)
					var/obj/shikai/ginclose/Kn2 = new()
					Kn2.loc=usr.loc
					Kn2.owner=usr
					step(Kn2,SOUTHWEST)
					var/obj/shikai/ginclose/Kn3 = new()
					Kn3.loc=usr.loc
					Kn3.owner=usr
					step(Kn3,NORTHEAST)
					var/obj/shikai/ginclose/Kn4 = new()
					Kn4.loc=usr.loc
					Kn4.owner=usr
					step(Kn4,SOUTHEAST)
					spawn() for(var/mob/M in range(1,usr))
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
						if(usr.invisibility&&M.see_invisible&&!M.knockedout&&!M.safe&&!M.died&&!M.NPC&&M!=usr&&!M.insurvival)
							var/damage=round((usr.reiatsu/(usr.ability==3?2:usr.ability==2?2.2:usr.ability==1?2.4:2.6))-(M.Mreiryoku+M.reiryokuupgrade)/10)
							if(istype(M,/mob/enemies/SpiritBLN))
								usr.beingfollowed=0
								M.hasfollowing=null
								M.attacker=usr
								spawn()if(M)M.wakeUp()
							M.stam-=damage
							if(usr.inbankai&&!M.poisoned&&prob(usr.ability==3?18:usr.ability==2?15:usr.ability==1?12:9))
								M<<"You have been poisoned by [usr]!"
								usr<<"You poisoned [M]!"
								M.poisoned=1
								spawn() M.unpoison(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
							M.blooddripright()
							M.blooddripleft()
							if(M.stam<=0) M.Death(usr)
				else
					var/obj/shikai/ginclose/K1 = new()
					K1.loc=usr.loc
					K1.owner=usr
					step(K1,usr.dir)
					spawn() for(var/mob/M in get_step(usr,usr.dir))
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
						if(usr.invisibility&&M.see_invisible&&!M.knockedout&&!M.safe&&!M.died&&!M.NPC&&M!=usr&&!M.insurvival)
							var/damage=round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
							if(M.speed==1) damage=round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/9)
							if(M.speed==2) damage=round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/8)
							if(M.speed==3) damage=round(usr.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/7)
							M.stam-=damage
							if(usr.inbankai&&!M.poisoned&&prob(usr.ability==3?18:usr.ability==2?15:usr.ability==1?12:9))
								M<<"You have been poisoned by [usr]!"
								usr<<"You poisoned [M]!"
								M.poisoned=1
								spawn() M.unpoison(usr)
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
							M.blooddripright()
							M.blooddripleft()
							if(M.stam<=0) M.Death(usr)
			else usr<<"The technique failed!"
		else usr<<"You must be in Shikai!"
	Gin()
		set name="Ikorose"
		set category=null
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.speed==0)
			usr<<"You require Speed One."
			return
		if(usr.inshikai||usr.inbankai)
			if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
			if(usr.reiryoku<=40)
				usr<<"Not enough reiryoku."
				return
			if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.extending||usr.doingskewer) return
			var/dirsav=usr.dir
			if(prob(usr.shikaiM))
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.doing=1
				spawn(usr.speed==3?15:usr.speed==2?25:usr.speed==1?35:45) usr.doing=0
				flick("Sword Slash1",usr)
				usr.reiryoku-=(usr.ability==3?10:usr.ability==2?15:usr.ability==1?20:25)
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
				if(usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
				var/obj/shikai/gin/K=new()
				var/obj/shikai/gin1/H=new()
				var/distance=usr.loc
				K.loc=usr.loc
				K.owner=usr
				K.dir=usr.dir
				H.dir=usr.dir
				H.owner=usr
				if(K.dir==NORTH) H.pixel_y=-25
				if(K.dir==SOUTH) H.pixel_y=25
				if(K.dir==EAST) H.pixel_x=-25
				if(K.dir==WEST) H.pixel_x=25
				if(usr.inbankai)
					K.invisibility=2
					H.invisibility=2
				K.overlays+=H
				K.forwardzabimaru=1
				usr.extending=1
				walk(K,dirsav)
				sleep(7)
				if(K)
					walk(K,0)
					K.forwardzabimaru=0
					sleep(1)
					if(K)
						if(usr.inbankai)
							for(var/obj/shikai/gin1/R in view(7,K)) if(K.owner==R.owner)
								R.invisibility=1
								spawn(7) if(R) del(R)
							K.invisibility=1
						else
							distance=max(1,(get_dist(K,distance)-1))
							while(distance)
								if(K)
									if(K.dir==NORTH) K.y-=1
									if(K.dir==SOUTH) K.y+=1
									if(K.dir==EAST) K.x-=1
									if(K.dir==WEST) K.x+=1
									for(var/obj/shikai/gin1/R in K.loc) if(R&&R.owner==usr) del(R)
								distance--
								sleep(1)
				if(K) del(K)
				usr.extending=0
			else usr<<"The technique failed!"
		else usr<<"You must be in Shikai!"
mob/proc/unpoison(mob/M)
	spawn(300) if(M&&src)
		src<<"You are no longer poisoned."
		M<<"[src] is no longer poisoned."
		src.poisoned=0
obj/shikai
	gin
		icon = 'ginshikai.dmi'
		icon_state="head"
		density = 1
		canlaytrail=0
		invisibility=3
		New()
			..()
			spawn(15) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M==O||src.target==M)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if(M)
					if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M&&M.undershield) del(src)
					if(src&&M)
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) del(src)
						if(src&&M)
							var/damage = round((O.reiatsu/(O.ability==3?1.5:O.ability==2?1.75:O.ability==1?2:2.25))-(M.Mreiryoku+M.reiryokuupgrade)/7)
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
									O<<"You can only kill them with the Attack verb."
									return
								if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)
									src.target=M
									M.stam-=damage
									M.wound+=1
									spawn() if(M) M.barupdate(O);O.barupdate(M)
									view(M)<<"[M] has been hit by [O]'s Ikorose for [damage] damage"
									if(O.inbankai&&!M.poisoned&&prob(O.ability==3?18:O.ability==2?15:O.ability==1?12:9))
										M<<"You have been poisoned by [O]!"
										O<<"You poisoned [M]!"
										M.poisoned=1
										spawn() M.unpoison(O)
									if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
									if(M.stam<=0) M.Death(O)
									else
										if(src&&M)
											src.loc=locate(M.x,M.y,M.z)
											step(M,src.dir)
			if(istype(A,/obj/defense)&&barrierdefense>0) return
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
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
			if(src.invisibility==3) src.invisibility=1
			if(src.forwardzabimaru&&src.canlaytrail)
				var/obj/shikai/gin1/T=new()
				if(src.invisibility==2) T.invisibility=2
				if(src.owner)
					T.owner=src.owner
					T.dir=src.dir
					if(src.dir==NORTH) T.loc=locate(src.x,(max(1,src.y-1)),src.z)
					if(src.dir==SOUTH) T.loc=locate(src.x,(min(200,src.y+1)),src.z)
					if(src.dir==WEST) T.loc=locate((min(200,src.x+1)),src.y,src.z)
					if(src.dir==EAST) T.loc=locate((max(1,src.x-1)),src.y,src.z)
			if(!src.canlaytrail) src.canlaytrail=1
obj/shikai
	gin1
		icon='ginshikai.dmi'
		icon_state="trail"
		New()
			..()
			spawn(20) del(src)
obj/var/tmp/attackingthing=0
obj/Bankai
	invisibility=1
	renjinorth
		icon='renjibankai.dmi'
		icon_state="headn"
		density=0
		pixel_y=32
		layer=MOB_LAYER+99
	renjinorthwest
		icon='renjibankai.dmi'
		icon_state="headnw"
		density=0
		pixel_y=32
		pixel_x=-32
	renjinortheast
		icon='renjibankai.dmi'
		icon_state="headne"
		density=0
		pixel_y=32
		pixel_x=32
	renjisouth
		icon='renjibankai.dmi'
		icon_state="heads"
		density=0
		pixel_y=-32
		layer=MOB_LAYER+99
	renjisouthwest
		icon='renjibankai.dmi'
		icon_state="headsw"
		density=0
		pixel_y=-32
		pixel_x=-32
	renjisoutheast
		icon='renjibankai.dmi'
		icon_state="headse"
		density=0
		pixel_y=-32
		pixel_x=32
	renjiwest
		icon='renjibankai.dmi'
		icon_state="headw"
		density=0
		pixel_x=-32
		layer=MOB_LAYER+99
	renjieast
		icon='renjibankai.dmi'
		icon_state="heade"
		density=0
		pixel_x=32
		layer=MOB_LAYER+99
	renjicharge
		icon='babooncannoncharge.dmi'
		density=0
		layer=MOB_LAYER+100
		pixel_x=-16
		pixel_y=-16
	RenjiHEAD
		icon='renjibankai.dmi'
		icon_state="head"
		density=1
		layer=MOB_LAYER+99
		New()
			..()
			src.overlays+=/obj/Bankai/renjinorth
			src.overlays+=/obj/Bankai/renjinorthwest
			src.overlays+=/obj/Bankai/renjinortheast
			src.overlays+=/obj/Bankai/renjisouth
			src.overlays+=/obj/Bankai/renjisouthwest
			src.overlays+=/obj/Bankai/renjisoutheast
			src.overlays+=/obj/Bankai/renjiwest
			src.overlays+=/obj/Bankai/renjieast
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if(M)
					if(O in range(src,7))
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							return
						if(!M.realplayer&&!M.woken) return
						var/damage = round(O.reiatsu/2-(M.Mreiryoku+M.reiryokuupgrade)/10)
						if(damage >= 1)
							if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
								M.dir=get_dir(M.loc,src.loc)
								spawn() if(M) M.Uraharastuff()
								return
							if(!M.realplayer&&!M.safe)
								if(M&&O)
									M.attacker=O
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
							if(M&&!src.attackingthing)
								src.attackingthing=1
								spawn(5) src.attackingthing=0
								spawn() if(M) M.barupdate(O);O.barupdate(M)
								if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage)
								if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
								view(M)<<"[M] has been hit by [O]'s Zabimaru for [damage] damage"
								if(M.stam<=0) M.Death(O)
					else
						for(var/obj/Bankai/RenjiTrail/L in world) if(L.owner==O) del(L)
						O.bankaiout=0
						O.client.eye=O
						O.momentum=0
						del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/))
				var/obj/T = A
				var/countness=0
				for(var/mob/M in T.loc) countness=1
				if(countness) del(T)
				else src.loc=T.loc
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
	RenjiTrail
		icon='renjibankai.dmi'
		icon_state="trail"
		density=1
		life=2

obj/Bankai
	yoyo
		icon='cirucci.dmi'
		icon_state="tech two head"
		density=1
		New()
			..()
			var/mob/O = src.owner
			spawn(1000) if(O&&O.yoout)
				for(var/obj/Bankai/yotrail/L in world) if(L&&L.owner==O) del(L)
				O.yoout=0
				O.client.eye=O
				O.overlays-='watching.dmi'
				O.doingyoyo=1
				O.momentum=0
				spawn(200) if(O) O.doingyoyo=0
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if(M)
					if(O in range(src,7))
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							return
						var/damage = round(O.Mstrength/1.5-M.defense/9)
						if(damage >= 1)
							if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
								M.dir=get_dir(M.loc,src.loc)
								spawn() if(M) M.Uraharastuff()
								return
							if(!M.realplayer&&!M.safe)
								if(M&&O)
									M.attacker=O
									if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
							if(M&&!src.attackingthing)
								src.attackingthing=1
								spawn(5) src.attackingthing=0
								spawn() if(M) M.barupdate(O);O.barupdate(M)
								if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage)
								view(M)<<"[M] has been hit by [O]'s Yoyo for [damage] damage"
								if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
								if(M.stam<=0) M.Death(O)
					else
						for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==O)del(RH)
						for(var/obj/Bankai/yotrail/L in world) if(L.owner==O) del(L)
						O.yoout=0
						O.client.eye=O
						O.momentum=0
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/))
				var/obj/T = A
				src.loc=T.loc
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
	yotrail
		icon='cirucci.dmi'
		icon_state="trail"
mob/Shikai/verb/yoyo()
	set name="Throw Yo-yo"
	set category=null
	if(usr.yoout)
		for(var/obj/Bankai/yoyo/RH in world)if(RH.owner==usr)del(RH)
		for(var/obj/Bankai/yotrail/L in world) if(L.owner==usr) del(L)
		usr.yoout=0
		usr.client.eye=usr
		usr.overlays-='watching.dmi'
		usr.doingyoyo=1
		usr.momentum=0
		spawn(200) usr.doingyoyo=0
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.viewing||usr.gigai||usr.doingyoyo) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.ability==0)
		usr<<"You require Ability One."
		return
	if(usr.inshikai)
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(!usr.yoout)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,32)) if(1) usr.shikaiM+=1
			var/obj/Bankai/yoyo/RH = new(usr.loc)
			RH.owner=usr
			RH.loc=usr.loc
			usr.client.eye=RH
			usr.client.perspective=EYE_PERSPECTIVE
			usr.yoout=1
			usr.momentum=0
mob/Shikai/verb/Renji()
	set name="Extend Toggle"
	set category=null
	if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
	usr.renjilength=(usr.renjilength==6?4:usr.renjilength==5?6:5)
	usr<<"You've changed your extend range to [usr.renjilength==6?"long":usr.renjilength==5?"medium":"short"]."
mob/var/tmp/renjiblast=0
obj/shikai
	renjiZekkouTr
		icon = 'zabimaru2.dmi'
		icon_state="trail"
		density = 0
		New()
			..()
			spawn(50) del(src)

obj/shikai
	renjiZekkouT
		icon = 'zabimaru2.dmi'
		icon_state="trail"
		density = 1
		New()
			..()
			spawn(100) del(src)
		Move()
			..()
			var/obj/shikai/renjiZekkouTr/T = new()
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
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||M&&O&&M&&M.ISinoue&&M.bloodmistU||O.invisibility&&!M.see_invisible)
					src.loc=locate(M.x,M.y,M.z)
					return
				if(M.knockedout)
					O<<"They can only be killed by the Attack verb."
					del(src)
				spawn()
					var/obj/shikai/renjiZekkou/N=new()
					var/obj/shikai/renjiZekkou/S=new()
					var/obj/shikai/renjiZekkou/E=new()
					var/obj/shikai/renjiZekkou/W=new()
					var/obj/shikai/renjiZekkou/NW=new()
					var/obj/shikai/renjiZekkou/NE=new()
					var/obj/shikai/renjiZekkou/SW=new()
					var/obj/shikai/renjiZekkou/SE=new()
					N.owner=O
					S.owner=O
					W.owner=O
					E.owner=O
					NE.owner=O
					NW.owner=O
					SE.owner=O
					SW.owner=O
					N.dir=NORTH
					S.dir=SOUTH
					E.dir=EAST
					W.dir=WEST
					NW.dir=NORTHWEST
					NE.dir=NORTHEAST
					SE.dir=SOUTHEAST
					SW.dir=SOUTHWEST
					N.loc=M.loc
					N.y-=2
					S.loc=M.loc
					S.y+=2
					W.loc=M.loc
					W.x+=2
					E.loc=M.loc
					E.x-=2
					NW.loc=M.loc
					NW.y-=2
					NW.x+=2
					NE.loc=M.loc
					NE.y-=2
					NE.x-=2
					SW.loc=M.loc
					SW.y+=2
					SW.x+=2
					SE.loc=M.loc
					SE.y+=2
					SE.x-=2
					spawn(4) walk(N,N.dir)
					spawn(6) walk(S,S.dir)
					spawn(8) walk(W,W.dir)
					spawn(10) walk(E,E.dir)
					spawn(12) walk(NE,NE.dir)
					spawn(14) walk(NW,NW.dir)
					spawn(16) walk(SE,SE.dir)
					spawn(18) walk(SW,SW.dir)
					src.loc=null
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/shikai/renjiZekkou))
				var/obj/shikai/renjiZekkou/T = A
				src.loc=T.loc
			if(istype(A,/obj/)) return
	renjiZekkou
		icon = 'zabimaru2.dmi'
		density = 1
		New()
			..()
			spawn(100) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||M&&O&&M&&M.ISinoue&&M.bloodmistU||O.invisibility&&!M.see_invisible)
					src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/10)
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
						M.stam-=damage
						M.wound+=1
						spawn() M.barupdate(O);O.barupdate(M)
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						view(M)<<"[M] has been hit by [O]'s Zabimaru for [damage] damage"
						src.loc=locate(M.x,M.y,M.z)
						if(M.stam<=0) M.Death(O)
						else spawn()
							if(M)
								M.blooddripright()
								M.blooddripleft()
								M.bloodsprayright()

			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/shikai/renjiZekkou))
				var/obj/shikai/renjiZekkou/T = A
				src.loc=T.loc
			if(istype(A,/obj/)) return
mob/Shikai/verb/Renji2()
	set name="Higa Zekkou"
	set category=null
	if(!usr.certify2)
		usr<<"Certify two required."
		return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.viewing||usr.gigai||usr.doingzekkou) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.ability==0||usr.ability==1)
		usr<<"You require Ability Two."
		return
	if(usr.inshikai)
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.reiryoku<=500)
			usr<<"Not enough reiryoku."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(prob(usr.shikaiM))
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			usr.reiryoku-=500
			usr.doingzekkou=1
			var/obj/shikai/renjiZekkouT/Z =new()
			Z.loc=usr.loc
			Z.owner=usr
			walk(Z,usr.dir)
			if(usr.reiryoku<=0) usr.reiatsu=0
			spawn(2500) usr.doingzekkou=0
		else
			usr<<"The technique has failed."
			usr.doingzekkou=1
			spawn(100) usr.doingzekkou=0
	else usr<<"This is your Shikai technique, it cannot be used in Bankai."
obj/shikai
	urahara
		icon='bloodmistshield.dmi'
		layer=MOB_LAYER+99
mob/var/tmp/inshield=0
mob/Shikai/verb/Urahara()
	set name="Chigasumi No Tate"
	set category=null
	if(usr.bloodmistU)
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr)spawn()
			flick("del",K)
			sleep(4)
			del(K)
		usr.Frozen=0
		usr.bloodmistU=0
		spawn(50) usr.inshield=0
		return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(usr.doing||usr.inshield) return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inshikai||usr.inbankai)
		if(!usr.inshield)
			if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
			if(usr.reiryoku<=40)
				usr<<"Not enough reiryoku."
				return
			if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
			for(var/obj/shikai/urahara/K in world) if(K&&K.owner==usr) del(K)
			usr.inshield=1
			flick("Sword Slash1",usr)
			var/obj/shikai/urahara/U=new()
			U.loc=usr.loc
			usr.reiryoku-=39
			U.dir=usr.dir
			U.owner=usr
			if(usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
			flick("new",U)
			usr.bloodmistU=1
			usr<<"You use Chigasumi No Tate."
	else usr<<"You must be in Shikai to use this."
mob/proc/Uraharastuff()
	if(!src.bloodmistU&&src.randomhit==2&&src.urahara)
		if(src.dir==NORTHWEST||src.dir==SOUTHWEST||src.dir==NORTHEAST||src.dir==SOUTHEAST) return
		if(src.reiryoku<=40) return
		if(src.doing||src.resting||src.viewing||src.knockedout) return
		for(var/obj/shikai/urahara/K in world) spawn() if(K&&K.owner==src) del(K)
		src.inshield=1
		var/obj/shikai/urahara/U=new()
		U.loc=src.loc
		src.reiryoku-=50
		U.dir=src.dir
		src.randomhit=0
		src.fatigue+=rand(1,2)
		spawn(50) src.randomhit=2
		U.owner=src
		flick("new",U)
		src.bloodmistU=1
	if(!src.usingkesshun&&src.ISinoue&&src.randomhit==2&&!src.kesshundoing)
		src.randomhit=0
		src.fairyshield=0
		src.usingkesshun=1
		src.kesshundoing=1
		src.reiryoku-=39
		var/mob/orihime/trilink/K1=new(src.loc)
		src.loc=K1.loc
		src.fairies.Add(K1)
		K1.owner=src
		K1.Mstam=round(((src.stam/(src.speed==1?2.75:src.speed==2?2.5:src.speed==3?2.25:src.speed==0?3:3))+(src.reiryoku/(src.speed==1?1.2:src.speed==2?1.1:src.speed==3?1:src.speed==0?1.3:1.3))))
		K1.stam=K1.Mstam
		K1.hitpoints=round(((src.hitpoints/(src.speed==1?2.75:src.speed==2?2.5:src.speed==3?2.25:src.speed==0?3:3))))
		K1.defense=src.Mdefense
		K1.Mreiryoku=src.Mreiryoku
		K1.level=src.level
		K1.guildname=src.guildname
		K1.inguild=src.inguild
		K1.inhouse=src.inhouse
		K1.insurvival=src.insurvival
		K1.joinedctf=src.joinedctf
		K1.redteam=src.redteam
		K1.blueteam=src.blueteam
		K1.name="[src.name]'s Santen Kesshun"
		if(K1.insurvival) survival_players+=K1
		walk_towards(K1,src)
		var/deletercheck=0
		while(src.usingkesshun)
			if(K1&&src.reiryoku>10&&src.inrelease&&!deletercheck)
				if(K1 in range(src))
					for(var/mob/M in K1.loc) if(M.realplayer)
						if(M==src&&src.kesshunM<100) switch(rand(1,75)) if(1) src.kesshunM+=1
						M.inoueshield()
				else
					if(src.z==K1.z) walk_towards(K1,src)
					else deletercheck=1
				src.reiryoku-=(src.ability==3?rand(3,5):src.ability==2?rand(4,6):src.ability==1?rand(5,7):src.ability==0?rand(6,8):rand(6,8))
				if(src.viewstat!=5&&!src.statdly) src.Stats2()
			else
				for(var/mob/orihime/trilink/K in src.fairies) if(K&&K.owner==src) del(K)
				for(var/obj/fairies/Fairy2/F2 in src.fairies) if(F2&&F2.owner==src) F2.invisibility=0
				for(var/obj/fairies/Fairy3/F3 in src.fairies) if(F3&&F3.owner==src) F3.invisibility=0
				for(var/obj/fairies/Fairy5/F5 in src.fairies) if(F5&&F5.owner==src) F5.invisibility=0
				if(!src.intournament)
					spawn(deletercheck?300:1200) if(src) src.kesshundoing=0
					spawn(300) if(src) src.randomhit=2
				src.usingkesshun=0
				break
			sleep(12)
	if(!src.bloodmistU&&(src.ISsado&&src.inrelease||src.wearingclothes["kanonjicane"]==1)&&src.randomhit==2)
		src.randomhit=0
		spawn(src.speed==3?600:src.speed==2?700:src.speed==1?800:900) src.randomhit=2
		if(!src.ISsado) spawn(500) src.randomhit=2
		src.reiryoku-=(src.ability==3?50:src.speed==2?60:src.speed==1?70:80)
		src.fatigue+=rand(0,(src.speed==3?1:src.speed==2?2:src.speed==1?3:4))
		src.bloodmistU=1
		if(src.wearingclothes["kanonjicane"]==1) view()<<"[src] negates the projectile with his cane."
		else view()<<"[src] negates the projectile with his shield."
		spawn(5) src.bloodmistU=0
	if(!src.bloodmistU&&src.ukitake&&(src.inshikai||src.inbankai)&&src.randomhit==2)
		src.randomhit=0
		if(!src.speed) spawn(300) src.randomhit=2
		if(src.speed==1) spawn(250) src.randomhit=2
		if(src.speed==2) spawn(200) src.randomhit=2
		if(src.speed==3) spawn(150) src.randomhit=2
		view(src)<<"[src] absorbs the projectile."
		src.projectileabsorbs+=1
		src<<"You have [src.projectileabsorbs] stored energy."
		src.bloodmistU=1
		spawn(5) src.bloodmistU=0
mob/Shikai/verb/Mayuri()
	set name="Kakimushire"
	set category=null
	set desc = "Use this to toggle between the poision ability or the paralyze ability."
	if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=99||usr.knockedout) return
	if(!usr.shikaitoggle)
		usr.shikaitoggle=1
		usr<<"You activate the paralyze ability of your shikai."
		return
	if(usr.shikaitoggle)
		usr.shikaitoggle=0
		usr<<"You activate the poison ability of your shikai."
		return

obj/Bankai
	DaigurenMidDown
		icon='toushi.dmi'
		New()
			..()
			overlays+=/obj/Bankai/DaigurenMidUp
			overlays+=/obj/Bankai/DaigurenLeftDown
			overlays+=/obj/Bankai/DaigurenRightDown
			overlays+=/obj/Bankai/DaigurenUpperLeft
			overlays+=/obj/Bankai/DaigurenUpperRight
	DaigurenMidUp
		icon='toushiupmid.dmi'
		pixel_y=32
	DaigurenLeftDown
		icon='toushileft.dmi'
		pixel_x=-32
	DaigurenRightDown
		icon='toushiright.dmi'
		pixel_x=32
	DaigurenUpperLeft
		icon='toushiupleft.dmi'
		pixel_y=32
		pixel_x=-32
	DaigurenUpperRight
		icon='toushiupright.dmi'
		pixel_y=32
		pixel_x=32
obj/bankai
	Kageyoshi1
		icon='kageyoshi.dmi'
		density=1
obj/shikai
	HyourinmaruHead
		icon='hyourinmaru.dmi'
		icon_state="head"
		density=1
		layer=MOB_LAYER+999
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M)
					if(M==O||M&&M.ISinoue&&M.bloodmistU||O.invisibility&&!M.see_invisible)
						if(src) if(M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M.NPC||M.died)
						if(src) if(M) src.loc=locate(M.x,M.y,M.z)
						return
					var/damage = round(O.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/8)
					if(M&&damage >= 1)
						if(M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai))
							M.dir=get_dir(M.loc,src.loc)
							spawn() if(M) M.Uraharastuff()
							return
						if(M&&!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M&&M.knockedout)
							if(!O.joinedctf)
								O<<"They can only be killed by the Attack verb."
								del(src)
							else return 0
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) M.stam -= round(damage/1.8)
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M)<<"[M] has been hit by [O]'s Hyourinmaru for [round(damage/1.8)] damage"
						if(M.stam<=0) M.Death(O)
						else if(src&&M) src.loc=locate(M.x,M.y,M.z)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T&&T.density&&src&&!T.indestructable) src.loc=locate(T.x,T.y,T.z)
			if(istype(A,/obj/))
				var/obj/M = A
				if(istype(M,/mob/orihime/trilink)) if(src&&(src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU)) return
				if(istype(M,/obj/shikai/urahara)) if(src&&(src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU)) return
				else if(M) if(src&&M) src.loc=locate(M.x,M.y,M.z)
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
		Move()
			..()
			var/mob/O = src.owner
			if(O.knockedout) del(src)
			if(O.hyouOUT)
				var/obj/shikai/HyourinmaruTrail/T = new()
				T.loc = src.loc
				T.dir = src.dir
				if(src.dir == NORTH) T.y = src.y-1
				if(src.dir == SOUTH) T.y = src.y+1
				if(src.dir == WEST) T.x = src.x+1
				if(src.dir == EAST) T.x = src.x-1
				if(src.dir==NORTHWEST)
					T.loc=locate()
				if(T) for(var/obj/shikai/HyourinmaruTrail2/H1 in T.loc) del(T)
			else
				var/obj/shikai/HyourinmaruTrail1/T = new()
				if(src.dir == NORTH)
					if(T)
						T.loc = src.loc
						T.y = src.y-1
						T.dir = src.dir
				if(src.dir == SOUTH)
					if(T)
						T.loc = src.loc
						T.y = src.y+1
						T.dir = src.dir
				if(src.dir == WEST)
					if(T)
						T.loc = src.loc
						T.x = src.x+1
						T.dir = src.dir
				if(src.dir == EAST)
					if(T)
						T.loc = src.loc
						T.x = src.x-1
						T.dir = src.dir
	HyourinmaruTrail
		icon='hyourinmaru.dmi'
		icon_state="trail"
		density=0
		layer=MOB_LAYER+998
		New()
			..()
			spawn(20) del(src)
	HyourinmaruTrail1
		icon='hyourinmaru.dmi'
		icon_state="trail"
		density=0
		layer=MOB_LAYER+998
		New()
			..()
			spawn(100) del(src)
	HyourinmaruTrail2
		icon='hyourinmaru.dmi'
		icon_state="trail"
		density=0
		layer=MOB_LAYER+998
		New()
			..()
			spawn(20) del(src)
mob/Shikai/verb/Toushirou()
	set name="Hyourinmaru"
	set category=null
	if(usr.hyouOUT==2)
		for(var/obj/shikai/HyourinmaruHead/L in world) if(L&&L.owner==usr) del(L)
		for(var/obj/shikai/HyourinmaruTrail/L in world) if(L&&L.owner==usr) del(L)
		usr.hyouOUT=0
		usr.doing=1
		sleep(40)
		usr.doing=0
		return
	if(!usr.inshikai&&!usr.inbankai)
		usr<<"You must be in released state to use this."
		return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.viewing||usr.gigai) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.fatigue>=99)
		usr<<"Too much fatigue."
		return
	if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.doingicedragon) return
	else if(usr.inshikai)
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(usr.shikaiM<100) switch(rand(1,5)) if(1) usr.shikaiM+=1
		usr.hyouOUT=1
		usr.doingicedragon=1
		var/obj/shikai/HyourinmaruHead/H=new()
		H.owner=usr
		H.dir=usr.dir
		H.loc=usr.loc
		usr.fatigue+=rand(0,2)
		if(H) step(H,NORTH)
		sleep(3)
		if(H) step(H,NORTH)
		sleep(3)
		if(H) step(H,NORTH)
		if(usr)
			usr.hyouOUT=2
			spawn(300) if(H) del(H)
			spawn(usr.ability==3?450:usr.ability==2?500:usr.ability==1?550:600) if(usr) usr.doingicedragon=0
	else if(usr.inbankai)
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		usr.doing=1
		var/obj/shikai/HyourinmaruHead/H=new()
		if(usr.bankaiM<100) switch(rand(1,5)) if(1) usr.bankaiM+=1
		H.owner=usr
		H.dir=usr.dir
		H.loc=usr.loc
		var/direction=usr.dir
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		if(H) step(H,direction)
		sleep(1)
		spawn(100) if(H) del(H)
		sleep(10)
		usr.doing=0
mob/Shikai/verb/Ichinose1()
	set name="Luminosity"
	set category=null
	if(usr.reiryoku<=79)
		usr<<"Not enough reiryoku."
		return
	if(usr.doing||usr.doingshit||usr.resting||usr.viewing||usr.tubehit)
		usr<<"THIRTY SECOND COOL DOWN"
		return
	if(usr.redflag||usr.blueflag)
		usr<<"This cannot be used while holding a Flag."
		return
	if(usr.inshikai||usr.inbankai)
		if(!usr.inluminosity)
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			usr.inluminosity=1
			usr.invisibility=2
			usr.luminossteps=5
			if(usr.speed==2) usr.luminossteps=8
			if(usr.speed==3) usr.luminossteps=10
			usr.reiryoku-=80
			return
		else
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			usr.invisibility=1
			usr.inluminosity=0
			usr.doingshit=1
			sleep(300)
			usr.doingshit=0
			return
mob/var/tmp
	doingshit=0
	naked=0
mob/var
	asleep
mob/Shikai/verb/tousen2()
	set name="Nake"
	set category=null
	set hidden=1
	usr.verbs-=/mob/Shikai/verb/tousen2

obj/tousen
	invisibility=1
	TousenBankai
		icon='Tbankai.dmi'
		icon_state="3,0"
		New()
			..()
			src.overlays+=/obj/tousen/left1
			src.overlays+=/obj/tousen/left2
			src.overlays+=/obj/tousen/left3
			src.overlays+=/obj/tousen/right1
			src.overlays+=/obj/tousen/right2
			src.overlays+=/obj/tousen/right3
			src.overlays+=/obj/tousen/mid1
			src.overlays+=/obj/tousen/mid2
			src.overlays+=/obj/tousen/mid3
			src.overlays+=/obj/tousen/mid4
			src.overlays+=/obj/tousen/mid5
			src.overlays+=/obj/tousen/mid6
			src.overlays+=/obj/tousen/midup1
			src.overlays+=/obj/tousen/midup2
			src.overlays+=/obj/tousen/midup3
			src.overlays+=/obj/tousen/midup4
			src.overlays+=/obj/tousen/midup5
			src.overlays+=/obj/tousen/up1
			src.overlays+=/obj/tousen/up2
			src.overlays+=/obj/tousen/up3
	left1
		icon='Tbankai.dmi'
		icon_state="2,0"
		pixel_x=-32
	left2
		icon='Tbankai.dmi'
		icon_state="1,0"
		pixel_x=-64
	left3
		icon='Tbankai.dmi'
		icon_state="0,0"
		pixel_x=-96
		layer=MOB_LAYER+99
	right1
		icon='Tbankai.dmi'
		icon_state="4,0"
		pixel_x=32
	right2
		icon='Tbankai.dmi'
		icon_state="5,0"
		pixel_x=64
	right3
		icon='Tbankai.dmi'
		icon_state="6,0"
		pixel_x=96
	mid1
		icon='Tbankai.dmi'
		icon_state="0,1"
		pixel_x = -96
		pixel_y=32
	mid2
		icon='Tbankai.dmi'
		icon_state="1,1"
		pixel_x = -64
		pixel_y=32
	mid3
		icon='Tbankai.dmi'
		icon_state="2,1"
		pixel_x = -32
		pixel_y=32
	mid4
		icon='Tbankai.dmi'
		icon_state="3,1"
		pixel_y=32
	mid5
		icon='Tbankai.dmi'
		icon_state="4,1"
		pixel_x = 32
		pixel_y=32
	mid6
		icon='Tbankai.dmi'
		icon_state="5,1"
		pixel_x = 64
		pixel_y=32
	midup1
		icon='Tbankai.dmi'
		icon_state="1,2"
		pixel_x = -64
		pixel_y=64
	midup2
		icon='Tbankai.dmi'
		icon_state="2,2"
		pixel_x = -32
		pixel_y=64
	midup3
		icon='Tbankai.dmi'
		icon_state="3,2"
		pixel_y=64
	midup4
		icon='Tbankai.dmi'
		icon_state="4,2"
		pixel_x = 32
		pixel_y=64
	midup5
		icon='Tbankai.dmi'
		icon_state="5,2"
		pixel_x = 64
		pixel_y=64
	up1
		icon='Tbankai.dmi'
		icon_state="2,3"
		pixel_x = -32
		pixel_y=96
	up2
		icon='Tbankai.dmi'
		icon_state="3,3"
		pixel_y=96
	up3
		icon='Tbankai.dmi'
		icon_state="4,3"
		pixel_x = 32
		pixel_y=96
mob/Shikai/verb/volcanica()
	set name="Fire Blast"
	set category=null
	if(!usr.chargingblast)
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
		if(usr.shadowsparring||usr.doingsadoblast1||usr.reiatsutraining||usr.fatigue>=99) return
		if(usr.reiryoku <= 25)
			usr<<"You dont have enough reiryoku, rest!"
			return
		if(usr.inshikai)
			if(prob(usr.shikaiM))
				usr.bpower=0
				usr.chargingblast=1
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.overlays-='volcanicafire.dmi'
				usr.overlays-='volcanicafire.dmi'
				usr.overlays+='volcanicafire.dmi'
				while(usr.chargingblast)
					if(usr.reiryoku>=10&&usr.bpower<500)
						if(usr.ability)
							var/drain=(30-(5*usr.ability))
							usr.reiryoku-=rand(0,drain)
							usr.bpower+=rand(2+usr.ability,3+usr.ability)
						else
							usr.reiryoku-=rand(0,30)
							usr.bpower+=rand(2,3)
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					else
						usr.chargingblast=0
						if(usr.bpower<=10)
							flick("punch",usr)
							usr.doingsadoblast1 = 1
							var/obj/shikai/Fire/S = new()
							S.owner = usr
							usr.fatigue+=rand(1,6)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							S.loc = usr.loc
							usr.reiryoku -= 5
							if(usr.shikaiM<100)
								usr.random=rand(1,16)
								if(usr.random==1) usr.shikaiM+=1
							walk(S,usr.dir)
						if(usr.bpower>=10&&usr.bpower<=49)
							flick("punch",usr)
							usr.doingsadoblast1 = 1
							var/obj/shikai/Fire/S = new()
							S.owner = usr
							S.dir=usr.dir
							S.loc = usr.loc
							walk(S,usr.dir)
							spawn(2) if(usr)
								var/obj/shikai/Fire/S1 = new()
								S1.owner = usr
								S1.dir=usr.dir
								S1.loc = usr.loc
								walk(S1,usr.dir)
							usr.reiryoku -= 5
							if(usr.shikaiM<100)
								usr.random=rand(1,16)
								if(usr.random==1) usr.shikaiM+=1
							usr.fatigue+=rand(1,6)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						if(usr.bpower>=50&&usr.bpower<=99)
							flick("punch",usr)
							usr.doingsadoblast1 = 1
							var/obj/shikai/bigfiremid/S = new()
							S.owner = usr
							S.dir=usr.dir
							usr.fatigue+=rand(1,6)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
							S.loc = usr.loc
							usr.reiryoku -= 5
							if(usr.shikaiM<100)
								usr.random=rand(1,16)
								if(usr.random==1) usr.shikaiM+=1
							walk(S,usr.dir)
						if(usr.bpower>=100&&usr.shikaiM>=100)
							flick("punch",usr)
							usr.doingsadoblast1 = 1
							var/obj/shikai/bigfiremid/S = new()
							S.owner = usr
							S.dir=usr.dir
							S.loc = usr.loc
							walk(S,usr.dir)
							var/obj/shikai/bigfiremid/S1 = new()
							S1.owner = usr
							S1.dir=usr.dir
							S1.loc = usr.loc
							walk(S1,usr.dir)
							var/obj/shikai/bigfiremid/S2 = new()
							S2.owner = usr
							S2.dir=usr.dir
							S2.loc = usr.loc
							walk(S2,usr.dir)
							if(usr.dir==NORTH)
								S1.x-=1
								S2.x+=1
							if(usr.dir==SOUTH)
								S1.x-=1
								S2.x+=1
							if(usr.dir==WEST)
								S1.y-=1
								S2.y+=1
							if(usr.dir==EAST)
								S1.y-=1
								S2.y+=1
							usr.reiryoku -= 5
							if(usr.shikaiM<100)
								usr.random=rand(1,16)
								if(usr.random==1) usr.shikaiM+=1
							usr.fatigue+=rand(1,6)
							if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						spawn(3)
							usr.overlays-='volcanicafire.dmi'
							usr.overlays-='volcanicafire.dmi'
							usr.overlays-='volcanicafire.dmi'
						spawn(usr.ability==3?30:usr.ability==2?40:usr.ability==1?50:60) usr.doingsadoblast1=0
						break
					sleep(15)
			else
				usr.doingsadoblast1=1
				usr<<"The move failed."
				usr.fatigue+=rand(1,7)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(30) usr.doingsadoblast1=0
		else usr<<"You must be in your release!"
	else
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
		if(usr.shadowsparring||usr.reiatsutraining||usr.doingsadoblast1||usr.fatigue>=99) return
		if(usr.inshikai)
			if(usr.reiryoku <= 25)
				usr<<"You dont have enough reiryoku, rest!"
				return
			else
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				usr.chargingblast=0
				if(usr.bpower<=10)
					flick("punch",usr)
					usr.doingsadoblast1 = 1
					var/obj/shikai/Fire/S = new()
					S.owner = usr
					usr.fatigue+=rand(1,6)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					S.loc = usr.loc
					usr.reiryoku -= 25
					if(usr.shikaiM<100)
						usr.random=rand(1,16)
						if(usr.random==1) usr.shikaiM+=1
					walk(S,usr.dir)
				if(usr.bpower>=10&&usr.bpower<=49)
					flick("punch",usr)
					usr.doingsadoblast1 = 1
					var/obj/shikai/Fire/S = new()
					S.owner = usr
					S.dir=usr.dir
					S.loc = usr.loc
					walk(S,usr.dir)
					spawn(2) if(usr)
						var/obj/shikai/Fire/S1 = new()
						S1.owner = usr
						S1.dir=usr.dir
						S1.loc = usr.loc
						walk(S1,usr.dir)
					usr.reiryoku -= 25
					if(usr.shikaiM<100)
						usr.random=rand(1,16)
						if(usr.random==1) usr.shikaiM+=1
					usr.fatigue+=rand(1,6)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				if(usr.bpower>=50&&usr.bpower<=99)
					flick("punch",usr)
					usr.doingsadoblast1 = 1
					var/obj/shikai/bigfiremid/S = new()
					S.owner = usr
					S.dir=usr.dir
					usr.fatigue+=rand(1,6)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					S.loc = usr.loc
					usr.reiryoku -= 25
					if(usr.shikaiM<100)
						usr.random=rand(1,16)
						if(usr.random==1) usr.shikaiM+=1
					walk(S,usr.dir)
				if(usr.bpower>=100&&usr.shikaiM>=100)
					flick("punch",usr)
					usr.doingsadoblast1 = 1
					var/obj/shikai/bigfiremid/S = new()
					S.owner = usr
					S.dir=usr.dir
					S.loc = usr.loc
					walk(S,usr.dir)
					var/obj/shikai/bigfiremid/S1 = new()
					S1.owner = usr
					S1.dir=usr.dir
					S1.loc = usr.loc
					walk(S1,usr.dir)
					var/obj/shikai/bigfiremid/S2 = new()
					S2.owner = usr
					S2.dir=usr.dir
					S2.loc = usr.loc
					walk(S2,usr.dir)
					if(usr.dir==NORTH)
						S1.x-=1
						S2.x+=1
					if(usr.dir==SOUTH)
						S1.x-=1
						S2.x+=1
					if(usr.dir==WEST)
						S1.y-=1
						S2.y+=1
					if(usr.dir==EAST)
						S1.y-=1
						S2.y+=1
					usr.reiryoku -= 50
					if(usr.shikaiM<100)
						usr.random=rand(1,16)
						if(usr.random==1) usr.shikaiM+=1
					usr.fatigue+=rand(1,6)
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(3) if(usr)
					usr.overlays-='volcanicafire.dmi'
					usr.overlays-='volcanicafire.dmi'
					usr.overlays-='volcanicafire.dmi'
				spawn((usr.ability==3?100:usr.ability==2?125:usr.ability==1?150:175)) if(usr) usr.doingsadoblast1=0
		else usr<<"You must be in your release!"

obj/shikai
	Fire
		icon = 'fireshot.dmi'
		density = 1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/2+O.bpower*10-(M.Mreiryoku+M.reiryokuupgrade)/12)
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)

						spawn() if(M) M.Uraharastuff()
						return
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					M.explode()
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
					view(M)<<"[M] has been hit [O]'s Fireshot for [damage] damage"
					if(M.stam<=0) M.Death(O)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
				del(src)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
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
	bigfiremid
		icon = 'Fireball2.dmi'
		icon_state = "mid"
		density=1
		New()
			..()
			overlays+=/obj/shikai/bigfireleft
			overlays+=/obj/shikai/bigfireright
			overlays+=/obj/shikai/bigfirebottom
			overlays+=/obj/shikai/bigfiretop
			overlays+=/obj/shikai/bigfireleftup
			overlays+=/obj/shikai/bigfirerightup
			overlays+=/obj/shikai/bigfirebottomright
			overlays+=/obj/shikai/bigfirebottomleft
			spawn(21) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu+O.bpower*10-(M.Mreiryoku+M.reiryokuupgrade)/15)
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)

						spawn() if(M) M.Uraharastuff()
						return
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					M.explode()
					if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					view(M)<<"[M] has been hit by [O]'s Fireshot for [damage] damage"
					if(M.stam<=0) M.Death(O)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
				del(src)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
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
	bigfireleft
		icon = 'Fireball2.dmi'
		icon_state = "left"
		pixel_x = -32
		layer=MOB_LAYER+1
	bigfireright
		icon = 'Fireball2.dmi'
		icon_state = "right"
		pixel_x = 32
		layer=MOB_LAYER+1
	bigfirebottom
		icon = 'Fireball2.dmi'
		icon_state = "bot"
		pixel_y = -32
		layer=MOB_LAYER+1
	bigfiretop
		icon = 'Fireball2.dmi'
		icon_state = "up"
		pixel_y = 32
		layer=MOB_LAYER+1
	bigfireleftup
		icon = 'Fireball2.dmi'
		icon_state = "leftup"
		pixel_x = -32
		pixel_y = 32
		layer=MOB_LAYER+1
	bigfirerightup
		icon = 'Fireball2.dmi'
		icon_state = "rightup"
		pixel_x = 32
		pixel_y = 32
		layer=MOB_LAYER+1
	bigfirebottomright
		icon = 'Fireball2.dmi'
		icon_state = "rightbot"
		pixel_x = 32
		pixel_y = -32
		layer=MOB_LAYER+1
	bigfirebottomleft
		icon = 'Fireball2.dmi'
		icon_state = "leftbot"
		pixel_x = -32
		pixel_y = -32
		layer=MOB_LAYER+1
obj/Bankai/Komamura
	invisibility=1
	layer=9999
	Komamura1
		icon='komamurabankai.dmi'
		icon_state="0,0"
		pixel_x=-32
		pixel_y=-32
	Komamura9
		icon='komamurabankai.dmi'
		icon_state="1,0"
		pixel_y=-32
	Komamura3
		icon='komamurabankai.dmi'
		icon_state="2,0"
		pixel_x=32
		pixel_y=-32
	Komamura4
		icon='komamurabankai.dmi'
		icon_state="3,0"
		pixel_x=64
		pixel_y=-32
	Komamura5
		icon='komamurabankai.dmi'
		icon_state="0,1"
		pixel_x=-32
	Komamura6
		icon='komamurabankai.dmi'
		icon_state="0,2"
		pixel_y=32
		pixel_x=-32
	Komamura7
		icon='komamurabankai.dmi'
		icon_state="0,3"
		pixel_y=64
		pixel_x=-32
	Komamura8
		icon='komamurabankai.dmi'
		icon_state="0,4"
		pixel_y=96
		pixel_x=-32
	Komamura2
		icon='komamurabankai.dmi'
		icon_state="1,1"
		density=1
		New()
			..()
			overlays+=/obj/Bankai/Komamura/Komamura1
			overlays+=/obj/Bankai/Komamura/Komamura3
			overlays+=/obj/Bankai/Komamura/Komamura4
			overlays+=/obj/Bankai/Komamura/Komamura5
			overlays+=/obj/Bankai/Komamura/Komamura6
			overlays+=/obj/Bankai/Komamura/Komamura7
			overlays+=/obj/Bankai/Komamura/Komamura8
			overlays+=/obj/Bankai/Komamura/Komamura9
			overlays+=/obj/Bankai/Komamura/Komamura10
			overlays+=/obj/Bankai/Komamura/Komamura11
			overlays+=/obj/Bankai/Komamura/Komamura12
			overlays+=/obj/Bankai/Komamura/Komamura13
			overlays+=/obj/Bankai/Komamura/Komamura14
			overlays+=/obj/Bankai/Komamura/Komamura15
			overlays+=/obj/Bankai/Komamura/Komamura16
			overlays+=/obj/Bankai/Komamura/Komamura17
			overlays+=/obj/Bankai/Komamura/Komamura18
			overlays+=/obj/Bankai/Komamura/Komamura19
			overlays+=/obj/Bankai/Komamura/Komamura20
	Komamura10
		icon='komamurabankai.dmi'
		icon_state="1,2"
		pixel_y=32
	Komamura11
		icon='komamurabankai.dmi'
		icon_state="1,3"
		pixel_y=64
	Komamura12
		icon='komamurabankai.dmi'
		icon_state="1,4"
		pixel_y=96
	Komamura13
		icon='komamurabankai.dmi'
		icon_state="2,1"
		pixel_x=32
	Komamura14
		icon='komamurabankai.dmi'
		icon_state="2,2"
		pixel_y=32
		pixel_x=32
	Komamura15
		icon='komamurabankai.dmi'
		icon_state="2,3"
		pixel_y=64
		pixel_x=32
	Komamura16
		icon='komamurabankai.dmi'
		icon_state="2,4"
		pixel_y=96
		pixel_x=32
	Komamura17
		icon='komamurabankai.dmi'
		icon_state="3,1"
		pixel_x=64
	Komamura18
		icon='komamurabankai.dmi'
		icon_state="3,2"
		pixel_y=32
		pixel_x=64
	Komamura19
		icon='komamurabankai.dmi'
		icon_state="3,3"
		pixel_y=64
		pixel_x=64
	Komamura20
		icon='komamurabankai.dmi'
		icon_state="3,4"
		pixel_x=64
		pixel_y=96

mob/Shikai/verb
	Jakka2()
		set name="Bakuen"
		set category=null
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout||usr.naked) return
		if(usr.shadowsparring||usr.doingsadoblast1||usr.reiatsutraining||usr.fatigue>=99) return
		if(usr.safe)
			usr<<"Not in a safe zone."
			return
		if(!PVP)
			usr<<"PvP has been disabled."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.reiryoku<=200)
			usr<<"Not enough reiryoku."
			return
		if(usr.inshikai||usr.inbankai)
			var/rcost=30
			if(usr.ability) rcost=(30-(5*usr.ability))
			usr.reiryoku-=rcost
			usr.doing=1
			spawn(25) if(usr) usr.doing=0
			usr.naked=1
			var/btim=500
			if(usr.speed) btim=(500-(50*usr.speed))
			spawn(btim) if(usr) usr.naked=0
			var/obj/jakka/BakuenF/O = new()
			if(usr.ckey=="hiameratsu") O.icon_state="2"
			O.dir=usr.dir
			if(usr.dir==NORTH) O.loc=locate(usr.x,usr.y+3,usr.z)
			if(usr.dir==SOUTH) O.loc=locate(usr.x,usr.y-3,usr.z)
			if(usr.dir==EAST) O.loc=locate(usr.x+3,usr.y,usr.z)
			if(usr.dir==WEST) O.loc=locate(usr.x-3,usr.y,usr.z)
			if(usr.dir==NORTHWEST) O.loc=locate(usr.x-3,usr.y+3,usr.z)
			if(usr.dir==NORTHEAST) O.loc=locate(usr.x+3,usr.y+3,usr.z)
			if(usr.dir==SOUTHWEST) O.loc=locate(usr.x-3,usr.y-3,usr.z)
			if(usr.dir==SOUTHEAST) O.loc=locate(usr.x+3,usr.y-3,usr.z)
			var/damage=round(usr.reiatsu/1.2)
			for(var/mob/M in view(1,O))
				spawn()
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						view(M)<<"[M] has been hit by [usr]'s Bakuen for [round(damage-((M.Mreiryoku+M.reiryokuupgrade)/8))] damage"
						if(M) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)M.stam-=round(damage-((M.Mreiryoku+M.reiryokuupgrade)/8))
						if(M.stam <= 0) M.Death(usr)
					else if(istype(M,/mob/enemies/survivalmobs))
						M.hitpoints-=1
						M.explode()
						if(M.hitpoints<=0) M.Death(usr)

obj/jakka
	Shoen
		icon = 'Shoen.dmi'
		density = 1
		layer=MOB_LAYER+1
		New()
			..()
			spawn(23) del(src)
	BakuenF
		icon='bakuen3.dmi'
		pixel_x=-32
		pixel_y=-32
		layer=MOB_LAYER+1
		New()
			..()
			spawn(30) if(src) del(src)
obj/shikai/cascada
	icon='cascada.dmi'
	density=1
	layer=MOB_LAYER+100
	New()
		..()
		spawn(144) if(src) del(src)
		flick("rise",src)
		spawn(2) if(src)
			var/damage=round((src.owner.reiatsu/1.5))
			for(var/mob/M in view(0,src))
				if(M!=usr&&!M.safe&&!M.died&&!M.NPC)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==src.owner.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(src.owner.race_identity=="Sado"||src.owner.race_identity=="Quincy"||src.owner.race_identity=="Inoue"||src.owner.race_identity=="Weaponist"))) return
					if(istype(M,/mob/enemies/SpiritBLN))
						usr.beingfollowed=0
						M.hasfollowing=null
						M.attacker=usr
						spawn()if(M)M.wakeUp()
					if(!M.parrying&&!src.owner.insurvival&&!M.insurvival&&(!M.realplayer||src.owner.guildname!=M.guildname||src.owner.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!src.owner.joinedctf||src.owner.joinedctf&&(src.owner.redteam!=M.redteam||src.owner.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=src.owner)
						damage=round(damage-((M.Mreiryoku+M.reiryokuupgrade)/8))
						M.stam-=damage
						view(M)<<"[M] has been hit by [src.owner]'s Cascada for [damage] damage"
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
						if(M.stam <= 0) M.Death(src.owner)
				else if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(src.owner)
	Bump(A)
		if(ismob(A))
			var/mob/M = A
			var/mob/O = src.owner
			if(istype(M,/mob/enemies/survivalmobs))
				M.hitpoints-=1
				M.explode()
				src.loc=locate(M.x,M.y,M.z)
				if(M.hitpoints<=0) M.Death(O)
			if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) src.loc=locate(M.x,M.y,M.z)
			if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) src.loc=locate(M.x,M.y,M.z)
			var/damage=round((O.reiatsu/3)-((M.Mreiryoku+M.reiryokuupgrade)/8))
			if(damage<1) damage=1
			if(!M.realplayer&&!M.safe&&M.level>=150) if(M&&O)
				M.attacker=O
				if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
			if(M.knockedout)
				O<<"They can only be killed by the Attack verb."
				del(src)
			else
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				if(M!=O)
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					view(M)<<"[M] has been hit by [O]'s Cascada for [damage] damage"
					if(M.stam<=0) M.Death(O)
		if(istype(A,/obj/defense)&&barrierdefense>0) del(src)
		if(istype(A,/turf/))
			var/turf/T=A
			if(!T.indestructable)
				if(src.dir==NORTH) src.y+=1
				if(src.dir==SOUTH) src.y-=1
				if(src.dir==WEST) src.x-=1
				if(src.dir==EAST) src.x+=1
				src.explode()
		if(istype(A,/obj/spinblade))
			var/obj/spinblade/T = A
			var/mob/M = T.owner
			if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
				del(T)
		if(istype(A,/obj/Bankai/RenjiTrail))
			var/obj/Bankai/RenjiTrail/T = A
			src.loc=T.loc
			del(T)
		if(istype(A,/obj/))
			var/obj/B=A
			src.loc=B.loc
obj/var/travelled=0
mob/var/tmp/bolthit=0

mob/Bankai/verb/Shunsui2()
	set hidden=1
obj/Shikai/ShunsuiShadow
	icon='shunsuishadow.dmi'
	density=1
	New()
		..()
		spawn(500) del(src)

obj/bankai
	streamtrail
		icon = 'kaienstream.dmi'
		New()
			..()
			spawn(40) del(src)
	stream
		icon = 'kaienstream.dmi'
		density = 1
		New()
			..()
			spawn(28) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					src.loc=locate(M.x,M.y,M.z)
					return
				if(M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)
					src.loc=locate(M.x,M.y,M.z)
					return
				var/damage = round(O.reiatsu/1.2-(M.Mreiryoku+M.reiryokuupgrade)/9)
				if(damage >= 1)
					if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
						M.dir=get_dir(M.loc,src.loc)
						spawn() if(M) M.Uraharastuff()
						del(src)
					if(src)
						if(!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							del(src)
						if(src)
							if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
							if(src&&M) src.loc=locate(M.x,M.y,M.z)
							M.explode()
							if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
							spawn() if(M) M.barupdate(O);O.barupdate(M)
							view(M)<<"[M] has been hit by [O]'s Divine Stream for [damage] damage"
							if(M.stam<=0) M.Death(O)
				del(src)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				if(T.life>=1)
					T.icon='renjibankaimove.dmi'
					T.life-=1
				else
					T.icon='renjibankaimove.dmi'
					del(T)
				del(src)
			if(istype(A,/obj/bankai/stream/))
				var/obj/bankai/stream/T = A
				src.loc=T.loc
			else if(istype(A,/obj/)) del(src)
		Move()
			..()
			if(src.dir!=NORTHWEST&&src.dir!=NORTHEAST&&src.dir!=SOUTHWEST&&src.dir!=SOUTHEAST)
				var/obj/bankai/streamtrail/T = new()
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
				for(var/obj/bankai/streamtrail/L in O.loc) if(L) del(L)
			else
				var/obj/bankai/streamtrail/T = new()
				var/obj/bankai/streamtrail/TO = new()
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
				for(var/obj/bankai/streamtrail/L in O.loc) if(L) del(L)

mob/Bankai/verb/Ichibankai()
	set name="Light Dome"
	set category=null
	if(usr.doing) return
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(usr.reiryoku<=349)
		usr<<"Not enough reiryoku."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.doingnake)
		usr<<"You're on the two minute cooldown."
		return
	if(usr.inbankai)
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(prob(usr.bankaiM))
			usr.doingnake=1
			var/count=0
			usr<<"You prepare your light dome attack!"
			spawn(1200) usr.doingnake=0
			for(var/mob/M in get_step(usr,usr.dir))
				count++
				if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
				flick("Sword Slash1",usr)
				usr.reiryoku-=350
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,32)) if(1) usr.bankaiM+=1
				spawn()
					var/obj/ichi/Ichinoseb/B = new()
					if(M) B.loc=M.loc
					B.owner=usr
					spawn(2) if(B&&M) step_towards(M,B)
					sleep(8)
					var/obj/ichiG/Ichinosed/D = new()
					if(M) D.loc=M.loc
					D.owner=usr
					spawn(2) if(B&&M) step_towards(M,D)
					sleep(12)
					var/obj/ichiGF/Ichinosep/R = new()
					if(M) R.loc=M.loc
					R.owner=usr
					spawn(2) if(B&&M) step_towards(M,R)
					spawn(4)if(M) for(var/mob/L in oview(2,R)) if(L!=usr) L.stam-=round(usr.reiatsu*2-(M.Mreiryoku+M.reiryokuupgrade)/4)
			if(!count) usr<<"You wasted it!"
		else
			usr<<"Technique failed. Five second delay."
			usr.doingnake=1
			spawn(50) usr.doingnake=0
obj/ichi
	Ichinoseb
		icon='ichinosedome.dmi'
		icon_state = "B3"
		density = 1
		layer=999
		New()
			..()
			overlays+=/obj/ichi/Ibottomleft1
			overlays+=/obj/ichi/Ibottomleft2
			overlays+=/obj/ichi/Ibottomleft3
			overlays+=/obj/ichi/Ibottomleft4
			overlays+=/obj/ichi/Ibottomleft5
			overlays+=/obj/ichi/Imidleft1
			overlays+=/obj/ichi/Imidleft2
			overlays+=/obj/ichi/Imidleft3
			overlays+=/obj/ichi/Imidleft4
			overlays+=/obj/ichi/Itopleft1
			overlays+=/obj/ichi/Itopleft2
			overlays+=/obj/ichi/Itopleft4
			spawn(8) del(src)
	Ibottomleft1
		icon='ichinosedome.dmi'
		icon_state="A1"
		pixel_y=-32
		pixel_x=-64
	Ibottomleft2
		icon='ichinosedome.dmi'
		icon_state="A2"
		pixel_y=-32
		pixel_x=-32
	Ibottomleft3
		icon='ichinosedome.dmi'
		icon_state="A3"
		pixel_y=-32
	Ibottomleft4
		icon='ichinosedome.dmi'
		icon_state="A4"
		pixel_y=-32
		pixel_x=32
	Ibottomleft5
		icon='ichinosedome.dmi'
		icon_state="A5"
		pixel_y=-32
		pixel_x=64
	Imidleft1
		icon='ichinosedome.dmi'
		icon_state="B1"
		pixel_x=-64
	Imidleft2
		icon='ichinosedome.dmi'
		icon_state="B2"
		pixel_x=-32
	Imidleft3
		icon='ichinosedome.dmi'
		icon_state="B4"
		pixel_x=32
	Imidleft4
		icon='ichinosedome.dmi'
		icon_state="B5"
		pixel_x=64
	Itopleft1
		icon='ichinosedome.dmi'
		icon_state="C2"
		pixel_y=32
		pixel_x=-32
	Itopleft2
		icon='ichinosedome.dmi'
		icon_state="C3"
		pixel_y=32
	Itopleft4
		icon='ichinosedome.dmi'
		icon_state="C4"
		pixel_y=32
		pixel_x=32
obj/ichiG
	Ichinosed
		icon='ichinosedomestillglow.dmi'
		icon_state = "E3"
		density = 1
		layer=999
		New()
			..()
			overlays+=/obj/ichiG/IGbottomleft1
			overlays+=/obj/ichiG/IGbottomleft2
			overlays+=/obj/ichiG/IGbottomleft3
			overlays+=/obj/ichiG/IGbottomleft4
			overlays+=/obj/ichiG/IGbottomleft5
			overlays+=/obj/ichiG/IGmidleft1
			overlays+=/obj/ichiG/IGmidleft2
			overlays+=/obj/ichiG/IGmidleft3
			overlays+=/obj/ichiG/IGmidleft4
			overlays+=/obj/ichiG/IGtopleft1
			overlays+=/obj/ichiG/IGtopleft2
			overlays+=/obj/ichiG/IGtopleft4
			overlays+=/obj/ichiG/IGtopleft5
			spawn(12) del(src)
	IGbottomleft1
		icon='ichinosedomestillglow.dmi'
		icon_state="D1"
		pixel_y=-32
		pixel_x=-64
	IGbottomleft2
		icon='ichinosedomestillglow.dmi'
		icon_state="D2"
		pixel_y=-32
		pixel_x=-32
	IGbottomleft3
		icon='ichinosedomestillglow.dmi'
		icon_state="D3"
		pixel_y=-32
	IGbottomleft4
		icon='ichinosedomestillglow.dmi'
		icon_state="D4"
		pixel_y=-32
		pixel_x=32
	IGbottomleft5
		icon='ichinosedomestillglow.dmi'
		icon_state="D5"
		pixel_y=-32
		pixel_x=64
	IGmidleft1
		icon='ichinosedomestillglow.dmi'
		icon_state="E1"
		pixel_x=-64
	IGmidleft2
		icon='ichinosedomestillglow.dmi'
		icon_state="E2"
		pixel_x=-32
	IGmidleft3
		icon='ichinosedomestillglow.dmi'
		icon_state="E4"
		pixel_x=32
	IGmidleft4
		icon='ichinosedomestillglow.dmi'
		icon_state="E5"
		pixel_x=64
	IGtopleft1
		icon='ichinosedomestillglow.dmi'
		icon_state="F2"
		pixel_y=32
		pixel_x=-32
	IGtopleft2
		icon='ichinosedomestillglow.dmi'
		icon_state="F3"
		pixel_y=32

	IGtopleft4
		icon='ichinosedomestillglow.dmi'
		icon_state="F4"
		pixel_y=32
		pixel_x=32
	IGtopleft5
		icon='ichinosedomestillglow.dmi'
		icon_state="F5"
		pixel_y=32
		pixel_x=64
obj/ichiGF
	Ichinosep
		icon='ichinosedomereverse.dmi'
		icon_state = "E3"
		density = 1
		layer=999
		New()
			..()
			overlays+=/obj/ichiGF/IGFbottomleft1
			overlays+=/obj/ichiGF/IGFbottomleft2
			overlays+=/obj/ichiGF/IGFbottomleft3
			overlays+=/obj/ichiGF/IGFbottomleft4
			overlays+=/obj/ichiGF/IGFbottomleft5
			overlays+=/obj/ichiGF/IGFmidleft1
			overlays+=/obj/ichiGF/IGFmidleft2
			overlays+=/obj/ichiGF/IGFmidleft3
			overlays+=/obj/ichiGF/IGFmidleft4
			overlays+=/obj/ichiGF/IGFtopleft1
			overlays+=/obj/ichiGF/IGFtopleft2
			overlays+=/obj/ichiGF/IGFtopleft4
			spawn(12) del(src)
	IGFbottomleft1
		icon='ichinosedomereverse.dmi'
		icon_state="D1"
		pixel_y=-32
		pixel_x=-64
	IGFbottomleft2
		icon='ichinosedomereverse.dmi'
		icon_state="D2"
		pixel_y=-32
		pixel_x=-32
	IGFbottomleft3
		icon='ichinosedomereverse.dmi'
		icon_state="D3"
		pixel_y=-32
	IGFbottomleft4
		icon='ichinosedomereverse.dmi'
		icon_state="D4"
		pixel_y=-32
		pixel_x=32
	IGFbottomleft5
		icon='ichinosedomereverse.dmi'
		icon_state="D5"
		pixel_y=-32
		pixel_x=64
	IGFmidleft1
		icon='ichinosedomereverse.dmi'
		icon_state="E1"
		pixel_x=-64
	IGFmidleft2
		icon='ichinosedomereverse.dmi'
		icon_state="E2"
		pixel_x=-32
	IGFmidleft3
		icon='ichinosedomereverse.dmi'
		icon_state="E4"
		pixel_x=32
	IGFmidleft4
		icon='ichinosedomereverse.dmi'
		icon_state="E5"
		pixel_x=64
	IGFtopleft1
		icon='ichinosedomereverse.dmi'
		icon_state="F2"
		pixel_y=32
		pixel_x=-32
	IGFtopleft2
		icon='ichinosedomereverse.dmi'
		icon_state="F3"
		pixel_y=32
	IGFtopleft4
		icon='ichinosedomereverse.dmi'
		icon_state="F4"
		pixel_y=32
		pixel_x=32
mob/var/tmp/canyumi = 0
mob/Bankai/verb/Yumichika()
	set name = "Sakikurue"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.canyumi||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inbankai)
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		usr.reiryoku-=25
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,15)) if(1) usr.bankaiM+=1
		usr.canyumi=1
		view()<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Sakikurue!", "mainwin.battleoutput")
		if(usr.bankaiM<100)
			var/obj/shikai/vines/S1=new()
			S1.dir=SOUTH
			S1.loc=usr.loc
			S1.y+=1
			S1.x-=1
			S1.owner=usr
			walk(S1,S1.dir,1)
			var/obj/shikai/vines/S2=new()
			S2.dir=WEST
			S2.loc=usr.loc
			S2.x+=1
			S2.y+=1
			S2.owner=usr
			walk(S2,S2.dir,1)
			var/obj/shikai/vines/S3=new()
			S3.dir=NORTH
			S3.loc=usr.loc
			S3.x+=1
			S3.y-=1
			S3.owner=usr
			walk(S3,S3.dir,1)
			var/obj/shikai/vines/S4=new()
			S4.dir=EAST
			S4.loc=usr.loc
			S4.x-=1
			S4.y-=1
			S4.owner=usr
			walk(S4,S4.dir,1)
		else
			//oview1
			var/obj/shikai/vines/S1=new()
			S1.dir=SOUTH
			S1.loc=usr.loc
			S1.y+=1
			S1.x-=1
			S1.owner=usr
			walk(S1,S1.dir,1)
			var/obj/shikai/vines/S2=new()
			S2.dir=WEST
			S2.loc=usr.loc
			S2.x+=1
			S2.y+=1
			S2.owner=usr
			walk(S2,S2.dir,1)
			var/obj/shikai/vines/S3=new()
			S3.dir=NORTH
			S3.loc=usr.loc
			S3.x+=1
			S3.y-=1
			S3.owner=usr
			walk(S3,S3.dir,1)
			var/obj/shikai/vines/S4=new()
			S4.dir=EAST
			S4.loc=usr.loc
			S4.x-=1
			S4.y-=1
			S4.owner=usr
			walk(S4,S4.dir,1)
			//oview2
			var/obj/shikai/vines2/S21=new()
			S21.dir=SOUTH
			S21.loc=usr.loc
			S21.y+=2
			S21.x-=2
			S21.owner=usr
			walk(S21,S21.dir,1)
			var/obj/shikai/vines2/S22=new()
			S22.dir=WEST
			S22.loc=usr.loc
			S22.x+=2
			S22.y+=2
			S22.owner=usr
			walk(S22,S22.dir,1)
			var/obj/shikai/vines2/S23=new()
			S23.dir=NORTH
			S23.loc=usr.loc
			S23.x+=2
			S23.y-=2
			S23.owner=usr
			walk(S23,S23.dir,1)
			var/obj/shikai/vines2/S24=new()
			S24.dir=EAST
			S24.loc=usr.loc
			S24.x-=2
			S24.y-=2
			S24.owner=usr
			walk(S24,S24.dir,1)
		usr.fatigue += rand(5,16)
		spawn(2200) usr.canyumi=0
	else usr<<"Need to be in bankai."
obj/shikai
	vinetrail2
		icon = 'Yumibankai.dmi'
		density = 1
		New()
			..()
			spawn(50) del(src)
	vines2
		icon = 'Yumibankai.dmi'
		density = 1
		New()
			..()
			spawn(8) if(src) walk(src,0)
			spawn(40)
				for(var/obj/shikai/vinetrail2/V in oview(src)) del(V)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/1.3)
				if(damage <=0) damage = 1
				if(!M.realplayer&&!M.safe) if(M&&O)
					M.attacker=O
					if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
				if(M.knockedout)
					O<<"They can only be killed by the Attack verb."
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
				if(O.squadnum=="8") M.reiryoku-=round(O.reiatsu/1.4)
				else M.reiryoku-=round(O.reiatsu/1.2)
				if(M.reiryoku<=0)
					M.reiryoku=0
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
				if(M.stam<=0) M.Death(O)
				spawn() if(M) M.barupdate(O);O.barupdate(M)
				var/roar=(O.squadnum=="8"?round(O.reiatsu/1.4):round(O.reiatsu/1.2))
				view(M)<<"[M] has been hit by [O]'s Sakikurue for [damage] damage and [roar] reiryoku"
			if(istype(A,/obj/defense)&&barrierdefense>0) return
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(istype(A,/obj/shikai/vinetrail))
				var/obj/shikai/vinetrail2/T = A
				del(T)
				return
			if(istype(A,/obj/)) return
		Move()
			..()
			var/mob/O = src.owner
			var/obj/shikai/vinetrail/T = new()
			T.owner = O
			if(src.dir == NORTH)
				if(T)
					T.loc = src.loc
					T.y = src.y-1
					T.dir = src.dir
			if(src.dir == SOUTH)
				if(T)
					T.loc = src.loc
					T.y = src.y+1
					T.dir = src.dir
			if(src.dir == WEST)
				if(T)
					T.loc = src.loc
					T.x = src.x+1
					T.dir = src.dir
			if(src.dir == EAST)
				if(T)
					T.loc = src.loc
					T.x = src.x-1
					T.dir = src.dir
obj/shikai
	vinetrail
		icon = 'Yumibankai.dmi'
		density = 1
		New()
			..()
			spawn(50) del(src)
	vines
		icon = 'Yumibankai.dmi'
		density = 1
		New()
			..()
			spawn(6) if(src) walk(src,0)
			spawn(40)
				for(var/obj/shikai/vinetrail/V in oview(src)) del(V)
				del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/1.3)
				if(damage <=0) damage = 1
				if(!M.realplayer&&!M.safe) if(M&&O)
					M.attacker=O
					if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
				if(M.knockedout)
					O<<"They can only be killed by the Attack verb."
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
				M.reiryoku-=round(O.reiatsu/1.2)
				if(M.reiryoku<=0)
					M.reiryoku=0
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
				if(M.stam<=0) M.Death(O)
				spawn() if(M) M.barupdate(O);O.barupdate(M)
				var/roar=(O.squadnum=="8"?round(O.reiatsu/1.4):round(O.reiatsu/1.2))
				view(M)<<"[M] has been hit by [O]'s Sakikurue for [damage] damage and [roar] reiryoku"
			if(istype(A,/obj/defense)&&barrierdefense>0) return
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(istype(A,/obj/shikai/vinetrail))
				var/obj/shikai/vinetrail/T = A
				del(T)
				return
			if(istype(A,/obj/)) return
		Move()
			..()
			var/mob/O = src.owner
			var/obj/shikai/vinetrail/T = new()
			T.owner = O
			if(src.dir == NORTH)
				if(T)
					T.loc = src.loc
					T.y = src.y-1
					T.dir = src.dir
			if(src.dir == SOUTH)
				if(T)
					T.loc = src.loc
					T.y = src.y+1
					T.dir = src.dir
			if(src.dir == WEST)
				if(T)
					T.loc = src.loc
					T.x = src.x+1
					T.dir = src.dir
			if(src.dir == EAST)
				if(T)
					T.loc = src.loc
					T.x = src.x-1
					T.dir = src.dir

obj/Bankai/Yamafire
	UpTrail
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="up"
		density = 1
		pixel_y=16
		opacity=1
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/DownTrail
			spawn(500) del(src)
	Up
		name = ""
		icon = 'Fireball3.dmi'
		opacity=1
		icon_state="rightup"
		density = 1
		pixel_y=16
		invisibility=1
		New()
			..()
			spawn(8) walk(src,0)
			overlays+=/obj/Bankai/Yamafire/Down
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					M.explode()
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/UpTrail/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/UpTrail/L in O.loc) if(L) del(L)
	DownTrail
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="bot"
		density = 1
		pixel_y=-16
		opacity=1
		invisibility=1
	Down
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="rightbot"
		density = 1
		pixel_y=-16
		opacity=1
		invisibility=1
	LeftTrail
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="left"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/RightTrail
			spawn(500) del(src)
	Left
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="leftbot"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/Right2
			spawn(8) walk(src,0)
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					M.explode()
					view(M) << "[M] has been hit by fire!!"
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/LeftTrail/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/LeftTrail/L in O.loc) if(L) del(L)
	Right
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="leftup"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/Left2
			spawn(8) walk(src,0)
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					M.explode()
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/LeftTrail/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/LeftTrail/L in O.loc) if(L) del(L)
	RightTrail
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="right"
		density = 1
		opacity=1
		pixel_x=16
		invisibility=1
	Right2
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="rightbot"
		density = 1
		opacity=1
		pixel_x=16
		invisibility=1
	Left2
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="rightup"
		density = 1
		pixel_x=16
		opacity=1
		invisibility=1
	NorthWestFireL
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="leftup"
		density = 1
		layer=999
		opacity=1
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/SouthWestFireL
			overlays+=/obj/Bankai/Yamafire/NorthEastFireD
			overlays+=/obj/Bankai/Yamafire/SouthEastFireD
			spawn(500) del(src)
	SouthWestFireL
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="leftbot"
		density = 1
		layer=999
		opacity=1
		pixel_y=-32
		invisibility=1
	NorthEastFireD
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="rightup"
		density = 1
		pixel_x=16
		opacity=1
		layer=999
		invisibility=1
	SouthEastFireD
		name = ""
		icon = 'Fireball3.dmi'
		icon_state="rightbot"
		density = 1
		opacity=1
		pixel_x=16
		pixel_y=-32
		layer=999
		invisibility=1

	UpTrailA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="up"
		density = 1
		pixel_y=16
		opacity=1
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/DownTrailA
			spawn(500) del(src)
	UpA
		name = ""
		icon = 'Fireball4.dmi'
		opacity=1
		icon_state="rightup"
		density = 1
		pixel_y=16
		invisibility=1
		New()
			..()
			spawn(8) walk(src,0)
			overlays+=/obj/Bankai/Yamafire/DownA
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					M.explode()
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/UpTrailA/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/UpTrailA/L in O.loc) if(L) del(L)
	DownTrailA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="bot"
		density = 1
		pixel_y=-16
		opacity=1
		invisibility=1
	DownA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="rightbot"
		density = 1
		pixel_y=-16
		opacity=1
		invisibility=1
	LeftTrailA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="left"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/RightTrailA
			spawn(500) del(src)
	LeftA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="leftbot"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/Right2A
			spawn(8) walk(src,0)
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					M.explode()
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/LeftTrailA/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/LeftTrailA/L in O.loc) if(L) del(L)
	RightA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="leftup"
		density = 1
		opacity=1
		pixel_x=-16
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/Left2A
			spawn(8) walk(src,0)
			spawn(500) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu-(M.Mreiryoku+M.reiryokuupgrade)/10)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe) if(M&&O)
						M.attacker=O
						if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						return
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					M.explode()
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					view(M)<<"[M] has been hit by [O]'s Gogyou Enjin for [damage] damage"
					if(M.stam<=0) M.Death(O)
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
			if(istype(A,/obj/))
				var/obj/M = A
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
		Move()
			..()
			var/obj/Bankai/Yamafire/LeftTrailA/T = new()
			T.owner=src.owner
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
			for(var/obj/Bankai/Yamafire/LeftTrailA/L in O.loc) if(L) del(L)
	RightTrailA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="right"
		density = 1
		opacity=1
		pixel_x=16
		invisibility=1
	Right2A
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="rightbot"
		density = 1
		opacity=1
		pixel_x=16
		invisibility=1
	Left2A
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="rightup"
		density = 1
		pixel_x=16
		opacity=1
		invisibility=1
	NorthWestFireLA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="leftup"
		density = 1
		layer=999
		opacity=1
		invisibility=1
		New()
			..()
			overlays+=/obj/Bankai/Yamafire/SouthWestFireLA
			overlays+=/obj/Bankai/Yamafire/NorthEastFireDA
			overlays+=/obj/Bankai/Yamafire/SouthEastFireDA
			spawn(500) del(src)
	SouthWestFireLA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="leftbot"
		density = 1
		layer=999
		opacity=1
		pixel_y=-32
		invisibility=1
	NorthEastFireDA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="rightup"
		density = 1
		pixel_x=16
		opacity=1
		layer=999
		invisibility=1
	SouthEastFireDA
		name = ""
		icon = 'Fireball4.dmi'
		icon_state="rightbot"
		density = 1
		opacity=1
		pixel_x=16
		pixel_y=-32
		layer=999
		invisibility=1
mob/Bankai/verb/yamamoto2()
	set name = "Gogyou Enjin"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.canyumi||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.knockedout) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inbankai)
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		usr.reiryoku-=25
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,15)) if(1) usr.bankaiM+=1
		usr.canyumi=1
		spawn(2200) usr.canyumi=0
		view()<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Gogyou Enjin!", "mainwin.battleoutput")
		//down
		if(usr.ckey=="hiameratsu")
			var/obj/Bankai/Yamafire/NorthWestFireLA/EFD=new()//NW
			EFD.pixel_y=16
			EFD.pixel_x=-16
			EFD.loc=locate(usr.x-4,usr.y+4,usr.z)
			var/obj/Bankai/Yamafire/UpA/D=new()
			D.loc=locate(usr.x+4,usr.y-4,usr.z)
			walk(D,WEST)
			EFD.owner=usr
			D.owner=usr
		else
			var/obj/Bankai/Yamafire/NorthWestFireL/EFD=new()//NW
			EFD.pixel_y=16
			EFD.pixel_x=-16
			EFD.loc=locate(usr.x-4,usr.y+4,usr.z)
			var/obj/Bankai/Yamafire/Up/D=new()
			D.loc=locate(usr.x+4,usr.y-4,usr.z)
			walk(D,WEST)
			EFD.owner=usr
			D.owner=usr
		//up
		if(usr.ckey=="hiameratsu")
			var/obj/Bankai/Yamafire/NorthWestFireLA/EFU=new()//SW
			EFU.pixel_y=19
			EFU.pixel_x=-13
			EFU.loc=locate(usr.x-4,usr.y-4,usr.z)
			var/obj/Bankai/Yamafire/UpA/U=new()
			U.loc=locate(usr.x-4,usr.y+4,usr.z)
			walk(U,EAST)
			EFU.owner=usr
			U.owner=usr
		else
			var/obj/Bankai/Yamafire/NorthWestFireL/EFU=new()//SW
			EFU.pixel_y=19
			EFU.pixel_x=-13
			EFU.loc=locate(usr.x-4,usr.y-4,usr.z)
			var/obj/Bankai/Yamafire/Up/U=new()
			U.loc=locate(usr.x-4,usr.y+4,usr.z)
			walk(U,EAST)
			EFU.owner=usr
			U.owner=usr
		//left
		if(usr.ckey=="hiameratsu")
			var/obj/Bankai/Yamafire/NorthWestFireLA/NFU=new()//NE
			NFU.pixel_y=16
			NFU.pixel_x=-16
			NFU.loc=locate(usr.x+4,usr.y+4,usr.z)
			var/obj/Bankai/Yamafire/LeftA/L=new()
			L.loc=locate(usr.x-4,usr.y+4,usr.z)
			walk(L,SOUTH)
			NFU.owner=usr
			L.owner=usr
		else
			var/obj/Bankai/Yamafire/NorthWestFireL/NFU=new()//NE
			NFU.pixel_y=16
			NFU.pixel_x=-16
			NFU.loc=locate(usr.x+4,usr.y+4,usr.z)
			var/obj/Bankai/Yamafire/Left/L=new()
			L.loc=locate(usr.x-4,usr.y+4,usr.z)
			walk(L,SOUTH)
			NFU.owner=usr
			L.owner=usr
		//right
		if(usr.ckey=="hiameratsu")
			var/obj/Bankai/Yamafire/NorthWestFireLA/NFD=new()//SE
			NFD.pixel_y=19
			NFD.pixel_x=-13
			NFD.loc=locate(usr.x+4,usr.y-4,usr.z)
			var/obj/Bankai/Yamafire/RightA/R=new()
			R.loc=locate(usr.x+4,usr.y-4,usr.z)
			walk(R,NORTH)
			NFD.owner=usr
			R.owner=usr
			spawn(1) if(NFD) for(var/obj/Bankai/Yamafire/LeftTrailA/LT in NFD.loc) del(LT)
		else
			var/obj/Bankai/Yamafire/NorthWestFireL/NFD=new()//SE
			NFD.pixel_y=19
			NFD.pixel_x=-13
			NFD.loc=locate(usr.x+4,usr.y-4,usr.z)
			var/obj/Bankai/Yamafire/Right/R=new()
			R.loc=locate(usr.x+4,usr.y-4,usr.z)
			walk(R,NORTH)
			NFD.owner=usr
			R.owner=usr
			spawn(1) if(NFD) for(var/obj/Bankai/Yamafire/LeftTrail/LT in NFD.loc) del(LT)
mob/Bankai/verb/Toushirou2()
	set name = "Sennen Hyourou"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.momentum<70)
		usr<<"70%+ Momentum required."
		return
	if(usr.doing||usr.canyumi||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inbankai)
		if(usr.reiryoku<=100)
			usr<<"Not enough reiryoku."
			return
		usr.reiryoku-=25
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,15)) if(1) usr.bankaiM+=1
		usr.canyumi=1
		spawn(3000) usr.canyumi=0
		for(var/mob/M in get_step(usr,usr.dir)) if(!M.safe&&!M.NPC)
			flick("Sword Slash1",usr)
			if(usr.dir==NORTH) usr.pixel_y=12
			if(usr.dir==SOUTH) usr.pixel_y=-12
			if(usr.dir==EAST) usr.pixel_x=12
			if(usr.dir==WEST) usr.pixel_x=-12
			spawn(24)
				usr.pixel_x=0
				usr.pixel_y=0
			var/damage=round(usr.strength*1.3-M.strength/10)
			if(damage>1)
				M.explode()
				spawn(1) M.PhysicalHit()
				spawn(2) M.PhysicalHit()
				spawn(3) M.PhysicalHit()
				spawn(4) M.PhysicalHit()
				spawn(5) M.PhysicalHit()
				spawn(6) M.PhysicalHit()
				M.quincyhit()
				var/count=0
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
					M.quincyhit()
					M.Frozen=0
					M.stam-=damage
					view(src) << "[M] has been hit by [usr]'s Sennen Hyourou for [damage] damage"
				if(M&&M.stam<=0) M.Death(usr)
				else
					view()<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Sennen Hyourou!", "mainwin.battleoutput")
					var/obj/Bankai/Hyourou/N = new()
					var/obj/Bankai/Hyourou/S = new()
					var/obj/Bankai/Hyourou/E = new()
					var/obj/Bankai/Hyourou/W = new()
					N.owner=usr
					S.owner=usr
					E.owner=usr
					W.owner=usr
					N.pixel_y=-16
					S.pixel_y=16
					E.pixel_x=-16
					W.pixel_x=16
					N.loc=locate(M.x,M.y+2,M.z)
					S.loc=locate(M.x,M.y-2,M.z)
					E.loc=locate(M.x+2,M.y,M.z)
					W.loc=locate(M.x-2,M.y,M.z)
					walk(N,SOUTH)
					walk(S,NORTH)
					walk(E,WEST)
					walk(W,EAST)
obj/nnoitoraswordunsheath
	icon='Z_Nnoitora.dmi'
	pixel_x=-32
	pixel_y=-32
obj/nnoitoraswordsheath
	layer=98
	icon='Z_NnoitoraSheath.dmi'
	pixel_x=-32
	pixel_y=-32
obj/Bankai
	HyourouT
		icon = 'hyourou.dmi'
		icon_state="top"
		pixel_y=32
		density = 1
		layer=9999
	HyourouB
		icon = 'hyourou.dmi'
		icon_state="bottom"
		density = 1
		pixel_y=-32
		layer=9999
	Hyourou
		icon = 'hyourou.dmi'
		icon_state="mid"
		density = 1
		layer=9999
		New()
			..()
			overlays+=/obj/Bankai/HyourouT
			overlays+=/obj/Bankai/HyourouB
			spawn(2) walk(src,0)
			spawn(40) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M==O)
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					return
				//if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible&&M.realplayer)) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
				var/damage = round(O.reiatsu/1.1-(M.Mreiryoku+M.reiryokuupgrade)/8)
				if(damage >= 1)
					if(!M.realplayer&&!M.safe)
						if(M&&O)
							M.attacker=O
							//if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
					if(M.knockedout)
						O<<"They can only be killed by the Attack verb."
						return
					if(src&&M) src.loc=locate(M.x,M.y,M.z)
					M.quincyhit()
					if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}/4
					spawn() if(M) M.barupdate(O);O.barupdate(M)
					src.density=0
					view(src) << "[M] has been hit by [O]'s Sennen Hyourou for [damage] damage"
					if(M.stam<=0) M.Death(O)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
			if(istype(A,/obj/Bankai/RenjiTrail))
				var/obj/Bankai/RenjiTrail/T = A
				del(T)
			if(istype(A,/obj/))
				var/obj/T = A
				src.loc=T.loc
obj
	pandabear
		icon='pandabear.dmi'
obj/shikai
	lanza
		icon = 'lanza.dmi'
		density = 1
		New()
			..()
			spawn(7) del(src)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/O = src.owner
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(O)
				if(M&&O)
					if(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible) return
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) return
					var/damage = round(O.reiatsu/1.9-(M.Mreiryoku+M.reiryokuupgrade)/8)
					if(O.power==1) damage = round(O.reiatsu/1.8-(M.Mreiryoku+M.reiryokuupgrade)/8)
					if(O.power==2) damage = round(O.reiatsu/1.7-(M.Mreiryoku+M.reiryokuupgrade)/8)
					if(O.power==3) damage = round(O.reiatsu/1.6-(M.Mreiryoku+M.reiryokuupgrade)/8)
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
						if(src&&M) src.loc=locate(M.x,M.y,M.z)
						M.explode()
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O) {M.stam -= damage;M.wound+=1}
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						view(M)<<"[M] has been hit by [O]'s Lanza for [damage] damage"
						if(M.stam<=0) M.Death(O)
			if(istype(A,/obj/defense)&&barrierdefense>0)
				var/obj/defense/ReiatsuBarrier/T = A
				barrierdefense-=2000
				Cbarupdate()
				T.explode()
				if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
				del(src)
			if(istype(A,/turf/))
				var/turf/T=A
				if(!T.indestructable)
					if(src.dir==NORTH) src.y+=1
					if(src.dir==SOUTH) src.y-=1
					if(src.dir==WEST) src.x-=1
					if(src.dir==EAST) src.x+=1
					src.explode()
			if(istype(A,/obj/spinblade))
				var/obj/spinblade/T = A
				var/mob/M = T.owner
				if(prob(M.power==3?10:M.power==2?20:M.power==1?30:M.power==0?40:40))
					del(T)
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
mob/Shikai/verb/Ulquiorra1()
	set name="Lanza"
	set category=null
	if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.firinglauncher) return
	if(usr.fatigue>=100)
		usr<<"You are fatigued."
		return
	if(usr.reiryoku<=99)
		usr<<"You dont have enough reiryoku."
		return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(!usr.inshikai||usr.goingshikai)
		usr<<"You must be in resurreccion to use this."
		return
	spawn(-1)
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
		usr.NPCActivate()
	usr.fatigue+=rand(0,1)
	if(prob(usr.shikaiM))
		flick("punch",usr)
		if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
		usr.overlays+='lanza.dmi'
		usr.firinglauncher=1
		sleep(4)
		var/ldly=60
		if(usr.speed) ldly=(60-(10*usr.speed))
		spawn(ldly) if(usr) usr.firinglauncher=0
		usr.overlays-='lanza.dmi'
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		var/obj/shikai/lanza/R1=new()
		if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,15)) if(1) usr.shikaiM+=1
		R1.loc=locate(usr.x,usr.y,usr.z)
		R1.owner=usr
		switch(rand(1,2)) if(1) usr.fatigue+=rand(0,1)
		if(R1) walk(R1,usr.dir)
		spawn(6) if(R1)
			for(var/mob/M in oview(1,R1)) if(usr!=M)
				if(M&&usr&&(M.NPC||M.died||M.safe||M==usr||M&&R1.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&R1.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&R1.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&R1.dir==WEST&&M.dir==EAST&&M.bloodmistU||usr.invisibility&&!M.see_invisible)) R1.explode()
				else
					var/damage = round(usr.reiatsu/1.6-(M.Mreiryoku+M.reiryokuupgrade)/10)
					if(usr.power==1) damage = round(usr.reiatsu/1.5-(M.Mreiryoku+M.reiryokuupgrade)/10)
					if(usr.power==2) damage = round(usr.reiatsu/1.4-(M.Mreiryoku+M.reiryokuupgrade)/10)
					if(usr.power==3) damage = round(usr.reiatsu/1.3-(M.Mreiryoku+M.reiryokuupgrade)/10)
					if(damage >= 1)
						if(R1&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||R1&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||R1&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||R1&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2)
							M.dir=get_dir(M.loc,R1.loc)
							spawn() if(M) M.Uraharastuff()
							return
						if(!M.realplayer&&!M.safe)
							if(M&&usr)
								M.attacker=usr
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(usr)
						if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr) {M.stam -= damage;M.wound+=1}
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
						spawn(10) if(M) switch(rand(1,4))
							if(1) M.blooddripright()
							if(2) M.blooddripleft()
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&usr) M.newlocate(usr)
						view(M)<<"[M] has been hit by [usr]'s Lanza for [damage] damage"
						M.explode()
						if(M.stam<=0&&!M.knockedout) M.Death(usr)
	else
		usr<<"The move failed."
		usr.firinglauncher=1
		var/ldly=70
		if(usr.speed) ldly=(70-(10*usr.speed))
		spawn(ldly) if(usr) usr.firinglauncher=0
mob/Shikai/verb/Ulquiorra2()
	set name="Regeneration Toggle"
	set category=null
	if(usr.safe)
		usr<<"Not in a safe zone."
		return
	if(!PVP)
		usr<<"PvP has been disabled."
		return
	if(usr.doing||usr.viewing||usr.gigai||usr.doingzekkou) return
	if(!usr.wieldingsword)
		usr<<"You must unsheath your Zanpakutou."
		return
	if(usr.inshikai)
		if(usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST) return
		if(usr.reiryoku<=500)
			usr<<"Not enough reiryoku."
			return
		if(usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.knockedout) return
		if(!usr.ulqregen)
			usr.ulqregen=1
			usr<<"You have enhanced your regeneration at the cost of a higher reiryoku drain."
		else
			usr.ulqregen=0
			usr<<"You have turned off your enhanced regeneration and have a normal reiryoku drain."
	else usr<<"Must be in resureccion."

obj/shikai/hirviendo
	icon='hirviendo.dmi'
	density=0
	layer=9999
	New()
		..()
		spawn(600) if(src) del(src)