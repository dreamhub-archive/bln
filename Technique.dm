/*Kidou*/
mob/kidou/verb
	Shakkahou()
		set category=null
		set name="Shakkahou"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.shakkahoudoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=20)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.shakkahouM<100)
			if(usr.shakkahouM<40) usr.shakkahouM=40
			if(prob(usr.shakkahouM<75?(usr.shakkahouM/4):(usr.shakkahouM/6)))
				usr.shakkahouM+=1
				usr.exp+=(usr.shakkahouM*2)
				if(usr.shakkahouM==100) usr<<"<b><font color=blue>You've mastered the kidou: Shakkahou."
				else usr<<"<font color=blue>You've increased mastery in: Shakkahou."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?3:usr.ability==2?4:usr.ability==1?5:usr.ability==0?6:6)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #31. Shakkahou!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #31. Shakkahou!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=20
		usr.shakkahoudoing=1
		spawn(75) if(usr) usr.shakkahoudoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shakkahouM)) usr.Object_Projectile(/*icon=*/'shakkahou.dmi',/*icon_state=*/"",/*name=*/"Shakkahou",/*damage=*/(usr.reiatsu/(usr.squadnum=="6"?1.8:2)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount=*/1,/*distance=*/6,/*stun=*/0,/*speed=*/0,/*pierce=*/0)
		else
			usr<<"The move failed."
			usr.stam-=(usr.shakkahouM*2)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Byakurai()
		set category=null
		set name="Byakurai"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.byakuraidoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=40)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.byakuraiM<100)
			if(usr.byakuraiM<40) usr.byakuraiM=40
			if(prob(usr.byakuraiM<75?(usr.byakuraiM/4):(usr.byakuraiM/6)))
				usr.byakuraiM+=1
				usr.exp+=(usr.byakuraiM*2)
				if(usr.byakuraiM==100) usr<<"<b><font color=blue>You've mastered the kidou: Byakurai."
				else usr<<"<font color=blue>You've increased mastery in: Byakurai."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?3:usr.ability==2?4:usr.ability==1?5:usr.ability==0?6:6)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #4. Byakurai!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #4. Byakurai!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=40
		usr.byakuraidoing=1
		spawn(100) if(usr) usr.byakuraidoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.byakuraiM)) usr.Object_Projectile(/*icon=*/'byakurai.dmi',/*icon_state=*/"head",/*name=*/"Byakurai",/*damage=*/(usr.reiatsu/(usr.squadnum=="6"?1.7:1.9)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
		else
			usr<<"The move failed."
			usr.stam-=(usr.byakuraiM*2)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Soukatsui()
		set category=null
		set name="Soukatsui"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.soukatsuidoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.soukatsuiM<100)
			if(usr.soukatsuiM<40) usr.soukatsuiM=40
			if(prob(usr.soukatsuiM<75?(usr.soukatsuiM/5):(usr.soukatsuiM/7)))
				usr.soukatsuiM+=1
				usr.exp+=(usr.soukatsuiM*2)
				if(usr.soukatsuiM==100) usr<<"<b><font color=blue>You've mastered the kidou: Soukatsui."
				else usr<<"<font color=blue>You've increased mastery in: Soukatsui."
		if(usr.squadnum!="3") usr.fatigue+=rand(2,usr.ability==3?5:usr.ability==2?6:usr.ability==1?7:usr.ability==0?8:8)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #33. Soukatsui!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #33. Soukatsui!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=50
		usr.soukatsuidoing=1
		spawn(125) if(usr) usr.soukatsuidoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.soukatsuiM)) usr.Object_Projectile(/*icon=*/'fireshot3.dmi',/*icon_state=*/"",/*name=*/"Soukatsui",/*damage=*/(usr.reiatsu/(usr.squadnum=="6"?1.6:1.8)),/*wound=*/3.5,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		else
			usr<<"The move failed."
			usr.stam-=(usr.soukatsuiM*2.5)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	SorenSoukatsui()
		set category=null
		set name="Soren Soukatsui"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.ssoukatsuidoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=100)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.ssoukatsuiM<100)
			if(usr.ssoukatsuiM<30) usr.ssoukatsuiM=30
			if(prob(usr.ssoukatsuiM<75?(usr.ssoukatsuiM/5):(usr.ssoukatsuiM/7)))
				usr.ssoukatsuiM+=1
				usr.exp+=(usr.ssoukatsuiM*2)
				if(usr.ssoukatsuiM==100) usr<<"<b><font color=blue>You've mastered the kidou: Soren Soukatsui."
				else usr<<"<font color=blue>You've increased mastery in: Soren Soukatsui."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?4:usr.ability==2?5:usr.ability==1?6:usr.ability==0?7:7)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #63. Soren Soukatsui!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #63. Soren Soukatsui!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=100
		usr.ssoukatsuidoing=1
		spawn(200) if(usr) usr.ssoukatsuidoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.ssoukatsuiM)) usr.Object_Projectile(/*icon=*/'fireshot1.dmi',/*icon_state=*/"",/*name=*/"Soren Soukatsui",/*damage=*/(usr.reiatsu/(usr.squadnum=="6"?1.2:1.4)),/*wound=*/2.5,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/2,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		else
			usr<<"The move failed."
			usr.stam-=(usr.ssoukatsuiM*3)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Haien()
		set category=null
		set name="Haien"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.haiendoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=140)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.haienM<100)
			if(usr.haienM<30) usr.haienM=30
			if(prob(usr.haienM<75?(usr.haienM/7):(usr.haienM/9)))
				usr.haienM+=1
				usr.exp+=(usr.haienM*2)
				if(usr.haienM==100) usr<<"<b><font color=blue>You've mastered the kidou: Haien."
				else usr<<"<font color=blue>You've increased mastery in: Haien."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?4:usr.ability==2?5:usr.ability==1?6:usr.ability==0?7:7)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #54. Haien!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #54. Haien!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=140
		usr.haiendoing=1
		spawn(200) if(usr) usr.haiendoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.haienM)) usr.Object_Projectile(/*icon=*/'fireshot2.dmi',/*icon_state=*/"",/*name=*/"Haien",/*damage=*/(usr.reiatsu/(usr.squadnum=="6"?1.3:1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		else
			usr<<"The move failed."
			usr.stam-=(usr.haienM*3)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	HealKidou()
		set name = "Keikatsu"
		set category = null

		if(doingheal&&person_healing)
			spawn(70) if(src) doingheal = 0
			if(person_healing && person_healing.healing)
				person_healing.healing = 0
				person_healing.overlays -= 'heal.dmi'
				person_healing.Frozen = 0
				src << "You stop healing [person_healing.name]."
				person_healing = null
			return

		if( !(PVP) || knockedout || safe || Frozen || inyoruichichallenge || doing || resting || viewing || doingheal) return
		if(fatigue >= 100 || reiryoku <= 55)
			src << "[fatigue >= 100 ? "You are fatigued." : "You don't have enough reiryoku."]"
			return

		fatigue += squadnum == "3" ? 0 : rand(1, 7 - max(0, ability))
		src << output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Keikatsu!", "OutputPane.battleoutput")
		for(var/mob/M in oview(src)) if(M.realplayer&&M in players)
			if(invisibility && M.see_invisible)
				M << output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Keikatsu!", "OutputPane.battleoutput")

		spawn()
			Stats2()
			NPCActivate()

		var/succeed = 0
		for(var/mob/M in get_step(src, dir)) if(M.realplayer&&M in players)
			if(invisibility && !(M.see_invisible) )
				succeed = 0
				break

			doingheal = 1
			if(healM < 100 && prob( (healM < 75 ? round(healM / 7) : round(healM / 9))) )
				if(usr.healM < 30) usr.healM=30
				healM ++
				exp += healM * 3
				src << "[healM == 100 ? "<b><font color=blue>You've mastered the kidou: Keikatsu.</b></font>" : "<font color=blue>You've increased mastery in: Keikatsu.</b></font>"]"

			if( prob(healM))
				if(M.stam < M.Mstam)
					M.overlays += 'heal.dmi'
					M.healing = 1
					person_healing = M
					succeed = 1

				else
					src << "They don't need to be healed."
					spawn(70) if(src) doingheal = 0
					succeed = 0

			else
				src << "The move failed."
				spawn(70) if(src) doingheal = 0
				succeed = 0

			break // end the loop, so we pick the first mob

		if(succeed)
			while(1)
				if( person_healing && person_healing.healing && person_healing.stam < person_healing.Mstam && reiryoku > 10 && person_healing in view(1,usr))
					person_healing.stam += round( person_healing.Mstam / (ability == 1 ? 270 : ability == 2 ? 240 : ability == 3 ? 220 : 290))
					if( prob(50) ) person_healing.wound -= pick(0, 0.1, 0.2, 0.3, 0.4, 0.5) // rand() doesn't handle decimals.
					if(person_healing.knockedout && person_healing.stam >= person_healing.Mstam / 4)
						person_healing.knockedout = 0
						person_healing.overlays -= 'ko.dmi'
						person_healing.Frozen = 0
						person_healing.doing = 0
						spawn() person_healing.Regeneration()
					if(healM < 100 && prob(2) ) healM ++
					reiryoku -= rand(15, 55)
					Stats2()
					sleep(10)

				else
					spawn(70) if(src) doingheal = 0
					src << "You stop healing."
					if(person_healing)
						person_healing.healing = 0
						person_healing.overlays -= 'heal.dmi'
						person_healing.overlays -= 'heal.dmi'

					break
	Enkosen()
		set category=null
		set name="Enkosen"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.enkosendoing||usr.insantaevent) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=125)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.enkosenM<100)
			if(usr.enkosenM<40) usr.enkosenM=40
			if(prob(usr.enkosenM<75?(usr.enkosenM/7):(usr.enkosenM/9)))
				usr.enkosenM+=1
				usr.exp+=(usr.enkosenM*2)
				if(usr.enkosenM==100) usr<<"<b><font color=blue>You've mastered the kidou: Enkosen."
				else usr<<"<font color=blue>You've increased mastery in: Enkosen."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?4:usr.ability==2?5:usr.ability==1?6:usr.ability==0?7:7)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #39. Enkosen!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #39. Enkosen!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=125
		usr.enkosendoing=1
		spawn(300) if(usr) usr.enkosendoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.enkosenM))
			var/obj/shield/S=new(usr.loc)
			S.owner=usr
		else
			usr<<"The move failed."
			usr.stam-=(usr.enkosenM*3)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Rikujoukourou()
		set category=null
		set name="Rikujoukourou"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.rikujoukouroudoing) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=150)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.rikujoukourouM<100)
			if(usr.rikujoukourouM<30) usr.rikujoukourouM=30
			if(prob(usr.rikujoukourouM<75?(usr.rikujoukourouM/7):(usr.rikujoukourouM/9)))
				usr.rikujoukourouM+=1
				usr.exp+=(usr.rikujoukourouM*2)
				if(usr.rikujoukourouM==100) usr<<"<b><font color=blue>You've mastered the kidou: Rikujoukourou."
				else usr<<"<font color=blue>You've increased mastery in: Rikujoukourou."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?5:usr.ability==2?6:usr.ability==1?7:usr.ability==0?8:8)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #61. Rikujoukourou!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #61. Rikujoukourou!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=150
		usr.rikujoukouroudoing=1
		spawn(squadnum==1?900:450) if(usr) usr.rikujoukouroudoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.rikujoukourouM))
			if(usr.squadnum=="1") usr.Object_Projectile(/*icon=*/'bakudoublast.dmi',/*icon_state=*/"",/*name=*/"Rikujoukourou",/*damage=*/0,/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/6,/*stun*/1,/*speed*/2,/*pierce=*/0)
			else usr.Object_Projectile(/*icon=*/'bakudoublast.dmi',/*icon_state=*/"",/*name=*/"Rikujoukourou",/*damage=*/0,/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/6,/*stun*/1,/*speed*/2,/*pierce=*/0)
		else
			usr<<"The move failed."
			usr.stam-=(usr.rikujoukourouM*3.5)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Raikouhou()
		set category = null
		set name = "Raikouhou"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.raikouhoudoing||usr.insurvival) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=150)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.raikouhouM<100)
			if(usr.raikouhouM<30) usr.raikouhouM=30
			if(prob(usr.raikouhouM<75?(usr.raikouhouM/7):(usr.raikouhouM/9)))
				usr.raikouhouM+=1
				usr.exp+=(usr.raikouhouM*2)
				if(usr.raikouhouM==100) usr<<"<b><font color=blue>You've mastered the kidou: Raikouhou."
				else usr<<"<font color=blue>You've increased mastery in: Raikouhou."
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?5:usr.ability==2?6:usr.ability==1?7:usr.ability==0?8:8)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #63. Raikouhou!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Destruction, Hadou #63. Raikouhou!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=150
		usr.raikouhoudoing=1
		spawn((usr.squadnum=="1"?1200:600)) if(usr) usr.raikouhoudoing=0
		usr.doing=1
		spawn(50) if(usr) usr.doing=0
		if(prob(usr.raikouhouM))
			for(var/mob/M in oview((usr.squadnum=="1"?5:3),usr)) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
				spawn()
					var/obj/rai/Raikouhoubottom/R=new()
					R.loc=M.loc
					flick("bolt",R)
					sleep((usr.squadnum=="1"?0:3))
					if(M&&M.loc==R.loc)
						if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
						if(istype(M,/mob/enemies/survivalmobs))
							M.hitpoints-=1
							M.explode()
							if(M.hitpoints<=0) M.Death(usr)
						else
							if((!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) usr<<"You can't damage NPCs of your own position."
							else
								if(!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
									if(istype(M,/mob/enemies/SpiritBLN))
										usr.beingfollowed=0
										M.hasfollowing=null
										M.attacker=usr
										spawn()if(M)M.wakeUp()
									var/damage=round(usr.reiatsu/1.2)
									if(usr.squadnum!="6") damage-=round((M.reiryoku+M.reiryokuupgrade)/10)
									if(damage<1) damage=1
									M.stam-=damage
									spawn() if(M) M.barupdate(usr);usr.barupdate(M)
									M.explode()
									view(M)<<"[M] has been hit by [usr]'s Raikouhou for [damage] damage"
									if(M.stam<=0) M.Death(usr)
		else
			usr<<"The move failed."
			usr.stam-=(usr.raikouhouM*3.5)
			if(usr.stam<1) usr.stam=1
			usr.explode()

	Kakushitsuijaku()
		set category=null
		set name="Kakushitsuijaku"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=150)
			usr<<"You dont have enough reiryoku."
			return
		if(usr.squadnum!="3") usr.fatigue+=rand(1,usr.ability==3?4:usr.ability==2?5:usr.ability==1?6:usr.ability==0?7:7)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #58. Kakushitsuijaku!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Way of Binding, Bakudou #58. Kakushitsuijaku!", "OutputPane.battleoutput")
		flick("punch",usr)
		usr.reiryoku-=100
		usr.doing=1
		spawn(25) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		winshow(usr,"newkidouwindow",2)
		usr<<output(null,"newkidouwindow.newkidououtput")
		usr<<output("People near you:<br><br><hr>","newkidouwindow.newkidououtput")
		for(var/mob/M in players) if(M.realplayer&&M.z==usr.z)
			usr<<output("Name: [M.name]<br>Location: [M.x],[M.y]<br>[usr.reiryoku>M.reiatsu?"[M]'s spiritual pressure is lower than yours.":"[M]'s spiritual pressure is higher than yours."]<br>-------------","newkidouwindow.newkidououtput")

	Shunkou()
		set category=null
		if(usr.inshunkou)
			if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			usr.inshunkou=0
			usr.underlays-='shunkou.dmi'
			usr.attackspeed=11
			usr.underlays-='shunkou.dmi'
			usr.doing=1
			usr.shunkoucool=1
			spawn(1200) usr.shunkoucool=0
			sleep(40)
			usr.doing=0
			return
		if(usr.wieldingsword)
			usr<<"Cannot do this while wielding a Zanpakutou."
			return
		if(usr.shakkahoudoing)
			usr<<"You are still on your two minute delay."
			return
		if(usr.shadowsparring||usr.reiatsutraining||usr.fatigue>=95) return
		if(usr.resting)
			usr<<"Not while resting."
			return
		if(usr.shunkoucool)
			usr<<"You cannot use this just yet. Wait."
			return
		if(usr.doing||usr.viewing||usr.gigai) return
		if(usr.reiryoku<=10)
			usr<<"Not enough reiryoku."
			return
		if(!usr.inshikai)
			view()<<output("<font face=tahoma><font color=silver>{<font color=green>Release<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Shunkou!", "OutputPane.battleoutput")
			usr.inshunkou=1
			usr.underlays+='shunkou.dmi'
			var/increase=usr.Mstrength*1.05
			usr.strmult=1.05
			if(usr.shunkouM>=40&&usr.shunkouM<50)
				increase=usr.Mstrength*1.1
				usr.strmult=1.1
			if(usr.shunkouM>=50&&usr.shunkouM<60)
				increase=usr.Mstrength*1.2
				usr.strmult=1.2
			if(usr.shunkouM>=60&&usr.shunkouM<70)
				increase=usr.Mstrength*1.3
				usr.strmult=1.3
			if(usr.shunkouM>=70&&usr.shunkouM<80)
				increase=usr.Mstrength*1.4
				usr.strmult=1.4
			if(usr.shunkouM>=80&&usr.shunkouM<100)
				increase=usr.Mstrength*1.5
				usr.strmult=1.5
			if(usr.shunkouM>=100)
				increase=usr.Mstrength*1.6
				usr.strmult=1.6
			usr.strength=round(increase)
			if(usr.shunkouM>=100)
				usr.stam+=rand(500,1000)
				usr.attackspeed=9
			if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			spawn while(usr.inshunkou)
				if(usr.fatigue>=95)
					if(usr.strength>usr.Mstrength) usr.strength=usr.Mstrength
					if(usr.stam>usr.Mstam) usr.stam=usr.Mstam
					usr.inshunkou=0
					usr.fatigue=95
					usr.attackspeed=11
					usr.underlays-='shunkou.dmi'
					usr<<"You're fatigued."
					usr.shunkoucool=1
					spawn(1200) usr.shunkoucool=0
					break
				else
					if(usr.shunkouM<40) usr.fatigue+=rand(5,8)
					if(usr.shunkouM>=40&&usr.shunkouM<50) usr.fatigue+=rand(4,7)
					if(usr.shunkouM>=50&&usr.shunkouM<60) usr.fatigue+=rand(3,6)
					if(usr.shunkouM>=60&&usr.shunkouM<70) usr.fatigue+=rand(2,5)
					if(usr.shunkouM>=70&&usr.shunkouM<80) usr.fatigue+=rand(1,5)
					if(usr.shunkouM>=80&&usr.shunkouM<100) usr.fatigue+=rand(0,4)
					if(usr.shunkouM>=100) usr.fatigue+=rand(0,1)
					if(usr.inshunkou&&usr.shunkouM<100) switch(rand(1,50)) if(1) usr.shunkouM+=1
					if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
					sleep(13)
/*Sado*/
mob/sado/verb
	Blast()
		set category=null
		set name = "Blast"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doingsadoblast1) return
		if(usr.fatigue>=100)
			usr.fatigue=100
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=10)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.inrelease)
			usr<<"You must release your right arm!"
			return
		usr.NPCActivate()
		if(usr.chargingblast)
			if(usr.Ldirecto&&!usr.homerun)
				for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.cantattack&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
					if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist")))
						usr.homerun=1
						spawn(25) if(usr) usr.homerun=0
						return
					if(prob(usr.directoM))
						usr.homerun=1
						flick("punch",usr)
						usr.overlays+='eldirecto.dmi'
						usr.fatigue+=rand(0,1)
						if(usr.directoM<100) switch(rand(1,5)) if(1) usr.directoM+=rand(0,1)
						spawn(300) if(usr)
							usr.homerun=0
							usr.overlays-='eldirecto.dmi'
						var/damage=round((usr.strength/1.7)-(M.defense/6))
						if(damage>1)
							for(var/mob/A in view(usr)) if(M.realplayer&&M in players)
								if(A&&A!=usr) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>El... Directo.", "OutputPane.battleoutput")
								else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>El... Directo.", "OutputPane.battleoutput")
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
										M.stam-=damage
										view(usr)<<"[M] has been hit by [usr]'s El Directo for [damage] damage"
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
						usr<<"The move failed."
						usr.doingsadoblast1=1
						var/wait=60
						var/cost=5
						if(usr.speed) wait=(50-(10*usr.speed))
						if(usr.ability) cost=(5-usr.ability)
						spawn(wait) if(usr) usr.doingsadoblast1=0
						usr.fatigue+=rand(0,cost)
			if(!usr.doingsadoblast1)
				usr.overlays-='sadocharge.dmi'
				usr.overlays-='sadocharge.dmi'
				usr.chargingblast=0
				usr.doingsadoblast1=1
				var/wait=60
				var/cost=5
				if(usr.speed) wait=(50-(10*usr.speed))
				if(usr.ability) cost=(5-usr.ability)
				spawn(wait) if(usr) usr.doingsadoblast1=0
				usr.fatigue+=rand(0,cost)
				if(usr.blastM<100)
					var/increase=0
					if(usr.blastM<75) increase=round(usr.blastM/6)
					else increase=round(usr.blastM/8)
					if(prob(increase))
						usr.blastM+=1
						usr.exp+=(usr.blastM*2)
						if(usr.blastM==100) usr<<"<b><font color=blue>You've mastered: Sado Blast."
						else usr<<"<font color=blue>You've increased mastery in: Sado Blast."
				flick("punch",usr)
				if(usr.bpower<=9) usr.Object_Projectile(/*icon=*/'sadoblast.dmi',/*icon_state=*/"head",/*name=*/"Sado Blast",/*damage=*/((usr.reiatsu/1.4)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
				if(usr.bpower>=10&&usr.bpower<=49) usr.Object_Projectile(/*icon=*/'sadoblast2.dmi',/*icon_state=*/"lowerright",/*name=*/"Charged Sado Blast",/*damage=*/((usr.reiatsu/1.3)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
				if(usr.bpower>=50&&usr.bpower<=99) usr.Object_Projectile(/*icon=*/'sadoblast3.dmi',/*icon_state=*/"bmid",/*name=*/"Directo Blast",/*damage=*/((usr.reiatsu/1.2)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/14,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
				if(usr.bpower>=100&&usr.blastM>=100) usr.Object_Projectile(/*icon=*/'sadoblast3.dmi',/*icon_state=*/"bmid",/*name=*/"Charged Directo Blast",/*damage=*/((usr.reiatsu/1.1)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/14,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
				usr.bpower=0
		else
			if(prob(usr.blastM))
				if(!usr.chargingblast)
					usr.bpower=0
					usr.chargingblast=1
					usr.overlays+='sadocharge.dmi'
					usr.lreiatsu=usr.reiryoku
					if(usr.Ldirecto&&!usr.homerun) usr<<"You have the ability to use the technique El Directo by firing your blast at melee range."
					while(usr.chargingblast)
						if(usr.bpower>=500||(usr.blastM<100&&usr.bpower>=99))
							if(usr.blastM<100) usr.bpower=99
							else usr.bpower=500
							usr<<"You've fully charged your blast."
							break
						if(usr.reiryoku>=10)
							if(usr.ability)
								var/drain=(30-(5*usr.ability))
								usr.reiryoku-=rand(0,drain)
								if(!usr.inreleasediablo) usr.bpower+=(rand(1,2)+usr.ability)
								else usr.bpower+=rand(2+usr.ability,3+usr.ability)
							else
								usr.reiryoku-=rand(0,25)
								if(!usr.inreleasediablo) usr.bpower+=rand(1,2)
								else usr.bpower+=rand(2,3)
						else
							usr.overlays-='sadocharge.dmi'
							usr.overlays-='sadocharge.dmi'
							if(usr.reiryoku<10)
								usr.chargingblast=0
								usr.doingsadoblast1=1
								var/wait=60
								var/cost=5
								if(usr.speed) wait=(50-(10*usr.speed))
								if(usr.ability) cost=(5-usr.ability)
								spawn(wait) if(usr) usr.doingsadoblast1=0
								usr.fatigue+=rand(0,cost)
								if(usr.blastM<100)
									var/increase=0
									if(usr.blastM<75) increase=round(usr.blastM/8)
									else increase=round(usr.blastM/10)
									if(prob(increase))
										usr.blastM+=1
										usr.exp+=(usr.blastM*2)
										if(usr.blastM==100) usr<<"<b><font color=blue>You've mastered: Sado Blast."
										else usr<<"<font color=blue>You've increased mastery in: Sado Blast."
								flick("punch",usr)
								if(usr.bpower<=9) usr.Object_Projectile(/*icon=*/'sadoblast.dmi',/*icon_state=*/"head",/*name=*/"Sado Blast",/*damage=*/((usr.reiatsu/1.4)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
								if(usr.bpower>=10&&usr.bpower<=49) usr.Object_Projectile(/*icon=*/'sadoblast2.dmi',/*icon_state=*/"lowerright",/*name=*/"Charged Sado Blast",/*damage=*/((usr.reiatsu/1.3)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
								if(usr.bpower>=50&&usr.bpower<=99) usr.Object_Projectile(/*icon=*/'sadoblast3.dmi',/*icon_state=*/"bmid",/*name=*/"Directo Blast",/*damage=*/((usr.reiatsu/1.2)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/14,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
								if(usr.bpower>=100&&usr.blastM>=100) usr.Object_Projectile(/*icon=*/'sadoblast3.dmi',/*icon_state=*/"bmid",/*name=*/"Charged Directo Blast",/*damage=*/((usr.reiatsu/1.1)+(usr.bpower*1.5)),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/14,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
						if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
						sleep(13)
			else
				usr<<"The move failed."
				usr.doingsadoblast1=1
				var/wait=60
				var/cost=5
				if(usr.speed) wait=(50-(10*usr.speed))
				if(usr.ability) cost=(5-usr.ability)
				spawn(wait) if(usr) usr.doingsadoblast1=0
				usr.fatigue+=rand(0,cost)
		if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
/*Quincy*/
mob/kidou/verb
	ShootArrow()
		set category=null
		set name = "Shoot Arrow"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.shooting) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=5)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.bowwield)
			usr<<"You must wield your bow first."
			return
		if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
		if(!usr.shadowsparring)
			if(prob(usr.arrowM))
				var/count=0
				var/fatamt=5
				var/waitamt=0
				usr.shooting=1
				usr.arrowpower=round(usr.reiatsu/1.6)
				if(!usr.joinedctf&&!usr.insurvival&&!usr.insantaevent)
					var/rge=1
					if(!usr.finalform&&!usr.finalbow)
						if(usr.power) rge=(1+usr.power)
					else
						if(usr.finalform)
							rge=6
							if(usr.power) rge=(6+usr.power)
						else
							rge=3
							if(usr.power) rge=(3+usr.power)
					for(var/mob/M in oview(rge,usr)) if(!M.knockedout&&!M.safe)
						count++
						spawn() if(M) M.drainflick()
						usr.arrowpower+=round(M.Mreiatsu/40)
						M.reiryoku-=rge
						if(M.reiryoku<=0) M.reiryoku=0
				if(count>=1) spawn() usr.gainflick()
				if(usr.bowstyle==1)
					if(usr.ability) fatamt=(5+usr.ability)
					else fatamt=5
					switch(rand(1,fatamt)) if(1) usr.fatigue+=rand(0,1)
					if(usr.finalbow)
						usr.reiryoku-=3
						if(usr.speed) waitamt=(9-(usr.speed+usr.speed))
						else waitamt=9
						spawn(waitamt) if(usr) usr.shooting=0
						usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"FArrow1",/*name=*/"Range Arrow",/*damage=*/(usr.arrowpower/1.7),/*wound=*/0.5,/*hitpoint=*/0.25,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
					else
						usr.reiryoku-=1
						if(usr.speed) waitamt=(10-(usr.speed+usr.speed))
						else waitamt=10
						spawn(waitamt) if(usr) usr.shooting=0
						usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"Arrow1",/*name=*/"Range Arrow",/*damage=*/(usr.arrowpower/1.8),/*wound=*/0.5,/*hitpoint=*/0.25,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
				if(usr.bowstyle==2)
					if(usr.ability) fatamt=(4+usr.ability)
					else fatamt=4
					switch(rand(1,fatamt)) if(1) usr.fatigue+=rand(0,1)
					if(usr.finalbow)
						usr.reiryoku-=4
						if(usr.speed) waitamt=(10-(usr.speed+usr.speed))
						else waitamt=10
						spawn(waitamt) if(usr) usr.shooting=0
						usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"FArrow2",/*name=*/"Tri Arrow",/*damage=*/(usr.arrowpower/1.3),/*wound=*/1,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
						usr.lastarrow+=1
						if(usr.lastarrow>3) usr.lastarrow=0
					else
						usr.reiryoku-=2
						if(usr.speed) waitamt=(11-(usr.speed+usr.speed))
						else waitamt=11
						spawn(waitamt) if(usr) usr.shooting=0
						if(!usr.canshootthree&&(usr.dir==NORTH||usr.dir==SOUTH||usr.dir==EAST||usr.dir==WEST))
							usr.canshootthree=1
							if(usr.sanreiM>=100) spawn(70) usr.canshootthree=0
							else spawn(100) usr.canshootthree=0
							usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"Arrow2",/*name=*/"Tri Arrow",/*damage=*/(usr.arrowpower/1.4),/*wound=*/1,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
						else usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"Arrow2",/*name=*/"Tri Arrow",/*damage=*/(usr.arrowpower/1.4),/*wound=*/1,/*hitpoint=*/0.5,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
				if(usr.bowstyle==3)
					if(usr.ability) fatamt=(3+usr.ability)
					else fatamt=3
					switch(rand(1,fatamt)) if(1) usr.fatigue+=rand(0,1)
					if(usr.finalbow)
						usr.reiryoku-=5
						if(usr.speed) waitamt=(12-(usr.speed+usr.speed))
						else waitamt=12
						spawn(waitamt) if(usr) usr.shooting=0
						usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"FArrow3",/*name=*/"Power Arrow",/*damage=*/(usr.arrowpower*1.1),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/9,/*stun*/0,/*speed*/2,/*pierce=*/1)
					else
						usr.reiryoku-=3
						if(usr.speed) waitamt=(13-(usr.speed+usr.speed))
						else waitamt=13
						spawn(waitamt) if(usr) usr.shooting=0
						usr.Object_Projectile(/*icon=*/'arrow.dmi',/*icon_state=*/"Arrow3",/*name=*/"Power Arrow",/*damage=*/(usr.arrowpower),/*wound=*/2,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/9,/*stun*/0,/*speed*/2,/*pierce=*/1)
				for(var/mob/M in get_step(usr,usr.dir)) if(usr.inhyren&&usr.fatigue<=99&&M&&!M.NPC)
					usr.flash()
					if(M)usr.newlocate(M)
					usr.flash()
				var/swiamt=(60/usr.bowstyle)
				if(usr.arrowM<100) switch(rand(1,swiamt))
					if(1)
						usr.arrowM+=1
						if(usr.arrowM==100)
							usr<<"<b><font color=blue>You've mastered: Bow."
							usr<<"You have mastered your Quincy training! Shoot for greater heights!"
							usr.Position="Quincy"
							usr.hasclothes["quincy"]=1
						else usr<<"<font color=blue>You've increased mastery in: Bow."
				if(usr.sanreiM<100&&usr.wearingclothes["sanrei"]==1&&usr.certify1) switch(rand(1,swiamt))
					if(1)
						usr.sanreiM+=1
						if(usr.sanreiM==100) usr<<"<b><font color=blue>You've mastered: Sanrei."
						else usr<<"<font color=blue>You've increased mastery in: Sanrei."
				if(usr.sanreiM>=100&&!usr.advancedbow&&usr.certify1)
					usr<<"You have mastered your Sanrei Glove!"
					usr.advancedbow=1
					usr<<"Your bow has materialized!"
					if(!usr.alreadydid)
						usr.alreadydid=1
						usr<<"Color your bow!"
						spawn()
							var/color = input(usr) as color
							ASSERT(usr)
							usr.color_bow = color
				usr.exp+=rand(0,3)
			else
				usr.shooting=1
				usr<<"The move failed."
				usr.fatigue+=rand(0,1)
				if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
				spawn(17) usr.shooting=0
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
/*Arrancar*/
mob/kidou/verb
	Ceros()
		set category=null
		set name = "Cero"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.cerodoing||(usr.isvaizard&&!usr.invaizard)) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=76)
			usr<<"You dont have enough reiryoku."
			return
		flick("punch",usr)
		if(usr.mask!=5) usr.fatigue+=rand(0,3)
		usr.cerodoing=1
		usr.absorbedcero=0
		var/txtname="Cero"
		if(usr.ulquiorra&&usr.inshikai)
			txtname="Cero Oscuras"
			usr.reiryoku-=(usr.ability==3?60:usr.ability==2?70:usr.ability==1?80:usr.ability==0?90:90)
			spawn((usr.speed==3?400:usr.speed==2?450:usr.speed==1?500:usr.speed==0?550:550)) if(usr) usr.cerodoing=0
			usr.Object_Projectile(/*icon=*/'cerooscuras.dmi',/*icon_state=*/"",/*name=*/"Cero Oscuras",/*damage=*/(usr.reiatsu*1.1),/*wound=*/4,/*hitpoint=*/3,/*trail_state=*/"default",/*trail_life=*/10,/*tile amount*/5,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
		else
			if((usr.level>900&&!usr.isvaizard)||(usr.invaizard&&(usr.mask==3||usr.mask==6)))
				txtname="Gran Rey Cero"
				usr.reiryoku-=(usr.ability==3?50:usr.ability==2?60:usr.ability==1?70:usr.ability==0?80:80)
				spawn((usr.speed==3?300:usr.speed==2?350:usr.speed==1?400:usr.speed==0?450:450)) if(usr) usr.cerodoing=0
				usr.Object_Projectile(/*icon=*/'GranReyCero.dmi',/*icon_state=*/"",/*name=*/"Gran Rey Cero",/*damage=*/usr.reiatsu,/*wound=*/3,/*hitpoint=*/3,/*trail_state=*/"default",/*trail_life=*/10,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
			else
				if(usr.reiatsu>=3000)
					txtname="Enhanced Cero"
					usr.reiryoku-=(usr.ability==3?40:usr.ability==2?50:usr.ability==1?60:usr.ability==0?70:70)
					spawn((usr.speed==3?200:usr.speed==2?250:usr.speed==1?300:usr.speed==0?350:350)) if(usr) usr.cerodoing=0
					usr.Object_Projectile(/*icon=*/'cerobig.dmi',/*icon_state=*/"1",/*name=*/"Enhanced Cero",/*damage=*/(usr.reiatsu/1.1),/*wound=*/2,/*hitpoint=*/2,/*trail_state=*/"2",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
				else
					usr.reiryoku-=(usr.ability==3?30:usr.ability==2?40:usr.ability==1?50:usr.ability==0?60:60)
					spawn((usr.speed==3?100:usr.speed==2?150:usr.speed==1?200:usr.speed==0?250:250)) if(usr) usr.cerodoing=0
					usr.Object_Projectile(/*icon=*/'cerosmall.dmi',/*icon_state=*/"1",/*name=*/"Cero",/*damage=*/(usr.reiatsu/1.2),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"2",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[txtname]!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>[txtname]!", "OutputPane.battleoutput")
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()

	Bala()
		set category=null
		set name="Bala"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Bala!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Bala!", "OutputPane.battleoutput")
		flick("punch",usr)
		if(prob(50)) usr.fatigue+=1
		var/rcost=20
		if(usr.ability) rcost=(20-(5*usr.ability))
		usr.reiryoku-=rcost
		usr.doing=1
		var/btim=40
		if(usr.speed) btim=(40-(5*usr.speed))
		spawn(btim) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		usr.Object_Projectile(/*icon=*/'bala.dmi',/*icon_state=*/"",/*name=*/"Bala",/*damage=*/(usr.reiatsu/2),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)

	ReiatsuShower()
		set category=null
		set name="Reiatsu Shower"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		flick("punch",usr)
		if(prob(75)) usr.fatigue+=rand(1,3)
		var/rcost=20
		if(usr.ability) rcost=(20-(2*usr.ability))
		usr.reiryoku-=rcost
		usr.doing=1
		var/btim=50
		if(usr.speed) btim=(50-(5*usr.speed))
		spawn(btim) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		usr.Object_Projectile(/*icon=*/'ReiatsuShower.dmi',/*icon_state=*/"",/*name=*/"Reiatsu Shower",/*damage=*/(usr.reiatsu/1.5),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)

mob/hollow/verb
	Web_Shot()
		set category=null
		set name="Web Shot"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		flick("punch",usr)
		if(prob(75)) usr.fatigue+=rand(1,4)
		var/rcost=35
		if(usr.ability) rcost=(35-(5*usr.ability))
		usr.reiryoku-=rcost
		usr.doing=1
		var/btim=60
		if(usr.speed) btim=(60-(10*usr.speed))
		spawn(btim) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		usr.Object_Projectile(/*icon=*/'web.dmi',/*icon_state=*/"",/*name=*/"Web Shot",/*damage=*/(usr.reiatsu/1.5),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)

mob/Shikai/verb
	Lagota()
		set category=null
		set name="Lagota"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doinglagota) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=70)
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
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Lagota!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Lagota!", "OutputPane.battleoutput")
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			usr.reiryoku-=(usr.ability==3?10:usr.ability==2?15:usr.ability==1?20:usr.ability==0?25:25)
			usr.doinglagota=1
			spawn((usr.speed==3?60:usr.speed==2?70:usr.speed==1?80:usr.speed==0?90:90)) if(usr) usr.doinglagota=0
			usr.Object_Projectile(/*icon=*/'lagota.dmi',/*icon_state=*/"",/*name=*/"Lagota",/*damage=*/(usr.reiatsu/1.6),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)

	Cascada()
		set category=null
		set name="Cascada"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doinglagota||usr.doingcascada) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=80)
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
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Cascada!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Cascada!", "OutputPane.battleoutput")
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			usr.reiryoku-=(usr.ability==3?50:usr.ability==2?60:usr.ability==1?70:usr.ability==0?80:80)
			usr.doingcascada=1
			spawn((usr.speed==3?900:usr.speed==2?1000:usr.speed==1?1100:1200)) if(usr) usr.doingcascada=0
			var
				cycle=(usr.power==3?9:5)
				dirsav=usr.dir
				xsav=usr.x
				ysav=usr.y
				zsav=usr.z
				psav=usr.power
			while(cycle)
				if(!cycle)break
				var/obj/shikai/cascada/A=new()
				A.owner=usr
				if(dirsav==NORTH) A.loc=locate((cycle==9?max(1,xsav-2):cycle==8?max(1,xsav-2):cycle==7?min(200,xsav+2):cycle==6?min(200,xsav+2):cycle==5?max(1,xsav-1):cycle==4?max(1,xsav-1):cycle==3?min(200,xsav+1):cycle==2?min(200,xsav+1):xsav),(cycle==9?min(200,ysav+1):cycle==8?min(200,ysav+5):cycle==7?min(200,ysav+5):cycle==6?min(200,ysav+1):cycle==5?min(200,ysav+2):cycle==4?min(200,ysav+4):cycle==3?min(200,ysav+4):cycle==2?min(200,ysav+2):min(200,ysav+3)),zsav)
				if(dirsav==SOUTH) A.loc=locate((cycle==9?max(1,xsav-2):cycle==8?max(1,xsav-2):cycle==7?min(200,xsav+2):cycle==6?min(200,xsav+2):cycle==5?max(1,xsav-1):cycle==4?max(1,xsav-1):cycle==3?min(200,xsav+1):cycle==2?min(200,xsav+1):xsav),(cycle==9?max(1,ysav-5):cycle==8?max(1,ysav-1):cycle==7?max(1,ysav-1):cycle==6?max(1,ysav-5):cycle==5?max(1,ysav-4):cycle==4?max(1,ysav-2):cycle==3?max(1,ysav-2):cycle==2?max(1,ysav-4):max(1,ysav-3)),zsav)
				if(dirsav==WEST) A.loc=locate((cycle==9?max(1,xsav-5):cycle==8?max(1,xsav-5):cycle==7?max(1,xsav-1):cycle==6?max(1,xsav-1):cycle==5?max(1,xsav-4):cycle==4?max(1,xsav-4):cycle==3?max(1,xsav-2):cycle==2?max(1,xsav-2):max(1,xsav-3)),(cycle==9?max(1,ysav-2):cycle==8?min(200,ysav+2):cycle==7?min(200,ysav+2):cycle==6?max(1,ysav-2):cycle==5?max(1,ysav-1):cycle==4?min(200,ysav+1):cycle==3?min(200,ysav+1):cycle==2?max(1,ysav-1):ysav),zsav)
				if(dirsav==EAST) A.loc=locate((cycle==9?min(200,xsav+1):cycle==8?min(200,xsav+1):cycle==7?min(200,xsav+5):cycle==6?min(200,xsav+5):cycle==5?min(200,xsav+2):cycle==4?min(200,xsav+2):cycle==3?min(200,xsav+4):cycle==2?min(200,xsav+4):min(200,xsav+3)),(cycle==9?max(1,ysav-2):cycle==8?min(200,ysav+2):cycle==7?min(200,ysav+2):cycle==6?max(1,ysav-2):cycle==5?max(1,ysav-1):cycle==4?min(200,ysav+1):cycle==3?min(200,ysav+1):cycle==2?max(1,ysav-1):ysav),zsav)
				if(cycle==9||cycle==5) A.dir=WEST
				if(cycle==8||cycle==4) A.dir=NORTH
				if(cycle==7||cycle==3) A.dir=EAST
				if(cycle==6||cycle==2) A.dir=SOUTH
				if(psav>1) spawn() A.cascadawalk(cycle)
				cycle--
				sleep(0)

	Hirviendo()
		set category=null
		set name="Hirviendo"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doinghirviendo) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=150)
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
		for(var/mob/M in view(usr)) if(M.realplayer&&M in players)
			if(M&&M!=usr) if(usr.invisibility&&M.see_invisible) M<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hirviendo!", "OutputPane.battleoutput")
			else usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Hirviendo!", "OutputPane.battleoutput")
		flick("Sword Slash1",usr)
		usr.reiryoku-=(usr.ability==3?75:usr.ability==2?100:usr.ability==1?125:usr.ability==0?150:150)
		usr.doinghirviendo=1
		spawn((usr.speed==3?1200:usr.speed==2?1800:usr.speed==1?2400:usr.speed==0?3000:3000)) if(usr) usr.doinghirviendo=0
		for(var/turf/T in oview(1,usr))
			var/obj/shikai/hirviendo/H=new(T)
			H.owner=usr
		var/meow=2
		var/meow2=(usr.power==3?7:usr.power==2?6:usr.power==1?5:usr.power==0?4:4)
		var/meow3=1
		usr.Frozen=1
		usr.safe=1
		while(meow3) if(usr)
			for(var/turf/TT in oview(meow,usr))
				if(!(TT in oview((meow-1),usr)))
					var/obj/shikai/hirviendo/HH=new(TT)
					HH.owner=usr
			meow++
			if(meow>meow2)
				meow3=0
				break
			sleep(2)
		usr.Frozen=0
		usr.safe=0

	Zomari()
		set category=null
		set name = "Body Command"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.bodyhindering) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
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
		usr.doing=1
		spawn(10) usr.doing=0
		if(usr.hinderingtoggle==2)
			usr<<"You've toggled to: Leg Control"
			usr.hinderingtoggle=1
		else
			usr<<"You've toggled to: Arm Control"
			usr.hinderingtoggle=2

	Zomari2()
		set category=null
		set name = "Body Defense"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.canshield) return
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
		if(usr.bloodmistU)
			usr.bloodmistU=0
			usr.inshield=0
			usr.icon_state=""
			usr<<"You stop defending."
			usr.canshield=1
			spawn(50) if(usr) usr.canshield=0
			return
		else
			usr.inshield=1
			usr.reiryoku-=25
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			usr.icon_state="Defense"
			usr.bloodmistU=1
			usr<<"You defend."

	Luppi2()
		set name="Defend"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.extending||usr.canshield) return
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
		if(usr.bloodmistU)
			usr.bloodmistU=0
			usr.inshield=0
			usr.icon_state=""
			usr<<"You stop defending."
			usr.canshield=1
			spawn(50) if(usr) usr.canshield=0
			return
		else
			usr.inshield=1
			flick("flickdefend",usr)
			usr.reiryoku-=25
			if(!usr.aicool&&!usr.redteam&&!usr.blueteam) spawn() usr.NPCActivate()
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			usr.icon_state="Defend"
			usr.bloodmistU=1
			usr<<"You defend."

	Tentacle_Extend()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.extending||usr.inshield) return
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
		if(prob(usr.shikaiM))
			flick("punch",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			if(prob(50)) usr.fatigue+=1
			var/rcost=100
			if(usr.ability) rcost=(100-(25*usr.ability))
			usr.reiryoku-=rcost
			usr.extending=1
			spawn((usr.speed==3?30:usr.speed==2?40:usr.speed==1?50:usr.speed==0?60:60)) usr.extending=0
			usr.Frozen=1
			var/obj/shikai/luppi/K = new()
			var/obj/shikai/luppi1/K1 = new()
			K1.loc=usr.loc
			K1.owner=usr
			K.loc=usr.loc
			K.owner=usr
			K.dir=usr.dir
			K.forwardzabimaru=1
			var/steps=10
			while(steps)
				if(!K||!usr||K.stopped) break
				if(steps>=5)
					step(K,K.dir)
					steps--
				if(steps<5)
					if(K.dir==NORTH) K.y--
					if(K.dir==SOUTH) K.y++
					if(K.dir==WEST) K.x++
					if(K.dir==EAST) K.x--
					for(var/obj/shikai/luppi1/L in K.loc) if(K.owner==L.owner) del(L)
					steps--
				sleep(1)
			if(K&&K.stopped)
				var/steps2=(10-steps)
				usr.Frozen=0
				while(steps2)
					for(var/obj/shikai/luppi1/L in usr.loc) if(L.owner==usr) del(L)
					step(usr,usr.dir)
					steps2--
					sleep(1)
				for(var/mob/M in players) if(M&&M.luppifrozen)
					if(M.luppifrozenby==usr)
						M.luppifrozen=0
						M.overlays-='luppifrozen.dmi'
						break
				for(var/obj/shikai/luppi1/L in world) if(L.owner==usr) del(L)
				for(var/obj/shikai/luppi/L2 in world) if(L2.owner==usr) del(L2)
			else
				for(var/obj/shikai/luppi1/L in world) if(L.owner==usr) del(L)
				usr.Frozen=0
		else
			usr<<"Your resurreccion technique has failed."
			usr.doing=1
			spawn(25) if(usr) usr.doing=0

	Nell()
		set category=null
		set name="Lance Throw"
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doingthrow) return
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
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			var/rcost=50
			if(usr.ability) rcost=(50-(10*usr.ability))
			usr.reiryoku-=rcost
			usr.doingthrow=1
			var/btim=400
			if(usr.speed) btim=(400-(100*usr.speed))
			spawn(btim) usr.doingthrow=0
			usr.Object_Projectile(/*icon=*/'Nell.dmi',/*icon_state=*/"mid spear throw",/*name=*/"Lance Throw",/*damage=*/(usr.strength/1.2),/*wound=*/3,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
		else
			usr<<"Your resurreccion technique has failed."
			usr.doing=1
			spawn(25) if(usr) usr.doing=0

	yoyo1()
		set name="Shrapnel"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.Fshot||doingnake) return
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
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			var/rcost=50
			if(usr.ability) rcost=(50-(10*usr.ability))
			usr.reiryoku-=rcost
			usr.doingnake=1
			var/btim=200
			if(usr.speed) btim=(200-(20*usr.speed))
			spawn(btim) usr.doingnake=0
			if(usr.shikaiM<100) usr.Object_Projectile(/*icon=*/'cirucci.dmi',/*icon_state=*/"one",/*name=*/"Shrapnel",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/21,/*stun*/0,/*speed*/1,/*pierce=*/1)
			else usr.Object_Projectile(/*icon=*/'cirucci.dmi',/*icon_state=*/"one",/*name=*/"Shrapnel",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/21,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your resurreccion technique has failed."
			usr.doingnake=1
			spawn(40) if(usr) usr.doingnake=0

	grimm()
		set name="Pebbles"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.Fshot||usr.doingnake) return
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
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			var/rcost=50
			if(usr.ability) rcost=(50-(10*usr.ability))
			usr.reiryoku-=rcost
			usr.doingnake=1
			var/btim=200
			if(usr.speed) btim=(200-(20*usr.speed))
			spawn(btim) usr.doingnake=0
			if(usr.shikaiM<100) usr.Object_Projectile(/*icon=*/'Grimm.dmi',/*icon_state=*/"one",/*name=*/"Pebbles",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
			else usr.Object_Projectile(/*icon=*/'Grimm.dmi',/*icon_state=*/"one",/*name=*/"Pebbles",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		else
			usr<<"Your resurreccion technique has failed."
			usr.doingnake=1
			spawn(40) if(usr) usr.doingnake=0

	dragon()
		set name="Dragon Blast"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.Fshot||doingnake) return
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
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			var/rcost=50
			if(usr.ability) rcost=(50-(10*usr.ability))
			usr.reiryoku-=rcost
			usr.doingnake=1
			var/btim=200
			if(usr.speed) btim=(180-(20*usr.speed))
			spawn(btim) usr.doingnake=0
			if(usr.shikaiM<100) usr.Object_Projectile(/*icon=*/'dragonfist.dmi',/*icon_state=*/"blast",/*name=*/"Dragon Blast",/*damage=*/(usr.reiatsu/1.3),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
			else usr.Object_Projectile(/*icon=*/'dragonfist.dmi',/*icon_state=*/"blast",/*name=*/"Dragon Blast",/*damage=*/(usr.reiatsu/1.3),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"trail",/*trail_life=*/7,/*tile amount*/2,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/0)
		else
			usr<<"Your resurreccion technique has failed."
			usr.doingnake=1
			spawn(40) if(usr) usr.doingnake=0

	dragon2()
		set name="Dragon Punch"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.homerun) return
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
		if(prob(usr.shikaiM))
			usr.homerun=1
			spawn(600) if(usr) usr.homerun=0
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			for(var/mob/M in get_step(usr,usr.dir)) if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
				if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible)) return
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
				var/damage=round(usr.strength-(M.defense/8))
				if(damage>1)
					for(var/mob/A in view(usr)) if(A.realplayer&&A in players)
						if(A&&A!=usr)
							if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Uno.", "OutputPane.battleoutput")
							spawn(10) if(usr&&A) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Dos.", "OutputPane.battleoutput")
							spawn(20) if(usr&&A) if(usr.invisibility&&A.see_invisible) A<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Cientos!", "OutputPane.battleoutput")
						else
							usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Uno.", "OutputPane.battleoutput")
							spawn(10) if(usr) usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Dos.", "OutputPane.battleoutput")
							spawn(20) if(usr) usr<<output("<font face=tahoma><font color=silver>{<font color=red>Combat<font color=silver>}<font color=#87ceeb>[usr] says: <font color=#b0c4de>Cientos!", "OutputPane.battleoutput")
					flick("punch",usr)
					if(usr.dir==NORTH) usr.pixel_y=12
					if(usr.dir==SOUTH) usr.pixel_y=-12
					if(usr.dir==EAST) usr.pixel_x=12
					if(usr.dir==WEST) usr.pixel_x=-12
					usr.Frozen=1
					spawn(46) if(usr)
						usr.pixel_x=0
						usr.pixel_y=0
						usr.Frozen=0
					M.explode()
					M.quincyhit()
					M.Frozen=1
					M.dir=usr.dir
					M.inhyren=0
					var/locrec=usr.loc
					var/roar=5
					var/roar2=3
					while(roar2)
						flick("punch",usr)
						if(M)
							M.PhysicalHit()
							usr.newlocate(M)
							roar--
							if(roar<1)
								roar=5
								roar2--
								M.quincyhit()
								for(var/turf/T in oview(1,M)) new /obj/flash(T)
								sleep(5)
							else sleep(1)
						else
							usr.Frozen=0
							break
					if(M)
						M.quincyhit()
						M.quincyhit()
						usr.loc=locrec
						usr.dir=M.dir
						var/count=0
						var/loopamount=6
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
								if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr) M.stam-=damage
								if(M.stam<=0) M.Death(usr)
								if(istype(M,/mob/enemies/SpiritBLN))
									usr.beingfollowed=0
									M.hasfollowing=null
									M.attacker=usr
									spawn()if(M)M.wakeUp()
								break
							if(!count)
								if(M.dir==NORTH) M.loc=locate(M.x,min(200,(M.y+1)),M.z)
								if(M.dir==SOUTH) M.loc=locate(M.x,max(1,(M.y-1)),M.z)
								if(M.dir==WEST) M.loc=locate(max(1,(M.x-1)),M.y,M.z)
								if(M.dir==EAST) M.loc=locate(min(200,(M.x+1)),M.y,M.z)
							loopamount--
							sleep(1)

	Laceration()
		set name = "Laceration"
		set category=null
		if(!usr.grimm)
			usr.verbs-=/mob/Shikai/verb/Laceration
			usr.Llaceration=0
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.canyumi) return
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
		if(prob(usr.shikaiM))
			usr.reiryoku-=25
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			var/roarness=0
			for(var/mob/M in get_step(usr,usr.dir))
				if(!usr.doing&&!usr.resting&&!usr.viewing&&!usr.knockedout&&!usr.shadowsparring&&!usr.reiatsutraining&&!usr.shakkahoudoing&&M&&!usr.safe&&!M.safe&&!usr.died&&!M.died&&!usr.resting&&!M.NPC)
					if(M&&usr&&(M==usr||M.bloodmistU&&M.dir!=usr.dir||usr.invisibility&&!M.see_invisible))
						roarness=2
						return
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist")))
						roarness=2
						return
					roarness=1
					usr.canyumi=1
					spawn(450) if(usr) usr.canyumi=0
					var/damage=round(usr.strength*1.3-M.defense/2)
					if(damage>1)
						flick("punch",usr)
						if(usr.dir==NORTH) usr.pixel_y=12
						if(usr.dir==SOUTH) usr.pixel_y=-12
						if(usr.dir==EAST) usr.pixel_x=12
						if(usr.dir==WEST) usr.pixel_x=-12
						spawn(5) if(usr)
							usr.pixel_x=0
							usr.pixel_y=0
						M.explode()
						flick("punch",usr)
						spawn(1) if(M) M.PhysicalHit()
						spawn(2) if(M) M.PhysicalHit()
						spawn(3) if(M) M.PhysicalHit()
						spawn(4) if(M) M.PhysicalHit()
						spawn(5) if(M) M.PhysicalHit()
						spawn(6) if(M) M.PhysicalHit()
						M.quincyhit()
						M.quincyhit()
						M.explode()
						M.quincyhit()
						M.stam-=damage
						if(M&&M.stam<=0) M.Death(usr)
						else usr.Object_Projectile(/*icon=*/'laceration.dmi',/*icon_state=*/"",/*name=*/"Laceration",/*damage=*/(usr.reiatsu/1.1),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/5,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
				else roarness=2
				break
			if(!roarness) usr<<"You've missed Laceration!"
/*Shinigami*/
mob/Bankai/verb/
	Sword_Throw()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai)
			usr<<"You must be in bankai to use this."
			return
		if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
		flick("punch",usr)
		if(prob(50)) usr.fatigue+=1
		var/rcost=50
		if(usr.ability) rcost=(50-(10*usr.ability))
		usr.reiryoku-=rcost
		usr.doing=1
		var/btim=150
		if(usr.speed) btim=(150-(20*usr.speed))
		spawn(btim) if(usr) usr.doing=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			switch(rand(1,2))
				if(1) usr.Object_Projectile(/*icon=*/'ikkakuswordthrow.dmi',/*icon_state=*/"1",/*name=*/"Sword Throw",/*damage=*/(usr.Mreiatsu/1.3),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/21,/*stun*/0,/*speed*/1,/*pierce=*/1)
				if(2) usr.Object_Projectile(/*icon=*/'ikkakuswordthrow.dmi',/*icon_state=*/"2",/*name=*/"Sword Throw",/*damage=*/(usr.Mstrength/1.3),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/21,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your bankai technique has failed."
			usr.doing=1
			spawn(50) if(usr) usr.doing=0

	Sword_Spin()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doingswordspin) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai)
			usr<<"You must be in bankai to use this."
			return
		if(prob(50)) usr.fatigue+=1
		var/rcost=50
		if(usr.ability) rcost=(50-(5*usr.ability))
		usr.reiryoku-=rcost
		usr.doingswordspin=1
		var/btim=300
		if(usr.speed) btim=(300-(25*usr.speed))
		spawn(btim) if(usr) usr.doingswordspin=0
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.icon_state="spin"
			usr.Frozen=1
			usr.inswordspin=1
			spawn(50) if(usr)
				usr.icon_state=""
				usr.Frozen=0
				usr.inswordspin=0
			for(var/mob/M in oview(1,usr))
				if((!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) usr<<"You can't damage NPCs of your own position."
				else if(M)
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						M.stam-=round(usr.strength/2)
						view(M)<<"[M] has been hit by [usr]'s Sword Spin for [round(usr.strength/2)] damage"
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
						if(M.dir==SOUTH) step(M,NORTH)
						if(M.dir==NORTH) step(M,SOUTH)
						if(M.dir==WEST) step(M,EAST)
						if(M.dir==EAST) step(M,WEST)
						if(M.dir==SOUTHEAST) step(M,NORTHWEST)
						if(M.dir==SOUTHWEST) step(M,NORTHEAST)
						if(M.dir==NORTHWEST) step(M,SOUTHEAST)
						if(M.dir==NORTHEAST) step(M,SOUTHWEST)
						M.Frozen=1
						spawn(40) if(M) M.Frozen=0
						if(M.stam <= 0) M.Death(usr)
						else switch(rand(1,6))
							if(1) if(!M.IShollow) spawn() M.blooddripright()
							if(2) if(!M.IShollow) spawn() M.blooddripleft()
							if(3) if(!M.IShollow) spawn() M.bloodsprayright()
							if(4) if(!M.IShollow) spawn() M.bloodsprayleft()
		else
			usr<<"Your bankai technique has failed."
			usr.doing=1
			spawn(50) if(usr) usr.doing=0

	Poison_Swords()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			var/counterness=0
			for(var/obj/Bankai/MayuriBottomRight/MB in oview(3)) if(MB.owner==usr)
				counterness++
			if(!counterness)
				usr<<"You need to be atleast three steps away from your bankai."
				return
			else
				flick("Sword Slash1",usr)
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
				if(prob(50)) usr.fatigue+=1
				var/rcost=50
				if(usr.ability) rcost=(50-(5*usr.ability))
				usr.reiryoku-=rcost
				usr.doing=1
				var/btim=200
				if(usr.speed) btim=(200-(30*usr.speed))
				spawn(btim) if(usr) usr.doing=0
				if(usr.bankaiM<100) usr.Object_Projectile(/*icon=*/'mayuriswords.dmi',/*icon_state=*/"",/*name=*/"Poison Swords",/*damage=*/(usr.reiatsu/1.5),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"1",/*trail_life=*/7,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
				else usr.Object_Projectile(/*icon=*/'mayuriswords.dmi',/*icon_state=*/"",/*name=*/"Poison Swords",/*damage=*/(usr.reiatsu/1.5),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"1",/*trail_life=*/7,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
		else
			usr<<"Your bankai technique has failed."
			usr.doing=1
			spawn(50) if(usr) usr.doing=0

	Poison_Gas()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doinggas) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			var/counterness=0
			var/obj/msav
			for(var/obj/Bankai/MayuriBottomRight/MB in oview(3)) if(MB.owner==usr)
				counterness++
				msav=MB
				break
			if(!counterness)
				usr<<"You need to be atleast three steps away from your bankai."
				return
			else
				flick("Sword Slash1",usr)
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,15)) if(1) usr.bankaiM+=1
				if(prob(50)) usr.fatigue+=1
				var/rcost=150
				if(usr.ability) rcost=(150-(25*usr.ability))
				usr.reiryoku-=rcost
				usr.doinggas=1
				spawn(1200) if(usr) usr.doinggas=0
				walk(msav,0)
				for(var/turf/T in oview(1,msav))
					var/obj/bankai/poison/K1=new(T)
					K1.owner=usr
				var/meow=2
				var/meow2=1
				while(meow2) if(usr&&msav)
					for(var/turf/TT in oview(meow,msav))
						if(!(TT in oview((meow-1),msav)))
							var/obj/bankai/poison/K2=new(TT)
							K2.owner=usr
					meow++
					if(meow>6)
						meow2=0
						break
					sleep(2)
				for(var/mob/M in oview(6,msav)) if(M&&usr&&M!=usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
					if(!M.poisoned2)
						usr<<"You have poisoned [M]!"
						M<<"You have been poisoned by [usr]!"
						M.poisoned2=1
						M.poisonedperson="[usr.name]"
						spawn(600) if(M) M.poisoned2=0
				if(msav) walk_towards(msav,usr,5)
		else
			usr<<"Your bankai technique has failed."
			usr.doing=1
			spawn(50) if(usr) usr.doing=0

	Renji2()
		set name="Baboon Cannon"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.renjiblast) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai||usr.goingbankai)
			usr<<"You must be in bankai to use this."
			return
		if(!usr.bankaiout)
			usr<<"You must be using sword extend."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			var/obj/Bankai/RenjiHEAD/MB
			for(MB in world) if(MB.owner==usr)
				MB=MB
				break
			if(!MB)
				bankaiout=0
				return
			else
				flick("Sword Slash1",usr)
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
				if(prob(50)) usr.fatigue+=1
				var/rcost=50
				if(usr.ability) rcost=(50-(5*usr.ability))
				usr.reiryoku-=rcost
				usr.renjiblast=1
				spawn(1200) usr.renjiblast=0
				var/tilemeow=2
				if(usr.power) tilemeow=(2+usr.power)
				for(var/obj/Bankai/RenjiTrail/T in world) if(T.owner==usr&&T.life==2) T.overlays+='renjibankaimove.dmi'
				var/meowdelay=40
				if(usr.speed) meowdelay=(40-(10*usr.speed))
				for(var/obj/Bankai/RenjiHEAD/H in world) if(H.owner==usr)
					H.overlays+=/obj/Bankai/renjicharge
					spawn(meowdelay) if(H) H.overlays-=/obj/Bankai/renjicharge
					break
				sleep(meowdelay)
				usr.Object_Projectile(/*icon=*/'babooncannon.dmi',/*icon_state=*/"",/*name=*/"Baboon Cannon",/*damage=*/(usr.reiatsu*2),/*wound=*/5,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/tilemeow,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
				sleep(20)
				usr.client.eye=usr
				usr.bankaiout=0
				for(var/obj/Bankai/RenjiHEAD/RH in world) if(RH.owner==usr) del(RH)
				for(var/obj/Bankai/RenjiTrail/RT in world) if(RT.owner==usr) del(RT)
		else
			usr<<"Your bankai technique has failed."
			usr.renjiblast=1
			spawn(400) if(usr) usr.renjiblast=0

	ukitake3()
		set name="Maximum Return Fire"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.projectileabsorbs<3)
			usr<<"Not enough stored enemy energy to use this. (You need atleast 3.)"
			return
		if(!usr.inbankai||usr.goingbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			usr.projectileabsorbs-=3
			usr<<"-3 projectile absorbs ([projectileabsorbs]/10)."
			usr.icon_state="Sword Stance"
			flick("Sword Slash1",usr)
			if(usr.shikaiM<100) switch(rand(1,25)) if(1) usr.shikaiM+=1
			usr.Object_Projectile(/*icon=*/'UkitakeWaterTornadoFinal.dmi',/*icon_state=*/"",/*name=*/"Maximum Return Fire",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/5,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
			usr.doingnake=1
			var/btim=100
			if(usr.speed) btim=(100-(20*usr.speed))
			spawn(btim) if(usr)
				usr.icon_state=""
				usr.doingnake=0
		else
			usr<<"Your bankai technique has failed."
			usr.doingnake=1
			spawn(40) if(usr) usr.doingnake=0

	Kaien2()
		set name="Divine Stream"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingdivine) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai||usr.goingbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			usr.icon_state="punch"
			usr.Frozen=1
			if(usr.shikaiM<100) switch(rand(1,25)) if(1) usr.shikaiM+=1
			if(prob(50)) usr.fatigue+=1
			var/rcost=30
			if(usr.ability) rcost=(30-(5*usr.ability))
			usr.reiryoku-=rcost
			usr.doingdivine=1
			var/btim=100
			if(usr.speed) btim=(450-(25*usr.speed))
			spawn(btim) if(usr) usr.doingdivine=0
			var/obj/bankai/streamtrail/S = new(usr.loc)
			var/obj/bankai/streamtrail/S1 = new(usr.loc)
			var/obj/bankai/streamtrail/S2 = new(usr.loc)
			S.owner=usr
			S1.owner=usr
			S2.owner=usr
			S.y+=1
			S1.y+=1
			S2.y+=1
			sleep(1)
			if(S1) S1.y+=1
			if(S2) S2.y+=1
			sleep(1)
			if(S2) S2.y+=1
			sleep(4)
			for(var/mob/M in oview(7,usr)) spawn(1) if(M&&!M.safe&&!M.died&&!M.NPC&&!M.beingtargetted)
				var/obj/bankai/stream/K=new(usr.loc)
				K.owner=usr
				K.y+=3
				walk_towards(K,M,2)
				M.beingtargetted=1
				spawn(100)if(M) M.beingtargetted=0
			usr.icon_state=""
			usr.Frozen=0
		else
			usr<<"Your bankai technique has failed."
			usr.doingdivine=1
			spawn(40) if(usr) usr.doingdivine=0

	Kira()
		set name = "Merciless"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.shot||usr.mercdelay) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai||usr.goingbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			var/countz=0
			for(var/mob/M in oview(usr)) if(M&&M.runningfrom==""&&M.Move_Delay>2&&!countz)
				countz++
				M<<"You run in fear from the merciless [usr]."
				usr<<"[M] runs in fear."
				M.runningfrom=usr.name
				walk_away(M,usr,2)
				spawn(100) if(M)
					M.runningfrom=""
					walk(M,0)
			if(countz)
				if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,35)) if(1) usr.bankaiM+=1
				usr<<"Enter 'Shunpo' to initiate a critical hit."
				usr.shot=1
				usr.mercdelay=1
				var/btim=600
				if(usr.speed) btim=(600-(100*usr.speed))
				spawn(btim) if(usr) usr.mercdelay=0
			else usr<<"You need to weigh people down, make them bow for mercy."
		else
			usr<<"Your bankai technique has failed."
			usr.mercdelay=1
			spawn(100) if(usr) usr.mercdelay=0

	Sword_Smash()
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||!usr.inbankai||usr.doingsmash) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=60)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(!usr.inbankai||usr.goingbankai)
			usr<<"You must be in bankai to use this."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.bankaiM))
			var/damage=round((usr.strength/(usr.power==3&&usr.speed==3&&usr.ability==3?1.2:usr.power==2&&usr.speed>=2&&usr.ability>=2?1.3:usr.power==1&&usr.speed>=1&&usr.ability>=1?1.4:1.5)))
			usr.reiryoku-=50
			flick("Sword Slash1",usr)
			usr.doingsmash=1
			spawn(600) if(usr) usr.doingsmash=0
			for(var/obj/Bankai/Komamura/Komamura2/K in oview()) if(K.owner==usr)
				for(var/turf/T in oview(3,K)) spawn() if(K&&T&&usr.loc != T) T.explode()
				for(var/mob/M in oview(3,K)) spawn() if(M&&M!=usr)
					if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
					if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
						if(istype(M,/mob/enemies/SpiritBLN))
							usr.beingfollowed=0
							M.hasfollowing=null
							M.attacker=usr
							spawn()if(M)M.wakeUp()
						M.stam -= round(damage-M.defense/6);M.wound+=1
						spawn() if(M) M.barupdate(usr);usr.barupdate(M)
						view(M)<<"[M] has been hit by [usr]'s Sword Smash for [damage] damage"
						if(M.stam <= 0) M.Death(usr)
		else
			usr<<"Your bankai technique has failed."
			usr.doingsmash=1
			spawn(100) if(usr) usr.doingsmash=0
