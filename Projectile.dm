mob/proc/Object_Projectile(Bicon,Bstate,Bname,Bdamage,Bwound,Bhitpoint,Btrail,Btraillife,Btileamount,Bdistance,Bstun,Bspeed,Bpierce)
	var/cycle=Btileamount
	while(cycle)
		if(!cycle||!Btileamount) break
		var/obj/Object_Projectile/B = new()
		B.owner=src
		B.icon=Bicon
		B.dir=src.dir
		B.icon_state=Bstate
		B.blastname=Bname
		B.damage=Bdamage
		B.woundallocation=Bwound
		B.hitpointallocation=Bhitpoint
		B.trail=Btrail
		B.pierce=Bpierce
		B.traillife=Btraillife
		B.distance=Bdistance
		B.stun=Bstun
		var/easy=0
		var/xx=src.x
		var/yy=src.y
		var/zz=src.z
		if(B.blastname=="Baboon Cannon")
			for(var/obj/Bankai/RenjiHEAD/RH in world) if(RH.owner==src)
				B.dir=RH.dir
				xx=RH.x
				yy=RH.y
				zz=RH.z
				break
		if(B.blastname=="Poison Swords")
			for(var/obj/Bankai/MayuriBottomRight/MBR in world) if(MBR.owner==src)
				xx=MBR.x
				yy=MBR.y
				zz=MBR.z
				break
		if(B.blastname=="Todoroku")
			if(cycle==3) B.damage=round(Bdamage/1.9)
			if(cycle==2||cycle==1)
				B.damage=round(Bdamage/2.1)
				B.invisibility=9
		if((B.blastname=="Tenshou"||B.blastname=="Getsuga Tenshou"||B.blastname=="Nake")&&Btileamount==3)
			if(cycle==3) B.icon_state="3"
			if(cycle==2) B.icon_state="2"
			if(cycle==1) B.icon_state="1"
		if(B.blastname=="Gran Rey Cero")
			if(cycle==3) B.icon_state="3"
			if(cycle==2) B.icon_state="2"
			if(cycle==1) B.icon_state="1"
		if(B.blastname=="Cero Oscuras")
			if(cycle==5) B.icon_state="2"
			if(cycle==4) B.icon_state="1"
			if(cycle==3) B.icon_state="3"
			if(cycle==2) B.icon_state="5"
			if(cycle==1) B.icon_state="4"
		if(B.blastname=="Enhanced Cero")
			B.canlaytrail=1
			if(B.dir==NORTH||B.dir==SOUTH) B.pixel_x-=16
			if(B.dir==WEST||B.dir==EAST) B.pixel_y-=16
			if(B.dir==NORTH) B.pixel_y-=16
			if(B.dir==EAST) B.pixel_x-=16
		if(B.blastname=="Stark Cero")
			if(B.dir==NORTH||B.dir==SOUTH) switch(rand(1,2))
				if(1) B.pixel_x=rand(1,10)
				if(2) B.pixel_x=-rand(1,10)
			if(B.dir==WEST||B.dir==EAST) switch(rand(1,2))
				if(1) B.pixel_y=rand(1,10)
				if(2) B.pixel_y=-rand(1,10)
		if(B.blastname=="Charged Sado Blast")
			if(src.dir==NORTH) B.pixel_x=16
			if(src.dir==SOUTH) B.pixel_x=16
			if(src.dir==EAST) B.pixel_y=-16
			if(src.dir==WEST) B.pixel_y=-16
			B.overlays+=/obj/sado/Blast2LowerLeft
			B.overlays+=/obj/sado/Blast2UpperLeft
			B.overlays+=/obj/sado/Blast2UpperRight
		if(B.blastname=="Lance Throw")
			if(src.dir==NORTH)
				B.overlays+=/obj/shikai/Nback
				B.overlays+=/obj/shikai/Nfront
			if(src.dir==SOUTH)
				B.overlays+=/obj/shikai/Sback
				B.overlays+=/obj/shikai/Sfront
			if(src.dir==EAST)
				B.overlays+=/obj/shikai/Eback
				B.overlays+=/obj/shikai/Efront
			if(src.dir==WEST)
				B.overlays+=/obj/shikai/Wback
				B.overlays+=/obj/shikai/Wfront
		if((B.blastname=="Tri Arrow"&&src.finalbow)||((B.blastname=="Bullets"||B.blastname=="Fireball")&&!src.insurvival))
			easy=1
			if(src.lastarrow==1||src.lastarrow==3) B.loc=locate(xx,yy,zz)
			if(src.dir==NORTH||src.dir==SOUTH)
				if(src.lastarrow==0) B.loc=locate(max(1,(xx-1)),yy,zz)
				if(src.lastarrow==2) B.loc=locate(min(200,(xx+1)),yy,zz)
			if(src.dir==EAST||usr.dir==WEST)
				if(src.lastarrow==0) B.loc=locate(xx,max(1,(yy-1)),zz)
				if(src.lastarrow==2) B.loc=locate(xx,min(200,(yy+1)),zz)
			if(src.dir==NORTHWEST)
				if(src.lastarrow==0) B.loc=locate(xx,max(1,(yy-1)),zz)
				if(src.lastarrow==2) B.loc=locate(min(200,(xx+1)),yy,zz)
			if(src.dir==NORTHEAST)
				if(src.lastarrow==0) B.loc=locate(xx,max(1,(yy-1)),zz)
				if(src.lastarrow==2) B.loc=locate(max(1,(xx-1)),yy,zz)
			if(src.dir==SOUTHWEST)
				if(src.lastarrow==0) B.loc=locate(xx,min(200,(y+1)),zz)
				if(src.lastarrow==2) B.loc=locate(min(200,(xx+1)),yy,zz)
			if(src.dir==SOUTHEAST)
				if(src.lastarrow==0) B.loc=locate(xx,min(200,(yy+1)),zz)
				if(src.lastarrow==2) B.loc=locate(max(1,(xx-1)),yy,zz)
		if((Btileamount==1||cycle==3)&&!easy) B.loc=locate(xx,yy,zz)
		if(cycle!=3&&Btileamount!=1&&!easy)
			if(src.dir==NORTH||src.dir==SOUTH)
				if(cycle==1) B.loc=locate(min(200,(xx+1)),yy,zz)
				if(cycle==2) B.loc=locate(max(1,(xx-1)),yy,zz)
				if(cycle==4&&Btileamount==4) switch(rand(1,2))
					if(1) B.loc=locate(min(200,(xx+2)),yy,zz)
					if(2) B.loc=locate(max(1,(xx-2)),yy,zz)
				if(cycle==4&&Btileamount!=4) B.loc=locate(min(200,(xx+2)),yy,zz)
				if(cycle==5) B.loc=locate(max(1,(xx-2)),yy,zz)
			if(src.dir==EAST||src.dir==WEST)
				if(cycle==1) B.loc=locate(xx,min(200,(yy+1)),zz)
				if(cycle==2) B.loc=locate(xx,max(1,(yy-1)),zz)
				if(cycle==4&&Btileamount==4) switch(rand(1,2))
					if(1) B.loc=locate(xx,min(200,(yy+2)),zz)
					if(2) B.loc=locate(xx,max(1,(yy-2)),zz)
				if(cycle==4&&Btileamount!=4) B.loc=locate(xx,min(200,(yy+2)),zz)
				if(cycle==5) B.loc=locate(xx,max(1,(yy-2)),zz)
		if(B.blastname!="Tidal Wave")
			if(B.blastname=="Todoroku")
				if(cycle==1||cycle==2) spawn(Bspeed)
					if(B)
						B.invisibility=1
						walk(B,B.dir,1)
						spawn(Bdistance) if(B) del(B)
				else
					walk(B,B.dir,1)
					spawn(Bdistance) if(B) del(B)
			else
				walk(B,B.dir,Bspeed)
				spawn(Bdistance) if(B)
					if(B.blastname=="Shakkahou")
						for(var/turf/T in oview(1,B)) T.explode()
						for(var/mob/M in oview(1,B)) if(M&&M!=src&&M.level>=150)
							var/dama=round((src.reiatsu/2.6)-(M.Mreiryoku+M.reiryokuupgrade)/8)
							if(!M.safe&&!M.died&&!M.NPC)
								if((!M.realplayer&&M.race_identity==src.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(src.race_identity=="Sado"||src.race_identity=="Quincy"||src.race_identity=="Inoue"||src.race_identity=="Weaponist"))) src<<"You can't damage NPCs of your own position."
								else
									spawn() if(M) M.barupdate(src);src.barupdate(M)
									if(istype(M,/mob/enemies/SpiritBLN))
										src.beingfollowed=0
										M.hasfollowing=null
										M.attacker=src
										spawn()if(M)M.wakeUp()
									if(M)
										if(M&&src&&!M.parrying&&!src.insurvival&&!M.insurvival&&(!M.realplayer||src.guildname!=M.guildname||src.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!src.joinedctf||src.joinedctf&&(src.redteam!=M.redteam||src.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=src)
											M.stam-=dama
											M.wound+=1
											step_away(M,B)
											view(M) << "[M] has been hit by [src]'s [B.blastname] explosion for [round(dama)] damage"
										if(M.stam <= 0) M.Death(src)
							else
								if(istype(M,/mob/enemies/survivalmobs))
									M.hitpoints-=1
									M.explode()
									if(M.hitpoints<=0) M.Death(src)
					del(B)
		else
			if(src.kaientoggle)
				walk(B,B.dir,Bspeed)
				spawn(Bdistance) if(B)
					walk(B,turn(B.dir,180),Bspeed)
					spawn(Bdistance) if(B) del(B)
			else spawn(Bdistance) if(B) del(B)
		if(B.blastname=="Sword Throw"||B.blastname=="Shrapnel")
			spawn(7) if(B&&src) walk_towards(B,src,Bspeed)
		cycle-=1
obj/var
	damage=0
	blastname="blast"
	woundallocation=1
	hitpointallocation=1
	trail=""
	traillife=14
	collision=0
	pierce=0
	canlaytrail=0
obj/Object_Projectile
	density = 1
	invisibility=1
	Bump(A)
		if(ismob(A))
			var/mob/M = A
			var/mob/O = src.owner
			if(istype(M,/mob/enemies/survivalmobs))
				M.hitpoints-=src.hitpointallocation
				M.explode()
				if(M.hitpoints<=0) M.Death(O)
				else M.attacker=O
				del(src)
			if(M==O)
				if(src&&M) src.loc=locate(M.x,M.y,M.z)
				return
			if(M&&O&&(M==O||M&&src.dir==SOUTH&&M.dir==NORTH&&M.bloodmistU||M&&src.dir==NORTH&&M.dir==SOUTH&&M.bloodmistU||M&&src.dir==EAST&&M.dir==WEST&&M.bloodmistU||M&&src.dir==WEST&&M.dir==EAST&&M.bloodmistU||O.invisibility&&!M.see_invisible)||M.undershield) return
			if(src&&M&&O)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==O.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) del(src)
				if(src.bumped) walk(src,0)
				if(src&&M&&!src.bumped)
					if(!src.stun) src.damage-=((M.Mreiryoku+M.reiryokuupgrade)/4)
					if(M.isarrancar) src.damage-=(src.damage/10)
					if(src.damage>=1||src.stun)
						if(M.inshikai&&M.nell&&(src.blastname=="Cero Oscuras"||src.blastname=="Gran Rey Cero"||src.blastname=="Enhanced Cero"||src.blastname=="Cero"))
							M.gainflick()
							M.absorbedcero=1
							view(M) << "[M] has been absorbed [O]'s [src.blastname]"
							for(var/obj/Object_Projectile/L in world) if(O&&L.owner==O) del(L)
						if(src&&M&&M.urahara&&M.inhyren&&!M.bloodmistU&&(M.inshikai||M.inbankai)||src&&M&&M.ISinoue&&M.Lkesshun&&M.fairyshield&&!M.bloodmistU&&M.randomhit==2||src&&M&&M.ISsado&&M.Lshieldarm&&M.randomhit==2&&M.inrelease||src&&M&&M.wearingclothes["kanonjicane"]==1&&M.randomhit==2||M.ukitake&&M.randomhit==2&&(M.inshikai||M.inbankai))
							if(M&&src)
								M.dir=get_dir(M.loc,src.loc)
								spawn() if(M) M.Uraharastuff()
								src.invisibility=9
								src.density=0
								walk(src,0)
								if(src.blastname=="Cero Oscuras"||src.blastname=="Gran Rey Cero"||src.blastname=="Enhanced Cero"||src.blastname=="Stark Cero"||src.blastname=="Cero")
									for(var/obj/Object_Projectile/L in view(src)) if(O&&L.owner==O&&L!=src)
										L.invisibility=9
										L.density=0
										walk(L,0)
								return
						if(src.blastname=="Gran Rey Cero"||src.blastname=="Enhanced Cero"||src.blastname=="Cero")
							for(var/obj/Object_Projectile/L in world) if(O&&L.owner==O) L.bumped=1
						if(!M.realplayer&&!M.safe)
							if(M&&O)
								M.attacker=O
								if(!M.hollow) switch(rand(1,2)) if(1) spawn() if(M) M.newlocate(O)
						if(M.knockedout)
							O<<"They can only be killed by the Attack verb."
							del(src)
						if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)
							if(!src.stun)
								if(src.blastname=="Hakuren")
									M.Paralyze(O.ability?(6*O.ability):6)
									M.hakurenhit()
								if(src.blastname=="Terasu"&&!M.sight&&M.realplayer) spawn() M.Blinded(O.ability?(8*O.ability):4)
								if(src.blastname=="Cero Oscuras"||src.blastname=="Gran Rey Cero"||src.blastname=="Enhanced Cero"||src.blastname=="Stark Cero"||src.blastname=="Cero")
									if(src.blastname!="Cero Oscuras")
										walk(src,0)
										spawn() for(var/obj/Object_Projectile/L in world) if(L.owner==O) walk(L,0)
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
									if(src.blastname!="Cero Oscuras") spawn(16)
										for(var/obj/Object_Projectile/L in world) if(L.owner==O) del(L)
									spawn(1) if(src&&M) step(M,src.dir)
								if(src)
									if(M.level>=150)
										M.stam-=round(src.damage)
										M.wound+=src.woundallocation
									src.hitsomeone=M.name
									view(M) << "[M] has been hit by [O]'s [src.blastname] for [round(src.damage)] damage"
									if(src.blastname=="Power Arrow"||src.blastname=="Range Arrow"||src.blastname=="Tri Arrow") M.quincyhit()
									else
										if(src.blastname!="Stark Cero"&&src.blastname!="Shakkahou") M.explode()
									if(src.blastname=="Bullets"&&!O.insurvival)
										if(src&&M) step(M,src.dir)
									if(O.insantaevent&&santaevent)
										if(istype(M,/mob/enemies/Ichigo))
											if(!O.hitsanta) O.hitsanta=1
									if(src.blastname=="Shakkahou")
										for(var/turf/T in view(1,M)) T.explode()
										for(var/mob/N in view(1,M)) if(N&&N!=O&&N!=M&&M.level>=150)
											var/dama=round((O.reiatsu/2.6)-(N.Mreiryoku+N.reiryokuupgrade)/8)
											if(!N.safe&&!N.died&&!N.NPC)
												if((!N.realplayer&&N.race_identity==O.race_identity)||(!N.realplayer&&N.race_identity=="Representative"&&(O.race_identity=="Sado"||O.race_identity=="Quincy"||O.race_identity=="Inoue"||O.race_identity=="Weaponist"))) O<<"You can't damage NPCs of your own position."
												else
													spawn() if(N&&O) N.barupdate(O);O.barupdate(N)
													if(istype(N,/mob/enemies/SpiritBLN))
														O.beingfollowed=0
														N.hasfollowing=null
														N.attacker=O
														spawn()if(N)N.wakeUp()
													if(N)
														if(N&&O&&!N.parrying&&!O.insurvival&&!N.insurvival&&(!N.realplayer||O.guildname!=N.guildname||O.guildname==N.guildname&&N.realplayer&&!N.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=N.redteam||O.blueteam!=N.blueteam))&&!N.undershield&&N.owner!=O)
															N.stam-=dama
															N.wound+=1
															step_away(N,src)
															view(N) << "[N] has been hit by [O]'s [src.blastname] explosion for [round(dama)] damage"
														if(N.stam <= 0) N.Death(O)
											else
												if(istype(N,/mob/enemies/survivalmobs))
													N.hitpoints-=1
													N.explode()
													if(N.hitpoints<=0) N.Death(O)
							else
								M.bakudou(O.ability?(50*O.ability):50)
								view(M) << "[M] has been hit by [O]'s [src.blastname]!"
						spawn() if(M) M.barupdate(O);O.barupdate(M)
						if(M&&(M.squadnum=="2"&&M.inhyren||M&&M.tijereta&&M.inshikai&&M.inhyren)) switch(rand(1,3)) if(1) spawn() if(M&&O) M.newlocate(O)
						if(M.stam<=0) M.Death(O)
						else
							if(src.blastname=="Web Shot"||src.blastname=="Poison Swords") M.Paralyze(23)
							if(src.blastname=="Byakurai") M.Paralyze(10)
							if(src.blastname=="Soukatsui")
								M.dir=src.dir
								M.SoukEffect(5)
			if(src)
				if(src.blastname!="Cero Oscuras"&&src.blastname!="Gran Rey Cero"&&src.blastname!="Enhanced Cero"&&src.blastname!="Cero"&&src.blastname!="Stark Cero")
					if(src.pierce) if(M) src.loc=locate(M.x,M.y,M.z)
					else del(src)
		if(istype(A,/turf/))
			if(src)
				var/turf/T=A
				if((src.dir==NORTHWEST||src.dir==SOUTHWEST||src.dir==NORTHEAST||src.dir==SOUTHEAST)&&(src.blastname=="Power Arrow"||src.blastname=="Range Arrow"||src.blastname=="Tri Arrow")) del(src)
				else
					if(T.destructablewall&&ishidachallenger!="[src.owner.name]"&&!src.owner.insurvival)
						T.explode()
						T.wallexplodeftw()
						del(src)
					if(!T.indestructable)
						if(src.dir==NORTH&&src.y<200) src.y+=1
						if(src.dir==SOUTH&&src.y>0) src.y-=1
						if(src.dir==WEST&&src.x>0) src.x-=1
						if(src.dir==EAST&&src.x<200) src.x+=1
						src.explode()
					else if(src.blastname=="Power Arrow"||src.blastname=="Range Arrow"||src.blastname=="Tri Arrow") del(src)
		if(istype(A,/obj/defense)&&barrierdefense>0)
			var/obj/defense/ReiatsuBarrier/T = A
			if(src.blastname=="Power Arrow"||src.blastname=="Range Arrow"||src.blastname=="Tri Arrow"||src.blastname=="Bullets"||src.blastname=="Fireball") barrierdefense-=350
			else barrierdefense-=3000
			Cbarupdate()
			T.explode()
			if(barrierdefense<=0) for(var/obj/defense/ReiatsuBarrier/R in world) R.invisibility=4
			del(src)
		if((src.blastname=="Shakkahou"||src.blastname=="Byakurai"||src.blastname=="Soukatsui")&&istype(A,/obj/targetthing))
			var/obj/targetthing/T = A
			T.icon_state="hit"
			spawn(100) T.icon_state=""
			var/mob/O = src.owner
			O.exp+=rand(20,80)
			del(src)
		if(istype(A,/obj/Bankai/RenjiTrail))
			var/obj/Bankai/RenjiTrail/T = A
			if(src.blastname=="Directo Blast"||src.blastname=="Charged Directo Blast") del(T)
			else
				if(T.life==2) T.overlays+='renjibankaimove.dmi'
				if(T.life>=1)
					if(src.blastname=="Range Arrow") if(prob(50)) T.life-=1
					if(src.blastname=="Tri Arrow") if(prob(75)) T.life-=1
					if(src.blastname!="Range Arrow"&&src.blastname!="Tri Arrow")
						if(T.life==2)
							if(prob(50)) T.life-=2
							else T.life-=1
						else T.life-=1
				else del(T)
				del(src)
		if(istype(A,/obj/spinblade))
			var/obj/spinblade/T = A
			var/mob/O = src.owner
			var/mob/M = T.owner
			if(M&&O&&!M.parrying&&!O.insurvival&&!M.insurvival&&(!M.realplayer||O.guildname!=M.guildname||O.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!O.joinedctf||O.joinedctf&&(O.redteam!=M.redteam||O.blueteam!=M.blueteam))&&M.owner!=O)
				if(src.blastname=="Range Arrow"||src.blastname=="Fireball"||src.blastname=="Bullets")
					if(prob(M.power==3?5:M.power==2?10:M.power==1?15:20))
						del(T)
				else
					if(prob(M.power==3?15:M.power==2?20:M.power==1?25:30))
						del(T)
		if(istype(A,/obj/Object_Projectile))
			var/obj/Object_Projectile/T = A
			src.loc=T.loc
			if(T.blastname=="Range Arrow"||T.blastname=="Fireball"||T.blastname=="Bullets") del(T)
			else
				var
					damsavT=round(T.damage*1.2)
					damsavS=round(src.damage*1.2)
				if(T.damage>damsavS)
					T.damage=round(T.damage-src.damage)
					T.loc=src.loc
					src.explode()
					del(src)
				else
					if(src.damage>damsavT)
						src.damage=round(src.damage-T.damage)
						src.loc=T.loc
						T.explode()
						del(T)
					else
						T.explode()
						src.explode()
						del(T)
						del(src)
		if(istype(A,/obj/))
			var/obj/T=A
			if(istype(A,/obj/fairies/)||istype(A,/obj/kidou/Knockbackwave)) src.loc=T.loc
			else
				src.density=0
				del(src)
	Move()
		..()
		if(trailpause)
			trailpause=0
			return
		if(src.trail!="")
			if(src.canlaytrail&&src.blastname=="Enhanced Cero"||src.blastname!="Enhanced Cero")
				var/obj/Object_Trail/T = new()
				//var/mob/O = src.owner
				T.name=src.blastname
				T.icon=src.icon
				T.icon_state=src.trail
				T.traillife=src.traillife
				spawn(-1) T.traildelete()
				if(src.blastname=="Poison Swords") T.density=1
				if(src.blastname=="Enhanced Cero")
					src.canlaytrail=0
					spawn(1) if(src) src.canlaytrail=1
				if(src.blastname=="Cero Oscuras"||src.blastname=="Gran Rey Cero") T.icon_state="[src.icon_state]t"
				T.dir=src.dir
				T.pixel_x=src.pixel_x
				T.pixel_y=src.pixel_y
				if(src.dir==NORTH)
					T.loc=locate(src.x,max(1,(src.y-1)),src.z)
					if(src.blastname=="Directo Blast"||src.blastname=="Charged Directo Blast") T.overlays+=/obj/sado/DirectoTrailEndNorth
				if(src.dir==SOUTH)
					T.loc=locate(src.x,min(200,(src.y+1)),src.z)
					if(src.blastname=="Directo Blast"||src.blastname=="Charged Directo Blast") T.overlays+=/obj/sado/DirectoTrailEndSouth
				if(src.dir==WEST)
					T.loc=locate(min(200,(src.x+1)),src.y,src.z)
					if(src.blastname=="Directo Blast"||src.blastname=="Charged Directo Blast") T.overlays+=/obj/sado/DirectoTrailEndWest
				if(src.dir==EAST)
					T.loc=locate(max(1,(src.x-1)),src.y,src.z)
					if(src.blastname=="Directo Blast"||src.blastname=="Charged Directo Blast") T.overlays+=/obj/sado/DirectoTrailEndEast
obj/var/tmp
	hitsomeone
	trailpause=1
obj/Object_Trail
	density=0
obj/proc/traildelete()
	spawn(src.traillife) if(src) del(src)