mob/Shikai/verb
	Rukia2()
		set name="Tsukishiro"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doingtsukishiro) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?40:usr.ability==2?50:usr.ability==1?60:usr.ability==0?70:70)
			usr.doingtsukishiro=1
			spawn((usr.speed==3?300:usr.speed==2?350:usr.speed==1?400:usr.speed==0?450:450)) if(usr) usr.doingtsukishiro=0
			usr.overlays+='rukiarelease.dmi'
			spawn(50)usr.overlays-='rukiarelease.dmi'
			flick("Sword Slash1",usr)
			var/obj/shikai/Tsukishiro/K = new()
			K.owner=usr
			K.loc=locate(usr.x-1,usr.y,usr.z)
			var/obj/shikai/Tsukishiro/K1 = new()
			K1.owner=usr
			K1.loc=locate(usr.x,usr.y,usr.z)
			var/obj/shikai/Tsukishiro/K2 = new()
			K2.owner=usr
			K2.loc=locate(usr.x+1,usr.y,usr.z)
			walk(K,NORTH)
			walk(K1,NORTH)
			walk(K2,NORTH)
			var/obj/shikai/fulltsukishiro/F = new()
			F.loc=usr.loc
			F.owner=usr
			spawn(5) if(usr)
				for(var/obj/shikai/Tsukishiro/T in oview(usr)) if(T.owner==usr) T.density=1
				if(F) F.icon_state="animation"
				if(K) walk(K,0)
				if(K1) walk(K1,0)
				if(K2) walk(K2,0)
			spawn(6)
				var/dama=round(usr.reiatsu/(usr.power==3?1.2:usr.power==2?1.3:usr.power==1?1.4:1.5))
				for(var/obj/shikai/Tsukishiro/T in oview(usr)) if(T.owner==usr)
					for(var/mob/M in view(0,T))
						spawn()
							if(M!=usr&&!M.safe&&!M.died&&!M.NPC)
								if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
								spawn() if(M) M.barupdate(usr);usr.barupdate(M)
								view(M)<<"[M] has been hit by [usr]'s Tsukishiro for [dama] damage"
								if(M) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)M.stam-=round(dama-(M.Mreiryoku+M.reiryokuupgrade)/8)
								if(M.stam <= 0) M.Death(usr)
							else if(istype(M,/mob/enemies/survivalmobs))
								M.hitpoints-=1
								M.explode()
								if(M.hitpoints<=0) M.Death(usr)
		else
			usr<<"Your shikai technique has failed."
			usr.doingtsukishiro=1
			spawn(50) if(usr) usr.doingtsukishiro=0

	Rukia()
		set name="Hakuren"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doinghakuren) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		var/roar=usr.shikaiM
		if(usr.inbankai) roar=usr.bankaiM
		if(prob(roar))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?20:usr.ability==2?30:usr.ability==1?40:usr.ability==0?50:50)
			usr.doinghakuren=1
			spawn((usr.speed==3?120:usr.speed==2?130:usr.speed==1?140:usr.speed==0?150:150)) if(usr) usr.doinghakuren=0
			usr.Object_Projectile(/*icon=*/'rukia1.dmi',/*icon_state=*/"",/*name=*/"Hakuren",/*damage=*/(usr.reiatsu/(usr.power==3?1.3:usr.power==2?1.4:usr.power==1?1.5:1.6)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(usr.inbankai&&usr.bankaiM>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
		else
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			usr.doinghakuren=1
			spawn(50) if(usr) usr.doinghakuren=0

	Komamura()
		set name="Todoroku"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingtodoroku) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,30)) if(1) usr.shikaiM+=1
			if(prob(usr.power==3?20:usr.power==2?30:usr.power==1?40:50)) usr.fatigue++
			var/rcost=30
			if(usr.ability) rcost=(30-(5*usr.ability))
			usr.reiryoku-=rcost
			usr.doingtodoroku=1
			var/btim=150
			if(usr.speed) btim=(150-(20*usr.speed))
			spawn(btim) if(usr) usr.doingtodoroku=0
			var/lspd=(usr.speed==3?5:usr.speed==2?6:usr.speed==1?7:usr.speed==0?8:8)
			usr.Object_Projectile(/*icon=*/'craterseries.dmi',/*icon_state=*/"head",/*name=*/"Todoroku",/*damage=*/usr.strength,/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"crater2",/*trail_life=*/21,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/lspd,/*pierce=*/1)
			var/obj/shikai/KomamuraHand/H=new()
			var/obj/shikai/KomamuraArm/H1=new()
			var/obj/shikai/KomamuraShoulder/H2=new()
			H.owner=src
			H1.owner=src
			H2.owner=src
			H.dir=src.dir
			H1.dir=src.dir
			H2.dir=src.dir
			if(usr.dir==NORTH)
				H1.pixel_y=-32
				H2.pixel_y=-64
				H.loc=locate(usr.x,usr.y+4,usr.z)
			if(usr.dir==SOUTH)
				H1.pixel_y=32
				H2.pixel_y=64
				H.loc=locate(usr.x,usr.y-4,usr.z)
			if(usr.dir==WEST)
				H1.pixel_x=32
				H2.pixel_x=64
				H.loc=locate(usr.x-4,usr.y,usr.z)
			if(usr.dir==EAST)
				H1.pixel_x=-32
				H2.pixel_x=-64
				H.loc=locate(usr.x+4,usr.y,usr.z)
			H.overlays+=H1
			H.overlays+=H2
		else
			usr<<"Your shikai technique has failed."
			usr.doingtodoroku=1
			spawn(40) if(usr) usr.doingtodoroku=0

	Jakka()
		set name="Shoen"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doingshoen) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=130)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			if(prob(50)) usr.fatigue+=1
			var/rcost=30
			if(usr.ability) rcost=(30-(5*usr.ability))
			usr.reiryoku-=rcost
			usr.doing=1
			spawn(25) if(usr) usr.doing=0
			usr.doingshoen=1
			var/btim=225
			if(usr.speed) btim=(225-(25*usr.speed))
			spawn(btim) if(usr) usr.doingshoen=0
			var/dama=round(usr.reiatsu/(usr.power==3?1.5:usr.power==2?1.6:usr.power==1?1.7:usr.power==0?1.8:1.8))
			var/rng=(usr.shikaiM>=100?2:1)
			for(var/turf/T in oview(rng,usr)) if(usr&&T&&usr.loc!=T)
				var/obj/jakka/Shoen/O=new()
				if(usr.ckey=="hiameratsu") O.icon_state="2"
				O.loc=T
				O.explode()
			for(var/obj/Bankai/RenjiTrail/T in oview(rng,usr))
				if(T.life>=1)
					if(T.life==2)
						if(prob(50)) T.life-=2
						else T.life-=1
					else T.life-=1
				else del(T)
			for(var/mob/M in oview(rng,usr)) if(M&&usr&&!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam))&&!M.undershield&&M.owner!=usr)
				if((M.NPC||M.died||M.safe||M.goingshikai||M.goingbankai||M.animating)||(!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) return
				if(istype(M,/mob/enemies/survivalmobs))
					M.hitpoints-=1
					M.explode()
					if(M.hitpoints<=0) M.Death(usr)
				else
					if((!M.realplayer&&M.race_identity==usr.race_identity)||(!M.realplayer&&M.race_identity=="Representative"&&(usr.race_identity=="Sado"||usr.race_identity=="Quincy"||usr.race_identity=="Inoue"||usr.race_identity=="Weaponist"))) usr<<"You can't damage NPCs of your own position."
					else
						if(!M.parrying&&!usr.insurvival&&!M.insurvival&&(!M.realplayer||usr.guildname!=M.guildname||usr.guildname==M.guildname&&M.realplayer&&!M.inhouse)&&(!usr.joinedctf||usr.joinedctf&&(usr.redteam!=M.redteam||usr.blueteam!=M.blueteam)))
							if(istype(M,/mob/enemies/SpiritBLN))
								usr.beingfollowed=0
								M.hasfollowing=null
								M.attacker=usr
								spawn()if(M)M.wakeUp()
							view(M)<<"[M] has been hit by [usr]'s Shoen for [dama] damage"
							M.stam-=round(dama-(M.Mreiryoku+M.reiryokuupgrade)/10)
							M.wound++
							spawn() if(M) M.barupdate(usr);usr.barupdate(M)
							if(M.stam<=0) M.Death(usr)
		else
			usr<<"Your shikai technique has failed."
			usr.doingshoen=1
			spawn(400) if(usr) usr.doingshoen=0

	ukitake2()
		set name="Return Fire"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.elect) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.projectileabsorbs<=0)
			usr<<"Not enough stored enemy energy to use this. (Need to absorb atleast one reiatsu powered projectile)"
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			usr.icon_state="Sword Stance"
			if(usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			usr.elect=1
			var/btim=80
			if(usr.speed) btim=(80-(20*usr.speed))
			spawn(btim) if(usr)
				usr.icon_state=""
				usr.elect=0
			if(usr.shikaiM<100||usr.projectileabsorbs<2)
				usr.projectileabsorbs-=1
				usr<<"-1 projectile absorbs ([projectileabsorbs]/10)."
				usr.Object_Projectile(/*icon=*/'UkitakeWaveAttackFinal.dmi',/*icon_state=*/"",/*name=*/"Minimal Return Fire",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
			else
				usr.projectileabsorbs-=2
				usr<<"-2 projectile absorbs ([projectileabsorbs]/10)."
				usr.Object_Projectile(/*icon=*/'UkitakeWaveAttackFinal.dmi',/*icon_state=*/"",/*name=*/"Medium Return Fire",/*damage=*/(usr.reiatsu/1.4),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your shikai technique has failed."
			usr.elect=1
			spawn(40) if(usr) usr.elect=0

	ukitake()
		set name="Convert Energy"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.shadowsparring) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		if(usr.projectileabsorbs>=25)
			usr<<"You can only store 25 shots."
			return
		if(usr.reiryoku<=100)
			usr<<"You dont have enough reiryoku."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			usr.projectileabsorbs+=1
			usr.icon_state="Sword Stance"
			usr<<"Convertion complete. +1 stored energy, -[usr.ability==3?"30":usr.ability==2?"40":usr.ability==1?"50":"60"] reiryoku."
			usr.reiryoku-=(usr.ability==3?30:usr.ability==2?40:usr.ability==1?50:60)
			if(usr.reiryoku>usr.Mreiryoku) usr.reiryoku=usr.Mreiryoku
			if(usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			usr.shadowsparring=1
			var/btim=100
			if(usr.speed) btim=(100-(20*usr.speed))
			spawn(btim) if(usr)
				usr.icon_state=""
				usr.shadowsparring=0
		else
			usr<<"Your shikai technique has failed."
			usr.shadowsparring=1
			spawn(40) if(usr) usr.shadowsparring=0

	Shunsui()
		set name="Irooni"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingshunsui||usr.insurvival) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			flick("Sword Slash1",usr)
			if(usr.shikaiM<100) switch(rand(1,25)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,35)) if(1) usr.bankaiM+=1
			if(prob(50)) usr.fatigue+=1
			var/rcost=150
			if(usr.ability) rcost=(150-(30*usr.ability))
			usr.reiryoku-=rcost
			usr.doingshunsui=1
			if(!usr.inbankai)
				if(usr.color=="Black") spawn(80) usr.doingshunsui=0
				else spawn(100) usr.doingshunsui=0
			else
				if(usr.color=="Black") spawn(50) usr.doingshunsui=0
				else spawn(70) usr.doingshunsui=0
			var/obj/Shikai/ShunsuiShadow/S=new()
			if(usr.dir==NORTH) S.loc=locate(usr.x,usr.y+1,usr.z)
			if(usr.dir==SOUTH) S.loc=locate(usr.x,usr.y-1,usr.z)
			if(usr.dir==EAST) S.loc=locate(usr.x+1,usr.y,usr.z)
			if(usr.dir==WEST) S.loc=locate(usr.x-1,usr.y,usr.z)
			S.owner=usr
			usr<<"You've set a shadow on this spot, if someone walks over it you'll automatically shunpo melee them."
		else usr<<"Your shikai technique has failed."

	Shunsui2()
		set name="Color Toggle"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		usr.doingnake=1
		spawn(usr.speed==3?30:usr.speed==2?40:usr.speed==1?50:usr.speed==3?60:60) if(usr) usr.doingnake=0
		if(usr.color=="Black")
			usr.color="Red"
			usr<<"Using throw, you have a ranged slash of up to two tiles in front of you."
			for(var/obj/huds/shunsui_red/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			return
		if(usr.color=="Red")
			usr.color="Blue"
			usr<<"Shunpo doesn't fatigue."
			for(var/obj/huds/shunsui_blue/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			return
		if(usr.color=="Blue")
			usr.color="Green"
			usr<<"Your parry is now one whole second long."
			for(var/obj/huds/shunsui_green/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			return
		if(usr.color=="Green")
			usr.color="White"
			usr<<"Melee hits on the back of someone is +25% damage."
			for(var/obj/huds/shunsui_white/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			return
		if(usr.color=="White")
			usr.color="Black"
			usr<<"The Irooni technique has a shorter delay."
			for(var/obj/huds/shunsui_black/A in world) src << output(A, "grid1:[A.column1],[A.column2]")
			return

	Kaien()
		set name="Tidal Wave"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		if(prob(usr.shikaiM))
			usr.icon_state="Sword Stance"
			if(usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			if(prob(25)) usr.fatigue+=1
			var/rcost=50
			if(usr.ability) rcost=(50-(10*usr.ability))
			usr.reiryoku-=rcost
			usr.doingnake=1
			var/btim=150
			if(usr.speed) btim=(150-(20*usr.speed))
			spawn(btim) if(usr)
				usr.doingnake=0
				usr.icon_state=""
			if(usr.shikaiM<100) usr.Object_Projectile(/*icon=*/'kaien.dmi',/*icon_state=*/"Wave",/*name=*/"Tidal Wave",/*damage=*/(usr.reiatsu/1.25),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"Wave trail",/*trail_life=*/11,/*tile amount*/1,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
			else usr.Object_Projectile(/*icon=*/'kaien.dmi',/*icon_state=*/"Wave",/*name=*/"Tidal Wave",/*damage=*/(usr.reiatsu/1.25),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"Wave trail",/*trail_life=*/11,/*tile amount*/3,/*distance*/7,/*stun*/0,/*speed*/0,/*pierce=*/1)
			if(!usr.kaientoggle)
				var/stepcount=7
				while(stepcount>0)
					for(var/obj/Object_Projectile/K2 in oview(8,usr)) if(K2.owner==usr) step(K2,usr.dir)
					stepcount-=1
					sleep(1)
		else
			usr<<"Your shikai technique has failed."
			usr.doingnake=1
			spawn(40) if(usr) usr.doingnake=0

	Kaien3()
		set name="Wave Toggle"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		usr.doing=1
		spawn(50) usr.doing=0
		usr.kaientoggle=!kaientoggle
		usr<<"Tidal Wave Mode: [kaientoggle?"Auto":"Manual"]"

	tousen1()
		set name="Benihikou"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		var/roar=usr.shikaiM
		if(usr.inbankai) roar=usr.bankaiM
		if(prob(roar))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?20:usr.ability==2?30:usr.ability==1?40:usr.ability==0?50:50)
			usr.doingnake=1
			spawn((usr.speed==3?70:usr.speed==2?80:usr.speed==1?90:usr.speed==0?100:100)) if(usr) usr.doingnake=0
			usr.Object_Projectile(/*icon=*/'Benihikou.dmi',/*icon_state=*/"",/*name=*/"Benihikou",/*damage=*/(usr.reiatsu/(usr.power==3?1.4:usr.power==2?1.5:usr.power==1?1.6:usr.power==0?1.7:1.7)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?4:roar<100&&roar>=75?3:roar<75&&roar>=50?2:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			usr.doingnake=1
			spawn(50) if(usr) usr.doingnake=0

	Ichinose2()
		set name="Terasu"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.doingsadoblast1||usr.doingnake2) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		var/roar=usr.shikaiM
		if(usr.inbankai) roar=usr.bankaiM
		if(prob(roar))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?20:usr.ability==2?25:usr.ability==1?30:usr.ability==0?35:35)
			usr.doingnake2=1
			spawn((usr.speed==3?80:usr.speed==2?90:usr.speed==1?100:usr.speed==0?110:110)) if(usr) usr.doingnake2=0
			usr.Object_Projectile(/*icon=*/'lightstrike.dmi',/*icon_state=*/"",/*name=*/"Terasu",/*damage=*/(usr.reiatsu/1.3),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			usr.doingnake2=1
			spawn(50) if(usr) usr.doingnake2=0

	Ichigo()
		set name="Getsuga Tenshou"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||usr.doingtenshou) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn()
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		var/roar=usr.shikaiM
		if(usr.inbankai) roar=usr.bankaiM
		if(prob(roar))
			flick("Sword Slash1",usr)
			if(!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?30:usr.ability==2?35:usr.ability==1?40:usr.ability==0?45:45)
			usr.doingtenshou=1
			usr.fatigue+=rand(0,1)
			if(usr.inbankai)
				spawn((usr.speed==3?70:usr.speed==2?80:usr.speed==1?90:usr.speed==0?100:110)) if(usr) usr.doingtenshou=0
				usr.Object_Projectile(/*icon=*/'kuroigetsuga.dmi',/*icon_state=*/"",/*name=*/"Getsuga Tenshou",/*damage=*/(usr.reiatsu/(usr.power==3?1.4:usr.power==2?1.5:usr.power==1?1.6:usr.power==0?1.7:1.7)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
			else
				spawn((usr.speed==3?85:usr.speed==2?95:usr.speed==1?105:usr.speed==0?115:125)) if(usr) usr.doingtenshou=0
				usr.Object_Projectile(/*icon=*/'getsugatenshou.dmi',/*icon_state=*/"",/*name=*/"Tenshou",/*damage=*/(usr.reiatsu/(usr.power==3?1.5:usr.power==2?1.6:usr.power==1?1.7:usr.power==0?1.8:1.8)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/0)
		else
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			usr.doingtenshou=1
			spawn(60) if(usr) usr.doingtenshou=0
	Urahara2()
		set name="Nake"
		set category=null
		if(!PVP||usr.knockedout||usr.safe||usr.Frozen||usr.stunned||usr.inyoruichichallenge||usr.luppifrozen||usr.dir==NORTHWEST||usr.dir==SOUTHWEST||usr.dir==NORTHEAST||usr.dir==SOUTHEAST||usr.doing||usr.resting||usr.viewing||usr.tubehit||(!usr.inshikai&&!usr.inbankai)||usr.bloodmistU||usr.doingnake) return
		if(usr.fatigue>=100)
			usr<<"You are fatigued."
			return
		if(usr.reiryoku<=50)
			usr<<"You dont have enough reiryoku."
			return
		if(!usr.wieldingsword)
			usr<<"You must unsheath your Zanpakutou."
			return
		spawn(-1)
			if(usr.viewstat!=5&&!usr.statdly) usr.Stats2()
			usr.NPCActivate()
		var/roar=usr.shikaiM
		if(usr.inbankai) roar=usr.bankaiM
		if(prob(roar))
			flick("Sword Slash1",usr)
			if(usr.inshikai&&!usr.inbankai&&usr.shikaiM<100) switch(rand(1,20)) if(1) usr.shikaiM+=1
			if(usr.inbankai&&usr.bankaiM<100) switch(rand(1,25)) if(1) usr.bankaiM+=1
			usr.reiryoku-=(usr.ability==3?30:usr.ability==2?35:usr.ability==1?40:usr.ability==0?45:45)
			usr.doingnake=1
			spawn((usr.speed==3?80:usr.speed==2?90:usr.speed==1?100:usr.speed==0?110:110)) if(usr) usr.doingnake=0
			if(usr.inbankai) usr.Object_Projectile(/*icon=*/'nake.dmi',/*icon_state=*/"",/*name=*/"Nake",/*damage=*/(usr.reiatsu/(usr.power==3?1.1:usr.power==2?1.2:usr.power==1?1.3:usr.power==0?1.4:1.4)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
			else usr.Object_Projectile(/*icon=*/'nake.dmi',/*icon_state=*/"",/*name=*/"Nake",/*damage=*/(usr.reiatsu/(usr.power==3?1.4:usr.power==2?1.5:usr.power==1?1.6:usr.power==0?1.7:1.7)),/*wound=*/1,/*hitpoint=*/1,/*trail_state=*/"",/*trail_life=*/0,/*tile amount*/(roar>=100?3:1),/*distance*/7,/*stun*/0,/*speed*/1,/*pierce=*/1)
		else
			usr<<"Your [usr.inbankai?"bankai":"shikai"] technique has failed."
			usr.doingnake=1
			spawn(50) if(usr) usr.doingnake=0